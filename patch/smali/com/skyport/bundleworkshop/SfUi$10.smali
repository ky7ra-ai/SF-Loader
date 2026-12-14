.class Lcom/skyport/bundleworkshop/SfUi$10;
.super Ljava/lang/Object;
.source "SfUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/skyport/bundleworkshop/SfUi;->segmented(Lcom/skyport/bundleworkshop/MainActivity;[Ljava/lang/String;ILcom/skyport/bundleworkshop/SfUi$Pick;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$index:I

.field final synthetic val$onPick:Lcom/skyport/bundleworkshop/SfUi$Pick;


# direct methods
.method constructor <init>(Lcom/skyport/bundleworkshop/SfUi$Pick;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$10;->val$onPick:Lcom/skyport/bundleworkshop/SfUi$Pick;

    iput p2, p0, Lcom/skyport/bundleworkshop/SfUi$10;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$10;->val$onPick:Lcom/skyport/bundleworkshop/SfUi$Pick;

    iget v0, p0, Lcom/skyport/bundleworkshop/SfUi$10;->val$index:I

    invoke-interface {p1, v0}, Lcom/skyport/bundleworkshop/SfUi$Pick;->pick(I)V

    return-void
.end method
