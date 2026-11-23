.class Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork$2;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "HotspotNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->listen(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork$2;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork$2;->val$app:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->access$100(Landroid/content/Context;Landroid/net/Network;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 132
    invoke-static {p1}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->access$202(Landroid/net/Network;)Landroid/net/Network;

    :cond_0
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 1

    .line 138
    invoke-static {}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->access$200()Landroid/net/Network;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 139
    invoke-static {p1}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->access$202(Landroid/net/Network;)Landroid/net/Network;

    :cond_0
    return-void
.end method
