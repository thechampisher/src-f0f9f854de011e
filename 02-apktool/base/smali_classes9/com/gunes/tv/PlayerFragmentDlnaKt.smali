.class public final Lcom/gunes/tv/PlayerFragmentDlnaKt;
.super Ljava/lang/Object;
.source "PlayerFragmentDlna.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentDlna.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentDlna.kt\ncom/gunes/tv/PlayerFragmentDlnaKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,227:1\n1#2:228\n504#3,7:229\n*S KotlinDebug\n*F\n+ 1 PlayerFragmentDlna.kt\ncom/gunes/tv/PlayerFragmentDlnaKt\n*L\n189#1:229,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u0014\u0010\u0002\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0000\u001a\u000c\u0010\u0007\u001a\u00020\u0003*\u00020\u0004H\u0000\u001aB\u0010\u0008\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0016\u0008\u0002\u0010\r\u001a\u0010\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000e2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u0010H\u0000\u001a\u0016\u0010\u0011\u001a\u00020\u0003*\u00020\u00042\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u0010H\u0000\u001a\u000c\u0010\u0012\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u000e\u0010\u0013\u001a\u0004\u0018\u00010\u000c*\u00020\u0004H\u0002\u001a*\u0010\u0014\u001a\u0004\u0018\u00010\u000c*\u00020\u00042\u0006\u0010\u000b\u001a\u00020\u000c2\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0\u000eH\u0002\u001a\u0010\u0010\u0015\u001a\u00020\u00102\u0006\u0010\u0016\u001a\u00020\u000cH\u0002\u001a\"\u0010\u0017\u001a\u0004\u0018\u00010\u0018*\u00020\u00042\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0\u000eH\u0002\u001a\u000c\u0010\u0019\u001a\u00020\u0003*\u00020\u0004H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "DLNA_PROXY_PORT",
        "",
        "setupDlna",
        "",
        "Lcom/gunes/tv/PlayerFragment;",
        "ctx",
        "Landroid/content/Context;",
        "showDlnaDeviceDialog",
        "sendCurrentPlaybackToDlna",
        "device",
        "Lcom/gunes/tv/DlnaDevice;",
        "sourceUrl",
        "",
        "headers",
        "",
        "showToast",
        "",
        "stopDlnaCasting",
        "releaseDlna",
        "getCurrentPlaybackUrlForDlna",
        "buildDlnaPlaybackUrl",
        "isLoopbackUrl",
        "url",
        "ensureDlnaProxyServer",
        "Lcom/gunes/tv/HlsProxyServer;",
        "stopDlnaProxyServer",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final DLNA_PROXY_PORT:I = 0x46a0


# direct methods
.method public static synthetic $r8$lambda$M9lWAvX-dNYlgfLyece4rv4e2Lg(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->setupDlna$lambda$0(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$buildDlnaPlaybackUrl(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->buildDlnaPlaybackUrl(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final buildDlnaPlaybackUrl(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 188
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 229
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 230
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 231
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 189
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 232
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 235
    :cond_1
    check-cast v0, Ljava/util/Map;

    .line 190
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->isLoopbackUrl(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    return-object p1

    .line 196
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaController$app_release()Lcom/gunes/tv/DlnaController;

    move-result-object p2

    const/4 v1, 0x0

    if-nez p2, :cond_4

    return-object v1

    .line 197
    :cond_4
    invoke-virtual {p2}, Lcom/gunes/tv/DlnaController;->getLocalIpv4Address()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_8

    move-object v2, p2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_2

    :cond_5
    move-object p2, v1

    :goto_2
    if-nez p2, :cond_6

    goto :goto_3

    .line 198
    :cond_6
    invoke-static {p0, v0}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->ensureDlnaProxyServer(Lcom/gunes/tv/PlayerFragment;Ljava/util/Map;)Lcom/gunes/tv/HlsProxyServer;

    move-result-object p0

    if-nez p0, :cond_7

    return-object v1

    .line 199
    :cond_7
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsProxyServer;->getProxyUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    :goto_3
    return-object v1
.end method

.method private static final ensureDlnaProxyServer(Lcom/gunes/tv/PlayerFragment;Ljava/util/Map;)Lcom/gunes/tv/HlsProxyServer;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/HlsProxyServer;"
        }
    .end annotation

    .line 208
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaProxyHeaders$app_release()Ljava/util/Map;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/HlsProxyServer;->isServerRunning()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 209
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object p0

    return-object p0

    .line 212
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/HlsProxyServer;->stopServer()V

    .line 213
    :cond_1
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerFragment;->setDlnaProxyHeaders$app_release(Ljava/util/Map;)V

    .line 214
    new-instance v0, Lcom/gunes/tv/HlsProxyServer;

    const/16 v1, 0x46a0

    invoke-direct {v0, v1, p1}, Lcom/gunes/tv/HlsProxyServer;-><init>(ILjava/util/Map;)V

    .line 217
    invoke-virtual {v0}, Lcom/gunes/tv/HlsProxyServer;->startServer()Z

    .line 214
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setDlnaProxyServer$app_release(Lcom/gunes/tv/HlsProxyServer;)V

    .line 219
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/gunes/tv/HlsProxyServer;->isServerRunning()Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p0

    :cond_2
    return-object p1
.end method

.method private static final getCurrentPlaybackUrlForDlna(Lcom/gunes/tv/PlayerFragment;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    .line 173
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 174
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v1

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, v1, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    if-eqz v1, :cond_0

    iget-object v1, v1, Landroidx/media3/common/MediaItem$LocalConfiguration;->uri:Landroid/net/Uri;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 173
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 175
    :goto_1
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v1, v0

    :cond_1
    check-cast v1, Ljava/lang/String;

    .line 178
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_3

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    const/4 v3, 0x2

    const-string v4, "android.resource://"

    invoke-static {v1, v4, v2, v3, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    move-object v0, v1

    goto :goto_3

    .line 179
    :cond_3
    :goto_2
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_5

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getPlayUrl$app_release()Ljava/lang/String;

    move-result-object v0

    :cond_5
    :goto_3
    return-object v0
.end method

.method private static final isLoopbackUrl(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    .line 203
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "US"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_1
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    move-object v0, p0

    :goto_2
    check-cast v0, Ljava/lang/String;

    .line 204
    move-object p0, v0

    check-cast p0, Ljava/lang/CharSequence;

    if-eqz p0, :cond_4

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_3

    :cond_2
    const-string p0, "127.0.0.1"

    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "localhost"

    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "::1"

    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_3

    :cond_3
    const/4 p0, 0x0

    goto :goto_4

    :cond_4
    :goto_3
    const/4 p0, 0x1

    :goto_4
    return p0
.end method

.method public static final releaseDlna(Lcom/gunes/tv/PlayerFragment;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaSendJob$app_release()Lkotlinx/coroutines/Job;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 164
    :cond_0
    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->setDlnaSendJob$app_release(Lkotlinx/coroutines/Job;)V

    .line 165
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->stopDlnaProxyServer(Lcom/gunes/tv/PlayerFragment;)V

    .line 166
    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->setSelectedDlnaDevice$app_release(Lcom/gunes/tv/DlnaDevice;)V

    .line 167
    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->setDlnaLastSentUrl$app_release(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 168
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setDlnaLastSentHeadersHash$app_release(I)V

    .line 169
    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->setDlnaController$app_release(Lcom/gunes/tv/DlnaController;)V

    return-void
.end method

.method public static final sendCurrentPlaybackToDlna(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "Lcom/gunes/tv/DlnaDevice;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "device"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    .line 87
    move-object v1, p2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    move-object v1, p2

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_2

    :cond_1
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->getCurrentPlaybackUrlForDlna(Lcom/gunes/tv/PlayerFragment;)Ljava/lang/String;

    move-result-object v1

    :cond_2
    move-object v3, v1

    .line 88
    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_6

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    if-nez p3, :cond_4

    .line 93
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->getHeadersForCurrentChannel(Lcom/gunes/tv/PlayerFragment;)Ljava/util/Map;

    move-result-object v1

    move-object v4, v1

    goto :goto_1

    :cond_4
    move-object v4, p3

    .line 94
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaSendJob$app_release()Lkotlinx/coroutines/Job;

    move-result-object v1

    if-eqz v1, :cond_5

    const/4 v6, 0x1

    invoke-static {v1, v0, v6, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 95
    :cond_5
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;

    const/4 v6, 0x0

    move-object v2, p0

    move-object v5, p1

    move v1, p4

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1;-><init>(ZLcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/DlnaDevice;Lkotlin/coroutines/Continuation;)V

    move-object v8, v0

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x3

    const/4 v10, 0x0

    move-object v5, v7

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setDlnaSendJob$app_release(Lkotlinx/coroutines/Job;)V

    return-void

    :cond_6
    :goto_2
    if-eqz p4, :cond_7

    .line 89
    const-string v0, "Aktarim icin uygun yayin bulunamadi."

    invoke-static {p0, v0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->showErrorToast(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public static synthetic sendCurrentPlaybackToDlna$default(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/util/Map;ZILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p6, p5, 0x2

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    move-object p3, v0

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    const/4 p4, 0x1

    .line 81
    :cond_2
    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->sendCurrentPlaybackToDlna(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static final setupDlna(Lcom/gunes/tv/PlayerFragment;Landroid/content/Context;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    new-instance v0, Lcom/gunes/tv/DlnaController;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/gunes/tv/DlnaController;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setDlnaController$app_release(Lcom/gunes/tv/DlnaController;)V

    .line 20
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getBtnDlna$app_release()Landroid/widget/ImageButton;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/gunes/tv/PlayerFragmentDlnaKt$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/gunes/tv/PlayerFragmentDlnaKt$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/PlayerFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 21
    :cond_0
    sget-object v0, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 22
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getBtnDlna$app_release()Landroid/widget/ImageButton;

    move-result-object p0

    if-eqz p0, :cond_1

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private static final setupDlna$lambda$0(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;)V
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->showDlnaDeviceDialog(Lcom/gunes/tv/PlayerFragment;)V

    return-void
.end method

.method public static final showDlnaDeviceDialog(Lcom/gunes/tv/PlayerFragment;)V
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaController$app_release()Lcom/gunes/tv/DlnaController;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 28
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getBtnDlna$app_release()Landroid/widget/ImageButton;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 29
    :cond_1
    const-string v1, "DLNA cihazlari araniyor..."

    invoke-static {p0, v1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->showErrorToast(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    .line 31
    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v0, v3}, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;-><init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/DlnaController;Lkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final stopDlnaCasting(Lcom/gunes/tv/PlayerFragment;Z)V
    .locals 9

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaSendJob$app_release()Lkotlinx/coroutines/Job;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 134
    :cond_0
    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->setDlnaSendJob$app_release(Lkotlinx/coroutines/Job;)V

    .line 136
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getSelectedDlnaDevice$app_release()Lcom/gunes/tv/DlnaDevice;

    move-result-object v0

    .line 137
    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->setSelectedDlnaDevice$app_release(Lcom/gunes/tv/DlnaDevice;)V

    .line 138
    invoke-virtual {p0, v1}, Lcom/gunes/tv/PlayerFragment;->setDlnaLastSentUrl$app_release(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 139
    invoke-virtual {p0, v2}, Lcom/gunes/tv/PlayerFragment;->setDlnaLastSentHeadersHash$app_release(I)V

    .line 140
    invoke-static {p0}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->stopDlnaProxyServer(Lcom/gunes/tv/PlayerFragment;)V

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    .line 143
    const-string p1, "Aktif DLNA aktarimi yok."

    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->showErrorToast(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    :cond_1
    return-void

    .line 147
    :cond_2
    move-object v2, p0

    check-cast v2, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v2}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/gunes/tv/PlayerFragmentDlnaKt$stopDlnaCasting$1;

    invoke-direct {v2, p0, p1, v0, v1}, Lcom/gunes/tv/PlayerFragmentDlnaKt$stopDlnaCasting$1;-><init>(Lcom/gunes/tv/PlayerFragment;ZLcom/gunes/tv/DlnaDevice;Lkotlin/coroutines/Continuation;)V

    move-object v6, v2

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic stopDlnaCasting$default(Lcom/gunes/tv/PlayerFragment;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    .line 132
    :cond_0
    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->stopDlnaCasting(Lcom/gunes/tv/PlayerFragment;Z)V

    return-void
.end method

.method private static final stopDlnaProxyServer(Lcom/gunes/tv/PlayerFragment;)V
    .locals 1

    .line 223
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerFragment;->getDlnaProxyServer$app_release()Lcom/gunes/tv/HlsProxyServer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/HlsProxyServer;->stopServer()V

    :cond_0
    const/4 v0, 0x0

    .line 224
    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setDlnaProxyServer$app_release(Lcom/gunes/tv/HlsProxyServer;)V

    .line 225
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/gunes/tv/PlayerFragment;->setDlnaProxyHeaders$app_release(Ljava/util/Map;)V

    return-void
.end method
