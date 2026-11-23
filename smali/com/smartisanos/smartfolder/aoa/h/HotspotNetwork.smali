.class public final Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;
.super Ljava/lang/Object;
.source "HotspotNetwork.java"


# static fields
.field private static volatile discovered:Landroid/net/Network;

.field private static volatile listening:Z

.field private static volatile prompted:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .line 25
    sput-boolean p0, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->prompted:Z

    return p0
.end method

.method static synthetic access$100(Landroid/content/Context;Landroid/net/Network;)Ljava/lang/String;
    .locals 0

    .line 25
    invoke-static {p0, p1}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->addressOf(Landroid/content/Context;Landroid/net/Network;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Landroid/net/Network;
    .locals 1

    .line 25
    sget-object v0, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->discovered:Landroid/net/Network;

    return-object v0
.end method

.method static synthetic access$202(Landroid/net/Network;)Landroid/net/Network;
    .locals 0

    .line 25
    sput-object p0, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->discovered:Landroid/net/Network;

    return-object p0
.end method

.method private static addressOf(Landroid/content/Context;Landroid/net/Network;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    if-eqz p0, :cond_4

    .line 203
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 206
    :cond_0
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->manager(Landroid/content/Context;)Landroid/net/ConnectivityManager;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 210
    :cond_1
    invoke-virtual {p0, p1}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    .line 214
    :cond_2
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/LinkAddress;

    .line 215
    invoke-virtual {p1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p1

    invoke-static {p1}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->siteLocal(Ljava/net/InetAddress;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    return-object p1

    :cond_4
    :goto_0
    return-object v0
.end method

.method public static attach(Landroid/content/Context;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 6

    if-eqz p1, :cond_3

    .line 100
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 103
    :cond_0
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->listen(Landroid/content/Context;)V

    .line 104
    sget-object v0, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->discovered:Landroid/net/Network;

    if-eqz v0, :cond_1

    sget-object p0, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->discovered:Landroid/net/Network;

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->ipv4(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->findNetwork(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Network;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_2

    goto :goto_1

    .line 109
    :cond_2
    :try_start_0
    const-class v0, Landroid/net/nsd/NsdServiceInfo;

    const-string v1, "setNetwork"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/net/Network;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    :goto_1
    return-void
.end method

.method public static displayName(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 46
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->ipv4(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 49
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 49
    const-string v3, "hotspot_network_name"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 52
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 54
    :cond_1
    const-string p0, "\u624b\u673a\u70ed\u70b9"

    return-object p0
.end method

.method private static findNetwork(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Network;
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 183
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 186
    :cond_0
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->manager(Landroid/content/Context;)Landroid/net/ConnectivityManager;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 190
    :cond_1
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    const/4 v2, 0x0

    .line 194
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_4

    .line 195
    aget-object v3, v1, v2

    invoke-static {p0, v3}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->addressOf(Landroid/content/Context;Landroid/net/Network;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 196
    aget-object p0, v1, v2

    return-object p0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-object v0
.end method

.method public static ipv4(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 33
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->listen(Landroid/content/Context;)V

    .line 34
    sget-object v0, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->discovered:Landroid/net/Network;

    invoke-static {p0, v0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->addressOf(Landroid/content/Context;Landroid/net/Network;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x1

    .line 38
    invoke-static {p0, v0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->scanNetworks(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    return-object p0

    .line 42
    :cond_1
    invoke-static {}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->scanInterfaces()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isCellular(Ljava/lang/String;)Z
    .locals 1

    .line 282
    const-string v0, "rmnet"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ccmni"

    .line 283
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "pdp"

    .line 284
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "wwan"

    .line 285
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "clat"

    .line 286
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "dummy"

    .line 287
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "tun"

    .line 288
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "usb"

    .line 289
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "rndis"

    .line 290
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "bnep"

    .line 291
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static listen(Landroid/content/Context;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 115
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_2

    sget-boolean v0, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->listening:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 119
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->manager(Landroid/content/Context;)Landroid/net/ConnectivityManager;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 124
    :cond_1
    :try_start_0
    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/4 v2, 0x1

    .line 125
    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    const/16 v3, 0xc

    .line 126
    invoke-virtual {v1, v3}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 127
    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    .line 128
    new-instance v3, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork$2;

    invoke-direct {v3, p0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1, v3}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 143
    sput-boolean v2, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->listening:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static manager(Landroid/content/Context;)Landroid/net/ConnectivityManager;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 276
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "connectivity"

    .line 277
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 278
    instance-of v1, p0, Landroid/net/ConnectivityManager;

    if-eqz v1, :cond_1

    check-cast p0, Landroid/net/ConnectivityManager;

    return-object p0

    :cond_1
    return-object v0
.end method

.method public static promptIfHotspot(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5

    .line 59
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->displayName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz p0, :cond_2

    .line 60
    sget-boolean v1, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->prompted:Z

    if-nez v1, :cond_2

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, 0x1

    .line 63
    sput-boolean p1, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->prompted:Z

    .line 64
    const-string p1, "hotspot_connect_title"

    const-string v0, "\u624b\u673a\u70ed\u70b9\u8fde\u63a5"

    invoke-static {p0, p1, v0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 65
    const-string v0, "hotspot_connect_tip"

    const-string v1, "\u624b\u673a\u6b63\u5728\u4f5c\u4e3a\u70ed\u70b9\u3002\u8bf7\u8ba9\u7535\u8111\u8fde\u63a5\u6b64\u70ed\u70b9\uff0c\u7136\u540e\u5728\u7535\u8111\u4e0a\u6253\u5f00\u4e8c\u7ef4\u7801\uff0c\u7528\u624b\u673a\u626b\u7801\u8fde\u63a5\u3002\u7535\u8111\u7aef\u7684\u626b\u63cf\u5217\u8868\u6682\u65f6\u627e\u4e0d\u5230\u672c\u673a\u3002"

    invoke-static {p0, v0, v1}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 67
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    .line 68
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 67
    const-string v4, "hotspot_connect_ok"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const v1, 0x104000a

    .line 70
    :goto_0
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork$1;

    invoke-direct {v3, p0, p1, v0, v1}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork$1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_1
    return-void
.end method

.method private static scanInterfaces()Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 227
    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const/4 v2, 0x0

    .line 231
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 232
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/NetworkInterface;

    if-eqz v3, :cond_1

    .line 233
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 236
    :cond_2
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 237
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->isCellular(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_0

    .line 240
    :cond_3
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->score(Ljava/lang/String;)I

    move-result v4

    if-ge v4, v2, :cond_4

    goto :goto_0

    .line 244
    :cond_4
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v3

    .line 245
    :goto_1
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 246
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/net/InetAddress;

    invoke-static {v5}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->siteLocal(Ljava/net/InetAddress;)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v5, :cond_5

    goto :goto_1

    :cond_5
    move v2, v4

    move-object v0, v5

    goto :goto_0

    :catch_0
    :cond_6
    return-object v0
.end method

.method private static scanNetworks(Landroid/content/Context;Z)Ljava/lang/String;
    .locals 8

    .line 149
    invoke-static {p0}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->manager(Landroid/content/Context;)Landroid/net/ConnectivityManager;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    .line 150
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-ge v2, v3, :cond_0

    goto :goto_2

    .line 154
    :cond_0
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 158
    :goto_0
    array-length v5, v2

    if-ge v4, v5, :cond_7

    .line 159
    aget-object v5, v2, v4

    invoke-static {p0, v5}, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->addressOf(Landroid/content/Context;Landroid/net/Network;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 163
    :cond_2
    aget-object v6, v2, v4

    invoke-virtual {v0, v6}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 164
    invoke-virtual {v6, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_1

    :cond_3
    if-eqz p1, :cond_4

    if-eqz v6, :cond_4

    const/16 v7, 0xc

    .line 168
    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-nez v6, :cond_4

    .line 169
    aget-object p0, v2, v4

    sput-object p0, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->discovered:Landroid/net/Network;

    return-object v5

    :cond_4
    if-nez v1, :cond_6

    .line 174
    sget-object v1, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->discovered:Landroid/net/Network;

    if-nez v1, :cond_5

    .line 175
    aget-object v1, v2, v4

    sput-object v1, Lcom/smartisanos/smartfolder/aoa/h/HotspotNetwork;->discovered:Landroid/net/Network;

    :cond_5
    move-object v1, v5

    :cond_6
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_7
    :goto_2
    return-object v1
.end method

.method private static score(Ljava/lang/String;)I
    .locals 2

    .line 295
    const-string v0, "ap"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "softap"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "swlan"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "sap"

    .line 296
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 299
    :cond_0
    const-string v0, "wlan"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "wifi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x2

    return p0

    :cond_3
    :goto_1
    const/4 p0, 0x3

    return p0
.end method

.method private static siteLocal(Ljava/net/InetAddress;)Ljava/lang/String;
    .locals 2

    .line 262
    instance-of v0, p0, Ljava/net/Inet4Address;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 265
    :cond_0
    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 266
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "0.0.0.0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return-object p0

    :cond_2
    :goto_0
    return-object v1
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 94
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 95
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p2
.end method
