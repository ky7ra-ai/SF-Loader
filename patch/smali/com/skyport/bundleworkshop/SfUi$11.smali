.class Lcom/skyport/bundleworkshop/SfUi$11;
.super Ljava/lang/Object;
.source "SfUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/skyport/bundleworkshop/SfUi;->about(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V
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

    iput-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$11;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$11;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/skyport/bundleworkshop/MainActivity;->q0(I)V

    return-void
.end method
