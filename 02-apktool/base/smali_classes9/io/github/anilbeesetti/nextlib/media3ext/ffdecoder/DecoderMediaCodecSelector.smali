.class public final Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;
.super Ljava/lang/Object;
.source "DecoderRendererController.kt"

# interfaces
.implements Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDecoderRendererController.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DecoderRendererController.kt\nio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,125:1\n1869#2,2:126\n1056#2:128\n774#2:129\n865#2,2:130\n774#2:132\n865#2,2:133\n*S KotlinDebug\n*F\n+ 1 DecoderRendererController.kt\nio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector\n*L\n87#1:126,2\n94#1:128\n95#1:129\n95#1:130,2\n96#1:132\n96#1:133,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0001\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0001\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J&\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\rH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;",
        "Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;",
        "controller",
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;",
        "delegate",
        "<init>",
        "(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;)V",
        "getDecoderInfos",
        "",
        "Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;",
        "mimeType",
        "",
        "requiresSecureDecoder",
        "",
        "requiresTunnelingDecoder",
        "media3ext"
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
.field private final controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

.field private final delegate:Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;


# direct methods
.method public constructor <init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;)V
    .locals 1

    const-string v0, "controller"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "delegate"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    .line 75
    iput-object p2, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;->delegate:Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;

    return-void
.end method

.method public synthetic constructor <init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 75
    sget-object p2, Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;->DEFAULT:Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;

    const-string p3, "DEFAULT"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    :cond_0
    invoke-direct {p0, p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;-><init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;)V

    return-void
.end method


# virtual methods
.method public getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZZ)",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;",
            ">;"
        }
    .end annotation

    const-string v0, "mimeType"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;->delegate:Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;->getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object p2

    const-string p3, "getDecoderInfos(...)"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    move-object p3, p2

    check-cast p3, Ljava/lang/Iterable;

    .line 126
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;

    .line 87
    iget-object v2, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {v2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->getDecoderInfos$media3ext()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    iget-object v3, v1, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->name:Ljava/lang/String;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 89
    :cond_0
    invoke-static {p1}, Landroidx/media3/common/MimeTypes;->isVideo(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->getVideoMode()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    move-result-object p1

    goto :goto_1

    .line 90
    :cond_1
    invoke-static {p1}, Landroidx/media3/common/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->getAudioMode()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    move-result-object p1

    .line 93
    :goto_1
    sget-object p2, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_9

    const/4 p2, 0x2

    if-eq p1, p2, :cond_6

    const/4 p2, 0x3

    if-eq p1, p2, :cond_3

    const/4 p2, 0x4

    if-ne p1, p2, :cond_2

    .line 97
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 93
    :cond_2
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 132
    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/Collection;

    .line 133
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    check-cast v0, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;

    iget-boolean v0, v0, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->softwareOnly:Z

    if-eqz v0, :cond_4

    invoke-interface {p1, p3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 134
    :cond_5
    check-cast p1, Ljava/util/List;

    return-object p1

    .line 129
    :cond_6
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/Collection;

    .line 130
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_7
    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_8

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    check-cast v0, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;

    iget-boolean v0, v0, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->hardwareAccelerated:Z

    if-eqz v0, :cond_7

    invoke-interface {p1, p3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 131
    :cond_8
    check-cast p1, Ljava/util/List;

    return-object p1

    .line 128
    :cond_9
    new-instance p1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector$getDecoderInfos$$inlined$sortedBy$1;

    invoke-direct {p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector$getDecoderInfos$$inlined$sortedBy$1;-><init>()V

    check-cast p1, Ljava/util/Comparator;

    invoke-static {p3, p1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_a
    return-object p2
.end method
