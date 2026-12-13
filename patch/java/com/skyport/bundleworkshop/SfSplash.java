package com.skyport.bundleworkshop;

import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.AccelerateDecelerateInterpolator;

/**
 * Splash in the style of the reference clip: a lime screen with the wordmark, the first "O" of
 * TOOLS turns into a ring that grows until it opens the next screen (circular reveal).
 * The screen it reveals is the real Home background, so the hand-over to Home is seamless.
 */
final class SfSplash extends View {
    static final int TOTAL_MS = 1850;
    private static final float APPEAR_END = 0.24f;   // fade/scale in
    private static final float GROW_START = 0.46f;   // ring starts to grow

    private static final int BAND = 0xFF3F5F00;   // dark green ring: shows against both lime and the dark/light Home

    private static final String HEAD = "SF2 T";
    private static final String RING = "O";
    private static final String TAIL = "OLS";

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint ink = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint logoPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Path clip = new Path();
    private final Drawable next;
    private final Drawable logo;
    private final ValueAnimator anim = ValueAnimator.ofFloat(0f, 1f);
    private final DecelerateInterpolator appear = new DecelerateInterpolator(2f);
    private final AccelerateDecelerateInterpolator grow = new AccelerateDecelerateInterpolator();
    private float p;

    SfSplash(MainActivity a, Drawable logo) {
        super(a);
        this.logo = logo;
        this.next = new SfBg(a.t0);
        fill.setColor(SfUi.LIME);
        ink.setColor(BAND);
        text.setColor(0xFF0A0A0A);
        text.setTypeface(Typeface.create("sans-serif-black", Typeface.NORMAL));
        text.setLetterSpacing(0.04f);
        anim.setDuration(TOTAL_MS);
        anim.setInterpolator(null);
        anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                p = (Float) v.getAnimatedValue();
                invalidate();
            }
        });
    }

    void start() {
        anim.start();
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (!anim.isStarted()) {
            anim.start();
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        anim.cancel();
        super.onDetachedFromWindow();
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        next.setBounds(0, 0, w, h);
    }

    @Override
    protected void onDraw(Canvas c) {
        int w = getWidth();
        int h = getHeight();
        float d = getResources().getDisplayMetrics().density;
        c.drawRect(0, 0, w, h, fill);

        // ---- layout: logo above wordmark, group centred slightly above the middle
        float ts = Math.min(40f * d, w * 0.105f);
        text.setTextSize(ts);
        float wHead = text.measureText(HEAD);
        float wRing = text.measureText(RING);
        float wTail = text.measureText(TAIL);
        float total = wHead + wRing + wTail;
        float logoSize = 96f * d;
        float gap = 26f * d;
        float capH = ts * 0.72f;
        float groupH = logoSize + gap + capH;
        float top = (h - groupH) / 2f - 8f * d;
        float x0 = (w - total) / 2f;
        float baseline = top + logoSize + gap + capH;

        float a = appear.getInterpolation(Math.min(1f, p / APPEAR_END));
        float sc = 0.9f + 0.1f * a;
        int alpha = Math.round(255 * a);

        // logo
        c.save();
        c.scale(sc, sc, w / 2f, top + logoSize / 2f);
        logo.setBounds(Math.round((w - logoSize) / 2f), Math.round(top),
                Math.round((w + logoSize) / 2f), Math.round(top + logoSize));
        logo.setAlpha(alpha);
        logo.draw(c);
        c.restore();

        // wordmark (the first O is drawn as the ring below)
        text.setAlpha(alpha);
        c.save();
        c.scale(sc, sc, w / 2f, baseline);
        c.drawText(HEAD, x0, baseline, text);
        c.drawText(TAIL, x0 + wHead + wRing, baseline, text);
        c.restore();

        // ---- ring / reveal
        float cx = w / 2f + (x0 + wHead + wRing / 2f - w / 2f) * sc;
        float cy = baseline - capH / 2f * sc;
        float r0 = wRing * 0.46f;
        float band0 = ts * 0.15f;
        float far = (float) Math.hypot(Math.max(cx, w - cx), Math.max(cy, h - cy));
        float bandMax = far * 0.14f;

        float g = p <= GROW_START ? 0f : Math.min(1f, (p - GROW_START) / (1f - GROW_START - 0.03f));
        float e = grow.getInterpolation(g);
        float pulse = p < GROW_START ? 0.04f * (float) Math.sin(Math.PI * Math.max(0f, p - APPEAR_END) / (GROW_START - APPEAR_END)) : 0f;
        float outer = (r0 * (1f + pulse)) + (far + bandMax - r0) * e;
        float band = band0 + (bandMax - band0) * e;
        float inner = outer - band;
        ink.setAlpha(alpha);

        if (a <= 0f) {
            return;
        }
        c.drawCircle(cx, cy, outer, ink);
        if (inner > 0f) {
            c.save();
            clip.reset();
            clip.addCircle(cx, cy, inner, Path.Direction.CW);
            c.clipPath(clip);
            next.draw(c);
            c.restore();
        }
    }
}
