.class final Lcom/skyport/bundleworkshop/SfBg;
.super Landroid/graphics/drawable/Drawable;
.source "SfBg.java"


# instance fields
.field private final blobs:[Landroid/graphics/Paint;

.field private final dark:Z


# direct methods
.method constructor <init>(Z)V
    .locals 1

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, 0x3

    new-array v0, v0, [Landroid/graphics/Paint;

    iput-object v0, p0, Lcom/skyport/bundleworkshop/SfBg;->blobs:[Landroid/graphics/Paint;

    iput-boolean p1, p0, Lcom/skyport/bundleworkshop/SfBg;->dark:Z

    return-void
.end method

.method private static blob(FFFII)Landroid/graphics/Paint;
    .locals 9

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    shl-int/lit8 p4, p4, 0x18

    const v1, 0xffffff

    and-int v7, p3, v1

    or-int v6, p4, v7

    new-instance p3, Landroid/graphics/RadialGradient;

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, p3

    move v3, p0

    move v4, p1

    move v5, p2

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-object v0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 5

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/SfBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-boolean v1, p0, Lcom/skyport/bundleworkshop/SfBg;->dark:Z

    if-eqz v1, :cond_0

    const v1, -0xf5f5f6

    goto :goto_0

    :cond_0
    const v1, -0x121213

    :goto_0
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfBg;->blobs:[Landroid/graphics/Paint;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    if-eqz v4, :cond_1

    invoke-virtual {p1, v0, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 7

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfBg;->blobs:[Landroid/graphics/Paint;

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v0

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v3, p1

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float/2addr v4, v0

    iget-boolean v5, p0, Lcom/skyport/bundleworkshop/SfBg;->dark:Z

    if-eqz v5, :cond_0

    const/16 v5, 0x2e

    goto :goto_0

    :cond_0
    const/16 v5, 0x70

    :goto_0
    const v6, -0x2002c5

    invoke-static {v2, v3, v4, v6, v5}, Lcom/skyport/bundleworkshop/SfBg;->blob(FFFII)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfBg;->blobs:[Landroid/graphics/Paint;

    const v2, 0x3f7ae148    # 0.98f

    mul-float/2addr v2, v0

    const v3, 0x3f51eb85    # 0.82f

    mul-float/2addr v3, p1

    const v4, 0x3f666666    # 0.9f

    mul-float/2addr v4, v0

    iget-boolean v5, p0, Lcom/skyport/bundleworkshop/SfBg;->dark:Z

    if-eqz v5, :cond_1

    const/16 v5, 0x44

    goto :goto_1

    :cond_1
    const/16 v5, 0x99

    :goto_1
    invoke-static {v2, v3, v4, v6, v5}, Lcom/skyport/bundleworkshop/SfBg;->blob(FFFII)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfBg;->blobs:[Landroid/graphics/Paint;

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v0

    const v3, 0x3d23d70a    # 0.04f

    mul-float/2addr p1, v3

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v3

    iget-boolean v3, p0, Lcom/skyport/bundleworkshop/SfBg;->dark:Z

    if-eqz v3, :cond_2

    const/16 v3, 0x14

    goto :goto_2

    :cond_2
    const/16 v3, 0xd0

    :goto_2
    const v4, 0xffffff

    invoke-static {v2, p1, v0, v4, v3}, Lcom/skyport/bundleworkshop/SfBg;->blob(FFFII)Landroid/graphics/Paint;

    move-result-object p1

    const/4 v0, 0x2

    aput-object p1, v1, v0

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
