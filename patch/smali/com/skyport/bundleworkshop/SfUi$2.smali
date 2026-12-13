.class Lcom/skyport/bundleworkshop/SfUi$2;
.super Ljava/lang/Object;
.source "SfUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/skyport/bundleworkshop/SfUi;->bigCard(Lcom/skyport/bundleworkshop/MainActivity;ZLjava/lang/String;Ljava/lang/String;II)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lcom/skyport/bundleworkshop/MainActivity;

.field final synthetic val$mode:I


# direct methods
.method constructor <init>(Lcom/skyport/bundleworkshop/MainActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    iput p2, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$mode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    iget v0, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$mode:I

    invoke-static {p1, v0}, Lcom/skyport/bundleworkshop/SfUi;->access$100(Lcom/skyport/bundleworkshop/MainActivity;I)V

    return-void
.end method
