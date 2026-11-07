.class public final Lcom/smartisanos/smartfolder/aoa/h/UpdateMirror;
.super Ljava/lang/Object;
.source "UpdateMirror.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final PAGE:Ljava/lang/String; = "https://www.pgyer.com/handshaker-android"


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/UpdateMirror;->context:Landroid/content/Context;

    return-void
.end method

.method public static open(Landroid/content/Context;)V
    .locals 3

    if-nez p0, :cond_0

    goto :goto_0

    .line 27
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "https://www.pgyer.com/handshaker-android"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    .line 28
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 30
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 20
    iget-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/UpdateMirror;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/smartisanos/smartfolder/aoa/h/UpdateMirror;->open(Landroid/content/Context;)V

    return-void
.end method
