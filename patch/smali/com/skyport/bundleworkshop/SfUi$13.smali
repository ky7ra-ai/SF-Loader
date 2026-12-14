.class Lcom/skyport/bundleworkshop/SfUi$13;
.super Ljava/lang/Object;
.source "SfUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/skyport/bundleworkshop/SfUi;->nav(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lcom/skyport/bundleworkshop/MainActivity;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(ILcom/skyport/bundleworkshop/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/skyport/bundleworkshop/SfUi$13;->val$index:I

    iput-object p2, p0, Lcom/skyport/bundleworkshop/SfUi$13;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    invoke-static {}, Lcom/skyport/bundleworkshop/SfUi;->access$800()I

    move-result p1

    iget v0, p0, Lcom/skyport/bundleworkshop/SfUi$13;->val$index:I

    if-eq p1, v0, :cond_0

    iget p1, p0, Lcom/skyport/bundleworkshop/SfUi$13;->val$index:I

    invoke-static {p1}, Lcom/skyport/bundleworkshop/SfUi;->access$802(I)I

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$13;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$13;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-static {v0}, Lcom/skyport/bundleworkshop/SfUi;->access$900(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/skyport/bundleworkshop/MainActivity;->setContentView(Landroid/view/View;)V

    :cond_0
    return-void
.end method
