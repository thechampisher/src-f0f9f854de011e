.class public final Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;
.super Ljava/lang/Object;
.source "SettingsFragment.kt"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SettingsFragment;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0017\u00a8\u0006\u0008"
    }
    d2 = {
        "com/gunes/tv/SettingsFragment$vpnSwitchListener$1",
        "Landroid/widget/CompoundButton$OnCheckedChangeListener;",
        "onCheckedChanged",
        "",
        "buttonView",
        "Landroid/widget/CompoundButton;",
        "isChecked",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gunes/tv/SettingsFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SettingsFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    .line 1619
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 6

    const-string v0, "buttonView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1622
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p2, :cond_3

    .line 1625
    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->getVpnControlAvailability(Landroid/content/Context;)Lcom/gunes/tv/VpnControlAvailability;

    move-result-object v4

    sget-object v5, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v4}, Lcom/gunes/tv/VpnControlAvailability;->ordinal()I

    move-result v4

    aget v4, v5, v4

    if-eq v4, v2, :cond_2

    const/4 v5, 0x2

    if-eq v4, v5, :cond_1

    const/4 v5, 0x3

    if-ne v4, v5, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 1636
    :cond_1
    iget-object p2, p0, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p2}, Lcom/gunes/tv/SettingsFragment;->access$getTAG_VPN$p(Lcom/gunes/tv/SettingsFragment;)Ljava/lang/String;

    move-result-object p2

    const-string v2, "Kontrol receiver\'\u0131 eri\u015filebilir de\u011fil, switch geri al\u0131n\u0131yor."

    invoke-static {p2, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1637
    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1638
    invoke-virtual {p1, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 1639
    move-object p2, p0

    check-cast p2, Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1640
    invoke-static {v0, v3}, Lcom/gunes/tv/VpnHelperKt;->setVpnActivatedInPrefs(Landroid/content/Context;Z)V

    .line 1641
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p1}, Lcom/gunes/tv/SettingsFragment;->access$showVpnCompatibilityDialog(Lcom/gunes/tv/SettingsFragment;)V

    return-void

    .line 1627
    :cond_2
    iget-object p2, p0, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p2}, Lcom/gunes/tv/SettingsFragment;->access$getTAG_VPN$p(Lcom/gunes/tv/SettingsFragment;)Ljava/lang/String;

    move-result-object p2

    const-string v2, "Uygulama y\u00fckl\u00fc de\u011fil, switch geri al\u0131n\u0131yor."

    invoke-static {p2, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1628
    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1629
    invoke-virtual {p1, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 1630
    move-object p2, p0

    check-cast p2, Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1631
    invoke-static {v0, v3}, Lcom/gunes/tv/VpnHelperKt;->setVpnActivatedInPrefs(Landroid/content/Context;Z)V

    .line 1632
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p1}, Lcom/gunes/tv/SettingsFragment;->access$showInstallDialog(Lcom/gunes/tv/SettingsFragment;)V

    return-void

    :cond_3
    :goto_0
    if-eqz p2, :cond_5

    .line 1649
    iget-object p2, p0, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p2}, Lcom/gunes/tv/SettingsFragment;->access$getTAG_VPN$p(Lcom/gunes/tv/SettingsFragment;)Ljava/lang/String;

    move-result-object p2

    const-string v4, "VPN Ba\u015flatma komutu g\u00f6nderiliyor..."

    invoke-static {p2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1650
    invoke-static {v0, v2}, Lcom/gunes/tv/VpnHelperKt;->setVpnActivatedInPrefs(Landroid/content/Context;Z)V

    .line 1651
    sget-object p2, Lcom/gunes/tv/VpnConnectionManager;->INSTANCE:Lcom/gunes/tv/VpnConnectionManager;

    invoke-virtual {p2, v0, v2}, Lcom/gunes/tv/VpnConnectionManager;->bindVpn(Landroid/content/Context;Z)Z

    move-result p2

    if-nez p2, :cond_4

    .line 1653
    invoke-static {v0, v3}, Lcom/gunes/tv/VpnHelperKt;->setVpnActivatedInPrefs(Landroid/content/Context;Z)V

    .line 1654
    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1655
    invoke-virtual {p1, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 1656
    move-object p2, p0

    check-cast p2, Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :cond_4
    return-void

    .line 1659
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/SettingsFragment$vpnSwitchListener$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p1}, Lcom/gunes/tv/SettingsFragment;->access$getTAG_VPN$p(Lcom/gunes/tv/SettingsFragment;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "VPN Durdurma komutu g\u00f6nderiliyor..."

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1660
    invoke-static {v0, v3}, Lcom/gunes/tv/VpnHelperKt;->setVpnActivatedInPrefs(Landroid/content/Context;Z)V

    .line 1661
    sget-object p1, Lcom/gunes/tv/VpnConnectionManager;->INSTANCE:Lcom/gunes/tv/VpnConnectionManager;

    invoke-virtual {p1, v0, v2}, Lcom/gunes/tv/VpnConnectionManager;->unbindVpn(Landroid/content/Context;Z)Z

    return-void
.end method
