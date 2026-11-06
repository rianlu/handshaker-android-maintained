.class Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;
.super Ljava/lang/Object;
.source "ThemeMode.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->wire(Landroid/app/Dialog;Ljava/lang/String;IILandroid/app/Activity;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$choice:I

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Dialog;ILandroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 113
    iput-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$dialog:Landroid/app/Dialog;

    iput p2, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$choice:I

    iput-object p3, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$activity:Landroid/app/Activity;

    iput-object p4, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$value:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 116
    iget-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 117
    iget p1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$choice:I

    iget-object v0, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->access$200(Landroid/content/Context;)I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 120
    :cond_0
    iget-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->access$300(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "mode"

    iget v1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$choice:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "applied_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 121
    iget-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$value:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$activity:Landroid/app/Activity;

    iget v1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$choice:I

    invoke-static {v0, v1}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->access$400(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 122
    iget-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$activity:Landroid/app/Activity;

    iget v0, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$choice:I

    invoke-static {p1, v0}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->access$500(Landroid/content/Context;I)V

    .line 123
    iget-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode;->access$600(Landroid/app/Activity;)V

    .line 124
    iget-object p1, p0, Lcom/smartisanos/smartfolder/aoa/h/ThemeMode$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    return-void
.end method
