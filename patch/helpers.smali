# ---- Crimson Dojo theme helpers (visual only) ----

# small coral shield emblem at the start of the title row
.method public final sfEmblem(Landroid/widget/LinearLayout;)V
    .locals 4

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v1, 0x7f010003

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/16 v1, 0x24

    invoke-virtual {p0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x6

    invoke-virtual {p0, v3}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {p1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

# big emblem above the splash text
.method public final sfSplash(Landroid/widget/LinearLayout;)V
    .locals 4

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v1, 0x7f010003

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/16 v1, 0x68

    invoke-virtual {p0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x14

    invoke-virtual {p0, v3}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {p1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

# page padding: airier than the original 8dp
.method public final sfPad(Landroid/view/View;)V
    .locals 5

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v0

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v2

    invoke-virtual {p1, v0, v1, v0, v2}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

# the Open / Create row becomes the nav row; add the Help tab (same Runnable as the old "?" button)
.method public final sfNavRow(Landroid/widget/LinearLayout;)V
    .locals 4

    iput-object p1, p0, Lcom/skyport/bundleworkshop/MainActivity;->sfNav:Landroid/widget/LinearLayout;

    const-string v0, "Help"

    const-string v1, "\u041f\u043e\u043c\u043e\u0449\u044c"

    const-string v2, "\u041a\u04e9\u043c\u0435\u043a"

    invoke-virtual {p0, v0, v1, v2}, Lcom/skyport/bundleworkshop/MainActivity;->w0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, La/w;

    const/16 v2, 0xb

    invoke-direct {v1, p0, v2}, La/w;-><init>(Lcom/skyport/bundleworkshop/MainActivity;I)V

    invoke-virtual {p0, v0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->e(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/skyport/bundleworkshop/MainActivity;->D0(Landroid/widget/LinearLayout;Landroid/view/View;)V

    return-void
.end method

# thin hatched divider (reference-style striped bar, coral fill)
.method public final sfBar(Landroid/widget/LinearLayout;)V
    .locals 7

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, 0x7f010004

    invoke-virtual {p0, v1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Landroid/graphics/drawable/LayerDrawable;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/16 v3, 0x1a90

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    :cond_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/view/View;->setClipToOutline(Z)V

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x10

    invoke-virtual {p0, v2}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-virtual {p0, v5}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-virtual {p0, v6}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v6

    invoke-virtual {v3, v2, v5, v2, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {p1, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

# page shell: content on top, hatched divider and floating pill navbar below
.method public final sfSetContent(Landroid/view/View;)V
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->u0:I

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->sfNav:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_0

    invoke-virtual {p0, v0}, Lcom/skyport/bundleworkshop/MainActivity;->sfBar(Landroid/widget/LinearLayout;)V

    iget v5, p0, Lcom/skyport/bundleworkshop/MainActivity;->v0:I

    iget v6, p0, Lcom/skyport/bundleworkshop/MainActivity;->x0:I

    const/16 v7, 0x10

    invoke-virtual {p0, v5, v7, v6}, Lcom/skyport/bundleworkshop/MainActivity;->p0(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x6

    invoke-virtual {p0, v5}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v5

    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/view/View;->setPadding(IIII)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0xe

    invoke-virtual {p0, v6}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v6

    const/16 v7, 0xa

    invoke-virtual {p0, v7}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v7

    invoke-virtual {v5, v6, v4, v6, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    return-void
.end method

# coral loading bar
.method public final sfProgress(Landroid/widget/ProgressBar;)V
    .locals 1

    iget v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->A0:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

# coral audio seek bar
.method public final sfSeek(Landroid/widget/SeekBar;)V
    .locals 2

    iget v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->A0:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p1, v0}, Landroid/widget/AbsSeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    iget v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->x0:I

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

# coral check boxes (checked = coral, unchecked = muted)
.method public final sfCheck(Landroid/widget/CheckBox;)V
    .locals 3

    const v0, 0x10100a0

    filled-new-array {v0}, [I

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [I

    filled-new-array {v0, v1}, [[I

    move-result-object v0

    iget v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->A0:I

    iget v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    filled-new-array {v1, v2}, [I

    move-result-object v1

    new-instance v2, Landroid/content/res/ColorStateList;

    invoke-direct {v2, v0, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {p1, v2}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method
