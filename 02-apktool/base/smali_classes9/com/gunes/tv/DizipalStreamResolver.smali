.class public final Lcom/gunes/tv/DizipalStreamResolver;
.super Ljava/lang/Object;
.source "IframeResolverPipeline.kt"

# interfaces
.implements Lcom/gunes/tv/NativeStreamResolver;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIframeResolverPipeline.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IframeResolverPipeline.kt\ncom/gunes/tv/DizipalStreamResolver\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,928:1\n1#2:929\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016J&\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\n\u001a\u00020\u00052\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u000eH\u0016R\u0014\u0010\u0004\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/gunes/tv/DizipalStreamResolver;",
        "Lcom/gunes/tv/NativeStreamResolver;",
        "<init>",
        "()V",
        "id",
        "",
        "getId",
        "()Ljava/lang/String;",
        "canHandle",
        "",
        "url",
        "resolveSync",
        "Lcom/gunes/tv/ResolvedStreamCandidate;",
        "initialHeaders",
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


# static fields
.field public static final $stable:I

.field public static final INSTANCE:Lcom/gunes/tv/DizipalStreamResolver;

.field private static final id:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/DizipalStreamResolver;

    invoke-direct {v0}, Lcom/gunes/tv/DizipalStreamResolver;-><init>()V

    sput-object v0, Lcom/gunes/tv/DizipalStreamResolver;->INSTANCE:Lcom/gunes/tv/DizipalStreamResolver;

    .line 105
    const-string v0, "NATIVE_DIZIPAL"

    sput-object v0, Lcom/gunes/tv/DizipalStreamResolver;->id:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canHandle(Ljava/lang/String;)Z
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    sget-object v0, Lcom/gunes/tv/DizipalResolver;->INSTANCE:Lcom/gunes/tv/DizipalResolver;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/DizipalResolver;->isSupportedUrl(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 105
    sget-object v0, Lcom/gunes/tv/DizipalStreamResolver;->id:Ljava/lang/String;

    return-object v0
.end method

.method public resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/ResolvedStreamCandidate;"
        }
    .end annotation

    move-object/from16 v3, p1

    move-object/from16 v2, p2

    const-string/jumbo v0, "url"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initialHeaders"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    sget-object v0, Lcom/gunes/tv/DizipalResolver;->INSTANCE:Lcom/gunes/tv/DizipalResolver;

    invoke-virtual {v0, v3}, Lcom/gunes/tv/DizipalResolver;->isDplayerUrl(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "Referer"

    if-eqz v0, :cond_1

    .line 111
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_0

    move-object v0, v3

    .line 112
    :cond_0
    sget-object v4, Lcom/gunes/tv/DizipalResolver;->INSTANCE:Lcom/gunes/tv/DizipalResolver;

    invoke-virtual {v4, v3, v0, v2}, Lcom/gunes/tv/DizipalResolver;->resolveStreamFromDplayerIframeSync(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/DizipalResolver$DirectStreamResult;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 114
    new-instance v2, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 115
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getStreamUrl()Ljava/lang/String;

    move-result-object v3

    .line 116
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getHeaders()Ljava/util/Map;

    move-result-object v4

    .line 117
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getHeaders()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    .line 118
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 119
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getSubtitles()Ljava/util/List;

    move-result-object v7

    .line 120
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/DizipalStreamResolver;->getId()Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x40

    const/4 v11, 0x0

    const/4 v9, 0x0

    .line 114
    invoke-direct/range {v2 .. v11}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v2

    .line 125
    :cond_1
    sget-object v0, Lcom/gunes/tv/DizipalResolver;->INSTANCE:Lcom/gunes/tv/DizipalResolver;

    invoke-virtual {v0, v3, v2}, Lcom/gunes/tv/DizipalResolver;->resolveDirectStreamSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/DizipalResolver$DirectStreamResult;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 127
    new-instance v2, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 128
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getStreamUrl()Ljava/lang/String;

    move-result-object v3

    .line 129
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getHeaders()Ljava/util/Map;

    move-result-object v4

    .line 130
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getHeaders()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    .line 131
    sget-object v6, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 132
    invoke-virtual {v0}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getSubtitles()Ljava/util/List;

    move-result-object v7

    .line 133
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/DizipalStreamResolver;->getId()Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x40

    const/4 v11, 0x0

    const/4 v9, 0x0

    .line 127
    invoke-direct/range {v2 .. v11}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v2

    .line 137
    :cond_2
    sget-object v0, Lcom/gunes/tv/DizipalResolver;->INSTANCE:Lcom/gunes/tv/DizipalResolver;

    invoke-virtual {v0, v3, v2}, Lcom/gunes/tv/DizipalResolver;->extractAndDecryptFromDizipalPageSync(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v7

    .line 138
    move-object v0, v7

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_7

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 139
    :cond_3
    invoke-static {v2}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 140
    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    sget-object v4, Lcom/gunes/tv/DizipalResolver;->INSTANCE:Lcom/gunes/tv/DizipalResolver;

    invoke-virtual {v4, v7}, Lcom/gunes/tv/DizipalResolver;->isDplayerUrl(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 143
    sget-object v4, Lcom/gunes/tv/DizipalResolver;->INSTANCE:Lcom/gunes/tv/DizipalResolver;

    invoke-virtual {v4, v7, v3, v0}, Lcom/gunes/tv/DizipalResolver;->resolveStreamFromDplayerIframeSync(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/DizipalResolver$DirectStreamResult;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 145
    new-instance v8, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 146
    invoke-virtual {v4}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getStreamUrl()Ljava/lang/String;

    move-result-object v9

    .line 147
    invoke-virtual {v4}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getHeaders()Ljava/util/Map;

    move-result-object v10

    .line 148
    invoke-virtual {v4}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getHeaders()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    .line 149
    sget-object v12, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 150
    invoke-virtual {v4}, Lcom/gunes/tv/DizipalResolver$DirectStreamResult;->getSubtitles()Ljava/util/List;

    move-result-object v13

    .line 151
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/DizipalStreamResolver;->getId()Ljava/lang/String;

    move-result-object v14

    const/16 v16, 0x40

    const/16 v17, 0x0

    const/4 v15, 0x0

    .line 145
    invoke-direct/range {v8 .. v17}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v8

    .line 156
    :cond_4
    sget-object v1, Lcom/gunes/tv/RapidVidStreamResolver;->INSTANCE:Lcom/gunes/tv/RapidVidStreamResolver;

    invoke-virtual {v1, v7}, Lcom/gunes/tv/RapidVidStreamResolver;->canHandle(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 157
    sget-object v1, Lcom/gunes/tv/RapidVidStreamResolver;->INSTANCE:Lcom/gunes/tv/RapidVidStreamResolver;

    invoke-virtual {v1, v7, v0}, Lcom/gunes/tv/RapidVidStreamResolver;->resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object v1

    if-eqz v1, :cond_5

    return-object v1

    .line 159
    :cond_5
    sget-object v1, Lcom/gunes/tv/CloseLoadStreamResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadStreamResolver;

    invoke-virtual {v1, v7}, Lcom/gunes/tv/CloseLoadStreamResolver;->canHandle(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 160
    sget-object v1, Lcom/gunes/tv/CloseLoadStreamResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadStreamResolver;

    invoke-virtual {v1, v7, v0}, Lcom/gunes/tv/CloseLoadStreamResolver;->resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object v0

    if-eqz v0, :cond_6

    return-object v0

    .line 162
    :cond_6
    new-instance v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 166
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/DizipalStreamResolver;->getId()Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0x18

    const/4 v9, 0x0

    .line 162
    const-string v1, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :cond_7
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method
