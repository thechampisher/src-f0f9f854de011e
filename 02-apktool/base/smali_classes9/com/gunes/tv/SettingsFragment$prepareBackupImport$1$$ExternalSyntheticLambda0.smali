.class public final synthetic Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/SettingsFragment;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Lcom/gunes/tv/BackupPreviewResult;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Lcom/gunes/tv/BackupPreviewResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/SettingsFragment;

    iput-object p2, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0;->f$2:Lcom/gunes/tv/BackupPreviewResult;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/SettingsFragment;

    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0;->f$2:Lcom/gunes/tv/BackupPreviewResult;

    check-cast p1, Ljava/util/Set;

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->$r8$lambda$m3F5p3EworIfI7V_ZmqdKgUF5V0(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Lcom/gunes/tv/BackupPreviewResult;Ljava/util/Set;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
