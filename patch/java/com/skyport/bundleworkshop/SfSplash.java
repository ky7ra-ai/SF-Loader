package com.skyport.bundleworkshop;

import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;

/**
 * Full-screen splash, same idea as the reference clip (a mono logo whose pieces fly in, lock together
 * and settle) drawn with the SF2 TOOLS logo: a dot pops in and ripples, the two halves of the ring fly
 * in along the slash direction while turning, snap together, slice once, then the logo fades out over
 * the real Home background so MainActivity's own timer can swap Home in without a visible jump.
 */
final class SfSplash extends View {
    static final int TOTAL_MS = 2000;

    // logo geometry, in the same 108 x 108 units as patch/tools/make_logo.py
    private static final float R = 32f, IR = 18f, DOT = 3.6f, GAP = 2.4f, SLIDE = 4.6f;
    private static final float ANG = (float) Math.toRadians(-38);
    private static final float UX = (float) Math.cos(ANG), UY = (float) Math.sin(ANG);
    private static final float NX = -UY, NY = UX;

    private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint dot = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint ripple = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path half = new Path();
    private final RectF outer = new RectF(54 - R, 54 - R, 54 + R, 54 + R);
    private final RectF inner = new RectF(54 - IR, 54 - IR, 54 + IR, 54 + IR);
    private final SfBg bg;
    private final ValueAnimator anim = ValueAnimator.ofFloat(0f, 1f);
    private final OvershootInterpolator overshoot = new OvershootInterpolator(1.15f);
    private final DecelerateInterpolator decel = new DecelerateInterpolator(1.6f);
    private final AccelerateInterpolator accel = new AccelerateInterpolator(1.4f);
    private float t; // milliseconds

    SfSplash(MainActivity a) {
        super(a);
        boolean dark = a.t0;
        bg = new SfBg(dark);
        ring.setColor(dark ? SfUi.LIME : 0xFF0A0A0A);
        dot.setColor(dark ? 0xFFF2F2F2 : 0xFF7E9400);
        ripple.setColor(dark ? SfUi.LIME : 0xFF7E9400);
        ripple.setStyle(Paint.Style.STROKE);
        anim.setDuration(TOTAL_MS);
        anim.setInterpolator(null);
        anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                t = (Float) v.getAnimatedValue() * TOTAL_MS;
                invalidate();
            }
        });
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
        bg.setBounds(0, 0, w, h);
    }

    private static float seg(float v, float a, float b) {
        return Math.max(0f, Math.min(1f, (v - a) / (b - a)));
    }

    @Override
    protected void onDraw(Canvas c) {
        bg.draw(c);
        int w = getWidth();
        int h = getHeight();
        float k = Math.min(w, h) * 0.70f / 108f;   // logo units -> px
        float cx = w / 2f;
        float cy = h / 2f - h * 0.02f;

        // exit: logo grows a little and fades
        float ex = seg(t, 1620f, 1960f);
        float exitAlpha = 1f - accel.getInterpolation(ex);
        float exitScale = 1f + 0.18f * accel.getInterpolation(ex);
        // slice flourish: both halves slide further along the cut once, then settle
        float sl = seg(t, 980f, 1300f);
        float slice = 1f + 1.25f * (float) Math.sin(Math.PI * sl);
        float pulse = 1f + 0.05f * (float) Math.sin(Math.PI * sl);

        c.save();
        c.translate(cx, cy);
        c.scale(k * exitScale * pulse, k * exitScale * pulse);
        c.translate(-54f, -54f);

        // centre dot: pops in
        float dIn = overshoot.getInterpolation(seg(t, 0f, 330f));
        dot.setAlpha(Math.round(255 * exitAlpha));
        c.drawCircle(54f, 54f, DOT * dIn, dot);

        // ripple from the dot
        float rp = seg(t, 120f, 760f);
        if (rp > 0f && rp < 1f) {
            float e = decel.getInterpolation(rp);
            ripple.setStrokeWidth(1.1f);
            ripple.setAlpha(Math.round(150 * (1f - rp) * exitAlpha));
            c.drawCircle(54f, 54f, DOT * 1.6f + (R * 1.35f - DOT * 1.6f) * e, ripple);
        }

        // the two ring halves
        float far = (Math.max(w, h) / k) * 0.62f;
        for (int s = 1; s >= -1; s -= 2) {
            float q = seg(t, 230f + (s == 1 ? 0f : 70f), 1010f + (s == 1 ? 0f : 70f));
            float e = overshoot.getInterpolation(q);
            float dx = s * (GAP * NX + SLIDE * slice * UX);
            float dy = s * (GAP * NY + SLIDE * slice * UY);
            float fx = -s * UX * far * (1f - e);    // start far away along the cut, opposite sides
            float fy = -s * UY * far * (1f - e);
            float rot = s * 140f * (1f - e);
            ring.setAlpha(Math.round(255 * Math.min(1f, q * 3.2f) * exitAlpha));
            if (ring.getAlpha() == 0) {
                continue;
            }
            float aFrom = (float) Math.toDegrees(ANG) + (s == 1 ? 180f : 0f);
            half.reset();
            half.arcTo(outer, aFrom, 180f, true);
            half.arcTo(inner, aFrom + 180f, -180f, false);
            half.close();
            c.save();
            c.translate(54f + fx, 54f + fy);
            c.rotate(rot);
            c.translate(-54f + dx, -54f + dy);
            c.drawPath(half, ring);
            c.restore();
        }
        c.restore();
    }
}
