.class Lcom/skyport/bundleworkshop/SfUi$6;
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

    iput-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$6;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$6;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-virtual {v0}, Lcom/skyport/bundleworkshop/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$6;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-virtual {v0}, Lcom/skyport/bundleworkshop/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/skyport/bundleworkshop/SfUi;->access$200()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$6;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    new-instance v1, Lcom/skyport/bundleworkshop/SfSplash;

    iget-object v2, p0, Lcom/skyport/bundleworkshop/SfUi$6;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-direct {v1, v2}, Lcom/skyport/bundleworkshop/SfSplash;-><init>(Lcom/skyport/bundleworkshop/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->setContentView(Landroid/view/View;)V

    :cond_0
    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$6;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-static {v0}, Lcom/skyport/bundleworkshop/SfUi;->access$300(Lcom/skyport/bundleworkshop/MainActivity;)V

    return-void
.end method
