.class final Lcom/skyport/bundleworkshop/SfSplash;
.super Landroid/view/View;
.source "SfSplash.java"


# static fields
.field private static final ANG:F

.field private static final DOT:F = 3.6f

.field private static final GAP:F = 2.4f

.field private static final IR:F = 18.0f

.field private static final NX:F

.field private static final NY:F

.field private static final R:F = 32.0f

.field private static final SLIDE:F = 4.6f

.field private static final TILT:F = -12.0f

.field static final TOTAL_MS:I = 0x960

.field private static final UX:F

.field private static final UY:F

.field private static final WORD:Ljava/lang/String; = "SF2 TOOLS"


# instance fields
.field private final accel:Landroid/view/animation/AccelerateInterpolator;

.field private final anim:Landroid/animation/ValueAnimator;

.field private final bg:Lcom/skyport/bundleworkshop/SfBg;

.field private final dark:Z

.field private final decel:Landroid/view/animation/DecelerateInterpolator;

.field private final dot:Landroid/graphics/Paint;

.field private final half:Landroid/graphics/Path;

.field private final inOut:Landroid/view/animation/AccelerateDecelerateInterpolator;

.field private final inner:Landroid/graphics/RectF;

.field private final lime:Landroid/graphics/Paint;

.field private final outer:Landroid/graphics/RectF;

.field private final overshoot:Landroid/view/animation/OvershootInterpolator;

.field private final ring:Landroid/graphics/Paint;

.field private final slab:Landroid/graphics/RectF;

.field private t:F

.field private final word:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/high16 v0, -0x3fbd000000000000L    # -38.0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lcom/skyport/bundleworkshop/SfSplash;->ANG:F

    sget v0, Lcom/skyport/bundleworkshop/SfSplash;->ANG:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lcom/skyport/bundleworkshop/SfSplash;->UX:F

    sget v0, Lcom/skyport/bundleworkshop/SfSplash;->ANG:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lcom/skyport/bundleworkshop/SfSplash;->UY:F

    sget v0, Lcom/skyport/bundleworkshop/SfSplash;->UY:F

    neg-float v0, v0

    sput v0, Lcom/skyport/bundleworkshop/SfSplash;->NX:F

    sget v0, Lcom/skyport/bundleworkshop/SfSplash;->UX:F

    sput v0, Lcom/skyport/bundleworkshop/SfSplash;->NY:F

    return-void
.end method

.method constructor <init>(Lcom/skyport/bundleworkshop/MainActivity;)V
    .locals 3

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->ring:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->dot:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->lime:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41b00000    # 22.0f

    const/high16 v2, 0x42ac0000    # 86.0f

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->outer:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42100000    # 36.0f

    const/high16 v2, 0x42900000    # 72.0f

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->inner:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->slab:Landroid/graphics/RectF;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3fb33333    # 1.4f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->overshoot:Landroid/view/animation/OvershootInterpolator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const v1, 0x3fe66666    # 1.8f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->decel:Landroid/view/animation/DecelerateInterpolator;

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    const v1, 0x3fcccccd    # 1.6f

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->accel:Landroid/view/animation/AccelerateInterpolator;

    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->inOut:Landroid/view/animation/AccelerateDecelerateInterpolator;

    iget-boolean p1, p1, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    iput-boolean p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->dark:Z

    new-instance p1, Lcom/skyport/bundleworkshop/SfBg;

    iget-boolean v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->dark:Z

    invoke-direct {p1, v0}, Lcom/skyport/bundleworkshop/SfBg;-><init>(Z)V

    iput-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->bg:Lcom/skyport/bundleworkshop/SfBg;

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->lime:Landroid/graphics/Paint;

    const v0, -0x2002c5

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    const-string v0, "sans-serif-black"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    const v0, 0x3ca3d70a    # 0.02f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x960

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/skyport/bundleworkshop/SfSplash$1;

    invoke-direct {v0, p0}, Lcom/skyport/bundleworkshop/SfSplash$1;-><init>(Lcom/skyport/bundleworkshop/SfSplash;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$002(Lcom/skyport/bundleworkshop/SfSplash;F)F
    .locals 0

    iput p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    return p1
.end method

.method private logo(Landroid/graphics/Canvas;FFFIIIF)V
    .locals 2

    if-lez p7, :cond_3

    const/4 v0, 0x0

    cmpg-float v1, p4, v0

    if-gtz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfSplash;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/skyport/bundleworkshop/SfSplash;->ring:Landroid/graphics/Paint;

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p5, p0, Lcom/skyport/bundleworkshop/SfSplash;->dot:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/skyport/bundleworkshop/SfSplash;->dot:Landroid/graphics/Paint;

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, p4, p4}, Landroid/graphics/Canvas;->scale(FF)V

    const/high16 p2, -0x3da80000    # -54.0f

    invoke-virtual {p1, p2, p2}, Landroid/graphics/Canvas;->translate(FF)V

    const p2, 0x40666666    # 3.6f

    iget-object p3, p0, Lcom/skyport/bundleworkshop/SfSplash;->dot:Landroid/graphics/Paint;

    const/high16 p4, 0x42580000    # 54.0f

    invoke-virtual {p1, p4, p4, p2, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 p2, 0x1

    move p3, p2

    :goto_0
    const/4 p4, -0x1

    if-lt p3, p4, :cond_2

    sget p4, Lcom/skyport/bundleworkshop/SfSplash;->ANG:F

    float-to-double p4, p4

    invoke-static {p4, p5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p4

    double-to-float p4, p4

    const/high16 p5, 0x43340000    # 180.0f

    if-ne p3, p2, :cond_1

    move p6, p5

    goto :goto_1

    :cond_1
    move p6, v0

    :goto_1
    add-float/2addr p4, p6

    iget-object p6, p0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    invoke-virtual {p6}, Landroid/graphics/Path;->reset()V

    iget-object p6, p0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    iget-object p7, p0, Lcom/skyport/bundleworkshop/SfSplash;->outer:Landroid/graphics/RectF;

    invoke-virtual {p6, p7, p4, p5, p2}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    iget-object p6, p0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    iget-object p7, p0, Lcom/skyport/bundleworkshop/SfSplash;->inner:Landroid/graphics/RectF;

    add-float/2addr p4, p5

    const/high16 p5, -0x3ccc0000    # -180.0f

    const/4 v1, 0x0

    invoke-virtual {p6, p7, p4, p5, v1}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    iget-object p4, p0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    invoke-virtual {p4}, Landroid/graphics/Path;->close()V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float p4, p3

    sget p5, Lcom/skyport/bundleworkshop/SfSplash;->NX:F

    const p6, 0x4019999a    # 2.4f

    mul-float/2addr p5, p6

    const p7, 0x40933333    # 4.6f

    mul-float/2addr p7, p8

    sget v1, Lcom/skyport/bundleworkshop/SfSplash;->UX:F

    mul-float/2addr v1, p7

    add-float/2addr p5, v1

    mul-float/2addr p5, p4

    sget v1, Lcom/skyport/bundleworkshop/SfSplash;->NY:F

    mul-float/2addr v1, p6

    sget p6, Lcom/skyport/bundleworkshop/SfSplash;->UY:F

    mul-float/2addr p7, p6

    add-float/2addr v1, p7

    mul-float/2addr p4, v1

    invoke-virtual {p1, p5, p4}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object p4, p0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    iget-object p5, p0, Lcom/skyport/bundleworkshop/SfSplash;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 p3, p3, -0x2

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method private static seg(FFF)F
    .locals 0

    sub-float/2addr p0, p1

    sub-float/2addr p2, p1

    div-float/2addr p0, p2

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    invoke-virtual/range {p0 .. p0}, Lcom/skyport/bundleworkshop/SfSplash;->getWidth()I

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lcom/skyport/bundleworkshop/SfSplash;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v11, v2

    int-to-double v2, v0

    int-to-double v4, v1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v12, v2

    int-to-float v13, v0

    const/high16 v14, 0x40000000    # 2.0f

    div-float v15, v13, v14

    int-to-float v0, v1

    div-float v8, v0, v14

    iget-object v0, v9, Lcom/skyport/bundleworkshop/SfSplash;->bg:Lcom/skyport/bundleworkshop/SfBg;

    invoke-virtual {v0, v10}, Lcom/skyport/bundleworkshop/SfBg;->draw(Landroid/graphics/Canvas;)V

    iget-boolean v0, v9, Lcom/skyport/bundleworkshop/SfSplash;->dark:Z

    const v16, -0xf5f5f6

    if-eqz v0, :cond_0

    const v0, -0x2002c5

    move v5, v0

    goto :goto_0

    :cond_0
    move/from16 v5, v16

    :goto_0
    iget-boolean v0, v9, Lcom/skyport/bundleworkshop/SfSplash;->dark:Z

    if-eqz v0, :cond_1

    const v0, -0xd0d0e

    goto :goto_1

    :cond_1
    const v0, -0x816c00

    :goto_1
    move v6, v0

    iget-object v0, v9, Lcom/skyport/bundleworkshop/SfSplash;->overshoot:Landroid/view/animation/OvershootInterpolator;

    iget v1, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/4 v7, 0x0

    const/high16 v2, 0x43a00000    # 320.0f

    invoke-static {v1, v7, v2}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/animation/OvershootInterpolator;->getInterpolation(F)F

    move-result v0

    iget v1, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v3, 0x44610000    # 900.0f

    invoke-static {v1, v2, v3}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v1

    float-to-double v1, v1

    const-wide v17, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v1, v1, v17

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, v2

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v1, v4

    iget v2, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v7, 0x43be0000    # 380.0f

    const/high16 v14, 0x443e0000    # 760.0f

    invoke-static {v2, v7, v14}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v2

    float-to-double v3, v2

    const-wide v19, 0x400921fb54442d18L    # Math.PI

    mul-double v3, v3, v19

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v2, v3

    add-float v19, v2, v3

    const v2, 0x3e99999a    # 0.3f

    mul-float v20, v11, v2

    const/high16 v2, 0x42d80000    # 108.0f

    div-float v21, v20, v2

    iget-object v2, v9, Lcom/skyport/bundleworkshop/SfSplash;->accel:Landroid/view/animation/AccelerateInterpolator;

    iget v3, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v4, 0x44870000    # 1080.0f

    const/high16 v7, 0x44610000    # 900.0f

    invoke-static {v3, v7, v4}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result v2

    const v3, 0x3f266666    # 0.65f

    mul-float/2addr v2, v3

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v2, v7, v2

    iget v3, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v14, 0x44700000    # 960.0f

    invoke-static {v3, v14, v4}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v3

    sub-float v4, v7, v3

    mul-float v0, v0, v21

    mul-float/2addr v0, v1

    mul-float v14, v0, v2

    const/high16 v22, 0x437f0000    # 255.0f

    mul-float v4, v4, v22

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v8

    move v4, v14

    const/4 v14, 0x0

    move/from16 v7, v23

    move/from16 v24, v8

    move/from16 v8, v19

    invoke-direct/range {v0 .. v8}, Lcom/skyport/bundleworkshop/SfSplash;->logo(Landroid/graphics/Canvas;FFFIIIF)V

    iget v0, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v1, 0x447a0000    # 1000.0f

    const/high16 v2, 0x44b90000    # 1480.0f

    invoke-static {v0, v1, v2}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v0

    cmpl-float v1, v0, v14

    const/high16 v8, -0x3ec00000    # -12.0f

    const/high16 v7, 0x45160000    # 2400.0f

    if-lez v1, :cond_2

    iget v1, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    cmpg-float v1, v1, v7

    if-gez v1, :cond_2

    iget-object v1, v9, Lcom/skyport/bundleworkshop/SfSplash;->inOut:Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-virtual {v1, v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;->getInterpolation(F)F

    move-result v0

    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v11

    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr v2, v12

    sub-float/2addr v2, v1

    mul-float/2addr v2, v0

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    const v2, 0x3fd9999a    # 1.7f

    mul-float/2addr v2, v1

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v0

    const v4, 0x3f0ccccd    # 0.55f

    add-float/2addr v3, v4

    mul-float/2addr v1, v3

    iget-object v3, v9, Lcom/skyport/bundleworkshop/SfSplash;->slab:Landroid/graphics/RectF;

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    sub-float v5, v15, v2

    div-float/2addr v1, v4

    move/from16 v6, v24

    sub-float v4, v6, v1

    add-float/2addr v2, v15

    add-float v7, v6, v1

    invoke-virtual {v3, v5, v4, v2, v7}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v10, v8, v15, v6}, Landroid/graphics/Canvas;->rotate(FFF)V

    const v2, 0x3d4ccccd    # 0.05f

    mul-float v3, v11, v2

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v4, v7, v0

    mul-float/2addr v4, v11

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v1, v9, Lcom/skyport/bundleworkshop/SfSplash;->slab:Landroid/graphics/RectF;

    iget-object v2, v9, Lcom/skyport/bundleworkshop/SfSplash;->lime:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_2

    :cond_2
    move/from16 v6, v24

    const/high16 v7, 0x3f800000    # 1.0f

    :goto_2
    iget v0, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const v1, 0x44b7c000    # 1470.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_6

    iget-object v0, v9, Lcom/skyport/bundleworkshop/SfSplash;->overshoot:Landroid/view/animation/OvershootInterpolator;

    iget v2, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v3, 0x44e10000    # 1800.0f

    invoke-static {v2, v1, v3}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/animation/OvershootInterpolator;->getInterpolation(F)F

    move-result v0

    iget-object v1, v9, Lcom/skyport/bundleworkshop/SfSplash;->overshoot:Landroid/view/animation/OvershootInterpolator;

    iget v2, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const v3, 0x44bf4000    # 1530.0f

    const v4, 0x44ec4000    # 1890.0f

    invoke-static {v2, v3, v4}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/animation/OvershootInterpolator;->getInterpolation(F)F

    move-result v1

    const v2, 0x3e0f5c29    # 0.14f

    mul-float v3, v11, v2

    mul-float/2addr v2, v13

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v19

    iget-object v2, v9, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    const v3, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v1

    const v4, 0x3f4ccccd    # 0.8f

    add-float/2addr v3, v4

    mul-float v3, v3, v19

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v9, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    const-string v5, "SF2 TOOLS"

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr v13, v3

    cmpl-float v3, v2, v13

    if-lez v3, :cond_3

    iget-object v3, v9, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    iget-object v4, v9, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getTextSize()F

    move-result v4

    mul-float/2addr v4, v13

    div-float/2addr v4, v2

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_3
    iget v2, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const v3, 0x44ca8000    # 1620.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_4

    const/4 v2, 0x1

    goto :goto_3

    :cond_4
    const/4 v2, 0x0

    :goto_3
    iget-object v3, v9, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    if-eqz v2, :cond_5

    const/16 v16, -0x1

    :cond_5
    move/from16 v2, v16

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v9, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v1, v3

    invoke-static {v7, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float v1, v1, v22

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v1, 0x3fa00000    # 1.25f

    mul-float v1, v1, v19

    add-float v1, v20, v1

    div-float/2addr v1, v3

    sub-float v13, v6, v1

    mul-float v4, v21, v0

    const v1, 0x3e19999a    # 0.15f

    mul-float/2addr v11, v1

    add-float/2addr v11, v13

    mul-float/2addr v0, v3

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v0, v0, v22

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v16

    const v21, -0xf5f5f6

    const v22, -0xf5f5f6

    const/high16 v23, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v11

    move-object v11, v5

    move/from16 v5, v21

    move/from16 v25, v6

    move/from16 v6, v22

    move/from16 v17, v7

    const/high16 v14, 0x45160000    # 2400.0f

    move/from16 v7, v16

    move/from16 v8, v23

    invoke-direct/range {v0 .. v8}, Lcom/skyport/bundleworkshop/SfSplash;->logo(Landroid/graphics/Canvas;FFFIIIF)V

    add-float v13, v13, v20

    mul-float v19, v19, v17

    add-float v13, v13, v19

    iget-object v0, v9, Lcom/skyport/bundleworkshop/SfSplash;->word:Landroid/graphics/Paint;

    invoke-virtual {v10, v11, v15, v13, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_4

    :cond_6
    move/from16 v25, v6

    move/from16 v17, v7

    const/high16 v14, 0x45160000    # 2400.0f

    :goto_4
    iget v0, v9, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v1, 0x45020000    # 2080.0f

    invoke-static {v0, v1, v14}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_7

    iget-object v1, v9, Lcom/skyport/bundleworkshop/SfSplash;->decel:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {v1, v0}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    sub-float v0, v0, v17

    mul-float/2addr v0, v12

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, v1

    add-float/2addr v0, v15

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move/from16 v1, v25

    const/high16 v2, -0x3ec00000    # -12.0f

    invoke-virtual {v10, v2, v15, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    sub-float v2, v15, v12

    sub-float v8, v1, v12

    add-float v3, v1, v12

    invoke-virtual {v10, v2, v8, v0, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v10, v0, v15, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    iget-object v0, v9, Lcom/skyport/bundleworkshop/SfSplash;->bg:Lcom/skyport/bundleworkshop/SfBg;

    invoke-virtual {v0, v10}, Lcom/skyport/bundleworkshop/SfBg;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_7
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    iget-object p3, p0, Lcom/skyport/bundleworkshop/SfSplash;->bg:Lcom/skyport/bundleworkshop/SfBg;

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Lcom/skyport/bundleworkshop/SfBg;->setBounds(IIII)V

    return-void
.end method
