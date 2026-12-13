.class final Lcom/skyport/bundleworkshop/SfSplash;
.super Landroid/view/View;
.source "SfSplash.java"


# static fields
.field private static final APPEAR_END:F = 0.24f

.field private static final BAND:I = -0xc0a100

.field private static final GROW_START:F = 0.46f

.field private static final HEAD:Ljava/lang/String; = "SF2 T"

.field private static final RING:Ljava/lang/String; = "O"

.field private static final TAIL:Ljava/lang/String; = "OLS"

.field static final TOTAL_MS:I = 0x73a


# instance fields
.field private final anim:Landroid/animation/ValueAnimator;

.field private final appear:Landroid/view/animation/DecelerateInterpolator;

.field private final clip:Landroid/graphics/Path;

.field private final fill:Landroid/graphics/Paint;

.field private final grow:Landroid/view/animation/AccelerateDecelerateInterpolator;

.field private final ink:Landroid/graphics/Paint;

.field private final logo:Landroid/graphics/drawable/Drawable;

.field private final logoPaint:Landroid/graphics/Paint;

.field private final next:Landroid/graphics/drawable/Drawable;

.field private p:F

.field private final text:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Lcom/skyport/bundleworkshop/MainActivity;Landroid/graphics/drawable/Drawable;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->ink:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->logoPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->clip:Landroid/graphics/Path;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->appear:Landroid/view/animation/DecelerateInterpolator;

    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->grow:Landroid/view/animation/AccelerateDecelerateInterpolator;

    iput-object p2, p0, Lcom/skyport/bundleworkshop/SfSplash;->logo:Landroid/graphics/drawable/Drawable;

    new-instance p2, Lcom/skyport/bundleworkshop/SfBg;

    iget-boolean p1, p1, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    invoke-direct {p2, p1}, Lcom/skyport/bundleworkshop/SfBg;-><init>(Z)V

    iput-object p2, p0, Lcom/skyport/bundleworkshop/SfSplash;->next:Landroid/graphics/drawable/Drawable;

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->fill:Landroid/graphics/Paint;

    const p2, -0x2002c5

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->ink:Landroid/graphics/Paint;

    const p2, -0xc0a100

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    const p2, -0xf5f5f6

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    const-string p2, "sans-serif-black"

    const/4 v0, 0x0

    invoke-static {p2, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    const p2, 0x3d23d70a    # 0.04f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x73a

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/skyport/bundleworkshop/SfSplash$1;

    invoke-direct {p2, p0}, Lcom/skyport/bundleworkshop/SfSplash$1;-><init>(Lcom/skyport/bundleworkshop/SfSplash;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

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

    iput p1, p0, Lcom/skyport/bundleworkshop/SfSplash;->p:F

    return p1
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
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Lcom/skyport/bundleworkshop/SfSplash;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/skyport/bundleworkshop/SfSplash;->getHeight()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/skyport/bundleworkshop/SfSplash;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v8, v3, Landroid/util/DisplayMetrics;->density:F

    int-to-float v9, v1

    int-to-float v10, v2

    iget-object v6, v0, Lcom/skyport/bundleworkshop/SfSplash;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move v4, v9

    move v5, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/high16 v1, 0x42200000    # 40.0f

    mul-float/2addr v1, v8

    const v2, 0x3dd70a3d    # 0.105f

    mul-float/2addr v2, v9

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, v0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    const-string v3, "SF2 T"

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    iget-object v4, v0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    const-string v5, "O"

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    iget-object v5, v0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    const-string v6, "OLS"

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    add-float v11, v2, v4

    add-float/2addr v11, v5

    const/high16 v5, 0x42c00000    # 96.0f

    mul-float/2addr v5, v8

    const/high16 v12, 0x41d00000    # 26.0f

    mul-float/2addr v12, v8

    const v13, 0x3f3851ec    # 0.72f

    mul-float/2addr v13, v1

    add-float v14, v5, v12

    add-float/2addr v14, v13

    sub-float v14, v10, v14

    const/high16 v15, 0x40000000    # 2.0f

    div-float/2addr v14, v15

    const/high16 v16, 0x41000000    # 8.0f

    mul-float v8, v8, v16

    sub-float/2addr v14, v8

    sub-float v8, v9, v11

    div-float/2addr v8, v15

    add-float v11, v14, v5

    add-float/2addr v12, v11

    add-float/2addr v12, v13

    iget-object v15, v0, Lcom/skyport/bundleworkshop/SfSplash;->appear:Landroid/view/animation/DecelerateInterpolator;

    move/from16 v17, v10

    iget v10, v0, Lcom/skyport/bundleworkshop/SfSplash;->p:F

    const v18, 0x3e75c28f    # 0.24f

    div-float v10, v10, v18

    move/from16 v19, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-virtual {v15, v10}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result v10

    const v15, 0x3dcccccd    # 0.1f

    mul-float/2addr v15, v10

    const v20, 0x3f666666    # 0.9f

    add-float v15, v15, v20

    const/high16 v20, 0x437f0000    # 255.0f

    mul-float v20, v20, v10

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move/from16 v20, v10

    const/high16 v16, 0x40000000    # 2.0f

    div-float v10, v9, v16

    div-float v21, v5, v16

    move/from16 v22, v13

    add-float v13, v14, v21

    invoke-virtual {v7, v15, v15, v10, v13}, Landroid/graphics/Canvas;->scale(FFFF)V

    iget-object v13, v0, Lcom/skyport/bundleworkshop/SfSplash;->logo:Landroid/graphics/drawable/Drawable;

    sub-float v21, v9, v5

    div-float v21, v21, v16

    move-object/from16 v23, v6

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    add-float/2addr v5, v9

    div-float v5, v5, v16

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v13, v6, v14, v5, v11}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v5, v0, Lcom/skyport/bundleworkshop/SfSplash;->logo:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object v5, v0, Lcom/skyport/bundleworkshop/SfSplash;->logo:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget-object v5, v0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v7, v15, v15, v10, v12}, Landroid/graphics/Canvas;->scale(FFFF)V

    iget-object v5, v0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v8, v12, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v8, v2

    add-float v2, v8, v4

    iget-object v3, v0, Lcom/skyport/bundleworkshop/SfSplash;->text:Landroid/graphics/Paint;

    move-object/from16 v5, v23

    invoke-virtual {v7, v5, v2, v12, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v4, v2

    add-float/2addr v8, v3

    sub-float/2addr v8, v10

    mul-float/2addr v8, v15

    add-float/2addr v10, v8

    div-float v13, v22, v2

    mul-float/2addr v13, v15

    sub-float/2addr v12, v13

    const v2, 0x3eeb851f    # 0.46f

    mul-float/2addr v4, v2

    const v3, 0x3e19999a    # 0.15f

    mul-float v3, v3, v19

    sub-float/2addr v9, v10

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-double v5, v5

    sub-float v8, v17, v12

    invoke-static {v12, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    float-to-double v8, v8

    invoke-static {v5, v6, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v5, v5

    const v6, 0x3e0f5c29    # 0.14f

    mul-float/2addr v6, v5

    iget v8, v0, Lcom/skyport/bundleworkshop/SfSplash;->p:F

    cmpg-float v8, v8, v2

    const/4 v9, 0x0

    if-gtz v8, :cond_0

    move v8, v9

    goto :goto_0

    :cond_0
    iget v8, v0, Lcom/skyport/bundleworkshop/SfSplash;->p:F

    sub-float/2addr v8, v2

    const v11, 0x3f028f5c    # 0.51f

    div-float/2addr v8, v11

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    :goto_0
    iget-object v11, v0, Lcom/skyport/bundleworkshop/SfSplash;->grow:Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-virtual {v11, v8}, Landroid/view/animation/AccelerateDecelerateInterpolator;->getInterpolation(F)F

    move-result v8

    iget v11, v0, Lcom/skyport/bundleworkshop/SfSplash;->p:F

    cmpg-float v2, v11, v2

    if-gez v2, :cond_1

    iget v2, v0, Lcom/skyport/bundleworkshop/SfSplash;->p:F

    sub-float v2, v2, v18

    invoke-static {v9, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    float-to-double v13, v2

    const-wide v15, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v13, v15

    const-wide v15, 0x3fcc28f5e0000000L    # 0.2200000137090683

    div-double/2addr v13, v15

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v2, v13

    const v11, 0x3d23d70a    # 0.04f

    mul-float/2addr v2, v11

    goto :goto_1

    :cond_1
    move v2, v9

    :goto_1
    const/high16 v11, 0x3f800000    # 1.0f

    add-float/2addr v2, v11

    mul-float/2addr v2, v4

    add-float/2addr v5, v6

    sub-float/2addr v5, v4

    mul-float/2addr v5, v8

    add-float/2addr v2, v5

    sub-float/2addr v6, v3

    mul-float/2addr v6, v8

    add-float/2addr v3, v6

    sub-float v3, v2, v3

    iget-object v4, v0, Lcom/skyport/bundleworkshop/SfSplash;->ink:Landroid/graphics/Paint;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    cmpg-float v1, v20, v9

    if-gtz v1, :cond_2

    return-void

    :cond_2
    iget-object v1, v0, Lcom/skyport/bundleworkshop/SfSplash;->ink:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v12, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    cmpl-float v1, v3, v9

    if-lez v1, :cond_3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v1, v0, Lcom/skyport/bundleworkshop/SfSplash;->clip:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    iget-object v1, v0, Lcom/skyport/bundleworkshop/SfSplash;->clip:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v10, v12, v3, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object v1, v0, Lcom/skyport/bundleworkshop/SfSplash;->clip:Landroid/graphics/Path;

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v1, v0, Lcom/skyport/bundleworkshop/SfSplash;->next:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_3
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    iget-object p3, p0, Lcom/skyport/bundleworkshop/SfSplash;->next:Landroid/graphics/drawable/Drawable;

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void
.end method

.method start()V
    .locals 1

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
