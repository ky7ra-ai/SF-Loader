.class Lcom/skyport/bundleworkshop/SfUi$1;
.super Ljava/lang/Object;
.source "SfUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/skyport/bundleworkshop/SfUi;->workHeader(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V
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

    iput-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$1;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$1;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    iget-boolean p1, p1, Lcom/skyport/bundleworkshop/MainActivity;->k:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$1;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$1;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    const-string v1, "\u0418\u0434\u0451\u0442 \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u044f"

    const-string v2, "\u04d8\u0440\u0435\u043a\u0435\u0442 \u043e\u0440\u044b\u043d\u0434\u0430\u043b\u0443\u0434\u0430"

    const-string v3, "Operation in progress"

    invoke-static {v0, v3, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->access$000(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$1;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-static {p1}, Lcom/skyport/bundleworkshop/SfUi;->onBack(Lcom/skyport/bundleworkshop/MainActivity;)Z

    return-void
.end method
