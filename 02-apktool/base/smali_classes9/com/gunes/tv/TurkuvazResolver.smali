.class public final Lcom/gunes/tv/TurkuvazResolver;
.super Ljava/lang/Object;
.source "TurkuvazResolver.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;,
        Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0002\u0012\u0013B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0005J\u000e\u0010\u000c\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J\u000e\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J&\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u00052\u0014\u0008\u0002\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/gunes/tv/TurkuvazResolver;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "CHANNEL_CONFIGS",
        "",
        "Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;",
        "isSupportedUrl",
        "",
        "url",
        "isSignedStreamUrl",
        "isUnsignedAtvDaionManifestUrl",
        "resolveSync",
        "Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;",
        "inputUrl",
        "initialHeaders",
        "ResolvedMedia",
        "ChannelConfig",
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

.field private static final CHANNEL_CONFIGS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;",
            ">;"
        }
    .end annotation
.end field

.field public static final INSTANCE:Lcom/gunes/tv/TurkuvazResolver;

.field private static final TAG:Ljava/lang/String; = "TurkuvazResolver"


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/gunes/tv/TurkuvazResolver;

    invoke-direct {v0}, Lcom/gunes/tv/TurkuvazResolver;-><init>()V

    sput-object v0, Lcom/gunes/tv/TurkuvazResolver;->INSTANCE:Lcom/gunes/tv/TurkuvazResolver;

    const/4 v0, 0x6

    .line 31
    new-array v0, v0, [Lkotlin/Pair;

    new-instance v1, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    .line 32
    const-string v2, "https://trkvz.daioncdn.net/atv/atv.m3u8?ce=3&app=d1ce2d40-5256-4550-b02e-e73c185a314e"

    .line 33
    const-string v3, "https://www.atv.com.tr"

    .line 31
    invoke-direct {v1, v2, v3}, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "atv"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 35
    new-instance v1, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    .line 36
    const-string v2, "https://trkvz.daioncdn.net/a2tv/a2tv.m3u8?ce=3&app=59363a60-be96-4f73-9eff-355d0ff2c758"

    .line 37
    const-string v3, "https://www.a2tv.com.tr"

    .line 35
    invoke-direct {v1, v2, v3}, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "a2tv"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 39
    new-instance v1, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    .line 40
    const-string v2, "https://trkvz.daioncdn.net/aspor/aspor.m3u8?ce=3&app=b8b7d9ea-0c7b-4029-a1b4-282da5f33333"

    .line 41
    const-string v3, "https://www.aspor.com.tr"

    .line 39
    invoke-direct {v1, v2, v3}, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "aspor"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 43
    new-instance v1, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    .line 44
    const-string v2, "https://trkvz.daioncdn.net/ahaber/ahaber.m3u8?app=b8b7d9ea-0c7b-4029-a1b4-282da5f33333"

    .line 45
    const-string v3, "https://www.ahaber.com.tr"

    .line 43
    invoke-direct {v1, v2, v3}, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "ahaber"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 47
    new-instance v1, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    const-string v2, "https://trkvz.daioncdn.net/minikago/minikago.m3u8?app=b8b7d9ea-0c7b-4029-a1b4-282da5f33333"

    const-string v3, "https://www.minika.com.tr"

    invoke-direct {v1, v2, v3}, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "minikago"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 51
    new-instance v1, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    .line 52
    const-string v2, "https://trkvz.daioncdn.net/minikago_cocuk/minikago_cocuk.m3u8?app=b8b7d9ea-0c7b-4029-a1b4-282da5f33333"

    .line 51
    invoke-direct {v1, v2, v3}, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "minikacocuk"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 30
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/TurkuvazResolver;->CHANNEL_CONFIGS:Ljava/util/Map;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/TurkuvazResolver;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic resolveSync$default(Lcom/gunes/tv/TurkuvazResolver;Ljava/lang/String;Ljava/util/Map;ILjava/lang/Object;)Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 82
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/TurkuvazResolver;->resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final isSignedStreamUrl(Ljava/lang/String;)Z
    .locals 4

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, "daioncdn.net"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 70
    const-string/jumbo v0, "st="

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "&st="

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "?st="

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 71
    :cond_0
    const-string v0, "e="

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "&e="

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "?e="

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method public final isSupportedUrl(Ljava/lang/String;)Z
    .locals 4

    .line 58
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 59
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "ROOT"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, "atv.com.tr"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "atvavrupa.tv"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 61
    const-string v0, "a2tv.com.tr"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "aspor.com.tr"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 62
    const-string v0, "ahaber.com.tr"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "minika.com.tr"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 63
    const-string/jumbo v0, "vavtv.com.tr"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string/jumbo v0, "securevideotoken.tmgrup.com.tr"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 64
    const-string v0, "daioncdn.net"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "/atv/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/a2tv/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/aspor/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/ahaber/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_1
    return v1
.end method

.method public final isUnsignedAtvDaionManifestUrl(Ljava/lang/String;)Z
    .locals 5

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, ".m3u8"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return v2

    .line 77
    :cond_0
    const-string v1, "daioncdn.net"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 78
    :cond_1
    const-string v1, "/atv/"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    return v2

    .line 79
    :cond_2
    invoke-virtual {p0, p1}, Lcom/gunes/tv/TurkuvazResolver;->isSignedStreamUrl(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public final resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "https://www.atvavrupa.tv/"

    const-string v3, "TurkuvazResolver"

    const-string/jumbo v4, "\u2705 [TurkuvazResolver] \u0130mzal\u0131 canl\u0131 yay\u0131n ak\u0131\u015f\u0131 ba\u015far\u0131yla \u00e7\u00f6z\u00fcld\u00fc: "

    const-string/jumbo v5, "securevideotoken Success=false d\u00f6nd\u00fc: "

    const-string/jumbo v6, "securevideotoken iste\u011fi ba\u015far\u0131s\u0131z: HTTP "

    const-string v7, "https://securevideotoken.tmgrup.com.tr/webtv/secure?"

    const-string v8, "inputUrl"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "initialHeaders"

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x0

    .line 83
    :try_start_0
    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v9, p0

    check-cast v9, Lcom/gunes/tv/TurkuvazResolver;

    .line 84
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v10, "ROOT"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v10, "toLowerCase(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    move-object v10, v9

    check-cast v10, Ljava/lang/CharSequence;

    const-string v11, "atvavrupa"

    check-cast v11, Ljava/lang/CharSequence;

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-static {v10, v11, v13, v12, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    const/4 v14, 0x3

    const-string v15, "Referer"

    const/16 v16, 0x1

    const-string v11, "Origin"

    const-string v8, "User-Agent"

    if-eqz v10, :cond_1

    .line 88
    :try_start_1
    const-string v0, "https://trkvz-live.ercdn.net/atvavrupahd/atvavrupahd.m3u8"

    .line 89
    const-string v4, "https://www.atvavrupa.tv"

    .line 91
    new-array v5, v14, [Lkotlin/Pair;

    invoke-static {v11, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v5, v13

    .line 92
    invoke-static {v15, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v5, v16

    .line 93
    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_0

    sget-object v1, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v1}, Lcom/gunes/tv/BrowserIdentityProfile;->firefoxMobileUserAgent()Ljava/lang/String;

    move-result-object v1

    :cond_0
    invoke-static {v8, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v5, v12

    .line 90
    invoke-static {v5}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    .line 95
    new-instance v4, Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;

    invoke-direct {v4, v0, v1, v2}, Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_0

    .line 99
    :cond_1
    invoke-virtual/range {p0 .. p1}, Lcom/gunes/tv/TurkuvazResolver;->isSignedStreamUrl(Ljava/lang/String;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    const-string v10, "/"

    const-string v18, "https://www.atv.com.tr"

    if-eqz v2, :cond_5

    .line 100
    :try_start_2
    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_2

    move-object/from16 v2, v18

    .line 101
    :cond_2
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 102
    :cond_3
    invoke-static {v1}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    .line 103
    invoke-interface {v5, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    invoke-interface {v5, v15, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_4

    sget-object v1, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v1}, Lcom/gunes/tv/BrowserIdentityProfile;->firefoxMobileUserAgent()Ljava/lang/String;

    move-result-object v1

    :cond_4
    invoke-interface {v5, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    new-instance v1, Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;

    invoke-direct {v1, v0, v5, v4}, Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V

    move-object v4, v1

    :goto_0
    const/4 v6, 0x0

    goto/16 :goto_c

    .line 113
    :cond_5
    move-object v2, v9

    check-cast v2, Ljava/lang/CharSequence;

    const-string v19, "/atv/"

    move-object/from16 v14, v19

    check-cast v14, Ljava/lang/CharSequence;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    move-object/from16 v19, v9

    const/4 v9, 0x0

    :try_start_3
    invoke-static {v2, v14, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    const-string v14, "atv"

    if-nez v2, :cond_f

    :try_start_4
    move-object/from16 v2, v19

    check-cast v2, Ljava/lang/CharSequence;

    const-string v17, "atv.com.tr"

    move-object/from16 v0, v17

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto/16 :goto_5

    .line 114
    :cond_6
    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "/a2tv/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "a2tv.com.tr"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto/16 :goto_4

    .line 115
    :cond_7
    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "/aspor/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "aspor.com.tr"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_3

    .line 116
    :cond_8
    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "/ahaber/"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "ahaber.com.tr"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2

    .line 117
    :cond_9
    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "minika"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "cocuk"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object v0, Lcom/gunes/tv/TurkuvazResolver;->CHANNEL_CONFIGS:Ljava/util/Map;

    const-string v2, "minikacocuk"

    :goto_1
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    goto :goto_6

    :cond_a
    sget-object v0, Lcom/gunes/tv/TurkuvazResolver;->CHANNEL_CONFIGS:Ljava/util/Map;

    const-string v2, "minikago"

    goto :goto_1

    :cond_b
    const/4 v9, 0x0

    goto :goto_7

    .line 116
    :cond_c
    :goto_2
    sget-object v0, Lcom/gunes/tv/TurkuvazResolver;->CHANNEL_CONFIGS:Ljava/util/Map;

    const-string v2, "ahaber"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    goto :goto_6

    .line 115
    :cond_d
    :goto_3
    sget-object v0, Lcom/gunes/tv/TurkuvazResolver;->CHANNEL_CONFIGS:Ljava/util/Map;

    const-string v2, "aspor"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    goto :goto_6

    .line 114
    :cond_e
    :goto_4
    sget-object v0, Lcom/gunes/tv/TurkuvazResolver;->CHANNEL_CONFIGS:Ljava/util/Map;

    const-string v2, "a2tv"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    goto :goto_6

    .line 113
    :cond_f
    :goto_5
    sget-object v0, Lcom/gunes/tv/TurkuvazResolver;->CHANNEL_CONFIGS:Ljava/util/Map;

    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    :goto_6
    move-object v9, v0

    .line 121
    :goto_7
    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "daioncdn.net"

    check-cast v2, Ljava/lang/CharSequence;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    move-object/from16 v20, v9

    const/4 v9, 0x0

    :try_start_5
    invoke-static {v0, v2, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    if-eqz v0, :cond_10

    :try_start_6
    move-object/from16 v0, v19

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, ".m3u8"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v13, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    move-object/from16 v0, p1

    goto :goto_8

    :cond_10
    if-eqz v20, :cond_11

    .line 124
    invoke-virtual/range {v20 .. v20}, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;->getStreamUrl()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_12

    :cond_11
    sget-object v0, Lcom/gunes/tv/TurkuvazResolver;->CHANNEL_CONFIGS:Ljava/util/Map;

    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;

    invoke-virtual {v0}, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;->getStreamUrl()Ljava/lang/String;

    move-result-object v0

    :cond_12
    :goto_8
    if-eqz v20, :cond_13

    .line 127
    invoke-virtual/range {v20 .. v20}, Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;->getOrigin()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_14

    :cond_13
    move-object/from16 v2, v18

    .line 128
    :cond_14
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 129
    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_15

    sget-object v1, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v1}, Lcom/gunes/tv/BrowserIdentityProfile;->firefoxMobileUserAgent()Ljava/lang/String;

    move-result-object v1

    .line 132
    :cond_15
    const-string v10, "UTF-8"

    invoke-static {v0, v10}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 133
    new-instance v10, Lkotlin/ranges/IntRange;

    const v14, 0x186a0

    move/from16 v18, v12

    const v12, 0xf423f

    invoke-direct {v10, v14, v12}, Lkotlin/ranges/IntRange;-><init>(II)V

    sget-object v12, Lkotlin/random/Random;->Default:Lkotlin/random/Random$Default;

    check-cast v12, Lkotlin/random/Random;

    invoke-static {v10, v12}, Lkotlin/ranges/RangesKt;->random(Lkotlin/ranges/IntRange;Lkotlin/random/Random;)I

    move-result v10

    .line 134
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "&url="

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 136
    new-instance v7, Lokhttp3/Request$Builder;

    invoke-direct {v7}, Lokhttp3/Request$Builder;-><init>()V

    .line 137
    invoke-virtual {v7, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 138
    invoke-virtual {v0, v11, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 139
    invoke-virtual {v0, v15, v9}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 140
    invoke-virtual {v0, v8, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 141
    const-string v7, "X-isApp"

    const-string v10, "false"

    invoke-virtual {v0, v7, v10}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 142
    const-string v7, "X-Rand"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v7, v10}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 143
    const-string v7, "Accept"

    const-string v10, "application/json, text/plain, */*"

    invoke-virtual {v0, v7, v10}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 144
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 146
    sget-object v7, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v7}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v7

    invoke-virtual {v7, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/io/Closeable;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :try_start_7
    move-object v0, v7

    check-cast v0, Lokhttp3/Response;

    .line 147
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-nez v10, :cond_16

    .line 148
    :try_start_8
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_9

    :catchall_0
    move-exception v0

    move-object v1, v0

    const/4 v6, 0x0

    goto/16 :goto_d

    .line 151
    :cond_16
    :try_start_9
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    if-eqz v0, :cond_17

    :try_start_a
    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_a

    :cond_17
    :goto_9
    const/4 v0, 0x0

    :goto_a
    const/4 v6, 0x0

    .line 146
    :try_start_b
    invoke-static {v7, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-nez v0, :cond_18

    :goto_b
    move-object v4, v6

    goto :goto_c

    .line 154
    :cond_18
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 155
    const-string v10, "Success"

    invoke-virtual {v7, v10, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_19

    .line 156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    .line 160
    :cond_19
    const-string v0, "Url"

    const-string v5, ""

    invoke-virtual {v7, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "optString(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 161
    move-object v5, v0

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1a

    .line 162
    const-string/jumbo v0, "securevideotoken bo\u015f Url d\u00f6nd\u00fc"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    :cond_1a
    const/16 v5, 0x78

    .line 166
    invoke-static {v0, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x3

    .line 168
    new-array v4, v4, [Lkotlin/Pair;

    invoke-static {v11, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v4, v13

    .line 169
    invoke-static {v15, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v4, v16

    .line 170
    invoke-static {v8, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v4, v18

    .line 167
    invoke-static {v4}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    .line 172
    new-instance v4, Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;

    invoke-direct {v4, v0, v1, v9}, Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V

    .line 83
    :goto_c
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto :goto_f

    :catchall_1
    move-exception v0

    goto :goto_e

    :catchall_2
    move-exception v0

    const/4 v6, 0x0

    move-object v1, v0

    .line 146
    :goto_d
    :try_start_c
    throw v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :catchall_3
    move-exception v0

    :try_start_d
    invoke-static {v7, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :catchall_4
    move-exception v0

    move-object v6, v9

    goto :goto_e

    :catchall_5
    move-exception v0

    const/4 v6, 0x0

    goto :goto_e

    :catchall_6
    move-exception v0

    move-object v6, v8

    .line 83
    :goto_e
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 173
    :goto_f
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1b

    .line 174
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "TurkuvazResolver \u00e7\u00f6z\u00fcmleme hatas\u0131: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :cond_1b
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    move-object v8, v6

    goto :goto_10

    :cond_1c
    move-object v8, v0

    :goto_10
    check-cast v8, Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;

    return-object v8
.end method
