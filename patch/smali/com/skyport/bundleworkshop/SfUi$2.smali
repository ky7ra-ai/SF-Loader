.class Lcom/skyport/bundleworkshop/SfUi$2;
.super Ljava/lang/Object;
.source "SfUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/skyport/bundleworkshop/SfUi;->splash(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lcom/skyport/bundleworkshop/MainActivity;


# direct methods
.method constructor <init>(Lcom/skyport/bundleworkshop/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-virtual {v0}, Lcom/skyport/bundleworkshop/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-virtual {v0}, Lcom/skyport/bundleworkshop/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-virtual {v0}, Lcom/skyport/bundleworkshop/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-virtual {v1}, Lcom/skyport/bundleworkshop/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sf_logo"

    const-string v3, "drawable"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-virtual {v1, v0}, Lcom/skyport/bundleworkshop/MainActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    const v1, 0x7f010003

    invoke-virtual {v0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_2
    iget-object v1, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    new-instance v2, Lcom/skyport/bundleworkshop/SfSplash;

    iget-object v3, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Lcom/skyport/bundleworkshop/SfSplash;-><init>(Lcom/skyport/bundleworkshop/MainActivity;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v2}, Lcom/skyport/bundleworkshop/MainActivity;->setContentView(Landroid/view/View;)V

    return-void

    :cond_3
    :goto_1
    return-void
.end method
