.class public abstract Lcom/gunes/tv/LiveChannelCacheDatabase;
.super Landroidx/room/RoomDatabase;
.source "LiveChannelCacheStore.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/LiveChannelCacheDatabase$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008!\u0018\u0000 \u00062\u00020\u0001:\u0001\u0006B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H&\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/gunes/tv/LiveChannelCacheDatabase;",
        "Landroidx/room/RoomDatabase;",
        "<init>",
        "()V",
        "liveChannelCacheDao",
        "Lcom/gunes/tv/LiveChannelCacheDao;",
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

.field public static final Companion:Lcom/gunes/tv/LiveChannelCacheDatabase$Companion;

.field private static volatile INSTANCE:Lcom/gunes/tv/LiveChannelCacheDatabase;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/LiveChannelCacheDatabase$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/LiveChannelCacheDatabase$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/LiveChannelCacheDatabase;->Companion:Lcom/gunes/tv/LiveChannelCacheDatabase$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/LiveChannelCacheDatabase;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 133
    invoke-direct {p0}, Landroidx/room/RoomDatabase;-><init>()V

    return-void
.end method

.method public static final synthetic access$getINSTANCE$cp()Lcom/gunes/tv/LiveChannelCacheDatabase;
    .locals 1

    .line 133
    sget-object v0, Lcom/gunes/tv/LiveChannelCacheDatabase;->INSTANCE:Lcom/gunes/tv/LiveChannelCacheDatabase;

    return-object v0
.end method

.method public static final synthetic access$setINSTANCE$cp(Lcom/gunes/tv/LiveChannelCacheDatabase;)V
    .locals 0

    .line 133
    sput-object p0, Lcom/gunes/tv/LiveChannelCacheDatabase;->INSTANCE:Lcom/gunes/tv/LiveChannelCacheDatabase;

    return-void
.end method


# virtual methods
.method public abstract liveChannelCacheDao()Lcom/gunes/tv/LiveChannelCacheDao;
.end method
