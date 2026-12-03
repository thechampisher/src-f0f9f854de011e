.class public final Lcom/gunes/tv/SettingsFragment$Companion;
.super Ljava/lang/Object;
.source "SettingsFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SettingsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0006\u001a\u00020\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/gunes/tv/SettingsFragment$Companion;",
        "",
        "<init>",
        "()V",
        "ARG_RESTORE_BACKUP_URI",
        "",
        "newInstance",
        "Lcom/gunes/tv/SettingsFragment;",
        "restoreBackupUri",
        "Landroid/net/Uri;",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 2184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/SettingsFragment$Companion;-><init>()V

    return-void
.end method

.method public static synthetic newInstance$default(Lcom/gunes/tv/SettingsFragment$Companion;Landroid/net/Uri;ILjava/lang/Object;)Lcom/gunes/tv/SettingsFragment;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 2187
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/SettingsFragment$Companion;->newInstance(Landroid/net/Uri;)Lcom/gunes/tv/SettingsFragment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final newInstance(Landroid/net/Uri;)Lcom/gunes/tv/SettingsFragment;
    .locals 3

    .line 2188
    new-instance v0, Lcom/gunes/tv/SettingsFragment;

    invoke-direct {v0}, Lcom/gunes/tv/SettingsFragment;-><init>()V

    if-eqz p1, :cond_0

    .line 2190
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 2191
    const-string v2, "arg_restore_backup_uri"

    check-cast p1, Landroid/os/Parcelable;

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2190
    invoke-virtual {v0, v1}, Lcom/gunes/tv/SettingsFragment;->setArguments(Landroid/os/Bundle;)V

    :cond_0
    return-object v0
.end method
