.class final Lcom/skyport/bundleworkshop/SfFrost;
.super Landroid/graphics/drawable/Drawable;
.source "SfFrost.java"


# static fields
.field private static final BLUR_RADIUS:I = 0x4

.field private static final SCALE:I = 0x8


# instance fields
.field private final blurred:Landroid/graphics/Bitmap;

.field private final bmp:Landroid/graphics/Paint;

.field private final box:Landroid/graphics/RectF;

.field private final clip:Landroid/graphics/Path;

.field private final dst:Landroid/graphics/Rect;

.field private final loc:[I

.field private final radius:F

.field private final rim:Landroid/graphics/Paint;

.field private final rimColor:I

.field private final shotH:I

.field private final shotW:I

.field private final tint:Landroid/graphics/Paint;

.field private final tintBottom:I

.field private final tintTop:I


# direct methods
.method constructor <init>(Landroid/view/View;FFZ)V
    .locals 10

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfFrost;->bmp:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfFrost;->tint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfFrost;->rim:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfFrost;->clip:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfFrost;->box:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfFrost;->dst:Landroid/graphics/Rect;

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfFrost;->loc:[I

    nop

    nop

    const/4 v0, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-lez v3, :cond_0

    if-lez v4, :cond_0

    :try_start_2
    div-int/lit8 v5, v3, 0x8

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    div-int/lit8 v6, v4, 0x8

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    int-to-float v8, v3

    div-float/2addr v7, v8

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    int-to-float v9, v4

    div-float/2addr v8, v9

    invoke-virtual {v6, v7, v8}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-virtual {p1, v6}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    const/4 p1, 0x4

    invoke-static {v5, p1}, Lcom/skyport/bundleworkshop/SfFrost;->blur(Landroid/graphics/Bitmap;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v0, v5

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    goto :goto_2

    :catchall_1
    move-exception p1

    move v4, v2

    goto :goto_1

    :catchall_2
    move-exception p1

    move v3, v2

    move v4, v3

    :goto_1
    nop

    :goto_2
    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfFrost;->blurred:Landroid/graphics/Bitmap;

    iput v3, p0, Lcom/skyport/bundleworkshop/SfFrost;->shotW:I

    iput v4, p0, Lcom/skyport/bundleworkshop/SfFrost;->shotH:I

    iput p2, p0, Lcom/skyport/bundleworkshop/SfFrost;->radius:F

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfFrost;->blurred:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_1

    goto :goto_3

    :cond_1
    move v1, v2

    :goto_3
    if-eqz p4, :cond_4

    if-eqz v1, :cond_2

    const p1, -0x59d5d3d8

    goto :goto_4

    :cond_2
    const p1, -0xdd5d3d8

    :goto_4
    iput p1, p0, Lcom/skyport/bundleworkshop/SfFrost;->tintTop:I

    if-eqz v1, :cond_3

    const p1, -0x59f0ebfb

    goto :goto_5

    :cond_3
    const p1, -0xdf0ebfb

    :goto_5
    iput p1, p0, Lcom/skyport/bundleworkshop/SfFrost;->tintBottom:I

    const p1, 0x40ffffff    # 7.9999995f

    iput p1, p0, Lcom/skyport/bundleworkshop/SfFrost;->rimColor:I

    goto :goto_8

    :cond_4
    if-eqz v1, :cond_5

    const p1, -0x66000001

    goto :goto_6

    :cond_5
    const p1, -0x8000001

    :goto_6
    iput p1, p0, Lcom/skyport/bundleworkshop/SfFrost;->tintTop:I

    if-eqz v1, :cond_6

    const p1, -0x730e0926

    goto :goto_7

    :cond_6
    const p1, -0x80e0926

    :goto_7
    iput p1, p0, Lcom/skyport/bundleworkshop/SfFrost;->tintBottom:I

    const p1, 0x66ffffff

    iput p1, p0, Lcom/skyport/bundleworkshop/SfFrost;->rimColor:I

    :goto_8
    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfFrost;->rim:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfFrost;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfFrost;->rim:Landroid/graphics/Paint;

    iget p2, p0, Lcom/skyport/bundleworkshop/SfFrost;->rimColor:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private static blur(Landroid/graphics/Bitmap;I)V
    .locals 12

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    mul-int v10, v8, v9

    new-array v11, v10, [I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    new-array v6, v10, [I

    const/4 v0, 0x0

    move v7, v0

    :goto_0
    const/4 v0, 0x3

    if-ge v7, v0, :cond_0

    const/4 v5, 0x1

    move-object v0, v11

    move-object v1, v6

    move v2, v8

    move v3, v9

    move v4, p1

    invoke-static/range {v0 .. v5}, Lcom/skyport/bundleworkshop/SfFrost;->boxPass([I[IIIIZ)V

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, v11

    invoke-static/range {v0 .. v5}, Lcom/skyport/bundleworkshop/SfFrost;->boxPass([I[IIIIZ)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-void
.end method

.method private static boxPass([I[IIIIZ)V
    .locals 17

    move/from16 v0, p2

    move/from16 v1, p4

    move/from16 v2, p5

    if-eqz v2, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    move/from16 v3, p3

    :goto_0
    if-eqz v2, :cond_1

    move/from16 v4, p3

    goto :goto_1

    :cond_1
    move v4, v0

    :goto_1
    mul-int/lit8 v5, v1, 0x2

    add-int/lit8 v5, v5, 0x1

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v4, :cond_4

    nop

    neg-int v8, v1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_3
    if-gt v8, v1, :cond_2

    invoke-static {v8, v3}, Lcom/skyport/bundleworkshop/SfFrost;->clamp(II)I

    move-result v13

    invoke-static {v7, v13, v0, v2}, Lcom/skyport/bundleworkshop/SfFrost;->idx(IIIZ)I

    move-result v13

    aget v13, p0, v13

    ushr-int/lit8 v14, v13, 0x18

    add-int/2addr v9, v14

    shr-int/lit8 v14, v13, 0x10

    and-int/lit16 v14, v14, 0xff

    add-int/2addr v10, v14

    shr-int/lit8 v14, v13, 0x8

    and-int/lit16 v14, v14, 0xff

    add-int/2addr v11, v14

    and-int/lit16 v13, v13, 0xff

    add-int/2addr v12, v13

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_2
    const/4 v8, 0x0

    :goto_4
    if-ge v8, v3, :cond_3

    invoke-static {v7, v8, v0, v2}, Lcom/skyport/bundleworkshop/SfFrost;->idx(IIIZ)I

    move-result v13

    div-int v14, v9, v5

    shl-int/lit8 v14, v14, 0x18

    div-int v15, v10, v5

    shl-int/lit8 v15, v15, 0x10

    or-int/2addr v14, v15

    div-int v15, v11, v5

    shl-int/lit8 v15, v15, 0x8

    or-int/2addr v14, v15

    div-int v15, v12, v5

    or-int/2addr v14, v15

    aput v14, p1, v13

    add-int v13, v8, v1

    add-int/lit8 v13, v13, 0x1

    invoke-static {v13, v3}, Lcom/skyport/bundleworkshop/SfFrost;->clamp(II)I

    move-result v13

    invoke-static {v7, v13, v0, v2}, Lcom/skyport/bundleworkshop/SfFrost;->idx(IIIZ)I

    move-result v13

    aget v13, p0, v13

    sub-int v14, v8, v1

    invoke-static {v14, v3}, Lcom/skyport/bundleworkshop/SfFrost;->clamp(II)I

    move-result v14

    invoke-static {v7, v14, v0, v2}, Lcom/skyport/bundleworkshop/SfFrost;->idx(IIIZ)I

    move-result v14

    aget v14, p0, v14

    ushr-int/lit8 v15, v13, 0x18

    ushr-int/lit8 v16, v14, 0x18

    sub-int v15, v15, v16

    add-int/2addr v9, v15

    shr-int/lit8 v15, v13, 0x10

    and-int/lit16 v15, v15, 0xff

    shr-int/lit8 v6, v14, 0x10

    and-int/lit16 v6, v6, 0xff

    sub-int/2addr v15, v6

    add-int/2addr v10, v15

    shr-int/lit8 v6, v13, 0x8

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v15, v14, 0x8

    and-int/lit16 v15, v15, 0xff

    sub-int/2addr v6, v15

    add-int/2addr v11, v6

    and-int/lit16 v6, v13, 0xff

    and-int/lit16 v13, v14, 0xff

    sub-int/2addr v6, v13

    add-int/2addr v12, v6

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_2

    :cond_4
    return-void
.end method

.method private static clamp(II)I
    .locals 0

    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    if-lt p0, p1, :cond_1

    add-int/lit8 p0, p1, -0x1

    :cond_1
    :goto_0
    return p0
.end method

.method private static idx(IIIZ)I
    .locals 0

    if-eqz p3, :cond_0

    mul-int/2addr p0, p2

    add-int/2addr p0, p1

    goto :goto_0

    :cond_0
    mul-int/2addr p1, p2

    add-int/2addr p0, p1

    :goto_0
    return p0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/SfFrost;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->box:Landroid/graphics/RectF;

    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->clip:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->clip:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/skyport/bundleworkshop/SfFrost;->box:Landroid/graphics/RectF;

    iget v3, p0, Lcom/skyport/bundleworkshop/SfFrost;->radius:F

    iget v4, p0, Lcom/skyport/bundleworkshop/SfFrost;->radius:F

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->blurred:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/SfFrost;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    iget-object v2, p0, Lcom/skyport/bundleworkshop/SfFrost;->loc:[I

    const/4 v3, 0x0

    aput v3, v2, v3

    iget-object v2, p0, Lcom/skyport/bundleworkshop/SfFrost;->loc:[I

    const/4 v4, 0x1

    aput v3, v2, v4

    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/skyport/bundleworkshop/SfFrost;->loc:[I

    invoke-virtual {v1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->loc:[I

    aget v1, v1, v3

    neg-int v1, v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/skyport/bundleworkshop/SfFrost;->loc:[I

    aget v2, v2, v4

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->dst:Landroid/graphics/Rect;

    iget v2, p0, Lcom/skyport/bundleworkshop/SfFrost;->shotW:I

    iget v4, p0, Lcom/skyport/bundleworkshop/SfFrost;->shotH:I

    invoke-virtual {v1, v3, v3, v2, v4}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->blurred:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/skyport/bundleworkshop/SfFrost;->dst:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/skyport/bundleworkshop/SfFrost;->bmp:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_1
    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->tint:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/LinearGradient;

    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v2

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget v7, p0, Lcom/skyport/bundleworkshop/SfFrost;->tintTop:I

    iget v8, p0, Lcom/skyport/bundleworkshop/SfFrost;->tintBottom:I

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfFrost;->box:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->tint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->box:Landroid/graphics/RectF;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->rim:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/skyport/bundleworkshop/SfFrost;->rim:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    div-float/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/RectF;->inset(FF)V

    iget v1, p0, Lcom/skyport/bundleworkshop/SfFrost;->radius:F

    iget v2, p0, Lcom/skyport/bundleworkshop/SfFrost;->radius:F

    iget-object v3, p0, Lcom/skyport/bundleworkshop/SfFrost;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
