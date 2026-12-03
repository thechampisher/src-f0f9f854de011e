.class public final Lcom/gunes/tv/AddRadioListFragment;
.super Lcom/gunes/tv/AddChannelListFragment;
.source "AddRadioListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AddRadioListFragment$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 \u00072\u00020\u0001:\u0001\u0007B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\u00020\u00058VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0004\u0010\u0006\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/gunes/tv/AddRadioListFragment;",
        "Lcom/gunes/tv/AddChannelListFragment;",
        "<init>",
        "()V",
        "isRadioMode",
        "",
        "()Z",
        "Companion",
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


# static fields
.field public static final $stable:I

.field private static final ARG_EDIT_INDEX:Ljava/lang/String; = "edit_index"

.field private static final ARG_RADIO_MODE:Ljava/lang/String; = "is_radio_mode"

.field public static final Companion:Lcom/gunes/tv/AddRadioListFragment$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/AddRadioListFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/AddRadioListFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/AddRadioListFragment;->Companion:Lcom/gunes/tv/AddRadioListFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/AddRadioListFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public isRadioMode()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
