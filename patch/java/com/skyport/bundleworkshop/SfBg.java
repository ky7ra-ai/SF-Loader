package com.skyport.bundleworkshop;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/** Page background: near-black (or soft grey) with large, soft lime glows that the glass cards sit on. */
final class SfBg extends Drawable {
    private final boolean dark;
    private final Paint[] blobs = new Paint[3];

    SfBg(boolean dark) {
        this.dark = dark;
    }

    private static Paint blob(float cx, float cy, float r, int rgb, int alpha) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        int c = (alpha << 24) | (rgb & 0xFFFFFF);
        p.setShader(new RadialGradient(cx, cy, r, c, rgb & 0xFFFFFF, Shader.TileMode.CLAMP));
        return p;
    }

    @Override
    protected void onBoundsChange(Rect b) {
        float w = b.width();
        float h = b.height();
        blobs[0] = blob(w * 0.08f, h * 0.30f, w * 0.75f, SfUi.LIME, dark ? 0x2E : 0x70);
        blobs[1] = blob(w * 0.98f, h * 0.82f, w * 0.90f, SfUi.LIME, dark ? 0x44 : 0x99);
        blobs[2] = blob(w * 0.85f, h * 0.04f, w * 0.60f, 0xFFFFFF, dark ? 0x14 : 0xD0);
    }

    @Override
    public void draw(Canvas c) {
        Rect b = getBounds();
        c.drawColor(dark ? 0xFF0A0A0A : 0xFFEDEDED);
        for (Paint p : blobs) {
            if (p != null) {
                c.drawRect(b, p);
            }
        }
    }

    @Override
    public void setAlpha(int alpha) {
    }

    @Override
    public void setColorFilter(ColorFilter cf) {
    }

    @Override
    public int getOpacity() {
        return PixelFormat.OPAQUE;
    }
}
