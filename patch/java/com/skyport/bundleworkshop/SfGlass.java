package com.skyport.bundleworkshop;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/**
 * Frosted-glass surface: translucent vertical gradient fill, a diagonal
 * light-to-fade rim and an optional solid base for surfaces that float over content.
 * (A simulated glass look; it does not sample or blur what is behind it.)
 */
final class SfGlass extends Drawable {
    private final Paint base = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint rim = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF box = new RectF();
    private final float radius;
    private final float stroke;
    private final boolean dark;
    private final int baseColor;

    SfGlass(float radius, float stroke, boolean dark, int baseColor) {
        this.radius = radius;
        this.stroke = stroke;
        this.dark = dark;
        this.baseColor = baseColor;
        base.setColor(baseColor);
        rim.setStyle(Paint.Style.STROKE);
        rim.setStrokeWidth(stroke);
    }

    @Override
    protected void onBoundsChange(android.graphics.Rect b) {
        fill.setShader(new LinearGradient(0, b.top, 0, b.bottom,
                dark ? 0x2EFFFFFF : 0xE6FFFFFF,
                dark ? 0x0FFFFFFF : 0x99FFFFFF, Shader.TileMode.CLAMP));
        rim.setShader(new LinearGradient(b.left, b.top, b.right, b.bottom,
                dark ? 0x66FFFFFF : 0xFFFFFFFF,
                dark ? 0x12FFFFFF : 0x26000000, Shader.TileMode.CLAMP));
    }

    @Override
    public void draw(Canvas c) {
        box.set(getBounds());
        float r = Math.min(radius, Math.min(box.width(), box.height()) / 2f);
        if (baseColor != 0) {
            c.drawRoundRect(box, r, r, base);
        }
        c.drawRoundRect(box, r, r, fill);
        float h = stroke / 2f;
        box.inset(h, h);
        c.drawRoundRect(box, r - h, r - h, rim);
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
}
