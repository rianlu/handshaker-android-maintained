.class Lcom/smartisanos/smartfolder/aoa/view/DialogFill$2;
.super Ljava/lang/Object;
.source "DialogFill.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartisanos/smartfolder/aoa/view/DialogFill;->apply(Landroid/app/Dialog;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$content:Landroid/view/View;

.field final synthetic val$decor:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 35
    iput-object p1, p0, Lcom/smartisanos/smartfolder/aoa/view/DialogFill$2;->val$decor:Landroid/view/View;

    iput-object p2, p0, Lcom/smartisanos/smartfolder/aoa/view/DialogFill$2;->val$content:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 2

    .line 38
    iget-object v0, p0, Lcom/smartisanos/smartfolder/aoa/view/DialogFill$2;->val$decor:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 40
    :cond_0
    iget-object v0, p0, Lcom/smartisanos/smartfolder/aoa/view/DialogFill$2;->val$content:Landroid/view/View;

    invoke-static {v0}, Lcom/smartisanos/smartfolder/aoa/view/DialogFill;->access$000(Landroid/view/View;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
