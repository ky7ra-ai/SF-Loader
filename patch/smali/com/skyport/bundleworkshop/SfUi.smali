.class public final Lcom/skyport/bundleworkshop/SfUi;
.super Ljava/lang/Object;
.source "SfUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/skyport/bundleworkshop/SfUi$Pick;
    }
.end annotation


# static fields
.field static final IC_ADD:I = 0x7f010008

.field static final IC_ARROW:I = 0x7f010009

.field static final IC_BACK:I = 0x7f01000e

.field static final IC_BOOK:I = 0x7f01000a

.field static final IC_CHEV:I = 0x7f01000d

.field static final IC_EMBLEM:I = 0x7f010003

.field static final IC_FOLDER:I = 0x7f010007

.field static final IC_HOME:I = 0x7f010004

.field static final IC_INFO:I = 0x7f010006

.field static final IC_PEOPLE:I = 0x7f01000c

.field static final IC_REFRESH:I = 0x7f01000b

.field static final IC_TUNE:I = 0x7f010005

.field private static final INK:I = -0xf5f5f6

.field private static final LANG_SLOT:[I

.field public static final LIME:I = -0x2002c5

.field private static final LIME_SOFT:I = -0x140096

.field private static final PAGE_ABOUT:I = 0x2

.field private static final PAGE_HOME:I = 0x0

.field private static final PAGE_SETTINGS:I = 0x1

.field private static final PAGE_WORK:I = 0x3

.field static final UPDATE_URL:Ljava/lang/String; = "https://github.com/ky7ra-ai/SF-Loader/releases"

.field private static crashHooked:Z

.field private static exitDialog:Landroid/app/Dialog;

.field private static immersive:Z

.field private static page:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x0

    sput v0, Lcom/skyport/bundleworkshop/SfUi;->page:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/skyport/bundleworkshop/SfUi;->LANG_SLOT:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static about(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V
    .locals 12

    const-string v0, "\u041e \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438"

    const-string v1, "Tentang"

    const-string v2, "About"

    invoke-static {p0, v2, v0, v1}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/skyport/bundleworkshop/SfUi;->title(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->glassCard(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v3, 0x7f010003

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {p0, v4}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    const-string v3, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    const-string v5, "SF2 TOOLS"

    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {p0, v5, v6, v2, v3}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {p0, v6}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u041f\u0440\u043e\u0444\u0435\u0441\u0441\u0438\u043e\u043d\u0430\u043b\u044c\u043d\u044b\u0439 \u043e\u0444\u043b\u0430\u0439\u043d-\u0440\u0435\u0434\u0430\u043a\u0442\u043e\u0440 Unity-\u0431\u0430\u043d\u0434\u043b\u043e\u0432 Shadow Fight 2. \u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435, \u044d\u043a\u0441\u043f\u043e\u0440\u0442\u0438\u0440\u0443\u0439\u0442\u0435, \u0437\u0430\u043c\u0435\u043d\u044f\u0439\u0442\u0435 \u0438 \u043f\u0435\u0440\u0435\u0441\u043e\u0431\u0438\u0440\u0430\u0439\u0442\u0435 \u0440\u0435\u0441\u0443\u0440\u0441\u044b, \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u044b, \u0430\u0443\u0434\u0438\u043e \u0438 XML \u043f\u0440\u044f\u043c\u043e \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435."

    const-string v2, "Editor offline profesional untuk bundle Unity Shadow Fight 2. Buka, ekspor, ganti, dan bangun ulang resource, tekstur, audio, serta XML langsung di perangkat Anda."

    const-string v3, "A professional offline editor for Shadow Fight 2 Unity bundles. Open, export, replace and rebuild resources, textures, audio and XML directly on your device."

    invoke-static {p0, v3, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {p0, v1, v6, v2, v3}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    const v3, 0x3f8ccccd    # 1.1f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v6}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, p1, v0}, Lcom/skyport/bundleworkshop/SfUi;->addBlock(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V

    nop

    const-string v0, "Workshop Guide"

    const-string v1, "\u0420\u0443\u043a\u043e\u0432\u043e\u0434\u0441\u0442\u0432\u043e Workshop"

    const-string v2, "Panduan Workshop"

    invoke-static {p0, v0, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v0, "Learn how to use the tools"

    const-string v1, "\u041a\u0430\u043a \u0440\u0430\u0431\u043e\u0442\u0430\u0442\u044c \u0441 \u0438\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u0430\u043c\u0438"

    const-string v2, "Pelajari cara menggunakan alat ini"

    invoke-static {p0, v0, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcom/skyport/bundleworkshop/SfUi$11;

    invoke-direct {v11, p0}, Lcom/skyport/bundleworkshop/SfUi$11;-><init>(Lcom/skyport/bundleworkshop/MainActivity;)V

    const v7, 0x7f01000a

    const/4 v8, 0x0

    move-object v6, p0

    invoke-static/range {v6 .. v11}, Lcom/skyport/bundleworkshop/SfUi;->linkRow(Lcom/skyport/bundleworkshop/MainActivity;IZLjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/skyport/bundleworkshop/SfUi;->addBlock(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V

    nop

    const-string v0, "Check for updates"

    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    const-string v2, "Periksa pembaruan"

    invoke-static {p0, v0, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v0, "Opens the releases page in your browser"

    const-string v1, "\u041e\u0442\u043a\u0440\u043e\u0435\u0442 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0443 \u0440\u0435\u043b\u0438\u0437\u043e\u0432 \u0432 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0435"

    const-string v2, "Membuka halaman rilis di browser Anda"

    invoke-static {p0, v0, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcom/skyport/bundleworkshop/SfUi$12;

    invoke-direct {v11, p0}, Lcom/skyport/bundleworkshop/SfUi$12;-><init>(Lcom/skyport/bundleworkshop/MainActivity;)V

    const v7, 0x7f01000b

    const/4 v8, 0x1

    invoke-static/range {v6 .. v11}, Lcom/skyport/bundleworkshop/SfUi;->linkRow(Lcom/skyport/bundleworkshop/MainActivity;IZLjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/skyport/bundleworkshop/SfUi;->addBlock(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V

    nop

    const-string v0, "Developer"

    const-string v1, "\u0420\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a"

    const-string v2, "Pengembang"

    invoke-static {p0, v0, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const v7, 0x7f01000c

    const/4 v8, 0x0

    const-string v10, "Versixty"

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/skyport/bundleworkshop/SfUi;->linkRow(Lcom/skyport/bundleworkshop/MainActivity;IZLjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/skyport/bundleworkshop/SfUi;->addBlock(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0412\u0435\u0440\u0441\u0438\u044f "

    const-string v2, "Versi "

    const-string v4, "Version "

    invoke-static {p0, v4, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->versionName(Lcom/skyport/bundleworkshop/MainActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {p0, v0, v4, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$000(Lcom/skyport/bundleworkshop/MainActivity;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->versionName(Lcom/skyport/bundleworkshop/MainActivity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Z
    .locals 1

    sget-boolean v0, Lcom/skyport/bundleworkshop/SfUi;->immersive:Z

    return v0
.end method

.method static synthetic access$300(Lcom/skyport/bundleworkshop/MainActivity;)V
    .locals 0

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->offerCrashReport(Lcom/skyport/bundleworkshop/MainActivity;)V

    return-void
.end method

.method static synthetic access$400(Lcom/skyport/bundleworkshop/MainActivity;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/skyport/bundleworkshop/SfUi;->openWork(Lcom/skyport/bundleworkshop/MainActivity;I)V

    return-void
.end method

.method static synthetic access$500(Lcom/skyport/bundleworkshop/MainActivity;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/skyport/bundleworkshop/SfUi;->applyTheme(Lcom/skyport/bundleworkshop/MainActivity;I)V

    return-void
.end method

.method static synthetic access$600()[I
    .locals 1

    sget-object v0, Lcom/skyport/bundleworkshop/SfUi;->LANG_SLOT:[I

    return-object v0
.end method

.method static synthetic access$700(Lcom/skyport/bundleworkshop/MainActivity;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/skyport/bundleworkshop/SfUi;->applyLanguage(Lcom/skyport/bundleworkshop/MainActivity;I)V

    return-void
.end method

.method static synthetic access$800()I
    .locals 1

    sget v0, Lcom/skyport/bundleworkshop/SfUi;->page:I

    return v0
.end method

.method static synthetic access$802(I)I
    .locals 0

    sput p0, Lcom/skyport/bundleworkshop/SfUi;->page:I

    return p0
.end method

.method static synthetic access$900(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/view/View;
    .locals 0

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->pageShell(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static activityOf(Landroid/content/Context;)Lcom/skyport/bundleworkshop/MainActivity;
    .locals 1

    nop

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    instance-of v0, p0, Lcom/skyport/bundleworkshop/MainActivity;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/skyport/bundleworkshop/MainActivity;

    return-object p0

    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static addBlock(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static addCard(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43280000    # 168.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static applyLanguage(Lcom/skyport/bundleworkshop/MainActivity;I)V
    .locals 2

    iget-boolean v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->k:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->g:I

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iput p1, p0, Lcom/skyport/bundleworkshop/MainActivity;->g:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/skyport/bundleworkshop/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lang"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->f()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static applyTheme(Lcom/skyport/bundleworkshop/MainActivity;I)V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/skyport/bundleworkshop/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sf_theme"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->palette(Lcom/skyport/bundleworkshop/MainActivity;)V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->chrome(Lcom/skyport/bundleworkshop/MainActivity;)V

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->f()V

    return-void
.end method

.method private static bigCard(Lcom/skyport/bundleworkshop/MainActivity;ZLjava/lang/String;Ljava/lang/String;II)Landroid/view/View;
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p2

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x42000000    # 32.0f

    const v5, -0xf5f5f6

    const v6, -0x2002c5

    const/4 v7, 0x0

    if-eqz p1, :cond_0

    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, -0x140096

    filled-new-array {v10, v6}, [I

    move-result-object v10

    invoke-direct {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-static {p0, v4}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v8, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v2, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    nop

    nop

    const v4, -0x4cf5f5f6

    move v8, v4

    move v4, v5

    goto :goto_0

    :cond_0
    new-instance v8, Lcom/skyport/bundleworkshop/SfGlass;

    invoke-static {p0, v4}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    int-to-float v4, v4

    invoke-static {p0, v3}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v9

    int-to-float v9, v9

    iget-boolean v10, v0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    invoke-direct {v8, v4, v9, v10, v7}, Lcom/skyport/bundleworkshop/SfGlass;-><init>(FFZI)V

    invoke-virtual {v2, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v4, v0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    iget v8, v0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    :goto_0
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v11, 0x41b00000    # 22.0f

    invoke-static {p0, v11}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v12

    const/high16 v13, 0x41a00000    # 20.0f

    invoke-static {p0, v13}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v14

    invoke-static {p0, v11}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v11

    invoke-static {p0, v13}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v13

    invoke-virtual {v9, v12, v14, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v11, "sans-serif-light"

    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v11

    const/high16 v12, 0x42180000    # 38.0f

    invoke-static {p0, v1, v12, v4, v11}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v11, v12, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x41500000    # 13.0f

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    move-object/from16 v11, p3

    invoke-static {p0, v11, v3, v8, v4}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x428c0000    # 70.0f

    invoke-static {p0, v4}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    invoke-virtual {v3, v7, v7, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v9, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz p1, :cond_1

    move v8, v5

    goto :goto_1

    :cond_1
    move v8, v6

    :goto_1
    invoke-virtual {v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    move/from16 v8, p4

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    if-eqz p1, :cond_2

    move v5, v6

    :cond_2
    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v4, v5, v6}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {p0, v6}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v8

    invoke-static {p0, v6}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    const/16 v9, 0x11

    invoke-direct {v5, v8, v6, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x42480000    # 50.0f

    invoke-static {p0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    invoke-static {p0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v5

    const v8, 0x800035

    invoke-direct {v4, v6, v5, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {p0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    invoke-static {p0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v5

    invoke-virtual {v4, v7, v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v10}, Landroid/widget/FrameLayout;->setClickable(Z)V

    new-instance v1, Lcom/skyport/bundleworkshop/SfUi$7;

    move/from16 v3, p5

    invoke-direct {v1, p0, v3}, Lcom/skyport/bundleworkshop/SfUi$7;-><init>(Lcom/skyport/bundleworkshop/MainActivity;I)V

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v2}, Lcom/skyport/bundleworkshop/SfUi;->press(Landroid/view/View;)V

    return-object v2
.end method

.method public static check(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/CheckBox;)V
    .locals 3

    new-instance v0, Landroid/content/res/ColorStateList;

    const v1, 0x10100a0

    filled-new-array {v1}, [I

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [I

    filled-new-array {v1, v2}, [[I

    move-result-object v1

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->tint(Lcom/skyport/bundleworkshop/MainActivity;)I

    move-result v2

    iget p0, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    filled-new-array {v2, p0}, [I

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private static chrome(Lcom/skyport/bundleworkshop/MainActivity;)V
    .locals 2

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->u0:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->u0:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-boolean p0, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 p0, 0x2010

    :goto_0
    invoke-virtual {v0, p0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private static confirmExit(Lcom/skyport/bundleworkshop/MainActivity;)V
    .locals 11

    sget-object v0, Lcom/skyport/bundleworkshop/SfUi;->exitDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/skyport/bundleworkshop/SfUi;->exitDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v1

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {p0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v1, "\u0412\u044b\u0439\u0442\u0438 \u0438\u0437 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f?"

    const-string v3, "Keluar dari aplikasi?"

    const-string v4, "Exit the application?"

    invoke-static {p0, v4, v1, v3}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    const-string v4, "sans-serif-medium"

    const/4 v6, 0x0

    invoke-static {v4, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-static {p0, v1, v5, v3, v4}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u0412\u044b \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u044c\u043d\u043e \u0445\u043e\u0442\u0438\u0442\u0435 \u0437\u0430\u043a\u0440\u044b\u0442\u044c SF2 TOOLS?"

    const-string v3, "Apakah Anda yakin ingin menutup SF2 TOOLS?"

    const-string v4, "Are you sure you want to close SF2 TOOLS?"

    invoke-static {p0, v4, v1, v3}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p0, v1, v5, v3, v4}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {p0, v7}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {p0, v4}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v4, "Batal"

    const-string v5, "Cancel"

    invoke-static {p0, v5, v3, v4}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/skyport/bundleworkshop/MainActivity;->w0:I

    iget v5, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    invoke-static {p0, v3, v4, v5}, Lcom/skyport/bundleworkshop/SfUi;->dialogButton(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/skyport/bundleworkshop/SfUi$3;

    invoke-direct {v4, v0}, Lcom/skyport/bundleworkshop/SfUi$3;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v4, "\u0412\u044b\u0439\u0442\u0438"

    const-string v5, "Keluar"

    const-string v7, "Exit"

    invoke-static {p0, v7, v4, v5}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, -0x2002c5

    const v7, -0xf5f5f6

    invoke-static {p0, v4, v5, v7}, Lcom/skyport/bundleworkshop/SfUi;->dialogButton(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Lcom/skyport/bundleworkshop/SfUi$4;

    invoke-direct {v5, v0, p0}, Lcom/skyport/bundleworkshop/SfUi$4;-><init>(Landroid/app/Dialog;Lcom/skyport/bundleworkshop/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42400000    # 48.0f

    invoke-static {p0, v7}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {p0, v8}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v7}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v7

    invoke-direct {v10, v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {p0, v8}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    iput v6, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->glass(Landroid/content/Context;Landroid/view/Window;)V

    sput-object v0, Lcom/skyport/bundleworkshop/SfUi;->exitDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static crashFile(Lcom/skyport/bundleworkshop/MainActivity;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "last_crash.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static create(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    .locals 2

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/skyport/bundleworkshop/SfUi;->glass(Landroid/content/Context;Landroid/view/Window;)V

    return-object p0
.end method

.method private static dialogButton(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {p0, p1, v1, p3, v0}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    const/16 p3, 0x11

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x41c00000    # 24.0f

    invoke-static {p0, p2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p3, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/skyport/bundleworkshop/SfUi;->press(Landroid/view/View;)V

    return-object p1
.end method

.method private static dp(Lcom/skyport/bundleworkshop/MainActivity;F)I
    .locals 0

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static glass(Landroid/content/Context;Landroid/view/Window;)V
    .locals 0

    :try_start_0
    invoke-static {p0, p1}, Lcom/skyport/bundleworkshop/SfUi;->glassUnsafe(Landroid/content/Context;Landroid/view/Window;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static glassCard(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/widget/LinearLayout;
    .locals 6

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Lcom/skyport/bundleworkshop/SfGlass;

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v3}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v3

    int-to-float v3, v3

    iget-boolean v4, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/skyport/bundleworkshop/SfGlass;-><init>(FFZI)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    invoke-virtual {v0, v2, v3, v4, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private static glassOval(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->glassOvalShape(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private static glassOvalShape(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    iget-boolean v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    if-eqz v1, :cond_0

    const v1, 0x24ffffff

    goto :goto_0

    :cond_0
    const v1, -0x4c000001

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v1

    iget-boolean p0, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    if-eqz p0, :cond_1

    const p0, 0x33ffffff

    goto :goto_1

    :cond_1
    const/4 p0, -0x1

    :goto_1
    invoke-virtual {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private static glassUnsafe(Landroid/content/Context;Landroid/view/Window;)V
    .locals 6

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->activityOf(Landroid/content/Context;)Lcom/skyport/bundleworkshop/MainActivity;

    move-result-object p0

    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_8

    :cond_0
    nop

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    :try_start_0
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/skyport/bundleworkshop/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->isCrossWindowBlurEnabled()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    nop

    :cond_1
    :goto_0
    iget-boolean v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    if-eqz v0, :cond_4

    if-eqz v2, :cond_2

    const v0, -0x47d9d7dc

    goto :goto_1

    :cond_2
    const v0, -0xdd9d7dc

    :goto_1
    if-eqz v2, :cond_3

    const v1, -0x47f0ebfb

    goto :goto_2

    :cond_3
    const v1, -0xdf0ebfb

    :goto_2
    const v3, 0x40ffffff    # 7.9999995f

    goto :goto_5

    :cond_4
    if-eqz v2, :cond_5

    const v0, -0x33000001    # -1.3421772E8f

    goto :goto_3

    :cond_5
    const v0, -0x8000001

    :goto_3
    if-eqz v2, :cond_6

    const v1, -0x470e0926

    goto :goto_4

    :cond_6
    const v1, -0x80e0926

    :goto_4
    const v3, 0x55ffffff    # 3.518437E13f

    :goto_5
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-direct {v4, v5, v0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v0, 0x41e00000    # 28.0f

    invoke-static {p0, v0}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v4, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v0

    invoke-virtual {v4, v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p1, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz v2, :cond_7

    const v0, 0x3e6147ae    # 0.22f

    goto :goto_6

    :cond_7
    const/high16 v0, 0x3f000000    # 0.5f

    :goto_6
    invoke-virtual {p1, v0}, Landroid/view/Window;->setDimAmount(F)V

    if-eqz v2, :cond_8

    const/high16 v0, 0x41f00000    # 30.0f

    :try_start_1
    invoke-static {p0, v0}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundBlurRadius(I)V

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setBlurBehindRadius(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    :cond_8
    :goto_7
    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v1

    sub-int/2addr v0, v1

    const/high16 v1, 0x43d20000    # 420.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, -0x2

    invoke-virtual {p1, p0, v0}, Landroid/view/Window;->setLayout(II)V

    return-void

    :cond_9
    :goto_8
    return-void
.end method

.method private static hideBars(Lcom/skyport/bundleworkshop/MainActivity;)V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/skyport/bundleworkshop/SfUi;->immersive:Z

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private static home(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V
    .locals 14

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->glassOval(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v3, 0x7f010003

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-static {p0, v4}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    const/16 v6, 0x11

    invoke-direct {v3, v5, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42380000    # 46.0f

    invoke-static {p0, v3}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    const-string v3, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    const-string v5, "SF2 TOOLS"

    const/high16 v7, 0x41700000    # 15.0f

    invoke-static {p0, v5, v7, v2, v3}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const-string v5, "Shadow Fight 2"

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {p0, v5, v7, v2, v3}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v7}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u0427\u0442\u043e \u0432\u044b \u0445\u043e\u0442\u0438\u0442\u0435 \u0441\u0434\u0435\u043b\u0430\u0442\u044c?"

    const-string v1, "Apa yang ingin Anda lakukan?"

    const-string v5, "What would you like to do?"

    invoke-static {p0, v5, v0, v1}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    const-string v5, "sans-serif-light"

    invoke-static {v5, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    const/high16 v8, 0x42080000    # 34.0f

    invoke-static {p0, v0, v8, v1, v5}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const v5, 0x3f733333    # 0.95f

    invoke-virtual {v0, v1, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v8}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {p0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    const-string v0, "Open"

    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c"

    const-string v5, "Buka"

    invoke-static {p0, v0, v1, v5}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v0, "Browse and edit existing bundles"

    const-string v1, "\u041f\u0440\u043e\u0441\u043c\u043e\u0442\u0440 \u0438 \u0440\u0435\u0434\u0430\u043a\u0442\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0435 \u0433\u043e\u0442\u043e\u0432\u044b\u0445 \u0431\u0430\u043d\u0434\u043b\u043e\u0432"

    const-string v5, "Jelajahi dan edit bundle yang sudah ada"

    invoke-static {p0, v0, v1, v5}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v9, 0x1

    const v12, 0x7f010007

    const/4 v13, 0x0

    move-object v8, p0

    invoke-static/range {v8 .. v13}, Lcom/skyport/bundleworkshop/SfUi;->bigCard(Lcom/skyport/bundleworkshop/MainActivity;ZLjava/lang/String;Ljava/lang/String;II)Landroid/view/View;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/skyport/bundleworkshop/SfUi;->addCard(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V

    nop

    const-string v0, "Create"

    const-string v1, "\u0421\u043e\u0437\u0434\u0430\u0442\u044c"

    const-string v5, "Buat"

    invoke-static {p0, v0, v1, v5}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v0, "Build a new bundle from your files"

    const-string v1, "\u0421\u0431\u043e\u0440\u043a\u0430 \u043d\u043e\u0432\u043e\u0433\u043e \u0431\u0430\u043d\u0434\u043b\u0430 \u0438\u0437 \u0432\u0430\u0448\u0438\u0445 \u0444\u0430\u0439\u043b\u043e\u0432"

    const-string v5, "Buat bundle baru dari file Anda"

    invoke-static {p0, v0, v1, v5}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v9, 0x0

    const v12, 0x7f010008

    const/4 v13, 0x1

    invoke-static/range {v8 .. v13}, Lcom/skyport/bundleworkshop/SfUi;->bigCard(Lcom/skyport/bundleworkshop/MainActivity;ZLjava/lang/String;Ljava/lang/String;II)Landroid/view/View;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/skyport/bundleworkshop/SfUi;->addCard(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u0412\u0441\u044f \u043e\u0431\u0440\u0430\u0431\u043e\u0442\u043a\u0430 \u0432\u044b\u043f\u043e\u043b\u043d\u044f\u0435\u0442\u0441\u044f \u043e\u0444\u043b\u0430\u0439\u043d, \u043d\u0430 \u0432\u0430\u0448\u0435\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435"

    const-string v1, "Seluruh proses berjalan offline di perangkat Anda"

    const-string v4, "All processing is done offline, on your device"

    invoke-static {p0, v4, v0, v1}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v0, v7, v1, v4}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static installCrashReporter(Lcom/skyport/bundleworkshop/MainActivity;)V
    .locals 3

    sget-boolean v0, Lcom/skyport/bundleworkshop/SfUi;->crashHooked:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/skyport/bundleworkshop/SfUi;->crashHooked:Z

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->crashFile(Lcom/skyport/bundleworkshop/MainActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    new-instance v2, Lcom/skyport/bundleworkshop/SfUi$1;

    invoke-direct {v2, p0, v0, v1}, Lcom/skyport/bundleworkshop/SfUi$1;-><init>(Lcom/skyport/bundleworkshop/MainActivity;Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v2}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method private static label(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    iget v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p0

    const p1, 0x3d23d70a    # 0.04f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    return-object p0
.end method

.method private static linkRow(Lcom/skyport/bundleworkshop/MainActivity;IZLjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v5, Lcom/skyport/bundleworkshop/SfGlass;

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-static {v0, v6}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v0, v7}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v8

    int-to-float v8, v8

    iget-boolean v9, v0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    const/4 v10, 0x0

    invoke-direct {v5, v6, v8, v9, v10}, Lcom/skyport/bundleworkshop/SfGlass;-><init>(FFZI)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    invoke-static {v0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v8

    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v0, v9}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v11

    invoke-static {v0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v12

    invoke-virtual {v4, v6, v8, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v11, 0x1

    invoke-virtual {v8, v11}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz p2, :cond_0

    const v12, -0x2002c5

    goto :goto_0

    :cond_0
    iget-boolean v12, v0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    if-eqz v12, :cond_1

    const v12, 0x24ffffff

    goto :goto_0

    :cond_1
    const/high16 v12, 0x14000000

    :goto_0
    invoke-virtual {v8, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v6, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    move/from16 v12, p1

    invoke-virtual {v8, v12}, Landroid/widget/ImageView;->setImageResource(I)V

    if-eqz p2, :cond_2

    const v12, -0xf5f5f6

    goto :goto_1

    :cond_2
    iget v12, v0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    :goto_1
    sget-object v13, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v8, v12, v13}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x41b00000    # 22.0f

    invoke-static {v0, v13}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v14

    invoke-static {v0, v13}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v15

    const/16 v13, 0x11

    invoke-direct {v12, v14, v15, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v6, v8, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42380000    # 46.0f

    invoke-static {v0, v12}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v13

    invoke-static {v0, v12}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v12

    invoke-direct {v8, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v8, v0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    const-string v12, "sans-serif-medium"

    invoke-static {v12, v10}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-static {v0, v1, v9, v8, v12}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v8, v0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v0, v2, v12, v8, v9}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v10, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v5

    iput v5, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    if-nez v3, :cond_3

    return-object v4

    :cond_3
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v2, 0x7f01000d

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    iget v2, v0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v5}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {v0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    invoke-static {v0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v0

    invoke-direct {v2, v6, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v4}, Lcom/skyport/bundleworkshop/SfUi;->press(Landroid/view/View;)V

    return-object v4
.end method

.method private static nav(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/view/View;
    .locals 15

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v1, Lcom/skyport/bundleworkshop/SfGlass;

    const/high16 v2, 0x42200000    # 40.0f

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v3}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    int-to-float v4, v4

    iget-boolean v5, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    iget-boolean v6, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    if-eqz v6, :cond_0

    const v6, -0x19f0f0f1

    goto :goto_0

    :cond_0
    const v6, -0x1909090a

    :goto_0
    invoke-direct {v1, v2, v4, v5, v6}, Lcom/skyport/bundleworkshop/SfGlass;-><init>(FFZI)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v1, 0x7f010005

    const v2, 0x7f010006

    const v4, 0x7f010004

    filled-new-array {v4, v1, v2}, [I

    move-result-object v1

    nop

    const-string v2, "Home"

    const-string v4, "\u0413\u043b\u0430\u0432\u043d\u0430\u044f"

    const-string v5, "Beranda"

    invoke-static {p0, v2, v4, v5}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "Settings"

    const-string v5, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    const-string v6, "Pengaturan"

    invoke-static {p0, v4, v5, v6}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "About"

    const-string v6, "\u041e \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438"

    const-string v7, "Tentang"

    invoke-static {p0, v5, v6, v7}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    move v5, v4

    :goto_1
    const/4 v6, 0x3

    if-ge v5, v6, :cond_5

    nop

    sget v6, Lcom/skyport/bundleworkshop/SfUi;->page:I

    const/4 v7, 0x1

    if-ne v6, v5, :cond_1

    move v6, v7

    goto :goto_2

    :cond_1
    move v6, v4

    :goto_2
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v9, 0x11

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    aget v11, v1, v5

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    const v11, -0xf5f5f6

    if-eqz v6, :cond_2

    move v12, v11

    goto :goto_3

    :cond_2
    iget v12, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    :goto_3
    sget-object v13, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v10, v12, v13}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41c00000    # 24.0f

    invoke-static {p0, v13}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v14

    invoke-static {p0, v13}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v13

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v10, 0x42600000    # 56.0f

    if-eqz v6, :cond_3

    const v6, -0x2002c5

    invoke-virtual {v9, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-static {p0, v6}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v9, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    aget-object v6, v2, v5

    const-string v12, "sans-serif-medium"

    invoke-static {v12, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    const/high16 v13, 0x41700000    # 15.0f

    invoke-static {p0, v6, v13, v11, v12}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {p0, v12}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v8, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v10}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v10

    invoke-direct {v6, v4, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_5

    :cond_3
    invoke-virtual {v9, v7}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    iget-boolean v6, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    if-eqz v6, :cond_4

    const v6, 0x1fffffff

    goto :goto_4

    :cond_4
    const/high16 v6, 0x14000000

    :goto_4
    invoke-virtual {v9, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v10}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v11

    invoke-static {p0, v10}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v10

    invoke-direct {v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    :goto_5
    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {p0, v10}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v11

    invoke-static {p0, v10}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v10

    invoke-virtual {v6, v11, v4, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    aget-object v9, v2, v5

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setClickable(Z)V

    new-instance v7, Lcom/skyport/bundleworkshop/SfUi$13;

    invoke-direct {v7, v5, p0}, Lcom/skyport/bundleworkshop/SfUi$13;-><init>(ILcom/skyport/bundleworkshop/MainActivity;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v8}, Lcom/skyport/bundleworkshop/SfUi;->press(Landroid/view/View;)V

    invoke-virtual {v0, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_5
    return-object v0
.end method

.method private static offerCrashReport(Lcom/skyport/bundleworkshop/MainActivity;)V
    .locals 6

    :try_start_0
    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->crashFile(Lcom/skyport/bundleworkshop/MainActivity;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x1000

    new-array v3, v3, [B

    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    const/4 v5, 0x0

    if-lez v4, :cond_1

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const-string v0, "UTF-8"

    invoke-virtual {v2, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x384

    if-le v1, v2, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, v0

    :goto_1
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "The app closed unexpectedly"

    const-string v4, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043d\u0435\u043e\u0436\u0438\u0434\u0430\u043d\u043d\u043e \u0437\u0430\u043a\u0440\u044b\u043b\u043e\u0441\u044c"

    const-string v5, "Aplikasi berhenti tiba-tiba"

    invoke-static {p0, v3, v4, v5}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "Close"

    const-string v3, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const-string v4, "Tutup"

    invoke-static {p0, v1, v3, v4}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v1, "Copy report"

    const-string v3, "\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043e\u0442\u0447\u0451\u0442"

    const-string v4, "Salin laporan"

    invoke-static {p0, v1, v3, v4}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/skyport/bundleworkshop/SfUi$2;

    invoke-direct {v3, p0, v0}, Lcom/skyport/bundleworkshop/SfUi$2;-><init>(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-static {v2}, Lcom/skyport/bundleworkshop/SfUi;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    :goto_2
    return-void
.end method

.method public static onBack(Lcom/skyport/bundleworkshop/MainActivity;)Z
    .locals 4

    sget-boolean v0, Lcom/skyport/bundleworkshop/SfUi;->immersive:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    sget v0, Lcom/skyport/bundleworkshop/SfUi;->page:I

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne v0, v2, :cond_2

    iget-boolean v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->k:Z

    if-eqz v0, :cond_1

    return v3

    :cond_1
    sput v3, Lcom/skyport/bundleworkshop/SfUi;->page:I

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->f()V

    return v1

    :cond_2
    sget v0, Lcom/skyport/bundleworkshop/SfUi;->page:I

    if-eqz v0, :cond_3

    sput v3, Lcom/skyport/bundleworkshop/SfUi;->page:I

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->pageShell(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/skyport/bundleworkshop/MainActivity;->setContentView(Landroid/view/View;)V

    return v1

    :cond_3
    iget-boolean v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->k:Z

    if-nez v0, :cond_4

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->confirmExit(Lcom/skyport/bundleworkshop/MainActivity;)V

    return v1

    :cond_4
    return v3
.end method

.method private static openWork(Lcom/skyport/bundleworkshop/MainActivity;I)V
    .locals 1

    iget-boolean v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x3

    sput v0, Lcom/skyport/bundleworkshop/SfUi;->page:I

    iget v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->h:I

    if-eq v0, p1, :cond_1

    invoke-virtual {p0, p1}, Lcom/skyport/bundleworkshop/MainActivity;->v0(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->f()V

    :goto_0
    return-void
.end method

.method public static pad(Lcom/skyport/bundleworkshop/MainActivity;Landroid/view/View;)V
    .locals 4

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p0, v0}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v2

    invoke-static {p0, v0}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v0

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    invoke-virtual {p1, v1, v2, v0, p0}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method private static pageShell(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/view/View;
    .locals 10

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/skyport/bundleworkshop/SfBg;

    iget-boolean v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    invoke-direct {v1, v2}, Lcom/skyport/bundleworkshop/SfBg;-><init>(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {p0, v6}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v7

    const/high16 v8, 0x41b00000    # 22.0f

    invoke-static {p0, v8}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v8

    invoke-static {p0, v6}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v6

    const/high16 v9, 0x42e00000    # 112.0f

    invoke-static {p0, v9}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v9

    invoke-virtual {v5, v7, v8, v6, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    sget v6, Lcom/skyport/bundleworkshop/SfUi;->page:I

    if-ne v6, v2, :cond_0

    invoke-static {p0, v5}, Lcom/skyport/bundleworkshop/SfUi;->settings(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V

    goto :goto_0

    :cond_0
    sget v2, Lcom/skyport/bundleworkshop/SfUi;->page:I

    if-ne v2, v4, :cond_1

    invoke-static {p0, v5}, Lcom/skyport/bundleworkshop/SfUi;->about(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, v5}, Lcom/skyport/bundleworkshop/SfUi;->home(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V

    :goto_0
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v2, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x50

    invoke-direct {v1, v4, v6, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v2

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p0, v5}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v5

    invoke-virtual {v1, v4, v3, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->nav(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static palette(Lcom/skyport/bundleworkshop/MainActivity;)V
    .locals 6

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/skyport/bundleworkshop/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "sf_theme"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v3, 0x10

    if-eq v1, v3, :cond_2

    move v0, v2

    :cond_2
    :goto_0
    iput-boolean v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    if-eqz v0, :cond_3

    const v1, 0x103022e

    goto :goto_1

    :cond_3
    const v1, 0x1030241

    :goto_1
    invoke-virtual {p0, v1}, Lcom/skyport/bundleworkshop/MainActivity;->setTheme(I)V

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz v0, :cond_4

    const-string v3, "SfOverlayDark"

    goto :goto_2

    :cond_4
    const-string v3, "SfOverlayLight"

    :goto_2
    const-string v4, "style"

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_5
    const v1, -0xf5f5f6

    if-eqz v0, :cond_6

    iput v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->u0:I

    const v0, -0xe8e8e9

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->v0:I

    const v0, -0xddddde

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->w0:I

    const v0, -0xcbcbcc

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->x0:I

    const v0, -0xd0d0e

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    const v0, -0x656566

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    goto :goto_3

    :cond_6
    const v0, -0x121213

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->u0:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->v0:I

    const v0, -0xb0b0c

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->w0:I

    const v0, -0x29292a

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->x0:I

    const v0, -0xefeff0

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    const v0, -0x99999a

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->z0:I

    :goto_3
    const v0, -0x2002c5

    iput v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->A0:I

    iput v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->B0:I

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    iget v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->u0:I

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->installCrashReporter(Lcom/skyport/bundleworkshop/MainActivity;)V

    return-void
.end method

.method private static press(Landroid/view/View;)V
    .locals 1

    new-instance v0, Lcom/skyport/bundleworkshop/SfUi$14;

    invoke-direct {v0}, Lcom/skyport/bundleworkshop/SfUi$14;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public static progress(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/ProgressBar;)V
    .locals 0

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->tint(Lcom/skyport/bundleworkshop/MainActivity;)I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private static roundButton(Lcom/skyport/bundleworkshop/MainActivity;II)Landroid/widget/FrameLayout;
    .locals 3

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->glassOvalShape(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object p1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, p2, p1}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p2, 0x41b00000    # 22.0f

    invoke-static {p0, p2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v2

    invoke-static {p0, p2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    const/16 p2, 0x11

    invoke-direct {p1, v2, p0, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setClickable(Z)V

    invoke-static {v0}, Lcom/skyport/bundleworkshop/SfUi;->press(Landroid/view/View;)V

    return-object v0
.end method

.method public static seek(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/SeekBar;)V
    .locals 1

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->tint(Lcom/skyport/bundleworkshop/MainActivity;)I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    iget p0, p0, Lcom/skyport/bundleworkshop/MainActivity;->x0:I

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private static segmented(Lcom/skyport/bundleworkshop/MainActivity;[Ljava/lang/String;ILcom/skyport/bundleworkshop/SfUi$Pick;)Landroid/view/View;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/skyport/bundleworkshop/SfGlass;

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v3}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    int-to-float v4, v4

    iget-boolean v5, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    const/4 v6, 0x0

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/skyport/bundleworkshop/SfGlass;-><init>(FFZI)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v5

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v1

    invoke-virtual {v0, v2, v4, v5, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move v1, v6

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_3

    nop

    const/4 v2, 0x1

    if-ne v1, p2, :cond_0

    move v4, v2

    goto :goto_1

    :cond_0
    move v4, v6

    :goto_1
    aget-object v5, p1, v1

    if-eqz v4, :cond_1

    const v7, -0xf5f5f6

    goto :goto_2

    :cond_1
    iget v7, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    :goto_2
    const-string v8, "sans-serif-medium"

    invoke-static {v8, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {p0, v5, v9, v7, v8}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    const/16 v7, 0x11

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    if-eqz v4, :cond_2

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v7, -0x2002c5

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-static {p0, v7}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setClickable(Z)V

    new-instance v2, Lcom/skyport/bundleworkshop/SfUi$10;

    invoke-direct {v2, p3, v1}, Lcom/skyport/bundleworkshop/SfUi$10;-><init>(Lcom/skyport/bundleworkshop/SfUi$Pick;I)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-static {p0, v4}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v4

    invoke-direct {v2, v6, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 p3, -0x2

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41400000    # 12.0f

    invoke-static {p0, p2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static setContent(Lcom/skyport/bundleworkshop/MainActivity;Landroid/view/View;)V
    .locals 2

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->showBars(Lcom/skyport/bundleworkshop/MainActivity;)V

    sget v0, Lcom/skyport/bundleworkshop/SfUi;->page:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    invoke-static {p0, p1}, Lcom/skyport/bundleworkshop/SfUi;->workShell(Lcom/skyport/bundleworkshop/MainActivity;Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/skyport/bundleworkshop/MainActivity;->setContentView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->pageShell(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/skyport/bundleworkshop/MainActivity;->setContentView(Landroid/view/View;)V

    :goto_0
    return-void
.end method

.method private static settings(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V
    .locals 6

    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    const-string v1, "Pengaturan"

    const-string v2, "Settings"

    invoke-static {p0, v2, v0, v1}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/skyport/bundleworkshop/SfUi;->title(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->glassCard(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u041e\u0444\u043e\u0440\u043c\u043b\u0435\u043d\u0438\u0435"

    const-string v2, "Tampilan"

    const-string v3, "Appearance"

    invoke-static {p0, v3, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->label(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    const-string v1, "System"

    const-string v2, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v3, "Sistem"

    invoke-static {p0, v1, v2, v3}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Light"

    const-string v3, "\u0421\u0432\u0435\u0442\u043b\u0430\u044f"

    const-string v4, "Terang"

    invoke-static {p0, v2, v3, v4}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Dark"

    const-string v4, "\u0422\u0451\u043c\u043d\u0430\u044f"

    const-string v5, "Gelap"

    invoke-static {p0, v3, v4, v5}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/skyport/bundleworkshop/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "sf_theme"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    new-instance v4, Lcom/skyport/bundleworkshop/SfUi$8;

    invoke-direct {v4, p0}, Lcom/skyport/bundleworkshop/SfUi$8;-><init>(Lcom/skyport/bundleworkshop/MainActivity;)V

    invoke-static {p0, v1, v3, v4}, Lcom/skyport/bundleworkshop/SfUi;->segmented(Lcom/skyport/bundleworkshop/MainActivity;[Ljava/lang/String;ILcom/skyport/bundleworkshop/SfUi$Pick;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, p1, v0}, Lcom/skyport/bundleworkshop/SfUi;->addBlock(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->glassCard(Lcom/skyport/bundleworkshop/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u042f\u0437\u044b\u043a"

    const-string v3, "Bahasa"

    const-string v4, "Language"

    invoke-static {p0, v4, v1, v3}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->label(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Indonesia"

    const-string v3, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    const-string v4, "English"

    filled-new-array {v4, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcom/skyport/bundleworkshop/SfUi;->LANG_SLOT:[I

    array-length v3, v3

    iget v4, p0, Lcom/skyport/bundleworkshop/MainActivity;->g:I

    if-le v3, v4, :cond_0

    iget v2, p0, Lcom/skyport/bundleworkshop/MainActivity;->g:I

    invoke-static {v2}, Lcom/skyport/bundleworkshop/SfUi;->slotToIndex(I)I

    move-result v2

    :cond_0
    new-instance v3, Lcom/skyport/bundleworkshop/SfUi$9;

    invoke-direct {v3, p0}, Lcom/skyport/bundleworkshop/SfUi$9;-><init>(Lcom/skyport/bundleworkshop/MainActivity;)V

    invoke-static {p0, v1, v2, v3}, Lcom/skyport/bundleworkshop/SfUi;->segmented(Lcom/skyport/bundleworkshop/MainActivity;[Ljava/lang/String;ILcom/skyport/bundleworkshop/SfUi$Pick;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, p1, v0}, Lcom/skyport/bundleworkshop/SfUi;->addBlock(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V

    return-void
.end method

.method public static show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    .locals 2

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/skyport/bundleworkshop/SfUi;->glass(Landroid/content/Context;Landroid/view/Window;)V

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-object p0
.end method

.method private static showBars(Lcom/skyport/bundleworkshop/MainActivity;)V
    .locals 3

    sget-boolean v0, Lcom/skyport/bundleworkshop/SfUi;->immersive:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/skyport/bundleworkshop/SfUi;->immersive:Z

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->chrome(Lcom/skyport/bundleworkshop/MainActivity;)V

    return-void
.end method

.method private static slotToIndex(I)I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/skyport/bundleworkshop/SfUi;->LANG_SLOT:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    sget-object v2, Lcom/skyport/bundleworkshop/SfUi;->LANG_SLOT:[I

    aget v2, v2, v1

    if-ne v2, p0, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static splash(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V
    .locals 1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-static {p0}, Lcom/skyport/bundleworkshop/SfUi;->hideBars(Lcom/skyport/bundleworkshop/MainActivity;)V

    new-instance v0, Lcom/skyport/bundleworkshop/SfUi$6;

    invoke-direct {v0, p0}, Lcom/skyport/bundleworkshop/SfUi$6;-><init>(Lcom/skyport/bundleworkshop/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    iget v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->g:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move-object p1, p2

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/skyport/bundleworkshop/MainActivity;->g:I

    const/4 p2, 0x2

    if-ne p0, p2, :cond_1

    move-object p1, p3

    :cond_1
    :goto_0
    return-object p1
.end method

.method private static text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private static tint(Lcom/skyport/bundleworkshop/MainActivity;)I
    .locals 0

    iget-boolean p0, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    if-eqz p0, :cond_0

    const p0, -0x2002c5

    goto :goto_0

    :cond_0
    const p0, -0x816c00

    :goto_0
    return p0
.end method

.method private static title(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    iget v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    const-string v1, "sans-serif-light"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v3, 0x42080000    # 34.0f

    invoke-static {p0, p1, v3, v0, v1}, Lcom/skyport/bundleworkshop/SfUi;->text(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v0

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {p0, v1}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    invoke-virtual {p1, v2, v0, v2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private static versionName(Lcom/skyport/bundleworkshop/MainActivity;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/skyport/bundleworkshop/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p0

    :goto_0
    return-object v0

    :catch_0
    move-exception p0

    return-object v0
.end method

.method public static workHeader(Lcom/skyport/bundleworkshop/MainActivity;Landroid/widget/LinearLayout;)V
    .locals 4

    const v0, 0x7f01000e

    iget v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->y0:I

    invoke-static {p0, v0, v1}, Lcom/skyport/bundleworkshop/SfUi;->roundButton(Lcom/skyport/bundleworkshop/MainActivity;II)Landroid/widget/FrameLayout;

    move-result-object v0

    const-string v1, "\u041d\u0430\u0437\u0430\u0434"

    const-string v2, "Kembali"

    const-string v3, "Back"

    invoke-static {p0, v3, v1, v2}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/skyport/bundleworkshop/SfUi$5;

    invoke-direct {v1, p0}, Lcom/skyport/bundleworkshop/SfUi$5;-><init>(Lcom/skyport/bundleworkshop/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42300000    # 44.0f

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/skyport/bundleworkshop/SfUi;->dp(Lcom/skyport/bundleworkshop/MainActivity;F)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/4 p0, 0x0

    invoke-virtual {p1, v0, p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static workShell(Lcom/skyport/bundleworkshop/MainActivity;Landroid/view/View;)Landroid/view/View;
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->E:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/skyport/bundleworkshop/MainActivity;->E:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    :cond_0
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/skyport/bundleworkshop/SfBg;

    iget-boolean p0, p0, Lcom/skyport/bundleworkshop/MainActivity;->t0:Z

    invoke-direct {v1, p0}, Lcom/skyport/bundleworkshop/SfBg;-><init>(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static workTitle(Lcom/skyport/bundleworkshop/MainActivity;)Ljava/lang/String;
    .locals 3

    iget v0, p0, Lcom/skyport/bundleworkshop/MainActivity;->h:I

    if-nez v0, :cond_0

    const-string v0, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c"

    const-string v1, "Buka"

    const-string v2, "Open"

    goto :goto_0

    :cond_0
    const-string v0, "\u0421\u043e\u0437\u0434\u0430\u0442\u044c"

    const-string v1, "Buat"

    const-string v2, "Create"

    :goto_0
    invoke-static {p0, v2, v0, v1}, Lcom/skyport/bundleworkshop/SfUi;->t(Lcom/skyport/bundleworkshop/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
