.class Lcom/skyport/bundleworkshop/SfUi$5;
.super Ljava/lang/Object;
.source "SfUi.java"

# interfaces
.implements Lcom/skyport/bundleworkshop/SfUi$Pick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/skyport/bundleworkshop/SfUi;->settings(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V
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

    iput-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$5;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pick(I)V
    .locals 2

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$5;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-static {}, Lcom/skyport/bundleworkshop/SfUi;->access$400()[I

    move-result-object v1

    aget p1, v1, p1

    invoke-static {v0, p1}, Lcom/skyport/bundleworkshop/SfUi;->access$500(Lcom/skyport/bundleworkshop/MainActivity;I)V

    return-void
.end method
