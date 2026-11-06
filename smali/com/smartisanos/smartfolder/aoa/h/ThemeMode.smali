.class public final Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;
.super Ljava/lang/Object;
.source "ThemeMode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$ApplyBeforeCreate;
    }
.end annotation


# static fields
.field private static final APPLIED_AT:Ljava/lang/String; = "applied_at"

.field public static final DARK:I = 0x2

.field public static final FOLLOW:I = 0x0

.field private static final KEY:Ljava/lang/String; = "mode"

.field public static final LIGHT:I = 0x1

.field private static final PREFS:Ljava/lang/String; = "handshaker_theme"

.field private static sWatching:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->showChooser(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;)I
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->mode(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Landroid/content/Context;I)I
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->label(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Landroid/content/Context;I)V
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->requestSystemMode(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic access$600(Landroid/app/Activity;)V
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->force(Landroid/app/Activity;)V

    return-void
.end method

.method public static apply(Landroid/content/Context;)V
    .locals 7

    .line 33
    instance-of v0, p0, Landroid/app/Application;

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->sWatching:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 34
    sput-boolean v0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->sWatching:Z

    .line 35
    move-object v0, p0

    check-cast v0, Landroid/app/Application;

    new-instance v1, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$ApplyBeforeCreate;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$ApplyBeforeCreate;-><init>(Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 37
    :cond_0
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->mode(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    const/16 v1, 0x20

    goto :goto_0

    :cond_2
    const/16 v1, 0x10

    .line 42
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, 0x30

    if-ne v1, v2, :cond_3

    goto :goto_1

    .line 46
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 47
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "applied_at"

    const-wide/16 v5, 0x0

    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xfa0

    cmp-long v5, v1, v3

    if-gez v5, :cond_4

    :goto_1
    return-void

    .line 50
    :cond_4
    invoke-static {p0, v0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->requestSystemMode(Landroid/content/Context;I)V

    return-void
.end method

.method public static bind(Landroid/app/Activity;)V
    .locals 5

    .line 54
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 55
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 54
    const-string v2, "setting_theme"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 56
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "setting_theme_value"

    .line 57
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 56
    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 62
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v1, :cond_2

    if-nez v0, :cond_1

    goto :goto_0

    .line 66
    :cond_1
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->mode(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v2}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->label(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 67
    new-instance v2, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$1;

    invoke-direct {v2, p0, v1}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$1;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static force(Landroid/app/Activity;)V
    .locals 3

    .line 149
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->mode(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const/16 v0, 0x20

    goto :goto_0

    :cond_1
    const/16 v0, 0x10

    .line 154
    :goto_0
    new-instance v1, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 155
    iget v2, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, 0x30

    if-ne v2, v0, :cond_2

    :goto_1
    return-void

    .line 159
    :cond_2
    iget v2, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, -0x31

    or-int/2addr v0, v2

    iput v0, v1, Landroid/content/res/Configuration;->uiMode:I

    .line 160
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    return-void
.end method

.method private static label(Landroid/content/Context;I)I
    .locals 2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 172
    const-string p1, "settings_theme_dark"

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 173
    const-string p1, "settings_theme_light"

    goto :goto_0

    :cond_1
    const-string p1, "settings_theme_system"

    .line 174
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static mode(Landroid/content/Context;)I
    .locals 2

    .line 164
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "mode"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    return v1

    :cond_0
    return p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 178
    const-string v0, "handshaker_theme"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static requestSystemMode(Landroid/content/Context;I)V
    .locals 2

    .line 130
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 133
    :cond_0
    const-string v0, "uimode"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/UiModeManager;

    if-nez p0, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    .line 145
    :goto_1
    invoke-virtual {p0, v0}, Landroid/app/UiModeManager;->setApplicationNightMode(I)V

    return-void
.end method

.method private static showChooser(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 7

    .line 76
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "layout"

    .line 77
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 76
    const-string v3, "dialog_theme_mode"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 82
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 83
    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(I)V

    .line 84
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 85
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 87
    :cond_1
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->mode(Landroid/content/Context;)I

    move-result v4

    .line 88
    const-string v2, "theme_follow"

    const/4 v3, 0x0

    move-object v5, p0

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->wire(Landroid/app/Dialog;Ljava/lang/String;IILandroid/app/Activity;Landroid/widget/TextView;)V

    .line 89
    const-string v2, "theme_light"

    const/4 v3, 0x1

    invoke-static/range {v1 .. v6}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->wire(Landroid/app/Dialog;Ljava/lang/String;IILandroid/app/Activity;Landroid/widget/TextView;)V

    .line 90
    const-string v2, "theme_dark"

    const/4 v3, 0x2

    invoke-static/range {v1 .. v6}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->wire(Landroid/app/Dialog;Ljava/lang/String;IILandroid/app/Activity;Landroid/widget/TextView;)V

    .line 91
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 92
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 93
    invoke-virtual {v5}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 p1, 0x41c00000    # 24.0f

    mul-float p0, p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 94
    invoke-virtual {v5}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit8 p0, p0, 0x2

    sub-int/2addr p1, p0

    .line 95
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/4 v0, -0x2

    invoke-virtual {p0, p1, v0}, Landroid/view/Window;->setLayout(II)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static wire(Landroid/app/Dialog;Ljava/lang/String;IILandroid/app/Activity;Landroid/widget/TextView;)V
    .locals 3

    .line 101
    invoke-virtual {p4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p4}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 102
    invoke-virtual {p0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-ne p2, p3, :cond_1

    .line 107
    invoke-virtual {p4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const-string v0, "color"

    .line 108
    invoke-virtual {p4}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 107
    const-string v2, "setting_item_text_rigth_color"

    invoke-virtual {p3, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    if-eqz p3, :cond_1

    .line 110
    invoke-virtual {p4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 113
    :cond_1
    new-instance p3, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;

    invoke-direct {p3, p0, p2, p4, p5}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;-><init>(Landroid/app/Dialog;ILandroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
