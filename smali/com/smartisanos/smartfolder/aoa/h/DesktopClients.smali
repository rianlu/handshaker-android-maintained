.class public final Lcom/smartisanos/smartfolder/aoa/h/DesktopClients;
.super Ljava/lang/Object;
.source "DesktopClients.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bind(Landroid/app/Activity;)V
    .locals 2

    .line 13
    const-string v0, "setting_desktop_mac"

    const-string v1, "https://github.com/rianlu/handshaker-mac-maintained"

    invoke-static {p0, v0, v1}, Lcom/smartisanos/smartfolder/aoa/h/DesktopClients;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    const-string v0, "setting_desktop_windows"

    const-string v1, "https://github.com/rianlu/handshaker-windows-maintained"

    invoke-static {p0, v0, v1}, Lcom/smartisanos/smartfolder/aoa/h/DesktopClients;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 18
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 20
    :cond_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_1

    :goto_0
    return-void

    .line 22
    :cond_1
    new-instance v0, Lcom/smartisanos/smartfolder/aoa/h/DesktopClients$1;

    invoke-direct {v0, p2, p0}, Lcom/smartisanos/smartfolder/aoa/h/DesktopClients$1;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
