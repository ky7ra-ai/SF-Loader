.class final Lcom/skyport/bundleworkshop/SfGlass;
.super Landroid/graphics/drawable/Drawable;
.source "SfGlass.java"


# instance fields
.field private final base:Landroid/graphics/Paint;

.field private final baseColor:I

.field private final box:Landroid/graphics/RectF;

.field private final dark:Z

.field private final fill:Landroid/graphics/Paint;

.field private final radius:F

.field private final rim:Landroid/graphics/Paint;

.field private final stroke:F


# direct methods
.method constructor <init>(FFZI)V
    .locals 2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfGlass;->base:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfGlass;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfGlass;->rim:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfGlass;->box:Landroid/graphics/RectF;

    iput p1, p0, Lcom/skyport/bundleworkshop/SfGlass;->radius:F

    iput p2, p0, Lcom/skyport/bundleworkshop/SfGlass;->stroke:F

    iput-boolean p3, p0, Lcom/skyport/bundleworkshop/SfGlass;->dark:Z

    iput p4, p0, Lcom/skyport/bundleworkshop/SfGlass;->baseColor:I

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfGlass;->base:Landroid/graphics/Paint;

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfGlass;->rim:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfGlass;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfGlass;->box:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/SfGlass;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    iget v0, p0, Lcom/skyport/bundleworkshop/SfGlass;->radius:F

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfGlass;->box:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Lcom/skyport/bundleworkshop/SfGlass;->box:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/skyport/bundleworkshop/SfGlass;->baseColor:I

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfGlass;->box:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/skyport/bundleworkshop/SfGlass;->base:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_0
    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfGlass;->box:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/skyport/bundleworkshop/SfGlass;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v1, p0, Lcom/skyport/bundleworkshop/SfGlass;->stroke:F

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/skyport/bundleworkshop/SfGlass;->box:Landroid/graphics/RectF;

    invoke-virtual {v2, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v2, p0, Lcom/skyport/bundleworkshop/SfGlass;->box:Landroid/graphics/RectF;

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfGlass;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 10

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfGlass;->fill:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    iget v1, p1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v1

    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v1

    iget-boolean v1, p0, Lcom/skyport/bundleworkshop/SfGlass;->dark:Z

    if-eqz v1, :cond_0

    const v1, 0x2effffff

    goto :goto_0

    :cond_0
    const v1, -0x19000001

    :goto_0
    move v6, v1

    iget-boolean v1, p0, Lcom/skyport/bundleworkshop/SfGlass;->dark:Z

    if-eqz v1, :cond_1

    const v1, 0xfffffff

    goto :goto_1

    :cond_1
    const v1, -0x66000001

    :goto_1
    move v7, v1

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfGlass;->rim:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v1

    iget v1, p1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v1

    iget v1, p1, Landroid/graphics/Rect;->right:I

    int-to-float v4, v1

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, p1

    iget-boolean p1, p0, Lcom/skyport/bundleworkshop/SfGlass;->dark:Z

    if-eqz p1, :cond_2

    const p1, 0x66ffffff

    goto :goto_2

    :cond_2
    const/4 p1, -0x1

    :goto_2
    move v6, p1

    iget-boolean p1, p0, Lcom/skyport/bundleworkshop/SfGlass;->dark:Z

    if-eqz p1, :cond_3

    const p1, 0x12ffffff

    goto :goto_3

    :cond_3
    const/high16 p1, 0x26000000

    :goto_3
    move v7, p1

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
