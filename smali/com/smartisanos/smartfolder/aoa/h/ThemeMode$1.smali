.class Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$1;
.super Ljava/lang/Object;
.source "ThemeMode.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->bind(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$1;->val$value:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 70
    iget-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$1;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$1;->val$value:Landroid/widget/TextView;

    invoke-static {p1, v0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->access$100(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method
