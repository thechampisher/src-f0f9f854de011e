.class final Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelListFragmentPreview.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelListFragmentPreviewKt;->setupLivePreview(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.ChannelListFragmentPreviewKt$setupLivePreview$3"
    f = "ChannelListFragmentPreview.kt"
    i = {}
    l = {
        0x6a,
        0x71
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $debounceMs:J

.field final synthetic $this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

.field label:I


# direct methods
.method constructor <init>(JLcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;",
            ">;)V"
        }
    .end annotation

    iput-wide p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$debounceMs:J

    iput-object p3, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    iput-object p4, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$channel:Lcom/gunes/tv/Channel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;

    iget-wide v1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$debounceMs:J

    iget-object v3, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    iget-object v4, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$channel:Lcom/gunes/tv/Channel;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;-><init>(JLcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 104
    iget v1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v5, :cond_1

    if-ne v1, v4, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 105
    iget-wide v6, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$debounceMs:J

    const-wide/16 v8, 0x0

    cmp-long p1, v6, v8

    if-lez p1, :cond_3

    .line 106
    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    iput v5, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->label:I

    invoke-static {v6, v7, p1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 109
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 110
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewStreamInfo:Landroid/widget/TextView;

    const-string v1, "Ba\u011flan\u0131yor..."

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;

    iget-object v6, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    iget-object v7, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$channel:Lcom/gunes/tv/Channel;

    invoke-direct {v1, v6, v7, v2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->label:I

    invoke-static {p1, v1, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    :goto_1
    return-object v0

    .line 104
    :cond_4
    :goto_2
    check-cast p1, Lkotlin/Pair;

    .line 117
    invoke-virtual {p1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 118
    invoke-virtual {p1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p1

    move-object v8, p1

    check-cast v8, Ljava/util/Map;

    .line 120
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-nez p1, :cond_5

    goto/16 :goto_6

    .line 121
    :cond_5
    move-object p1, v0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    const-string v1, "T\u0131kla ve \u0130zle"

    const/16 v13, 0x8

    if-eqz p1, :cond_6

    .line 122
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v13}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 123
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewStreamInfo:Landroid/widget/TextView;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 128
    :cond_6
    :try_start_0
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-static {p1}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->access$ensurePreviewPlayerInitialized(Lcom/gunes/tv/ChannelListFragment;)V

    .line 130
    new-instance v6, Lcom/gunes/tv/ConfiguredDataSourceFactory;

    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v7

    const-string/jumbo p1, "requireContext(...)"

    invoke-static {v7, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v11, 0xc

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/gunes/tv/ConfiguredDataSourceFactory;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 131
    new-instance p1, Landroidx/media3/common/MediaItem$Builder;

    invoke-direct {p1}, Landroidx/media3/common/MediaItem$Builder;-><init>()V

    invoke-virtual {p1, v0}, Landroidx/media3/common/MediaItem$Builder;->setUri(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object p1

    const-string v7, "build(...)"

    invoke-static {p1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    const-string v8, ".m3u8"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v7, v8, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    const/16 v8, 0x9

    if-nez v7, :cond_8

    .line 134
    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    const-string v9, "/hls/"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v7, v9, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_8

    .line 135
    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    const-string/jumbo v9, "stream.php"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v7, v9, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_8

    .line 136
    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    const-string v9, "master"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v7, v9, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_8

    .line 137
    sget-object v7, Lcom/gunes/tv/FormatDetector;->INSTANCE:Lcom/gunes/tv/FormatDetector;

    invoke-virtual {v7, v0}, Lcom/gunes/tv/FormatDetector;->guessFormatFromUrlStrict(Ljava/lang/String;)Lcom/gunes/tv/MediaSourceType;

    move-result-object v0

    sget-object v7, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    if-ne v0, v7, :cond_7

    goto :goto_3

    .line 151
    :cond_7
    new-instance v0, Landroidx/media3/extractor/DefaultExtractorsFactory;

    invoke-direct {v0}, Landroidx/media3/extractor/DefaultExtractorsFactory;-><init>()V

    .line 152
    invoke-virtual {v0, v8}, Landroidx/media3/extractor/DefaultExtractorsFactory;->setTsExtractorFlags(I)Landroidx/media3/extractor/DefaultExtractorsFactory;

    move-result-object v0

    const-string/jumbo v5, "setTsExtractorFlags(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 156
    new-instance v5, Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;

    check-cast v6, Landroidx/media3/datasource/DataSource$Factory;

    invoke-direct {v5, v6, v3, v4, v2}, Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 157
    new-instance v2, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;

    check-cast v5, Landroidx/media3/datasource/DataSource$Factory;

    check-cast v0, Landroidx/media3/extractor/ExtractorsFactory;

    invoke-direct {v2, v5, v0}, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;Landroidx/media3/extractor/ExtractorsFactory;)V

    .line 158
    invoke-virtual {v2, p1}, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;->createMediaSource(Landroidx/media3/common/MediaItem;)Landroidx/media3/exoplayer/source/ProgressiveMediaSource;

    move-result-object p1

    .line 152
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Landroidx/media3/exoplayer/source/BaseMediaSource;

    goto :goto_4

    .line 140
    :cond_8
    :goto_3
    new-instance v0, Landroidx/media3/exoplayer/hls/DefaultHlsExtractorFactory;

    invoke-direct {v0, v8, v5}, Landroidx/media3/exoplayer/hls/DefaultHlsExtractorFactory;-><init>(IZ)V

    .line 145
    new-instance v2, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    check-cast v6, Landroidx/media3/datasource/DataSource$Factory;

    invoke-direct {v2, v6}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;)V

    .line 146
    check-cast v0, Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    invoke-virtual {v2, v0}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setExtractorFactory(Landroidx/media3/exoplayer/hls/HlsExtractorFactory;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object v0

    .line 147
    new-instance v4, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;

    const/4 v8, 0x7

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v9}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v4, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;

    invoke-virtual {v0, v4}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setPlaylistParserFactory(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object v0

    .line 148
    invoke-virtual {v0, v3}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setAllowChunklessPreparation(Z)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object v0

    .line 149
    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->createMediaSource(Landroidx/media3/common/MediaItem;)Landroidx/media3/exoplayer/hls/HlsMediaSource;

    move-result-object p1

    .line 139
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Landroidx/media3/exoplayer/source/BaseMediaSource;

    :goto_4
    check-cast p1, Landroidx/media3/exoplayer/source/MediaSource;

    .line 161
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getPreviewPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Landroidx/media3/exoplayer/ExoPlayer;->setMediaSource(Landroidx/media3/exoplayer/source/MediaSource;)V

    .line 162
    :cond_9
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getPreviewPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->prepare()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 164
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u00d6nizleme ba\u015flat\u0131lamad\u0131: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ChannelPreview"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-eqz p1, :cond_a

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_a

    invoke-virtual {p1, v13}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 166
    :cond_a
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    if-eqz p1, :cond_b

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewStreamInfo:Landroid/widget/TextView;

    if-eqz p1, :cond_b

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    :cond_b
    :goto_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 120
    :cond_c
    :goto_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
