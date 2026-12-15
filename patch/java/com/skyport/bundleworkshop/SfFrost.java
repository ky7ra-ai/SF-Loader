package com.skyport.bundleworkshop;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.view.View;

/**
 * Frosted-glass card background that does not depend on the platform's window blur (which many
 * ROMs disable): the screen behind the dialog is captured once, blurred in software, and drawn
 * (clipped to the rounded card) under a translucent tint and a thin rim.
 */
final class SfFrost extends Drawable {
    private static final int SCALE = 8;      // capture at 1/8 size, then blur and scale up
    private static final int BLUR_RADIUS = 4; // in downscaled pixels (~32 px on screen)

    private final Bitmap blurred;            // null if the capture failed (card is then more opaque)
    private final int shotW, shotH;
    private final float radius;
    private final int tintTop, tintBottom, rimColor;
    private final Paint bmp = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Paint tint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint rim = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path clip = new Path();
    private final RectF box = new RectF();
    private final Rect dst = new Rect();
    private final int[] loc = new int[2];

    SfFrost(View source, float radiusPx, float rimPx, boolean dark) {
        Bitmap b = null;
        int w = 0, h = 0;
        try {
            w = source.getWidth();
            h = source.getHeight();
            if (w > 0 && h > 0) {
                Bitmap small = Bitmap.createBitmap(Math.max(1, w / SCALE), Math.max(1, h / SCALE), Bitmap.Config.ARGB_8888);
                Canvas c = new Canvas(small);
                c.scale(small.getWidth() / (float) w, small.getHeight() / (float) h);
                source.draw(c);
                blur(small, BLUR_RADIUS);
                b = small;
            }
        } catch (Throwable ignored) {
            b = null;
        }
        blurred = b;
        shotW = w;
        shotH = h;
        radius = radiusPx;
        boolean ok = blurred != null;
        if (dark) {
            tintTop = ok ? 0xA62A2C28 : 0xF22A2C28;
            tintBottom = ok ? 0xA60F1405 : 0xF20F1405;
            rimColor = 0x40FFFFFF;
        } else {
            tintTop = ok ? 0x99FFFFFF : 0xF7FFFFFF;
            tintBottom = ok ? 0x8CF1F6DA : 0xF7F1F6DA;
            rimColor = 0x66FFFFFF;
        }
        rim.setStyle(Paint.Style.STROKE);
        rim.setStrokeWidth(rimPx);
        rim.setColor(rimColor);
    }

    @Override
    public void draw(Canvas c) {
        Rect b = getBounds();
        box.set(b);
        clip.reset();
        clip.addRoundRect(box, radius, radius, Path.Direction.CW);
        c.save();
        c.clipPath(clip);
        if (blurred != null) {
            Drawable.Callback cb = getCallback();
            loc[0] = 0;
            loc[1] = 0;
            if (cb instanceof View) {
                ((View) cb).getLocationOnScreen(loc);
            }
            c.save();
            c.translate(-loc[0], -loc[1]);
            dst.set(0, 0, shotW, shotH);
            c.drawBitmap(blurred, null, dst, bmp);
            c.restore();
        }
        tint.setShader(new LinearGradient(0, b.top, 0, b.bottom, tintTop, tintBottom, Shader.TileMode.CLAMP));
        c.drawRect(box, tint);
        c.restore();
        RectF r = new RectF(box);
        r.inset(rim.getStrokeWidth() / 2f, rim.getStrokeWidth() / 2f);
        c.drawRoundRect(r, radius, radius, rim);
    }

    @Override
    public void setAlpha(int alpha) {
    }

    @Override
    public void setColorFilter(ColorFilter cf) {
    }

    @Override
    public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }

    /** Three box-blur passes (about a gaussian) over an opaque ARGB bitmap. */
    private static void blur(Bitmap bm, int r) {
        int w = bm.getWidth(), h = bm.getHeight();
        int[] px = new int[w * h];
        bm.getPixels(px, 0, w, 0, 0, w, h);
        int[] tmp = new int[w * h];
        for (int pass = 0; pass < 3; pass++) {
            boxPass(px, tmp, w, h, r, true);
            boxPass(tmp, px, w, h, r, false);
        }
        bm.setPixels(px, 0, w, 0, 0, w, h);
    }

    private static void boxPass(int[] src, int[] out, int w, int h, int r, boolean horizontal) {
        int len = horizontal ? w : h;
        int lines = horizontal ? h : w;
        int win = 2 * r + 1;
        for (int line = 0; line < lines; line++) {
            int sa = 0, sr = 0, sg = 0, sb = 0;
            for (int i = -r; i <= r; i++) {
                int p = src[idx(line, clamp(i, len), w, horizontal)];
                sa += p >>> 24;
                sr += (p >> 16) & 0xFF;
                sg += (p >> 8) & 0xFF;
                sb += p & 0xFF;
            }
            for (int i = 0; i < len; i++) {
                out[idx(line, i, w, horizontal)] = ((sa / win) << 24) | ((sr / win) << 16) | ((sg / win) << 8) | (sb / win);
                int add = src[idx(line, clamp(i + r + 1, len), w, horizontal)];
                int rem = src[idx(line, clamp(i - r, len), w, horizontal)];
                sa += (add >>> 24) - (rem >>> 24);
                sr += ((add >> 16) & 0xFF) - ((rem >> 16) & 0xFF);
                sg += ((add >> 8) & 0xFF) - ((rem >> 8) & 0xFF);
                sb += (add & 0xFF) - (rem & 0xFF);
            }
        }
    }

    private static int clamp(int v, int len) {
        return v < 0 ? 0 : (v >= len ? len - 1 : v);
    }

    private static int idx(int line, int i, int w, boolean horizontal) {
        return horizontal ? line * w + i : i * w + line;
    }
}
