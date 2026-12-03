.class public abstract Lcom/gunes/tv/UserChannelListDatabase;
.super Landroidx/room/RoomDatabase;
.source "UserChannelListsDatabase.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/UserChannelListDatabase$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008!\u0018\u0000 \u00062\u00020\u0001:\u0001\u0006B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H&\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/gunes/tv/UserChannelListDatabase;",
        "Landroidx/room/RoomDatabase;",
        "<init>",
        "()V",
        "userChannelListDao",
        "Lcom/gunes/tv/UserChannelListDao;",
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

.field public static final Companion:Lcom/gunes/tv/UserChannelListDatabase$Companion;

.field private static volatile INSTANCE:Lcom/gunes/tv/UserChannelListDatabase;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/UserChannelListDatabase$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/UserChannelListDatabase$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/UserChannelListDatabase;->Companion:Lcom/gunes/tv/UserChannelListDatabase$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/UserChannelListDatabase;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 204
    invoke-direct {p0}, Landroidx/room/RoomDatabase;-><init>()V

    return-void
.end method

.method public static final synthetic access$getINSTANCE$cp()Lcom/gunes/tv/UserChannelListDatabase;
    .locals 1

    .line 204
    sget-object v0, Lcom/gunes/tv/UserChannelListDatabase;->INSTANCE:Lcom/gunes/tv/UserChannelListDatabase;

    return-object v0
.end method

.method public static final synthetic access$setINSTANCE$cp(Lcom/gunes/tv/UserChannelListDatabase;)V
    .locals 0

    .line 204
    sput-object p0, Lcom/gunes/tv/UserChannelListDatabase;->INSTANCE:Lcom/gunes/tv/UserChannelListDatabase;

    return-void
.end method


# virtual methods
.method public abstract userChannelListDao()Lcom/gunes/tv/UserChannelListDao;
.end method
