.class public final Landroidx/media3/session/BluetoothValidationActivity;
.super Landroid/app/Activity;
.source "BluetoothValidationActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 32
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 34
    invoke-virtual {p0}, Landroidx/media3/session/BluetoothValidationActivity;->finish()V

    return-void
.end method
