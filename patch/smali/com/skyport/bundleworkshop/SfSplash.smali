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

.field static final TOTAL_MS:I = 0x7d0

.field private static final UX:F

.field private static final UY:F


# instance fields
.field private final accel:Landroid/view/animation/AccelerateInterpolator;

.field private final anim:Landroid/animation/ValueAnimator;

.field private final bg:Lcom/skyport/bundleworkshop/SfBg;

.field private final decel:Landroid/view/animation/DecelerateInterpolator;

.field private final dot:Landroid/graphics/Paint;

.field private final half:Landroid/graphics/Path;

.field private final inner:Landroid/graphics/RectF;

.field private final outer:Landroid/graphics/RectF;

.field private final overshoot:Landroid/view/animation/OvershootInterpolator;

.field private final ring:Landroid/graphics/Paint;

.field private final ripple:Landroid/graphics/Paint;

.field private t:F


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
    .locals 4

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

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->ripple:Landroid/graphics/Paint;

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

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3f933333    # 1.15f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->overshoot:Landroid/view/animation/OvershootInterpolator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const v1, 0x3fcccccd    # 1.6f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->decel:Landroid/view/animation/DecelerateInterpolator;

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    const v1, 0x3fb33333    # 1.4f

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->accel:Landroid/view/animation/AccelerateInterpolator;

    iget-boolean p1, p1, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    new-instance v0, Lcom/skyport/bundleworkshop/SfBg;

    invoke-direct {v0, p1}, Lcom/skyport/bundleworkshop/SfBg;-><init>(Z)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->bg:Lcom/skyport/bundleworkshop/SfBg;

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->ring:Landroid/graphics/Paint;

    const v1, -0x2002c5

    if-eqz p1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const v2, -0xf5f5f6

    :goto_0
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->dot:Landroid/graphics/Paint;

    const v2, -0x816c00

    if-eqz p1, :cond_1

    const v3, -0xd0d0e

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->ripple:Landroid/graphics/Paint;

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->ripple:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x7d0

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
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/skyport/bundleworkshop/SfSplash;->bg:Lcom/skyport/bundleworkshop/SfBg;

    invoke-virtual {v2, v1}, Lcom/skyport/bundleworkshop/SfBg;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/skyport/bundleworkshop/SfSplash;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/skyport/bundleworkshop/SfSplash;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v4, v5

    const/high16 v5, 0x42d80000    # 108.0f

    div-float/2addr v4, v5

    int-to-float v5, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    int-to-float v7, v3

    div-float v6, v7, v6

    const v8, 0x3ca3d70a    # 0.02f

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    iget v7, v0, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const v8, 0x44ca8000    # 1620.0f

    const/high16 v9, 0x44f50000    # 1960.0f

    invoke-static {v7, v8, v9}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v7

    iget-object v8, v0, Lcom/skyport/bundleworkshop/SfSplash;->accel:Landroid/view/animation/AccelerateInterpolator;

    invoke-virtual {v8, v7}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v8, v9, v8

    iget-object v10, v0, Lcom/skyport/bundleworkshop/SfSplash;->accel:Landroid/view/animation/AccelerateInterpolator;

    invoke-virtual {v10, v7}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result v7

    const v10, 0x3e3851ec    # 0.18f

    mul-float/2addr v7, v10

    add-float/2addr v7, v9

    iget v10, v0, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v11, 0x44750000    # 980.0f

    const v12, 0x44a28000    # 1300.0f

    invoke-static {v10, v11, v12}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v10

    const-wide v11, 0x400921fb54442d18L    # Math.PI

    float-to-double v13, v10

    mul-double/2addr v13, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    const/high16 v11, 0x3fa00000    # 1.25f

    mul-float/2addr v10, v11

    add-float/2addr v10, v9

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    const v12, 0x3d4ccccd    # 0.05f

    mul-float/2addr v11, v12

    add-float/2addr v11, v9

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    mul-float/2addr v7, v4

    mul-float/2addr v7, v11

    invoke-virtual {v1, v7, v7}, Landroid/graphics/Canvas;->scale(FF)V

    const/high16 v5, -0x3da80000    # -54.0f

    invoke-virtual {v1, v5, v5}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v6, v0, Lcom/skyport/bundleworkshop/SfSplash;->overshoot:Landroid/view/animation/OvershootInterpolator;

    iget v7, v0, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v11, 0x43a50000    # 330.0f

    const/4 v12, 0x0

    invoke-static {v7, v12, v11}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/animation/OvershootInterpolator;->getInterpolation(F)F

    move-result v6

    iget-object v7, v0, Lcom/skyport/bundleworkshop/SfSplash;->dot:Landroid/graphics/Paint;

    const/high16 v11, 0x437f0000    # 255.0f

    mul-float v13, v8, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    const v7, 0x40666666    # 3.6f

    mul-float/2addr v6, v7

    iget-object v7, v0, Lcom/skyport/bundleworkshop/SfSplash;->dot:Landroid/graphics/Paint;

    const/high16 v13, 0x42580000    # 54.0f

    invoke-virtual {v1, v13, v13, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v6, v0, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v7, 0x42f00000    # 120.0f

    const/high16 v14, 0x443e0000    # 760.0f

    invoke-static {v6, v7, v14}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v6

    cmpl-float v7, v6, v12

    if-lez v7, :cond_0

    cmpg-float v7, v6, v9

    if-gez v7, :cond_0

    iget-object v7, v0, Lcom/skyport/bundleworkshop/SfSplash;->decel:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {v7, v6}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result v7

    iget-object v14, v0, Lcom/skyport/bundleworkshop/SfSplash;->ripple:Landroid/graphics/Paint;

    const v15, 0x3f8ccccd    # 1.1f

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v14, v0, Lcom/skyport/bundleworkshop/SfSplash;->ripple:Landroid/graphics/Paint;

    const/high16 v15, 0x43160000    # 150.0f

    sub-float v6, v9, v6

    mul-float/2addr v6, v15

    mul-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v14, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    const v6, 0x4215c290    # 37.440002f

    mul-float/2addr v7, v6

    const v6, 0x40b851eb    # 5.7599998f

    add-float/2addr v7, v6

    iget-object v6, v0, Lcom/skyport/bundleworkshop/SfSplash;->ripple:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v13, v7, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_0
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    const v3, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v3

    const/4 v3, 0x1

    move v4, v3

    :goto_0
    const/4 v6, -0x1

    if-lt v4, v6, :cond_5

    iget v6, v0, Lcom/skyport/bundleworkshop/SfSplash;->t:F

    const/high16 v7, 0x428c0000    # 70.0f

    if-ne v4, v3, :cond_1

    move v14, v12

    goto :goto_1

    :cond_1
    move v14, v7

    :goto_1
    const/high16 v15, 0x43660000    # 230.0f

    add-float/2addr v14, v15

    if-ne v4, v3, :cond_2

    move v7, v12

    :cond_2
    const v15, 0x447c8000    # 1010.0f

    add-float/2addr v7, v15

    invoke-static {v6, v14, v7}, Lcom/skyport/bundleworkshop/SfSplash;->seg(FFF)F

    move-result v6

    iget-object v7, v0, Lcom/skyport/bundleworkshop/SfSplash;->overshoot:Landroid/view/animation/OvershootInterpolator;

    invoke-virtual {v7, v6}, Landroid/view/animation/OvershootInterpolator;->getInterpolation(F)F

    move-result v7

    int-to-float v14, v4

    sget v15, Lcom/skyport/bundleworkshop/SfSplash;->NX:F

    const v16, 0x4019999a    # 2.4f

    mul-float v15, v15, v16

    const v17, 0x40933333    # 4.6f

    mul-float v17, v17, v10

    sget v18, Lcom/skyport/bundleworkshop/SfSplash;->UX:F

    mul-float v18, v18, v17

    add-float v15, v15, v18

    mul-float/2addr v15, v14

    sget v18, Lcom/skyport/bundleworkshop/SfSplash;->NY:F

    mul-float v18, v18, v16

    sget v16, Lcom/skyport/bundleworkshop/SfSplash;->UY:F

    mul-float v17, v17, v16

    add-float v18, v18, v17

    mul-float v18, v18, v14

    neg-int v12, v4

    int-to-float v12, v12

    sget v17, Lcom/skyport/bundleworkshop/SfSplash;->UX:F

    mul-float v17, v17, v12

    mul-float v17, v17, v2

    sub-float v7, v9, v7

    mul-float v17, v17, v7

    sget v19, Lcom/skyport/bundleworkshop/SfSplash;->UY:F

    mul-float v12, v12, v19

    mul-float/2addr v12, v2

    mul-float/2addr v12, v7

    const/high16 v19, 0x430c0000    # 140.0f

    mul-float v14, v14, v19

    mul-float/2addr v14, v7

    iget-object v7, v0, Lcom/skyport/bundleworkshop/SfSplash;->ring:Landroid/graphics/Paint;

    const v19, 0x404ccccd    # 3.2f

    mul-float v6, v6, v19

    invoke-static {v9, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float/2addr v6, v11

    mul-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v6, v0, Lcom/skyport/bundleworkshop/SfSplash;->ring:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->getAlpha()I

    move-result v6

    if-nez v6, :cond_3

    goto :goto_3

    :cond_3
    sget v6, Lcom/skyport/bundleworkshop/SfSplash;->ANG:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v6

    double-to-float v6, v6

    const/high16 v7, 0x43340000    # 180.0f

    if-ne v4, v3, :cond_4

    move/from16 v19, v7

    goto :goto_2

    :cond_4
    const/16 v19, 0x0

    :goto_2
    add-float v6, v6, v19

    iget-object v9, v0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    invoke-virtual {v9}, Landroid/graphics/Path;->reset()V

    iget-object v9, v0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    iget-object v11, v0, Lcom/skyport/bundleworkshop/SfSplash;->outer:Landroid/graphics/RectF;

    invoke-virtual {v9, v11, v6, v7, v3}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    iget-object v9, v0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    iget-object v11, v0, Lcom/skyport/bundleworkshop/SfSplash;->inner:Landroid/graphics/RectF;

    add-float/2addr v6, v7

    const/high16 v7, -0x3ccc0000    # -180.0f

    const/4 v3, 0x0

    invoke-virtual {v9, v11, v6, v7, v3}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    iget-object v3, v0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    add-float v3, v17, v13

    add-float/2addr v12, v13

    invoke-virtual {v1, v3, v12}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v1, v14}, Landroid/graphics/Canvas;->rotate(F)V

    add-float/2addr v15, v5

    add-float v3, v18, v5

    invoke-virtual {v1, v15, v3}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v3, v0, Lcom/skyport/bundleworkshop/SfSplash;->half:Landroid/graphics/Path;

    iget-object v6, v0, Lcom/skyport/bundleworkshop/SfSplash;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :goto_3
    add-int/lit8 v4, v4, -0x2

    const/4 v3, 0x1

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v11, 0x437f0000    # 255.0f

    const/4 v12, 0x0

    goto/16 :goto_0

    :cond_5
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    iget-object p3, p0, Lcom/skyport/bundleworkshop/SfSplash;->bg:Lcom/skyport/bundleworkshop/SfBg;

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Lcom/skyport/bundleworkshop/SfBg;->setBounds(IIII)V

    return-void
.end method
