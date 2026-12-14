package com.skyport.bundleworkshop;

import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.View;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;

/**
 * Full-screen splash after the "Bolt" reference clip, drawn with the SF2 TOOLS logo:
 *  1. the small logo pulses on the app background (dark or light, like Home),
 *  2. it turns into a lime slab that grows and sweeps over the whole screen,
 *  3. on the lime the logo and the SF2 TOOLS wordmark pop in (one white flash, then ink),
 *  4. a slanted sweep in the Home background colour wipes the lime away, leaving the exact
 *     Home background so MainActivity's timer can swap Home in without a jump.
 */
final class SfSplash extends View {
    static final int TOTAL_MS = 2400;

    // logo geometry, same 108-unit space as patch/tools/make_logo.py
    private static final float R = 32f, IR = 18f, DOT = 3.6f, GAP = 2.4f, SLIDE = 4.6f;
    private static final float ANG = (float) Math.toRadians(-38);
    private static final float UX = (float) Math.cos(ANG), UY = (float) Math.sin(ANG);
    private static final float NX = -UY, NY = UX;
    private static final float TILT = -12f;          // slant of the sweeping slabs, degrees
    private static final String WORD = "SF2 TOOLS";

    private final boolean dark;
    private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint dot = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint lime = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint word = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path half = new Path();
    private final RectF outer = new RectF(54 - R, 54 - R, 54 + R, 54 + R);
    private final RectF inner = new RectF(54 - IR, 54 - IR, 54 + IR, 54 + IR);
    private final RectF slab = new RectF();
    private final SfBg bg;
    private final ValueAnimator anim = ValueAnimator.ofFloat(0f, 1f);
    private final OvershootInterpolator overshoot = new OvershootInterpolator(1.4f);
    private final DecelerateInterpolator decel = new DecelerateInterpolator(1.8f);
    private final AccelerateInterpolator accel = new AccelerateInterpolator(1.6f);
    private final AccelerateDecelerateInterpolator inOut = new AccelerateDecelerateInterpolator();
    private float t; // milliseconds

    SfSplash(MainActivity a) {
        super(a);
        dark = a.t0;
        bg = new SfBg(dark);
        lime.setColor(SfUi.LIME);
        word.setTypeface(Typeface.create("sans-serif-black", Typeface.NORMAL));
        word.setLetterSpacing(0.02f);
        word.setTextAlign(Paint.Align.CENTER);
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

    /** The assembled logo, centred on (cx, cy); k = px per logo unit. */
    private void logo(Canvas c, float cx, float cy, float k, int ringColor, int dotColor, int alpha, float slice) {
        if (alpha <= 0 || k <= 0f) {
            return;
        }
        ring.setColor(ringColor);
        ring.setAlpha(alpha);
        dot.setColor(dotColor);
        dot.setAlpha(alpha);
        c.save();
        c.translate(cx, cy);
        c.scale(k, k);
        c.translate(-54f, -54f);
        c.drawCircle(54f, 54f, DOT, dot);
        for (int s = 1; s >= -1; s -= 2) {
            float aFrom = (float) Math.toDegrees(ANG) + (s == 1 ? 180f : 0f);
            half.reset();
            half.arcTo(outer, aFrom, 180f, true);
            half.arcTo(inner, aFrom + 180f, -180f, false);
            half.close();
            c.save();
            c.translate(s * (GAP * NX + SLIDE * slice * UX), s * (GAP * NY + SLIDE * slice * UY));
            c.drawPath(half, ring);
            c.restore();
        }
        c.restore();
    }

    @Override
    protected void onDraw(Canvas c) {
        int w = getWidth();
        int h = getHeight();
        float m = Math.min(w, h);
        float diag = (float) Math.hypot(w, h);
        float cx = w / 2f;
        float cy = h / 2f;

        bg.draw(c);

        // ---- 1. pulsing logo on the app background (0 - 900 ms)
        int accentRing = dark ? SfUi.LIME : 0xFF0A0A0A;
        int accentDot = dark ? 0xFFF2F2F2 : 0xFF7E9400;
        float pop = overshoot.getInterpolation(seg(t, 0f, 320f));
        float beat = 1f + 0.16f * (float) Math.sin(2 * Math.PI * seg(t, 320f, 900f));
        float slice = 1f + 1.0f * (float) Math.sin(Math.PI * seg(t, 380f, 760f));
        float k0 = m * 0.30f / 108f;
        float shrink = 1f - 0.65f * accel.getInterpolation(seg(t, 900f, 1080f));
        float logoA = 1f - seg(t, 960f, 1080f);
        logo(c, cx, cy, k0 * pop * beat * shrink, accentRing, accentDot, Math.round(255 * logoA), slice);

        // ---- 2. lime slab grows from the logo and sweeps the screen (1000 - 1480 ms)
        float g = seg(t, 1000f, 1480f);
        if (g > 0f && t < TOTAL_MS) {
            float e = inOut.getInterpolation(g);
            float size = m * 0.10f + (diag * 1.4f - m * 0.10f) * e * e;
            float sw = size * 1.7f;
            float sh = size * (0.55f + 0.45f * e);
            slab.set(cx - sw / 2f, cy - sh / 2f, cx + sw / 2f, cy + sh / 2f);
            c.save();
            c.rotate(TILT, cx, cy);
            float rad = Math.min(sh / 2f, m * 0.05f + (1f - e) * m * 0.05f);
            c.drawRoundRect(slab, rad, rad, lime);
            c.restore();
        }

        // ---- 3. lime scene: logo + wordmark pop in (1480 - 2150 ms)
        if (t >= 1470f) {
            float lp = overshoot.getInterpolation(seg(t, 1470f, 1800f));
            float wp = overshoot.getInterpolation(seg(t, 1530f, 1890f));
            float fs = Math.min(m * 0.14f, w * 0.14f);
            word.setTextSize(fs * (0.8f + 0.2f * wp));
            // fit the wordmark into 78% of the width
            float ww = word.measureText(WORD);
            if (ww > w * 0.78f) {
                word.setTextSize(word.getTextSize() * (w * 0.78f) / ww);
            }
            boolean flash = t < 1620f;                      // one white frame, like the reference
            word.setColor(flash ? 0xFFFFFFFF : 0xFF0A0A0A);
            word.setAlpha(Math.round(255 * Math.min(1f, wp * 2f)));
            float groupH = m * 0.30f + fs * 1.25f;
            float top = cy - groupH / 2f;
            float lk = m * 0.30f / 108f * lp;
            logo(c, cx, top + m * 0.15f, lk, 0xFF0A0A0A, 0xFF0A0A0A,
                    Math.round(255 * Math.min(1f, lp * 2f)), 1f);
            c.drawText(WORD, cx, top + m * 0.30f + fs * 1.0f, word);
        }

        // ---- 4. slanted wipe in the Home colour clears the lime (2080 - 2400 ms)
        float o = seg(t, 2080f, 2400f);
        if (o > 0f) {
            float e = decel.getInterpolation(o);
            float edge = cx + (e * 2f - 1f) * diag * 0.62f;
            c.save();
            c.rotate(TILT, cx, cy);
            c.clipRect(cx - diag, cy - diag, edge, cy + diag);
            c.rotate(-TILT, cx, cy);
            bg.draw(c);           // the real Home background (with its glows) is what the sweep uncovers
            c.restore();
        }
    }
}
