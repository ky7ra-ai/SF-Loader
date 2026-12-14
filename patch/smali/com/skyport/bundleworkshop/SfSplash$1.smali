.class Lcom/skyport/bundleworkshop/SfSplash$1;
.super Ljava/lang/Object;
.source "SfSplash.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/skyport/bundleworkshop/SfSplash;-><init>(Lcom/skyport/bundleworkshop/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/skyport/bundleworkshop/SfSplash;


# direct methods
.method constructor <init>(Lcom/skyport/bundleworkshop/SfSplash;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash$1;->this$0:Lcom/skyport/bundleworkshop/SfSplash;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    iget-object v0, p0, Lcom/skyport/bundleworkshop/SfSplash$1;->this$0:Lcom/skyport/bundleworkshop/SfSplash;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 v1, 0x45160000    # 2400.0f

    mul-float/2addr p1, v1

    invoke-static {v0, p1}, Lcom/skyport/bundleworkshop/SfSplash;->access$002(Lcom/skyport/bundleworkshop/SfSplash;F)F

    iget-object p1, p0, Lcom/skyport/bundleworkshop/SfSplash$1;->this$0:Lcom/skyport/bundleworkshop/SfSplash;

    invoke-virtual {p1}, Lcom/skyport/bundleworkshop/SfSplash;->invalidate()V

    return-void
.end method
