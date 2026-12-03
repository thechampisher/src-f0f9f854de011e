.class public final Lcom/gunes/tv/TvHomeScreenManager;
.super Ljava/lang/Object;
.source "TvHomeScreenManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/TvHomeScreenManager$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTvHomeScreenManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TvHomeScreenManager.kt\ncom/gunes/tv/TvHomeScreenManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,978:1\n1869#2,2:979\n1563#2:981\n1634#2,3:982\n1869#2,2:985\n827#2:987\n855#2:988\n1761#2,3:989\n856#2:992\n1869#2,2:993\n1869#2,2:995\n1563#2:997\n1634#2,3:998\n1563#2:1001\n1634#2,3:1002\n1563#2:1005\n1634#2,3:1006\n1563#2:1009\n1634#2,3:1010\n1869#2,2:1013\n827#2:1015\n855#2:1016\n1761#2,3:1017\n856#2:1020\n1869#2,2:1021\n1563#2:1023\n1634#2,3:1024\n1869#2,2:1027\n295#2,2:1029\n1869#2,2:1031\n1869#2,2:1033\n1#3:1035\n*S KotlinDebug\n*F\n+ 1 TvHomeScreenManager.kt\ncom/gunes/tv/TvHomeScreenManager\n*L\n73#1:979,2\n80#1:981\n80#1:982,3\n82#1:985,2\n86#1:987\n86#1:988\n87#1:989,3\n86#1:992\n92#1:993,2\n97#1:995,2\n133#1:997\n133#1:998,3\n154#1:1001\n154#1:1002,3\n175#1:1005\n175#1:1006,3\n197#1:1009\n197#1:1010,3\n199#1:1013,2\n203#1:1015\n203#1:1016\n204#1:1017,3\n203#1:1020\n209#1:1021,2\n231#1:1023\n231#1:1024,3\n309#1:1027,2\n592#1:1029,2\n677#1:1031,2\n685#1:1033,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00a4\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0012\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 k2\u00020\u0001:\u0001kB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J&\u0010\u0012\u001a\u00020\u00132\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u000e\u0008\u0002\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u0015H\u0007J\u0010\u0010\u0019\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u001bH\u0007J\u0016\u0010\u001c\u001a\u00020\u001d2\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u001f0\u0015H\u0007J\u0016\u0010 \u001a\u00020\u001d2\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u001f0\u0015H\u0007J\u0016\u0010!\u001a\u00020\u001d2\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u001f0\u0015H\u0007J&\u0010\"\u001a\u00020\u001d2\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u000e\u0008\u0002\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u0015H\u0007J\u0016\u0010#\u001a\u00020\u001d2\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u0015H\u0007J\u0018\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020\u001d2\u0006\u0010\'\u001a\u00020\u0016H\u0002J\u0018\u0010(\u001a\u00020%2\u0006\u0010&\u001a\u00020\u001d2\u0006\u0010\'\u001a\u00020\u0018H\u0002J\u000e\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u001bJ\u0008\u0010,\u001a\u00020\u0013H\u0007J\u0010\u0010-\u001a\u00020\u00132\u0006\u0010+\u001a\u00020\u001bH\u0007J\u0010\u0010.\u001a\u00020\u00132\u0006\u0010/\u001a\u00020\u001bH\u0007J\u0008\u00100\u001a\u00020\u0013H\u0007J \u00101\u001a\u00020\u00132\u0006\u0010+\u001a\u00020\u001b2\u0006\u00102\u001a\u00020\u001b2\u0006\u00103\u001a\u00020\u001bH\u0007J\u0008\u00104\u001a\u00020\u0013H\u0007J\'\u00105\u001a\u0004\u0018\u00010\u001d2\u0006\u0010+\u001a\u00020\u001b2\u0006\u00102\u001a\u00020\u001b2\u0006\u00103\u001a\u00020\u001bH\u0002\u00a2\u0006\u0002\u00106J\u0010\u00107\u001a\u00020\u00132\u0006\u0010&\u001a\u00020\u001dH\u0002J\u0017\u00108\u001a\u0004\u0018\u00010\u001d2\u0006\u00109\u001a\u00020\u001bH\u0002\u00a2\u0006\u0002\u0010:J/\u0010;\u001a\u0004\u0018\u00010\u001d2\u0006\u00102\u001a\u00020\u001b2\u0006\u00103\u001a\u00020\u001b2\u0006\u0010<\u001a\u00020=2\u0006\u0010>\u001a\u00020\u001bH\u0002\u00a2\u0006\u0002\u0010?J\u0010\u0010@\u001a\u00020=2\u0006\u0010+\u001a\u00020\u001bH\u0002J\u0010\u0010A\u001a\u00020\u00132\u0006\u0010&\u001a\u00020\u001dH\u0002J\u001e\u0010B\u001a\u00020\u00132\u0006\u0010&\u001a\u00020\u001d2\u000c\u0010C\u001a\u0008\u0012\u0004\u0012\u00020%0\u0015H\u0002J\u0014\u0010D\u001a\u000e\u0012\u0004\u0012\u00020\u001b\u0012\u0004\u0012\u00020\u001d0EH\u0002J\u0010\u0010F\u001a\u00020G2\u0006\u0010\'\u001a\u00020\u0016H\u0002J\u0010\u0010H\u001a\u00020G2\u0006\u0010\'\u001a\u00020\u0018H\u0002J\u0010\u0010I\u001a\u00020=2\u0006\u0010\'\u001a\u00020\u0016H\u0002J\u0010\u0010J\u001a\u00020=2\u0006\u0010K\u001a\u00020\u001fH\u0002J\u0010\u0010L\u001a\u00020=2\u0006\u0010\'\u001a\u00020MH\u0002J2\u0010N\u001a\u00020=2\u0006\u0010O\u001a\u00020\u001b2\u0006\u0010P\u001a\u00020Q2\u0006\u0010R\u001a\u00020Q2\u0006\u0010S\u001a\u00020T2\u0008\u0008\u0002\u0010U\u001a\u00020QH\u0002J(\u0010V\u001a\u00020\u0013*\u00020W2\u0008\u0010O\u001a\u0004\u0018\u00010\u001b2\u0006\u0010X\u001a\u00020\u001b2\u0008\u0008\u0002\u0010U\u001a\u00020QH\u0002J(\u0010Y\u001a\u00020\u0013*\u00020Z2\u0008\u0010O\u001a\u0004\u0018\u00010\u001b2\u0006\u0010X\u001a\u00020\u001b2\u0008\u0008\u0002\u0010U\u001a\u00020QH\u0002J$\u0010[\u001a\u00020=2\u0008\u0010O\u001a\u0004\u0018\u00010\u001b2\u0006\u0010X\u001a\u00020\u001b2\u0008\u0008\u0002\u0010U\u001a\u00020QH\u0002J\u0010\u0010\\\u001a\u00020\u001b2\u0006\u0010\'\u001a\u00020MH\u0002J\u000c\u0010]\u001a\u00020Q*\u00020\u001dH\u0002J\u0018\u0010^\u001a\u00020Q2\u0006\u0010_\u001a\u00020\u001d2\u0006\u0010`\u001a\u00020\u001dH\u0002J \u0010a\u001a\u00020%2\u0006\u0010&\u001a\u00020\u001d2\u0006\u0010K\u001a\u00020\u001f2\u0006\u0010b\u001a\u00020*H\u0002J\u0010\u0010c\u001a\u00020=2\u0006\u0010d\u001a\u00020=H\u0002J\u0010\u0010e\u001a\u00020\u001b2\u0006\u0010\'\u001a\u00020\u0016H\u0002J\u0010\u0010f\u001a\u00020\u001b2\u0006\u0010\'\u001a\u00020MH\u0002J\u0012\u0010g\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\'\u001a\u00020\u0016H\u0002J\u001e\u0010h\u001a\u0010\u0012\u0004\u0012\u00020Q\u0012\u0004\u0012\u00020Q\u0018\u00010i2\u0006\u0010j\u001a\u00020\u001bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R#\u0010\u0006\u001a\n \u0008*\u0004\u0018\u00010\u00070\u00078BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000b\u0010\u000c\u001a\u0004\u0008\t\u0010\nR\u001b\u0010\r\u001a\u00020\u000e8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0011\u0010\u000c\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u0006l"
    }
    d2 = {
        "Lcom/gunes/tv/TvHomeScreenManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
        "getPrefs",
        "()Landroid/content/SharedPreferences;",
        "prefs$delegate",
        "Lkotlin/Lazy;",
        "helper",
        "Landroidx/tvprovider/media/tv/PreviewChannelHelper;",
        "getHelper",
        "()Landroidx/tvprovider/media/tv/PreviewChannelHelper;",
        "helper$delegate",
        "updateWatchNextRow",
        "",
        "items",
        "",
        "Lcom/gunes/tv/VodItemWithProgress;",
        "watchlistItems",
        "Lcom/gunes/tv/WatchlistPreviewItem;",
        "removeFromWatchNext",
        "streamId",
        "",
        "updateFavoritesChannel",
        "",
        "channels",
        "Lcom/gunes/tv/Channel;",
        "updateRecentTvChannel",
        "updateRecentRadioChannel",
        "updateContinueWatchingChannel",
        "updateWatchlistChannel",
        "buildContinuePreviewProgram",
        "Landroidx/tvprovider/media/tv/PreviewProgram;",
        "channelId",
        "item",
        "buildWatchlistPreviewProgram",
        "isChannelApproved",
        "",
        "keyPrefs",
        "resetAllChannels",
        "deleteChannel",
        "dumpOwnChannelsState",
        "reason",
        "setupPreviewChannels",
        "setupSingleChannel",
        "displayName",
        "description",
        "ensureOwnChannelsBrowsable",
        "getOrCreateChannel",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;",
        "ensureChannelBrowsableByProvider",
        "findExistingChannelId",
        "expectedInternalProviderId",
        "(Ljava/lang/String;)Ljava/lang/Long;",
        "insertChannelFallback",
        "appLinkIntentUri",
        "Landroid/net/Uri;",
        "internalProviderId",
        "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/Long;",
        "buildChannelLaunchIntentUri",
        "storeChannelLogo",
        "replaceChannelPrograms",
        "programs",
        "readExistingWatchNextMap",
        "",
        "buildContinueWatchNextProgram",
        "Landroidx/tvprovider/media/tv/WatchNextProgram;",
        "buildWatchlistWatchNextProgram",
        "buildVodUri",
        "buildChannelUri",
        "channel",
        "buildWatchlistUri",
        "Lcom/gunes/tv/WatchlistItem;",
        "buildLauncherArtUri",
        "sourceUrl",
        "width",
        "",
        "height",
        "scale",
        "",
        "progressPercent",
        "setWatchNextArtwork",
        "Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;",
        "fallbackLabel",
        "setPreviewArtwork",
        "Landroidx/tvprovider/media/tv/PreviewProgram$Builder;",
        "buildPreparedVodArtUri",
        "buildWatchlistInternalProviderId",
        "toTvProviderMillis",
        "buildProgressPercent",
        "positionMs",
        "durationMs",
        "buildChannelCardProgram",
        "isRadio",
        "toIntentUri",
        "dataUri",
        "buildTitle",
        "buildWatchlistTitle",
        "buildEpisodeTag",
        "parseSeasonEpisodeTag",
        "Lkotlin/Pair;",
        "value",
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

.field private static final CHANNEL_LOGO_SCALE:F = 0.56f

.field public static final Companion:Lcom/gunes/tv/TvHomeScreenManager$Companion;

.field private static final KEY_CONTINUE_CHANNEL_ID:Ljava/lang/String; = "preview_channel_id_continue"

.field private static final KEY_FAV_CHANNEL_ID:Ljava/lang/String; = "preview_channel_id_favorites"

.field private static final KEY_RECENT_RADIO_CHANNEL_ID:Ljava/lang/String; = "preview_channel_id_recent_radio"

.field private static final KEY_RECENT_TV_CHANNEL_ID:Ljava/lang/String; = "preview_channel_id_recent_tv"

.field private static final KEY_WATCH_CHANNEL_ID:Ljava/lang/String; = "preview_channel_id_watchlist"

.field private static final LARGE_CARD_ASPECT_RATIO:I

.field private static final LARGE_CARD_HEIGHT:I = 0x3e8

.field private static final LARGE_CARD_WIDTH:I = 0x5dc

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_CHANNEL_PROGRAMS:I = 0x1e

.field private static final MAX_WATCH_NEXT:I = 0x14

.field private static final PREFS:Ljava/lang/String; = "tv_home_screen"

.field private static final SMALL_CARD_ASPECT_RATIO:I = 0x0

.field private static final SMALL_CARD_HEIGHT:I = 0x384

.field private static final SMALL_CARD_WIDTH:I = 0x640

.field private static final TAG:Ljava/lang/String; = "TvHomeScreen"

.field private static final VOD_ART_SCALE:F = 1.08f

.field private static final VOD_CARD_ASPECT_RATIO:I

.field private static final VOD_CARD_HEIGHT:I = 0x384

.field private static final VOD_CARD_WIDTH:I = 0x640


# instance fields
.field private final context:Landroid/content/Context;

.field private final helper$delegate:Lkotlin/Lazy;

.field private final prefs$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$UkJSRnKPV3oe6J2KbI27Nkx83OY(Lcom/gunes/tv/TvHomeScreenManager;)Landroid/content/SharedPreferences;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/TvHomeScreenManager;->prefs_delegate$lambda$0(Lcom/gunes/tv/TvHomeScreenManager;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$bKxmRfY9aYQpyfLH9BMpjKr4pLw(Lcom/gunes/tv/TvHomeScreenManager;)Landroidx/tvprovider/media/tv/PreviewChannelHelper;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/TvHomeScreenManager;->helper_delegate$lambda$0(Lcom/gunes/tv/TvHomeScreenManager;)Landroidx/tvprovider/media/tv/PreviewChannelHelper;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/TvHomeScreenManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/TvHomeScreenManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/TvHomeScreenManager;->Companion:Lcom/gunes/tv/TvHomeScreenManager$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/TvHomeScreenManager;->$stable:I

    const/4 v0, 0x1

    .line 44
    sput v0, Lcom/gunes/tv/TvHomeScreenManager;->LARGE_CARD_ASPECT_RATIO:I

    .line 50
    sget v0, Lcom/gunes/tv/TvHomeScreenManager;->SMALL_CARD_ASPECT_RATIO:I

    sput v0, Lcom/gunes/tv/TvHomeScreenManager;->VOD_CARD_ASPECT_RATIO:I

    .line 56
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/gunes/tv/TvHomeScreenManager;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    .line 59
    new-instance p1, Lcom/gunes/tv/TvHomeScreenManager$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/gunes/tv/TvHomeScreenManager$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/TvHomeScreenManager;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/TvHomeScreenManager;->prefs$delegate:Lkotlin/Lazy;

    .line 60
    new-instance p1, Lcom/gunes/tv/TvHomeScreenManager$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/TvHomeScreenManager$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/TvHomeScreenManager;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/TvHomeScreenManager;->helper$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private final buildChannelCardProgram(JLcom/gunes/tv/Channel;Z)Landroidx/tvprovider/media/tv/PreviewProgram;
    .locals 10

    if-eqz p4, :cond_0

    .line 890
    sget v0, Lcom/gunes/tv/TvHomeScreenManager;->SMALL_CARD_ASPECT_RATIO:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/gunes/tv/TvHomeScreenManager;->LARGE_CARD_ASPECT_RATIO:I

    :goto_0
    if-eqz p4, :cond_1

    const/16 v1, 0x640

    goto :goto_1

    :cond_1
    const/16 v1, 0x5dc

    :goto_1
    move v4, v1

    if-eqz p4, :cond_2

    const/16 v1, 0x384

    goto :goto_2

    :cond_2
    const/16 v1, 0x3e8

    :goto_2
    move v5, v1

    .line 893
    new-instance v1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    invoke-direct {v1}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;-><init>()V

    .line 894
    invoke-virtual {v1, p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setChannelId(J)Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    move-result-object p1

    .line 895
    invoke-virtual {p3}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setTitle(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    if-eqz p4, :cond_3

    const/16 p2, 0xb

    goto :goto_3

    :cond_3
    const/4 p2, 0x4

    .line 896
    :goto_3
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setType(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 900
    invoke-virtual {p1, v0}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setPosterArtAspectRatio(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 901
    invoke-virtual {p1, v0}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setThumbnailAspectRatio(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 902
    invoke-direct {p0, p3}, Lcom/gunes/tv/TvHomeScreenManager;->buildChannelUri(Lcom/gunes/tv/Channel;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setIntentUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 904
    invoke-virtual {p3}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object p2

    const/4 p4, 0x0

    if-eqz p2, :cond_4

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_4

    :cond_4
    move-object p2, p4

    :goto_4
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_5

    goto :goto_5

    :cond_5
    move-object p4, p2

    :cond_6
    :goto_5
    if-nez p4, :cond_7

    .line 905
    invoke-virtual {p3}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "placeholder:"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    :cond_7
    move-object v3, p4

    const/16 v8, 0x10

    const/4 v9, 0x0

    const v6, 0x3f0f5c29    # 0.56f

    const/4 v7, 0x0

    move-object v2, p0

    .line 906
    invoke-static/range {v2 .. v9}, Lcom/gunes/tv/TvHomeScreenManager;->buildLauncherArtUri$default(Lcom/gunes/tv/TvHomeScreenManager;Ljava/lang/String;IIFIILjava/lang/Object;)Landroid/net/Uri;

    move-result-object p2

    .line 912
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setPosterArtUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    .line 913
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setThumbnailUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    .line 915
    invoke-virtual {p1}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->build()Landroidx/tvprovider/media/tv/PreviewProgram;

    move-result-object p1

    const-string p2, "build(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final buildChannelLaunchIntentUri(Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .line 624
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    .line 625
    const-string v1, "gunestv"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 626
    const-string v1, "launch"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 627
    const-string v1, "channel"

    invoke-virtual {v0, v1, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    .line 628
    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    .line 629
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->toIntentUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method private final buildChannelUri(Lcom/gunes/tv/Channel;)Landroid/net/Uri;
    .locals 3

    .line 799
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "gunestv"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "play"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "channel"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 800
    const-string v1, "channelId"

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 801
    const-string v1, "name"

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 802
    const-string/jumbo v1, "url"

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 803
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string v1, "logo"

    invoke-virtual {v0, v1, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    .line 804
    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    .line 805
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->toIntentUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method private final buildContinuePreviewProgram(JLcom/gunes/tv/VodItemWithProgress;)Landroidx/tvprovider/media/tv/PreviewProgram;
    .locals 9

    .line 243
    invoke-virtual {p3}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getCoverImageUrl()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p3}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v0

    .line 244
    :cond_0
    invoke-virtual {p3}, Lcom/gunes/tv/VodItemWithProgress;->getDurationMs()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/gunes/tv/TvHomeScreenManager;->toTvProviderMillis(J)I

    move-result v1

    .line 245
    invoke-virtual {p3}, Lcom/gunes/tv/VodItemWithProgress;->getLastPositionMs()J

    move-result-wide v2

    add-int/lit8 v4, v1, -0x1

    const/4 v8, 0x1

    .line 246
    invoke-static {v4, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    int-to-long v6, v4

    const-wide/16 v4, 0x1

    invoke-static/range {v2 .. v7}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 248
    invoke-virtual {p3}, Lcom/gunes/tv/VodItemWithProgress;->getLastPositionMs()J

    move-result-wide v3

    invoke-virtual {p3}, Lcom/gunes/tv/VodItemWithProgress;->getDurationMs()J

    move-result-wide v5

    invoke-direct {p0, v3, v4, v5, v6}, Lcom/gunes/tv/TvHomeScreenManager;->buildProgressPercent(JJ)I

    move-result v3

    .line 250
    new-instance v4, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    invoke-direct {v4}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;-><init>()V

    .line 251
    invoke-virtual {v4, p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setChannelId(J)Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    move-result-object p1

    .line 252
    invoke-direct {p0, p3}, Lcom/gunes/tv/TvHomeScreenManager;->buildTitle(Lcom/gunes/tv/VodItemWithProgress;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setTitle(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 253
    invoke-virtual {p3}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/VodItem;->getPlot()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    invoke-virtual {p3}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object p2

    :cond_1
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setDescription(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object p1

    .line 254
    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 255
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p3}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v0, p2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->setPreviewArtwork(Landroidx/tvprovider/media/tv/PreviewProgram$Builder;Ljava/lang/String;Ljava/lang/String;I)V

    .line 257
    sget p2, Lcom/gunes/tv/TvHomeScreenManager;->VOD_CARD_ASPECT_RATIO:I

    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setPosterArtAspectRatio(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 258
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setThumbnailAspectRatio(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 260
    invoke-virtual {p3}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object p2

    const-string v0, "movie"

    invoke-static {p2, v0, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 p2, 0x0

    goto :goto_0

    :cond_2
    const/4 p2, 0x3

    .line 259
    :goto_0
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setType(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 266
    invoke-virtual {p1, v2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setLastPlaybackPositionMillis(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 267
    invoke-virtual {p1, v1}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setDurationMillis(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 268
    invoke-direct {p0, p3}, Lcom/gunes/tv/TvHomeScreenManager;->buildVodUri(Lcom/gunes/tv/VodItemWithProgress;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setIntentUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 269
    invoke-virtual {p1}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->build()Landroidx/tvprovider/media/tv/PreviewProgram;

    move-result-object p1

    const-string p2, "build(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final buildContinueWatchNextProgram(Lcom/gunes/tv/VodItemWithProgress;)Landroidx/tvprovider/media/tv/WatchNextProgram;
    .locals 8

    .line 726
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getCoverImageUrl()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v0

    .line 727
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getDurationMs()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/gunes/tv/TvHomeScreenManager;->toTvProviderMillis(J)I

    move-result v1

    .line 728
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getLastPositionMs()J

    move-result-wide v2

    add-int/lit8 v4, v1, -0x1

    const/4 v5, 0x1

    .line 729
    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    int-to-long v6, v4

    const-wide/16 v4, 0x1

    invoke-static/range {v2 .. v7}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 731
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getLastPositionMs()J

    move-result-wide v3

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getDurationMs()J

    move-result-wide v5

    invoke-direct {p0, v3, v4, v5, v6}, Lcom/gunes/tv/TvHomeScreenManager;->buildProgressPercent(JJ)I

    move-result v3

    .line 733
    new-instance v4, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    invoke-direct {v4}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;-><init>()V

    .line 734
    iget-object v5, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setPackageName(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object v4

    check-cast v4, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 735
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getPlaybackStreamId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setInternalProviderId(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v4

    check-cast v4, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 736
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getPlaybackStreamId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setContentId(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v4

    check-cast v4, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    const/4 v5, 0x0

    .line 737
    invoke-virtual {v4, v5}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setWatchNextType(I)Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    move-result-object v4

    .line 738
    invoke-direct {p0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->buildTitle(Lcom/gunes/tv/VodItemWithProgress;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setTitle(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object v4

    check-cast v4, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 739
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/VodItem;->getPlot()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_1

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v6

    :cond_1
    invoke-virtual {v4, v6}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setDescription(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object v4

    .line 740
    check-cast v4, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 741
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v4, v0, v6, v3}, Lcom/gunes/tv/TvHomeScreenManager;->setWatchNextArtwork(Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;Ljava/lang/String;Ljava/lang/String;I)V

    .line 743
    sget v0, Lcom/gunes/tv/TvHomeScreenManager;->VOD_CARD_ASPECT_RATIO:I

    invoke-virtual {v4, v0}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setPosterArtAspectRatio(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v3

    check-cast v3, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 744
    invoke-virtual {v3, v0}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setThumbnailAspectRatio(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 746
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v3

    const-string v4, "movie"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x3

    .line 745
    :goto_0
    invoke-virtual {v0, v5}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setType(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 749
    invoke-virtual {v0, v2}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setLastPlaybackPositionMillis(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 750
    invoke-virtual {v0, v1}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setDurationMillis(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 751
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setLastEngagementTimeUtcMillis(J)Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    move-result-object v0

    .line 752
    invoke-direct {p0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->buildVodUri(Lcom/gunes/tv/VodItemWithProgress;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setIntentUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 753
    invoke-virtual {p1}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->build()Landroidx/tvprovider/media/tv/WatchNextProgram;

    move-result-object p1

    .line 755
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1
.end method

.method private final buildEpisodeTag(Lcom/gunes/tv/VodItemWithProgress;)Ljava/lang/String;
    .locals 3

    .line 961
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "series"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 963
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getEpisodeTitle()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0, v0}, Lcom/gunes/tv/TvHomeScreenManager;->parseSeasonEpisodeTag(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_3

    .line 964
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getEpisodeNumber()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    goto :goto_1

    :cond_2
    move-object v0, v1

    :cond_3
    :goto_1
    if-eqz v0, :cond_4

    .line 966
    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 967
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    const/16 v2, 0x30

    invoke-static {p1, v1, v2}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "S"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "E"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    return-object v1
.end method

.method private final buildLauncherArtUri(Ljava/lang/String;IIFI)Landroid/net/Uri;
    .locals 7

    .line 824
    sget-object v0, Lcom/gunes/tv/LauncherArtworkProvider;->Companion:Lcom/gunes/tv/LauncherArtworkProvider$Companion;

    .line 825
    iget-object v1, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 824
    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/LauncherArtworkProvider$Companion;->buildUri(Landroid/content/Context;Ljava/lang/String;IIFI)Landroid/net/Uri;

    move-result-object p1

    .line 832
    :try_start_0
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p2, p0

    check-cast p2, Lcom/gunes/tv/TvHomeScreenManager;

    .line 833
    iget-object p2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string/jumbo p3, "r"

    invoke-virtual {p2, p1, p3}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p2

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    check-cast p2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object p4, p2

    check-cast p4, Landroid/os/ParcelFileDescriptor;

    sget-object p4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {p2, p3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    sget-object p3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p3, v0

    :try_start_3
    throw p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    move-object p4, v0

    :try_start_4
    invoke-static {p2, p3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p4

    .line 832
    :cond_0
    :goto_0
    invoke-static {p3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object p2, v0

    sget-object p3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 834
    :goto_1
    invoke-static {p2}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 835
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Launcher afisi cache\'lenemedi: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "TvHomeScreen"

    invoke-static {p4, p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-object p1
.end method

.method static synthetic buildLauncherArtUri$default(Lcom/gunes/tv/TvHomeScreenManager;Ljava/lang/String;IIFIILjava/lang/Object;)Landroid/net/Uri;
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 817
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/TvHomeScreenManager;->buildLauncherArtUri(Ljava/lang/String;IIFI)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private final buildPreparedVodArtUri(Ljava/lang/String;Ljava/lang/String;I)Landroid/net/Uri;
    .locals 6

    if-eqz p1, :cond_1

    .line 865
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_2

    .line 866
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "placeholder:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2
    move-object v1, p1

    const/16 v3, 0x384

    const v4, 0x3f8a3d71    # 1.08f

    const/16 v2, 0x640

    move-object v0, p0

    move v5, p3

    .line 867
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/TvHomeScreenManager;->buildLauncherArtUri(Ljava/lang/String;IIFI)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method static synthetic buildPreparedVodArtUri$default(Lcom/gunes/tv/TvHomeScreenManager;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Landroid/net/Uri;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 860
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/TvHomeScreenManager;->buildPreparedVodArtUri(Ljava/lang/String;Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private final buildProgressPercent(JJ)I
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_1

    cmp-long v0, p3, v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x64

    int-to-long v0, v0

    mul-long/2addr p1, v0

    .line 886
    div-long/2addr p1, p3

    long-to-int p1, p1

    const/4 p2, 0x1

    const/16 p3, 0x63

    invoke-static {p1, p2, p3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private final buildTitle(Lcom/gunes/tv/VodItemWithProgress;)Ljava/lang/String;
    .locals 5

    .line 927
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "series"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 928
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->tv_preview_content_type_series:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 930
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->tv_preview_content_type_movie:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 927
    :goto_0
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 932
    invoke-direct {p0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->buildEpisodeTag(Lcom/gunes/tv/VodItemWithProgress;)Ljava/lang/String;

    move-result-object v1

    .line 933
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v2

    .line 934
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getEpisodeTitle()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    if-eqz p1, :cond_1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    move-object p1, v3

    :goto_1
    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_3

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    move-object v3, p1

    .line 936
    :cond_3
    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 937
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 938
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_4

    goto :goto_3

    .line 939
    :cond_4
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 940
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 942
    :cond_5
    :goto_3
    const-string v0, " | "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 943
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 944
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_6

    goto :goto_4

    .line 945
    :cond_6
    const-string v0, " - "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 946
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 936
    :cond_7
    :goto_4
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final buildVodUri(Lcom/gunes/tv/VodItemWithProgress;)Landroid/net/Uri;
    .locals 3

    .line 789
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "gunestv"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "play"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string/jumbo v1, "vod"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 790
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/VodItem;->getSourceId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sourceId"

    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 791
    const-string/jumbo v1, "streamId"

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getPlaybackStreamId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 792
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getLastPositionMs()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "startMs"

    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 793
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v1, "type"

    invoke-virtual {v0, v1, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    .line 794
    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    .line 795
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->toIntentUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method private final buildWatchlistInternalProviderId(Lcom/gunes/tv/WatchlistItem;)Ljava/lang/String;
    .locals 3

    .line 877
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getSourceId()I

    move-result v0

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getStreamId()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "watchlist:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final buildWatchlistPreviewProgram(JLcom/gunes/tv/WatchlistPreviewItem;)Landroidx/tvprovider/media/tv/PreviewProgram;
    .locals 7

    .line 276
    new-instance v0, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    invoke-direct {v0}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;-><init>()V

    .line 277
    invoke-virtual {v0, p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setChannelId(J)Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    move-result-object p1

    .line 278
    invoke-virtual {p3}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/gunes/tv/TvHomeScreenManager;->buildWatchlistTitle(Lcom/gunes/tv/WatchlistItem;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setTitle(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 279
    invoke-virtual {p3}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/WatchlistItem;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setDescription(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object p1

    .line 280
    move-object v1, p1

    check-cast v1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 281
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p3}, Lcom/gunes/tv/WatchlistPreviewItem;->getArtUrl()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-virtual {p3}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p1

    :cond_0
    move-object v2, p1

    invoke-virtual {p3}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getName()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/TvHomeScreenManager;->setPreviewArtwork$default(Lcom/gunes/tv/TvHomeScreenManager;Landroidx/tvprovider/media/tv/PreviewProgram$Builder;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    .line 283
    sget p1, Lcom/gunes/tv/TvHomeScreenManager;->VOD_CARD_ASPECT_RATIO:I

    invoke-virtual {v1, p1}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setPosterArtAspectRatio(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p2

    check-cast p2, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 284
    invoke-virtual {p2, p1}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setThumbnailAspectRatio(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 286
    invoke-virtual {p3}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/WatchlistItem;->getType()Ljava/lang/String;

    move-result-object p2

    const-string v1, "movie"

    const/4 v2, 0x1

    invoke-static {p2, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    xor-int/2addr p2, v2

    .line 285
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setType(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 292
    invoke-virtual {p3}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/gunes/tv/TvHomeScreenManager;->buildWatchlistUri(Lcom/gunes/tv/WatchlistItem;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setIntentUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;

    .line 293
    invoke-virtual {p1}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->build()Landroidx/tvprovider/media/tv/PreviewProgram;

    move-result-object p1

    const-string p2, "build(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final buildWatchlistTitle(Lcom/gunes/tv/WatchlistItem;)Ljava/lang/String;
    .locals 3

    .line 952
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getType()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "series"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 953
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->tv_preview_content_type_series:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 955
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->tv_preview_content_type_movie:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 952
    :goto_0
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 957
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " | "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final buildWatchlistUri(Lcom/gunes/tv/WatchlistItem;)Landroid/net/Uri;
    .locals 3

    .line 809
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "gunestv"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "play"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string/jumbo v1, "watchlist"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 810
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getSourceId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sourceId"

    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 811
    const-string/jumbo v1, "streamId"

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getStreamId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 812
    const-string/jumbo v1, "type"

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    .line 813
    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    .line 814
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->toIntentUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method private final buildWatchlistWatchNextProgram(Lcom/gunes/tv/WatchlistPreviewItem;)Landroidx/tvprovider/media/tv/WatchNextProgram;
    .locals 9

    .line 759
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gunes/tv/TvHomeScreenManager;->buildWatchlistInternalProviderId(Lcom/gunes/tv/WatchlistItem;)Ljava/lang/String;

    move-result-object v0

    .line 760
    new-instance v1, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    invoke-direct {v1}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;-><init>()V

    .line 761
    iget-object v2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setPackageName(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object v1

    check-cast v1, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 762
    invoke-virtual {v1, v0}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setInternalProviderId(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 763
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/WatchlistItem;->getSourceId()I

    move-result v1

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gunes/tv/WatchlistItem;->getStreamId()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setContentId(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    const/4 v1, 0x1

    .line 764
    invoke-virtual {v0, v1}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setWatchNextType(I)Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    move-result-object v0

    .line 765
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/gunes/tv/TvHomeScreenManager;->buildWatchlistTitle(Lcom/gunes/tv/WatchlistItem;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setTitle(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 766
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gunes/tv/WatchlistItem;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setDescription(Ljava/lang/String;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    move-result-object v0

    .line 767
    move-object v3, v0

    check-cast v3, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 768
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getArtUrl()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/WatchlistItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v0

    :cond_0
    move-object v4, v0

    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/WatchlistItem;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v8}, Lcom/gunes/tv/TvHomeScreenManager;->setWatchNextArtwork$default(Lcom/gunes/tv/TvHomeScreenManager;Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    .line 770
    sget v0, Lcom/gunes/tv/TvHomeScreenManager;->VOD_CARD_ASPECT_RATIO:I

    invoke-virtual {v3, v0}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setPosterArtAspectRatio(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v3

    check-cast v3, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 771
    invoke-virtual {v3, v0}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setThumbnailAspectRatio(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 773
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/WatchlistItem;->getType()Ljava/lang/String;

    move-result-object v3

    const-string v4, "movie"

    invoke-static {v3, v4, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    xor-int/2addr v1, v3

    .line 772
    invoke-virtual {v0, v1}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setType(I)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 779
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/WatchlistItem;->getAddedTimestamp()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setLastEngagementTimeUtcMillis(J)Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    move-result-object v0

    .line 780
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->buildWatchlistUri(Lcom/gunes/tv/WatchlistItem;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setIntentUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BasePreviewProgram$Builder;

    move-result-object p1

    check-cast p1, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;

    .line 781
    invoke-virtual {p1}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->build()Landroidx/tvprovider/media/tv/WatchNextProgram;

    move-result-object p1

    .line 783
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1
.end method

.method private final ensureChannelBrowsableByProvider(J)V
    .locals 4

    .line 571
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 573
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 574
    const-string v1, "browsable"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 576
    iget-object v1, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 577
    invoke-static {p1, p2}, Landroidx/tvprovider/media/tv/TvContractCompat;->buildChannelUri(J)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    .line 576
    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 586
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Kanal browsable g\u00fcncellenemedi: id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TvHomeScreen"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :catch_1
    :goto_0
    return-void
.end method

.method private final findExistingChannelId(Ljava/lang/String;)Ljava/lang/Long;
    .locals 4

    const/4 v0, 0x0

    .line 592
    :try_start_0
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->getHelper()Landroidx/tvprovider/media/tv/PreviewChannelHelper;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/tvprovider/media/tv/PreviewChannelHelper;->getAllChannels()Ljava/util/List;

    move-result-object v1

    const-string v2, "getAllChannels(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 1029
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroidx/tvprovider/media/tv/PreviewChannel;

    .line 593
    invoke-virtual {v3}, Landroidx/tvprovider/media/tv/PreviewChannel;->getInternalProviderId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v2, v0

    .line 592
    :goto_0
    check-cast v2, Landroidx/tvprovider/media/tv/PreviewChannel;

    if-eqz v2, :cond_2

    .line 594
    invoke-virtual {v2}, Landroidx/tvprovider/media/tv/PreviewChannel;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_2
    return-object v0
.end method

.method private final getHelper()Landroidx/tvprovider/media/tv/PreviewChannelHelper;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager;->helper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/PreviewChannelHelper;

    return-object v0
.end method

.method private final getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 21

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    const-string v5, "Preview channel olu\u015fturuldu: "

    const-string v0, "Kanal kaydi gecersiz/silinmis, yeniden olusturulacak: "

    const-string v6, "PreviewChannelHelper publish hatasi, raw insert denenecek: "

    .line 480
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "gunestv_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 481
    invoke-direct {v1}, Lcom/gunes/tv/TvHomeScreenManager;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v8

    const-wide/16 v9, -0x1

    invoke-interface {v8, v2, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v11

    cmp-long v8, v11, v9

    .line 482
    const-string v10, " (id="

    const-string v13, ")"

    const-string v14, "TvHomeScreen"

    if-eqz v8, :cond_3

    .line 485
    :try_start_0
    iget-object v8, v1, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    .line 486
    invoke-static {v11, v12}, Landroidx/tvprovider/media/tv/TvContractCompat;->buildChannelUri(J)Landroid/net/Uri;

    move-result-object v16

    .line 488
    const-string v8, "_id"

    .line 489
    const-string v9, "internal_provider_id"

    filled-new-array {v8, v9}, [Ljava/lang/String;

    move-result-object v17

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    .line 485
    invoke-virtual/range {v15 .. v20}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 495
    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    move-object v9, v8

    check-cast v9, Landroid/database/Cursor;

    .line 496
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v15

    move/from16 v16, v15

    const/4 v15, 0x1

    if-nez v16, :cond_0

    const/4 v9, 0x0

    :goto_0
    const/4 v15, 0x0

    goto :goto_1

    .line 497
    :cond_0
    invoke-interface {v9, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 498
    invoke-static {v9, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 495
    :goto_1
    :try_start_2
    invoke-static {v8, v15}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const/4 v8, 0x1

    if-ne v9, v8, :cond_2

    .line 501
    invoke-direct {v1, v11, v12}, Lcom/gunes/tv/TvHomeScreenManager;->ensureChannelBrowsableByProvider(J)V

    .line 502
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catchall_0
    move-exception v0

    const/4 v15, 0x0

    move-object v9, v0

    .line 495
    :try_start_3
    throw v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v8, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_1
    const/4 v15, 0x0

    .line 505
    :cond_2
    invoke-direct {v1}, Lcom/gunes/tv/TvHomeScreenManager;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 508
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (eski id="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 506
    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    const/4 v15, 0x0

    .line 515
    :goto_2
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Kanal sorgulama hatasi, stale id temizleniyor: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 516
    check-cast v0, Ljava/lang/Throwable;

    .line 513
    invoke-static {v14, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 518
    invoke-direct {v1}, Lcom/gunes/tv/TvHomeScreenManager;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_3

    :cond_3
    const/4 v15, 0x0

    .line 523
    :goto_3
    invoke-direct {v1, v7}, Lcom/gunes/tv/TvHomeScreenManager;->findExistingChannelId(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_4

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    .line 524
    invoke-direct {v1}, Lcom/gunes/tv/TvHomeScreenManager;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 525
    invoke-direct {v1, v3, v4}, Lcom/gunes/tv/TvHomeScreenManager;->ensureChannelBrowsableByProvider(J)V

    .line 526
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 530
    :cond_4
    :try_start_5
    invoke-direct/range {p0 .. p1}, Lcom/gunes/tv/TvHomeScreenManager;->buildChannelLaunchIntentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    .line 531
    new-instance v0, Landroidx/tvprovider/media/tv/PreviewChannel$Builder;

    invoke-direct {v0}, Landroidx/tvprovider/media/tv/PreviewChannel$Builder;-><init>()V

    .line 532
    move-object v9, v3

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v0, v9}, Landroidx/tvprovider/media/tv/PreviewChannel$Builder;->setDisplayName(Ljava/lang/CharSequence;)Landroidx/tvprovider/media/tv/PreviewChannel$Builder;

    move-result-object v0

    .line 533
    move-object v9, v4

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v0, v9}, Landroidx/tvprovider/media/tv/PreviewChannel$Builder;->setDescription(Ljava/lang/CharSequence;)Landroidx/tvprovider/media/tv/PreviewChannel$Builder;

    move-result-object v0

    .line 534
    invoke-virtual {v0, v8}, Landroidx/tvprovider/media/tv/PreviewChannel$Builder;->setAppLinkIntentUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/PreviewChannel$Builder;

    move-result-object v0

    .line 535
    invoke-virtual {v0, v7}, Landroidx/tvprovider/media/tv/PreviewChannel$Builder;->setInternalProviderId(Ljava/lang/String;)Landroidx/tvprovider/media/tv/PreviewChannel$Builder;

    move-result-object v0

    .line 536
    invoke-virtual {v0}, Landroidx/tvprovider/media/tv/PreviewChannel$Builder;->build()Landroidx/tvprovider/media/tv/PreviewChannel;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 540
    :try_start_6
    const-string v9, "preview_channel_id_continue"

    invoke-static {v2, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 543
    invoke-direct {v1}, Lcom/gunes/tv/TvHomeScreenManager;->getHelper()Landroidx/tvprovider/media/tv/PreviewChannelHelper;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroidx/tvprovider/media/tv/PreviewChannelHelper;->publishDefaultChannel(Landroidx/tvprovider/media/tv/PreviewChannel;)J

    move-result-wide v6

    goto :goto_4

    .line 545
    :cond_5
    invoke-direct {v1}, Lcom/gunes/tv/TvHomeScreenManager;->getHelper()Landroidx/tvprovider/media/tv/PreviewChannelHelper;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroidx/tvprovider/media/tv/PreviewChannelHelper;->publishChannel(Landroidx/tvprovider/media/tv/PreviewChannel;)J

    move-result-wide v6
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 548
    :try_start_7
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v9, v0

    check-cast v9, Ljava/lang/Throwable;

    invoke-static {v14, v6, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 549
    invoke-direct {v1, v3, v4, v8, v7}, Lcom/gunes/tv/TvHomeScreenManager;->insertChannelFallback(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    .line 556
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    invoke-direct {v1, v6, v7}, Lcom/gunes/tv/TvHomeScreenManager;->storeChannelLogo(J)V

    .line 560
    invoke-direct {v1, v6, v7}, Lcom/gunes/tv/TvHomeScreenManager;->ensureChannelBrowsableByProvider(J)V

    .line 562
    invoke-direct {v1}, Lcom/gunes/tv/TvHomeScreenManager;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 563
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    goto :goto_5

    .line 554
    :cond_6
    throw v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    :catch_3
    move-exception v0

    .line 565
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Channel olu\u015fturulamad\u0131: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v14, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v9, v15

    :goto_5
    return-object v9
.end method

.method private final getPrefs()Landroid/content/SharedPreferences;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager;->prefs$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    return-object v0
.end method

.method private static final helper_delegate$lambda$0(Lcom/gunes/tv/TvHomeScreenManager;)Landroidx/tvprovider/media/tv/PreviewChannelHelper;
    .locals 1

    .line 60
    new-instance v0, Landroidx/tvprovider/media/tv/PreviewChannelHelper;

    iget-object p0, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Landroidx/tvprovider/media/tv/PreviewChannelHelper;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private final insertChannelFallback(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/Long;
    .locals 4

    const/4 v0, 0x0

    .line 607
    :try_start_0
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 608
    const-string/jumbo v2, "type"

    const-string v3, "TYPE_PREVIEW"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 609
    const-string v2, "display_name"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    const-string v2, "description"

    invoke-virtual {v1, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 611
    const-string p2, "app_link_intent_uri"

    invoke-virtual {p3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 612
    const-string p2, "internal_provider_id"

    invoke-virtual {v1, p2, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 614
    iget-object p2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    sget-object p3, Landroidx/tvprovider/media/tv/TvContractCompat$Channels;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p2, p3, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    return-object v0

    .line 616
    :cond_0
    invoke-static {p2}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p2

    .line 618
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Raw channel insert fallback ba\u015far\u0131s\u0131z: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p2, Ljava/lang/Throwable;

    const-string p3, "TvHomeScreen"

    invoke-static {p3, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private final parseSeasonEpisodeTag(Ljava/lang/String;)Lkotlin/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 972
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(?i)s\\s*(\\d{1,2})\\s*e\\s*(\\d{1,3})"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, p1, v1, v2, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v3

    .line 973
    :cond_0
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 974
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 975
    invoke-static {v0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v3
.end method

.method private static final prefs_delegate$lambda$0(Lcom/gunes/tv/TvHomeScreenManager;)Landroid/content/SharedPreferences;
    .locals 2

    .line 59
    iget-object p0, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    const-string/jumbo v0, "tv_home_screen"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private final readExistingWatchNextMap()Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 697
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    .line 699
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 700
    sget-object v3, Landroidx/tvprovider/media/tv/TvContractCompat$WatchNextPrograms;->CONTENT_URI:Landroid/net/Uri;

    .line 702
    const-string v0, "_id"

    .line 703
    const-string v4, "internal_provider_id"

    .line 704
    const-string v5, "package_name"

    filled-new-array {v0, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    .line 699
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-nez v0, :cond_0

    return-object v1

    .line 710
    :cond_0
    move-object v2, v0

    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v0, v2

    check-cast v0, Landroid/database/Cursor;

    .line 711
    :cond_1
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x0

    .line 712
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    const/4 v5, 0x1

    .line 713
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_2

    goto :goto_0

    :cond_2
    const/4 v6, 0x2

    .line 714
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 715
    iget-object v7, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 716
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v1, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 718
    :cond_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x0

    .line 710
    :try_start_2
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v1

    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    .line 720
    const-string v2, "Watch Next listesi okunamad\u0131"

    check-cast v0, Ljava/lang/Throwable;

    const-string v3, "TvHomeScreen"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private final replaceChannelPrograms(JLjava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Landroidx/tvprovider/media/tv/PreviewProgram;",
            ">;)V"
        }
    .end annotation

    .line 658
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 659
    iget-object v1, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 660
    sget-object v3, Landroidx/tvprovider/media/tv/TvContractCompat$PreviewPrograms;->CONTENT_URI:Landroid/net/Uri;

    .line 662
    const-string v1, "_id"

    .line 663
    const-string v4, "channel_id"

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    .line 659
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast v1, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 668
    :try_start_1
    move-object v3, v1

    check-cast v3, Landroid/database/Cursor;

    .line 669
    :cond_0
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x0

    .line 670
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    const/4 v6, 0x1

    .line 671
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    cmp-long v6, v6, p1

    if-nez v6, :cond_0

    .line 673
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 676
    :cond_1
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 668
    :try_start_2
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p3, v0

    :try_start_3
    throw p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v1, p3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 677
    :cond_2
    :goto_1
    check-cast v0, Ljava/lang/Iterable;

    .line 1031
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    .line 678
    iget-object v1, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 679
    invoke-static {v3, v4}, Landroidx/tvprovider/media/tv/TvContractCompat;->buildPreviewProgramUri(J)Landroid/net/Uri;

    move-result-object v3

    .line 678
    invoke-virtual {v1, v3, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_2

    .line 685
    :cond_3
    check-cast p3, Ljava/lang/Iterable;

    .line 1033
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_3
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/tvprovider/media/tv/PreviewProgram;

    .line 686
    iget-object v1, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 687
    sget-object v2, Landroidx/tvprovider/media/tv/TvContractCompat$PreviewPrograms;->CONTENT_URI:Landroid/net/Uri;

    .line 688
    invoke-virtual {v0}, Landroidx/tvprovider/media/tv/PreviewProgram;->toContentValues()Landroid/content/ContentValues;

    move-result-object v0

    .line 686
    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :cond_4
    return-void

    :catch_0
    move-exception v0

    move-object p3, v0

    .line 692
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Channel programlar\u0131 g\u00fcncellenemedi: channelId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p3, Ljava/lang/Throwable;

    const-string p2, "TvHomeScreen"

    invoke-static {p2, p1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final setPreviewArtwork(Landroidx/tvprovider/media/tv/PreviewProgram$Builder;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 855
    invoke-direct {p0, p2, p3, p4}, Lcom/gunes/tv/TvHomeScreenManager;->buildPreparedVodArtUri(Ljava/lang/String;Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object p2

    .line 856
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setPosterArtUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    .line 857
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/PreviewProgram$Builder;->setThumbnailUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    return-void
.end method

.method static synthetic setPreviewArtwork$default(Lcom/gunes/tv/TvHomeScreenManager;Landroidx/tvprovider/media/tv/PreviewProgram$Builder;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 850
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/TvHomeScreenManager;->setPreviewArtwork(Landroidx/tvprovider/media/tv/PreviewProgram$Builder;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private final setWatchNextArtwork(Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 845
    invoke-direct {p0, p2, p3, p4}, Lcom/gunes/tv/TvHomeScreenManager;->buildPreparedVodArtUri(Ljava/lang/String;Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object p2

    .line 846
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setPosterArtUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    .line 847
    invoke-virtual {p1, p2}, Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;->setThumbnailUri(Landroid/net/Uri;)Landroidx/tvprovider/media/tv/BaseProgram$Builder;

    return-void
.end method

.method static synthetic setWatchNextArtwork$default(Lcom/gunes/tv/TvHomeScreenManager;Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 840
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/TvHomeScreenManager;->setWatchNextArtwork(Landroidx/tvprovider/media/tv/WatchNextProgram$Builder;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private final storeChannelLogo(J)V
    .locals 5

    .line 638
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "getApplicationIcon(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 640
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x50

    invoke-static {v2, v2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v3, "createBitmap(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 641
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v4, 0x0

    .line 642
    invoke-virtual {v0, v4, v4, v2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 643
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 645
    invoke-static {p1, p2}, Landroidx/tvprovider/media/tv/TvContractCompat;->buildChannelLogoUri(J)Landroid/net/Uri;

    move-result-object v0

    .line 646
    iget-object v2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v2, v0

    check-cast v2, Ljava/io/OutputStream;

    .line 647
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x64

    invoke-virtual {v1, v3, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x0

    .line 646
    :try_start_2
    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception v1

    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    .line 650
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Kanal logosu kaydedilemedi: channelId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Ljava/lang/Throwable;

    const-string p2, "TvHomeScreen"

    invoke-static {p2, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final toIntentUri(Landroid/net/Uri;)Landroid/net/Uri;
    .locals 2

    .line 919
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 920
    iget-object p1, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 921
    const-string p1, "android.intent.category.BROWSABLE"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 923
    invoke-virtual {v0, p1}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v0, "parse(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final toTvProviderMillis(J)I
    .locals 6

    const-wide/16 v2, 0x1

    const-wide/32 v4, 0x7fffffff

    move-wide v0, p1

    .line 881
    invoke-static/range {v0 .. v5}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide p1

    long-to-int p1, p1

    return p1
.end method

.method public static synthetic updateContinueWatchingChannel$default(Lcom/gunes/tv/TvHomeScreenManager;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)J
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 188
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    .line 186
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TvHomeScreenManager;->updateContinueWatchingChannel(Ljava/util/List;Ljava/util/List;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic updateWatchNextRow$default(Lcom/gunes/tv/TvHomeScreenManager;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 67
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    .line 65
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TvHomeScreenManager;->updateWatchNextRow(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public final deleteChannel(Ljava/lang/String;)V
    .locals 5

    const-string v0, "keyPrefs"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 330
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-wide/16 v1, -0x1

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-eqz v0, :cond_0

    .line 333
    :try_start_0
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->getHelper()Landroidx/tvprovider/media/tv/PreviewChannelHelper;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Landroidx/tvprovider/media/tv/PreviewChannelHelper;->deletePreviewChannel(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 335
    const-string v1, "Channel silinemedi"

    check-cast v0, Ljava/lang/Throwable;

    const-string v2, "TvHomeScreen"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 337
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method public final dumpOwnChannelsState(Ljava/lang/String;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "TV_DEBUG["

    const-string v4, "TvHomeScreen"

    const-string/jumbo v0, "reason"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 348
    :try_start_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    .line 349
    iget-object v5, v1, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 350
    sget-object v7, Landroidx/tvprovider/media/tv/TvContractCompat$PreviewPrograms;->CONTENT_URI:Landroid/net/Uri;

    .line 351
    const-string v5, "channel_id"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v9, 0x0

    .line 349
    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v5, :cond_2

    check-cast v5, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 355
    :try_start_1
    move-object v9, v5

    check-cast v9, Landroid/database/Cursor;

    .line 356
    :goto_0
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v10

    if-eqz v10, :cond_1

    .line 357
    invoke-interface {v9, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 358
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    if-eqz v10, :cond_0

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_1

    :cond_0
    move v10, v8

    :goto_1
    add-int/2addr v10, v7

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v0, v12, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 360
    :cond_1
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 355
    :try_start_2
    invoke-static {v5, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v6, v0

    :try_start_3
    throw v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v5, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 363
    :cond_2
    :goto_2
    iget-object v5, v1, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    .line 364
    sget-object v10, Landroidx/tvprovider/media/tv/TvContractCompat$Channels;->CONTENT_URI:Landroid/net/Uri;

    .line 366
    const-string v5, "_id"

    .line 367
    const-string v11, "display_name"

    .line 368
    const-string v12, "browsable"

    .line 369
    const-string v13, "internal_provider_id"

    .line 370
    const-string v14, "package_name"

    filled-new-array {v5, v11, v12, v13, v14}, [Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v12, 0x0

    .line 363
    invoke-virtual/range {v9 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    if-eqz v5, :cond_6

    check-cast v5, Ljava/io/Closeable;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 375
    :try_start_5
    move-object v9, v5

    check-cast v9, Landroid/database/Cursor;

    move v10, v8

    .line 376
    :goto_3
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v11

    if-eqz v11, :cond_5

    .line 377
    invoke-interface {v9, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    .line 378
    invoke-interface {v9, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x2

    .line 379
    invoke-interface {v9, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    const/4 v15, 0x3

    .line 380
    invoke-interface {v9, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    const/4 v7, 0x4

    .line 381
    invoke-interface {v9, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 382
    iget-object v8, v1, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    add-int/lit8 v10, v10, 0x1

    .line 384
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_4

    :cond_3
    const/4 v7, 0x0

    .line 387
    :goto_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "] channelId="

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " name="

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " browsable="

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " internalId="

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " programCount="

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 385
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v6, 0x0

    :cond_4
    const/4 v7, 0x1

    const/4 v8, 0x0

    goto :goto_3

    .line 390
    :cond_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const/4 v0, 0x0

    .line 375
    :try_start_6
    invoke-static {v5, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    move v8, v10

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object v6, v0

    :try_start_7
    throw v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-static {v5, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_6
    const/4 v8, 0x0

    .line 391
    :goto_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "] ownChannelCount="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 393
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] channel dump failed"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v4, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public final ensureOwnChannelsBrowsable()V
    .locals 7

    .line 454
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 455
    sget-object v2, Landroidx/tvprovider/media/tv/TvContractCompat$Channels;->CONTENT_URI:Landroid/net/Uri;

    .line 457
    const-string v0, "_id"

    .line 458
    const-string v3, "package_name"

    .line 459
    const-string v4, "browsable"

    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    .line 454
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_2

    move-object v1, v0

    check-cast v1, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 464
    :try_start_1
    move-object v0, v1

    check-cast v0, Landroid/database/Cursor;

    .line 465
    :cond_0
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    .line 466
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    const/4 v4, 0x1

    .line 467
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 468
    iget-object v5, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 469
    invoke-direct {p0, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->ensureChannelBrowsableByProvider(J)V

    goto :goto_0

    .line 471
    :cond_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x0

    .line 464
    :try_start_2
    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception v0

    .line 473
    const-string v1, "ensureOwnChannelsBrowsable ba\u015far\u0131s\u0131z"

    check-cast v0, Ljava/lang/Throwable;

    const-string v2, "TvHomeScreen"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public final isChannelApproved(Ljava/lang/String;)Z
    .locals 5

    const-string v0, "keyPrefs"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 299
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-wide/16 v1, -0x1

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long p1, v3, v1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final removeFromWatchNext(Ljava/lang/String;)V
    .locals 5

    const-string v0, "Watch Next \u00f6\u011fesi silinemedi: "

    const-string/jumbo v1, "streamId"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    sget-object v1, Lcom/gunes/tv/TvHomeScreenManager;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 110
    :try_start_0
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->readExistingWatchNextMap()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 111
    iget-object v4, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 112
    invoke-static {v2, v3}, Landroidx/tvprovider/media/tv/TvContractCompat;->buildWatchNextProgramUri(J)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    .line 111
    invoke-virtual {v4, v2, v3, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 108
    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception v2

    .line 115
    :try_start_1
    const-string v3, "TvHomeScreen"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v2, Ljava/lang/Throwable;

    invoke-static {v3, p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 108
    :goto_0
    monitor-exit v1

    return-void

    :goto_1
    monitor-exit v1

    throw p1
.end method

.method public final resetAllChannels()V
    .locals 6

    .line 308
    const-string v0, "TvHomeScreen"

    .line 309
    :try_start_0
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->getHelper()Landroidx/tvprovider/media/tv/PreviewChannelHelper;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/tvprovider/media/tv/PreviewChannelHelper;->getAllChannels()Ljava/util/List;

    move-result-object v1

    const-string v2, "getAllChannels(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 1027
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catch_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/tvprovider/media/tv/PreviewChannel;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 311
    :try_start_1
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->getHelper()Landroidx/tvprovider/media/tv/PreviewChannelHelper;

    move-result-object v3

    invoke-virtual {v2}, Landroidx/tvprovider/media/tv/PreviewChannel;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Landroidx/tvprovider/media/tv/PreviewChannelHelper;->deletePreviewChannel(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_1
    move-exception v1

    .line 316
    const-string v2, "Kanallar helper ile temizlenemedi"

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 318
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 319
    const-string v2, "preview_channel_id_favorites"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 320
    const-string v2, "preview_channel_id_watchlist"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 321
    const-string v2, "preview_channel_id_continue"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 322
    const-string v2, "preview_channel_id_recent_tv"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 323
    const-string v2, "preview_channel_id_recent_radio"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 324
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 325
    const-string v1, "T\u00fcm preview kanallar\u0131 s\u0131f\u0131rland\u0131"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final setupPreviewChannels()V
    .locals 8

    .line 408
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->tv_preview_channel_continue_title:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 409
    iget-object v2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->tv_preview_channel_continue_desc:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 406
    const-string v3, "preview_channel_id_continue"

    invoke-direct {p0, v3, v0, v2}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    .line 413
    iget-object v2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->tv_preview_channel_favorites_title:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 414
    iget-object v3, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->tv_preview_channel_favorites_desc:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 411
    const-string v4, "preview_channel_id_favorites"

    invoke-direct {p0, v4, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    .line 418
    iget-object v3, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->tv_preview_channel_watchlist_title:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 419
    iget-object v4, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v5, Lcom/gunes/tv/R$string;->tv_preview_channel_watchlist_desc:I

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 416
    const-string v5, "preview_channel_id_watchlist"

    invoke-direct {p0, v5, v3, v4}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    .line 423
    iget-object v4, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v5, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_tv_title:I

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 424
    iget-object v5, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v6, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_tv_desc:I

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 421
    const-string v6, "preview_channel_id_recent_tv"

    invoke-direct {p0, v6, v4, v5}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    .line 428
    iget-object v5, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v6, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_radio_title:I

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 429
    iget-object v6, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v7, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_radio_desc:I

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 426
    const-string v1, "preview_channel_id_recent_radio"

    invoke-direct {p0, v1, v5, v6}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    .line 433
    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "setupPreviewChannels tamamland\u0131: continue="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", fav="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", watch="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", recentTv="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", recentRadio="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 431
    const-string v1, "TvHomeScreen"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final setupSingleChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "keyPrefs"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "description"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 443
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    return-void
.end method

.method public final updateContinueWatchingChannel(Ljava/util/List;Ljava/util/List;)J
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodItemWithProgress;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/WatchlistPreviewItem;",
            ">;)J"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "watchlistItems"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 190
    sget-object v0, Lcom/gunes/tv/TvHomeScreenManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 192
    :try_start_0
    const-string v1, "preview_channel_id_continue"

    .line 193
    iget-object v2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->tv_preview_channel_continue_title:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    iget-object v3, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->tv_preview_channel_continue_desc:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 191
    invoke-direct {p0, v1, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 197
    move-object v3, p1

    check-cast v3, Ljava/lang/Iterable;

    .line 1009
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 1010
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1011
    check-cast v5, Lcom/gunes/tv/VodItemWithProgress;

    .line 197
    invoke-virtual {v5}, Lcom/gunes/tv/VodItemWithProgress;->getPlaybackStreamId()Ljava/lang/String;

    move-result-object v5

    .line 1011
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1012
    :cond_0
    check-cast v4, Ljava/util/List;

    .line 1009
    check-cast v4, Ljava/lang/Iterable;

    .line 197
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v3

    .line 198
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v4

    .line 199
    check-cast p1, Ljava/lang/Iterable;

    const/16 v5, 0x1e

    invoke-static {p1, v5}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1013
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/gunes/tv/VodItemWithProgress;

    .line 200
    invoke-direct {p0, v1, v2, v6}, Lcom/gunes/tv/TvHomeScreenManager;->buildContinuePreviewProgram(JLcom/gunes/tv/VodItemWithProgress;)Landroidx/tvprovider/media/tv/PreviewProgram;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 202
    :cond_1
    check-cast p2, Ljava/lang/Iterable;

    .line 1015
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/Collection;

    .line 1016
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/gunes/tv/WatchlistPreviewItem;

    .line 204
    move-object v8, v3

    check-cast v8, Ljava/lang/Iterable;

    .line 1017
    instance-of v9, v8, Ljava/util/Collection;

    if-eqz v9, :cond_2

    move-object v9, v8

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_3

    .line 1018
    :cond_2
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 205
    invoke-virtual {v7}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v10

    invoke-virtual {v10}, Lcom/gunes/tv/WatchlistItem;->getStreamId()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/gunes/tv/VodStreamIdsKt;->isSameVodStreamFamily(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_2

    .line 1016
    :cond_4
    :goto_3
    invoke-interface {p1, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1020
    :cond_5
    check-cast p1, Ljava/util/List;

    .line 1015
    check-cast p1, Ljava/lang/Iterable;

    .line 208
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p2

    sub-int/2addr v5, p2

    invoke-static {p1, v5}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1021
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/WatchlistPreviewItem;

    .line 210
    invoke-direct {p0, v1, v2, p2}, Lcom/gunes/tv/TvHomeScreenManager;->buildWatchlistPreviewProgram(JLcom/gunes/tv/WatchlistPreviewItem;)Landroidx/tvprovider/media/tv/PreviewProgram;

    move-result-object p2

    invoke-interface {v4, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 198
    :cond_6
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 213
    invoke-direct {p0, v1, v2, p1}, Lcom/gunes/tv/TvHomeScreenManager;->replaceChannelPrograms(JLjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    monitor-exit v0

    return-wide v1

    :cond_7
    monitor-exit v0

    const-wide/16 p1, -0x1

    return-wide p1

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final updateFavoritesChannel(Ljava/util/List;)J
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)J"
        }
    .end annotation

    const-string v0, "channels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 124
    sget-object v0, Lcom/gunes/tv/TvHomeScreenManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 126
    :try_start_0
    const-string v1, "preview_channel_id_favorites"

    .line 127
    iget-object v2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->tv_preview_channel_favorites_title:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    iget-object v3, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->tv_preview_channel_favorites_desc:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    invoke-direct {p0, v1, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 133
    check-cast p1, Ljava/lang/Iterable;

    const/16 v3, 0x1e

    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 997
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 998
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 999
    check-cast v4, Lcom/gunes/tv/Channel;

    const/4 v5, 0x0

    .line 134
    invoke-direct {p0, v1, v2, v4, v5}, Lcom/gunes/tv/TvHomeScreenManager;->buildChannelCardProgram(JLcom/gunes/tv/Channel;Z)Landroidx/tvprovider/media/tv/PreviewProgram;

    move-result-object v4

    .line 999
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1000
    :cond_0
    check-cast v3, Ljava/util/List;

    .line 131
    invoke-direct {p0, v1, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->replaceChannelPrograms(JLjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    monitor-exit v0

    return-wide v1

    :cond_1
    monitor-exit v0

    const-wide/16 v0, -0x1

    return-wide v0

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final updateRecentRadioChannel(Ljava/util/List;)J
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)J"
        }
    .end annotation

    const-string v0, "channels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 166
    sget-object v0, Lcom/gunes/tv/TvHomeScreenManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 168
    :try_start_0
    const-string v1, "preview_channel_id_recent_radio"

    .line 169
    iget-object v2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_radio_title:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 170
    iget-object v3, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_radio_desc:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 167
    invoke-direct {p0, v1, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 175
    check-cast p1, Ljava/lang/Iterable;

    const/16 v3, 0x1e

    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1005
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1006
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1007
    check-cast v4, Lcom/gunes/tv/Channel;

    const/4 v5, 0x1

    .line 176
    invoke-direct {p0, v1, v2, v4, v5}, Lcom/gunes/tv/TvHomeScreenManager;->buildChannelCardProgram(JLcom/gunes/tv/Channel;Z)Landroidx/tvprovider/media/tv/PreviewProgram;

    move-result-object v4

    .line 1007
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1008
    :cond_0
    check-cast v3, Ljava/util/List;

    .line 173
    invoke-direct {p0, v1, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->replaceChannelPrograms(JLjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    monitor-exit v0

    return-wide v1

    :cond_1
    monitor-exit v0

    const-wide/16 v0, -0x1

    return-wide v0

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final updateRecentTvChannel(Ljava/util/List;)J
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)J"
        }
    .end annotation

    const-string v0, "channels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    sget-object v0, Lcom/gunes/tv/TvHomeScreenManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 147
    :try_start_0
    const-string v1, "preview_channel_id_recent_tv"

    .line 148
    iget-object v2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_tv_title:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    iget-object v3, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->tv_preview_channel_recent_tv_desc:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    invoke-direct {p0, v1, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 154
    check-cast p1, Ljava/lang/Iterable;

    const/16 v3, 0x1e

    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1001
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1002
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1003
    check-cast v4, Lcom/gunes/tv/Channel;

    const/4 v5, 0x0

    .line 155
    invoke-direct {p0, v1, v2, v4, v5}, Lcom/gunes/tv/TvHomeScreenManager;->buildChannelCardProgram(JLcom/gunes/tv/Channel;Z)Landroidx/tvprovider/media/tv/PreviewProgram;

    move-result-object v4

    .line 1003
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1004
    :cond_0
    check-cast v3, Ljava/util/List;

    .line 152
    invoke-direct {p0, v1, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->replaceChannelPrograms(JLjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    monitor-exit v0

    return-wide v1

    :cond_1
    monitor-exit v0

    const-wide/16 v0, -0x1

    return-wide v0

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final updateWatchNextRow(Ljava/util/List;Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodItemWithProgress;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/WatchlistPreviewItem;",
            ">;)V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "watchlistItems"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    sget-object v0, Lcom/gunes/tv/TvHomeScreenManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 72
    :try_start_0
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->readExistingWatchNextMap()Ljava/util/Map;

    move-result-object v1

    .line 73
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 979
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    .line 74
    iget-object v4, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 75
    invoke-static {v2, v3}, Landroidx/tvprovider/media/tv/TvContractCompat;->buildWatchNextProgramUri(J)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    .line 74
    invoke-virtual {v4, v2, v3, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 80
    :cond_0
    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .line 981
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 982
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 983
    check-cast v3, Lcom/gunes/tv/VodItemWithProgress;

    .line 80
    invoke-virtual {v3}, Lcom/gunes/tv/VodItemWithProgress;->getPlaybackStreamId()Ljava/lang/String;

    move-result-object v3

    .line 983
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 984
    :cond_1
    check-cast v2, Ljava/util/List;

    .line 981
    check-cast v2, Ljava/lang/Iterable;

    .line 80
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    .line 81
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v2

    .line 82
    check-cast p1, Ljava/lang/Iterable;

    const/16 v3, 0x14

    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 985
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/VodItemWithProgress;

    .line 83
    invoke-direct {p0, v4}, Lcom/gunes/tv/TvHomeScreenManager;->buildContinueWatchNextProgram(Lcom/gunes/tv/VodItemWithProgress;)Landroidx/tvprovider/media/tv/WatchNextProgram;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 85
    :cond_2
    check-cast p2, Ljava/lang/Iterable;

    .line 987
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/Collection;

    .line 988
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/WatchlistPreviewItem;

    .line 87
    move-object v6, v1

    check-cast v6, Ljava/lang/Iterable;

    .line 989
    instance-of v7, v6, Ljava/util/Collection;

    if-eqz v7, :cond_3

    move-object v7, v6

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_4

    .line 990
    :cond_3
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 88
    invoke-virtual {v5}, Lcom/gunes/tv/WatchlistPreviewItem;->getItem()Lcom/gunes/tv/WatchlistItem;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/WatchlistItem;->getStreamId()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/gunes/tv/VodStreamIdsKt;->isSameVodStreamFamily(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_3

    .line 988
    :cond_5
    :goto_4
    invoke-interface {p1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 992
    :cond_6
    check-cast p1, Ljava/util/List;

    .line 987
    check-cast p1, Ljava/lang/Iterable;

    .line 91
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p2

    sub-int/2addr v3, p2

    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 993
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/WatchlistPreviewItem;

    .line 93
    invoke-direct {p0, p2}, Lcom/gunes/tv/TvHomeScreenManager;->buildWatchlistWatchNextProgram(Lcom/gunes/tv/WatchlistPreviewItem;)Landroidx/tvprovider/media/tv/WatchNextProgram;

    move-result-object p2

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 81
    :cond_7
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 97
    check-cast p1, Ljava/lang/Iterable;

    .line 995
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/tvprovider/media/tv/WatchNextProgram;

    .line 98
    invoke-direct {p0}, Lcom/gunes/tv/TvHomeScreenManager;->getHelper()Landroidx/tvprovider/media/tv/PreviewChannelHelper;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroidx/tvprovider/media/tv/PreviewChannelHelper;->publishWatchNextProgram(Landroidx/tvprovider/media/tv/WatchNextProgram;)J

    goto :goto_6

    .line 996
    :cond_8
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception p1

    goto :goto_8

    :catch_0
    move-exception p1

    .line 101
    :try_start_1
    const-string p2, "TvHomeScreen"

    const-string v1, "Watch Next g\u00fcncellenemedi"

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    :goto_7
    monitor-exit v0

    return-void

    :goto_8
    monitor-exit v0

    throw p1
.end method

.method public final updateWatchlistChannel(Ljava/util/List;)J
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/WatchlistPreviewItem;",
            ">;)J"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 222
    sget-object v0, Lcom/gunes/tv/TvHomeScreenManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 224
    :try_start_0
    const-string v1, "preview_channel_id_watchlist"

    .line 225
    iget-object v2, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->tv_preview_channel_watchlist_title:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 226
    iget-object v3, p0, Lcom/gunes/tv/TvHomeScreenManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->tv_preview_channel_watchlist_desc:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 223
    invoke-direct {p0, v1, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->getOrCreateChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 231
    check-cast p1, Ljava/lang/Iterable;

    const/16 v3, 0x1e

    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1023
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1024
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1025
    check-cast v4, Lcom/gunes/tv/WatchlistPreviewItem;

    .line 232
    invoke-direct {p0, v1, v2, v4}, Lcom/gunes/tv/TvHomeScreenManager;->buildWatchlistPreviewProgram(JLcom/gunes/tv/WatchlistPreviewItem;)Landroidx/tvprovider/media/tv/PreviewProgram;

    move-result-object v4

    .line 1025
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1026
    :cond_0
    check-cast v3, Ljava/util/List;

    .line 229
    invoke-direct {p0, v1, v2, v3}, Lcom/gunes/tv/TvHomeScreenManager;->replaceChannelPrograms(JLjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 222
    monitor-exit v0

    return-wide v1

    :cond_1
    monitor-exit v0

    const-wide/16 v0, -0x1

    return-wide v0

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method
