.class Lcom/skyport/bundleworkshop/SfUi$2;
.super Ljava/lang/Object;
.source "SfUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/skyport/bundleworkshop/SfUi;->offerCrashReport(Lcom/skyport/bundleworkshop/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lcom/skyport/bundleworkshop/MainActivity;

.field final synthetic val$report:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    iput-object p2, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$report:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$a:Lcom/skyport/bundleworkshop/MainActivity;

    const-string p2, "clipboard"

    invoke-virtual {p1, p2}, Lcom/skyport/bundleworkshop/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    const-string p2, "SF2 TOOLS crash report"

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfUi$2;->val$report:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    return-void
.end method
