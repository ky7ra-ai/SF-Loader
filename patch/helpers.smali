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

# rounded chip (text, background, text colour, stroke colour)
.method public final sfChip(Ljava/lang/String;III)Landroid/widget/TextView;
    .locals 3

    invoke-virtual {p0, p1}, Lcom/skyport/bundleworkshop/MainActivity;->x0(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v1, 0xc

    invoke-virtual {p0, p2, v1, p4}, Lcom/skyport/bundleworkshop/MainActivity;->p0(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v1

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    return-object v0
.end method

# add a chip to a row with a small right margin
.method public final sfAdd(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 4

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

# chip row + hatched "energy" bar under the title row
.method public final sfHeaderExtras(Landroid/widget/LinearLayout;)V
    .locals 8

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->l0()Landroid/widget/LinearLayout;

    move-result-object v0

    # chip 1: mint, "Offline"
    const-string v1, "Offline"

    const-string v2, "Офлайн"

    invoke-virtual {p0, v1, v2, v2}, Lcom/skyport/bundleworkshop/MainActivity;->w0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "↗ "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, {MINT}

    const v3, {ON_CORAL}

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/skyport/bundleworkshop/MainActivity;->sfChip(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->sfAdd(Landroid/widget/LinearLayout;Landroid/view/View;)V

    # chip 2: coral, game name
    const-string v1, "Shadow Fight 2"

    iget v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->A0:I

    iget v3, p0, Lcom/skyport/bundleworkshop/MainActivity;->B0:I

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/skyport/bundleworkshop/MainActivity;->sfChip(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->sfAdd(Landroid/widget/LinearLayout;Landroid/view/View;)V

    # chip 3: outline, version
    const-string v1, "v0.16.13 RC"

    iget v3, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    iget v5, p0, Lcom/skyport/bundleworkshop/MainActivity;->x0:I

    invoke-virtual {p0, v1, v4, v3, v5}, Lcom/skyport/bundleworkshop/MainActivity;->sfChip(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->sfAdd(Landroid/widget/LinearLayout;Landroid/view/View;)V

    invoke-virtual {p0, p1, v0}, Lcom/skyport/bundleworkshop/MainActivity;->a(Landroid/widget/LinearLayout;Landroid/view/View;)V

    # hatched energy bar (decorative)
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

    const/16 v2, 0x8

    invoke-virtual {p0, v2}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v2

    const/16 v6, 0x8

    invoke-virtual {p0, v6}, Lcom/skyport/bundleworkshop/MainActivity;->A(I)I

    move-result v6

    invoke-virtual {v3, v4, v2, v4, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {p1, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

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
