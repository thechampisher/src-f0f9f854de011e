.class public final Lcom/gunes/tv/HlsVideoDownloader;
.super Ljava/lang/Object;
.source "HlsVideoDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;,
        Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;,
        Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;,
        Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;,
        Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;,
        Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;,
        Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;,
        Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;,
        Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;,
        Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;,
        Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;,
        Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;,
        Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHlsVideoDownloader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 5 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 6 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 7 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,1798:1\n1#2:1799\n360#3,7:1800\n360#3,7:1807\n1669#3,8:1816\n1491#3:1824\n1516#3,3:1825\n1519#3,3:1835\n774#3:1841\n865#3,2:1842\n1999#3,14:1844\n1999#3,14:1858\n1563#3:1873\n1634#3,3:1874\n1563#3:1877\n1634#3,3:1878\n1563#3:1881\n1634#3,3:1882\n1563#3:1885\n1634#3,3:1886\n827#3:1889\n855#3,2:1890\n1669#3,8:1892\n1563#3:1900\n1634#3,3:1901\n1788#3,4:1907\n1788#3,4:1911\n1788#3,4:1915\n295#3,2:1919\n295#3,2:1921\n1761#3,3:1925\n1761#3,3:1928\n1761#3,3:1931\n1761#3,3:1934\n13805#4,2:1814\n382#5,7:1828\n126#6:1838\n153#6,2:1839\n155#6:1872\n216#6,2:1923\n1104#7,3:1904\n*S KotlinDebug\n*F\n+ 1 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader\n*L\n623#1:1800,7\n625#1:1807,7\n987#1:1816,8\n1089#1:1824\n1089#1:1825,3\n1089#1:1835,3\n1091#1:1841\n1091#1:1842,2\n1093#1:1844,14\n1094#1:1858,14\n1113#1:1873\n1113#1:1874,3\n1129#1:1877\n1129#1:1878,3\n1130#1:1881\n1130#1:1882,3\n1131#1:1885\n1131#1:1886,3\n1278#1:1889\n1278#1:1890,2\n1304#1:1892,8\n1353#1:1900\n1353#1:1901,3\n1395#1:1907,4\n1397#1:1911,4\n1417#1:1915,4\n1565#1:1919,2\n1618#1:1921,2\n1774#1:1925,3\n1783#1:1928,3\n1789#1:1931,3\n1792#1:1934,3\n680#1:1814,2\n1089#1:1828,7\n1090#1:1838\n1090#1:1839,2\n1090#1:1872\n1769#1:1923,2\n1393#1:1904,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00fe\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u001a\u0092\u0001\u0093\u0001\u0094\u0001\u0095\u0001\u0096\u0001\u0097\u0001\u0098\u0001\u0099\u0001\u009a\u0001\u009b\u0001\u009c\u0001\u009d\u0001\u009e\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0005J\u000e\u0010\u001f\u001a\u00020\u00132\u0006\u0010\u001e\u001a\u00020\u0005J\u009d\u0001\u0010 \u001a\u00020\u001d2\u0006\u0010!\u001a\u00020\"2\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010#\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\u0006\u0010&\u001a\u00020\u00052\u000e\u0008\u0002\u0010\'\u001a\u0008\u0012\u0004\u0012\u00020)0(2\n\u0008\u0002\u0010*\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010+\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010,\u001a\u0004\u0018\u00010-2\n\u0008\u0002\u0010.\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010/\u001a\u0004\u0018\u00010\u00052\u0010\u0008\u0002\u00100\u001a\n\u0012\u0004\u0012\u00020\u001d\u0018\u000101\u00a2\u0006\u0002\u00102J>\u00103\u001a\u00020\u001d2\u0006\u00104\u001a\u0002052\u0006\u00106\u001a\u00020\u00052\u0006\u00107\u001a\u0002082\u000c\u00109\u001a\u0008\u0012\u0004\u0012\u00020:0(2\u0006\u0010;\u001a\u00020\u00052\u0006\u0010<\u001a\u00020-H\u0002J\u0018\u0010=\u001a\u00020\u00052\u0006\u0010>\u001a\u00020\u00052\u0006\u0010?\u001a\u000208H\u0002J\u0010\u0010@\u001a\u00020\u001d2\u0006\u0010!\u001a\u00020\"H\u0002J\u0082\u0001\u0010A\u001a\u0002082\u0006\u0010B\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\u0006\u0010C\u001a\u00020D2\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010E\u001a\u00020\u00072\u0006\u0010F\u001a\u00020G26\u0010H\u001a2\u0012\u0013\u0012\u00110\u0007\u00a2\u0006\u000c\u0008J\u0012\u0008\u0008K\u0012\u0004\u0008\u0008(L\u0012\u0013\u0012\u00110\u0007\u00a2\u0006\u000c\u0008J\u0012\u0008\u0008K\u0012\u0004\u0008\u0008(M\u0012\u0004\u0012\u00020\u001d0IH\u0082@\u00a2\u0006\u0002\u0010NJ\"\u0010O\u001a\u00020\u00132\u0006\u0010P\u001a\u00020\u00052\u0008\u0010Q\u001a\u0004\u0018\u00010\u00052\u0006\u0010R\u001a\u00020-H\u0002J\u0089\u0001\u0010S\u001a\u00020\u001d2\u0006\u0010T\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\u0006\u0010C\u001a\u00020D2\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010F\u001a\u00020G2K\u0010H\u001aG\u0012\u0013\u0012\u00110\u0007\u00a2\u0006\u000c\u0008J\u0012\u0008\u0008K\u0012\u0004\u0008\u0008(V\u0012\u0013\u0012\u00110\u0007\u00a2\u0006\u000c\u0008J\u0012\u0008\u0008K\u0012\u0004\u0008\u0008(W\u0012\u0013\u0012\u00110\u0007\u00a2\u0006\u000c\u0008J\u0012\u0008\u0008K\u0012\u0004\u0008\u0008(X\u0012\u0004\u0012\u00020\u001d0UH\u0002J\"\u0010Y\u001a\u00020Z2\u0006\u0010P\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%J\u0018\u0010[\u001a\u00020\u00072\u0006\u0010\\\u001a\u00020\u00072\u0006\u0010]\u001a\u00020\u0007H\u0002J\u0017\u0010^\u001a\u0004\u0018\u00010\u00072\u0006\u0010P\u001a\u00020\u0005H\u0002\u00a2\u0006\u0002\u0010_J\u0010\u0010`\u001a\u00020\u00072\u0006\u0010a\u001a\u00020-H\u0002J\u0010\u0010b\u001a\u00020-2\u0006\u0010]\u001a\u00020\u0007H\u0002J\u0010\u0010c\u001a\u00020\u00052\u0006\u0010]\u001a\u00020\u0007H\u0002J4\u0010d\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050e2\u0006\u0010f\u001a\u00020\u00052\u0006\u0010g\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u00052\u0006\u0010h\u001a\u00020\u0007H\u0002JP\u0010i\u001a\u00020\u001d2\u0006\u0010!\u001a\u00020\"2\u000c\u0010j\u001a\u0008\u0012\u0004\u0012\u00020k0(2\u000c\u0010l\u001a\u0008\u0012\u0004\u0012\u00020)0(2\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\u0006\u0010m\u001a\u00020\u00052\u0006\u00104\u001a\u000205H\u0002JB\u0010n\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050e2\u0006\u0010o\u001a\u00020p2\u0006\u0010f\u001a\u00020\u00052\u0006\u0010q\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u00052\u000c\u0010r\u001a\u0008\u0012\u0004\u0012\u00020s0(H\u0002J(\u0010t\u001a\u00020\u001d2\u0006\u0010!\u001a\u00020\"2\u0006\u0010m\u001a\u00020\u00052\u0006\u0010u\u001a\u00020p2\u0006\u00104\u001a\u000205H\u0002J\u0010\u0010v\u001a\u00020\u00052\u0006\u0010w\u001a\u00020-H\u0002J\u0018\u0010x\u001a\u00020y2\u0006\u0010!\u001a\u00020\"2\u0006\u0010&\u001a\u00020\u0005H\u0002J\u001a\u0010z\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020\u00052\u0006\u0010{\u001a\u00020\u0005H\u0002J\u001e\u0010|\u001a\u0008\u0012\u0004\u0012\u00020}0(2\u0006\u0010B\u001a\u00020\u00052\u0006\u0010{\u001a\u00020\u0005H\u0002J.\u0010~\u001a\u0004\u0018\u00010\u007f2\u0006\u0010B\u001a\u00020\u00052\u0006\u0010{\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%H\u0002J$\u0010\u0080\u0001\u001a\u00020p2\u0007\u0010\u0081\u0001\u001a\u00020p2\u0007\u0010\u0082\u0001\u001a\u00020\u007f2\u0007\u0010\u0083\u0001\u001a\u00020\u0007H\u0002J\u0012\u0010\u0084\u0001\u001a\u00020p2\u0007\u0010\u0085\u0001\u001a\u00020\u0007H\u0002J\u0012\u0010\u0086\u0001\u001a\u00020p2\u0007\u0010\u0087\u0001\u001a\u00020\u0005H\u0002J\u001b\u0010\u0088\u0001\u001a\u00020\u00052\u0007\u0010\u0089\u0001\u001a\u00020\u00052\u0007\u0010\u008a\u0001\u001a\u00020\u0005H\u0002J1\u0010\u008b\u0001\u001a\u00030\u008c\u00012\u0006\u0010P\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\t\u0008\u0002\u0010\u008d\u0001\u001a\u00020\u0007H\u0002J0\u0010\u008e\u0001\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\t\u0008\u0002\u0010\u008d\u0001\u001a\u00020\u0007H\u0002J0\u0010\u008f\u0001\u001a\u00020p2\u0006\u0010P\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\t\u0008\u0002\u0010\u008d\u0001\u001a\u00020\u0007H\u0002J&\u0010\u0090\u0001\u001a\u00030\u0091\u00012\u0006\u0010P\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00110\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00130\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00150\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0016\u001a\u00020\u00178BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001a\u0010\u001b\u001a\u0004\u0008\u0018\u0010\u0019\u00a8\u0006\u009f\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/HlsVideoDownloader;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "CONCURRENT_SINGLE_STREAM_WORKERS",
        "",
        "CONCURRENT_VIDEO_WORKERS",
        "CONCURRENT_AUDIO_WORKERS",
        "MAX_WINDOW_SEGMENTS",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "notificationIdGen",
        "Ljava/util/concurrent/atomic/AtomicInteger;",
        "activeJobs",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "Lkotlinx/coroutines/Job;",
        "cancellationFlags",
        "",
        "manifestAnalysisCache",
        "Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;",
        "httpClient",
        "Lokhttp3/OkHttpClient;",
        "getHttpClient",
        "()Lokhttp3/OkHttpClient;",
        "httpClient$delegate",
        "Lkotlin/Lazy;",
        "cancel",
        "",
        "title",
        "isDownloading",
        "downloadHls",
        "context",
        "Landroid/content/Context;",
        "m3u8Url",
        "headers",
        "",
        "fileName",
        "subtitles",
        "",
        "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
        "selectedVideoPlaylistUrl",
        "selectedVideoCodec",
        "selectedBandwidth",
        "",
        "posterUrl",
        "selectedQualityLabel",
        "onComplete",
        "Lkotlin/Function0;",
        "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V",
        "writeLocalOfflineHlsPackage",
        "offlineDir",
        "Ljava/io/File;",
        "videoMediaUri",
        "videoResult",
        "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
        "downloadedAudios",
        "Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;",
        "videoCodec",
        "bandwidth",
        "buildByteRangeMediaPlaylist",
        "mediaUri",
        "result",
        "cleanOrphanTempFiles",
        "downloadPlaylistToStream",
        "playlistUrl",
        "outStream",
        "Ljava/io/OutputStream;",
        "workerCount",
        "bytesCounter",
        "Ljava/util/concurrent/atomic/AtomicLong;",
        "onProgress",
        "Lkotlin/Function2;",
        "Lkotlin/ParameterName;",
        "name",
        "completedCount",
        "totalCount",
        "(Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "isDirectProgressiveContent",
        "url",
        "contentType",
        "contentLength",
        "downloadProgressiveToStream",
        "videoUrl",
        "Lkotlin/Function3;",
        "percent",
        "downloadedMb",
        "totalMb",
        "analyzeMasterManifest",
        "Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;",
        "normalizeResolutionHeight",
        "width",
        "height",
        "extractResolutionFromUrl",
        "(Ljava/lang/String;)Ljava/lang/Integer;",
        "inferHeightFromBandwidth",
        "bw",
        "defaultBitrateForHeight",
        "formatQualityLabel",
        "normalizeAudioLanguageAndName",
        "Lkotlin/Pair;",
        "rawLang",
        "rawName",
        "index",
        "downloadAndSaveAllSubtitles",
        "hlsSubtitleTracks",
        "Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;",
        "externalSubtitles",
        "baseName",
        "refineSubtitleLanguageAndLabel",
        "rawBytes",
        "",
        "rawLabel",
        "existing",
        "Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;",
        "savePrimarySubtitleFile",
        "subtitleContent",
        "formatSpeed",
        "bytesPerSec",
        "openOutputTarget",
        "Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;",
        "parseInitSegmentUrl",
        "content",
        "parseMediaSegments",
        "Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;",
        "parseEncryptionInfo",
        "Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;",
        "decryptSegment",
        "encrypted",
        "enc",
        "seqNumber",
        "ByteBufferAllocate16",
        "seq",
        "hexStringToByteArray",
        "s",
        "resolveAbsoluteUrl",
        "baseUrl",
        "relativeOrAbsolute",
        "fetchResponse",
        "Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;",
        "maxRetries",
        "fetchText",
        "fetchBytes",
        "buildRequest",
        "Lokhttp3/Request;",
        "CachedManifestAnalysis",
        "HttpResponseText",
        "VideoQualityOption",
        "AudioTrackOption",
        "SubtitleTrackOption",
        "HlsManifestAnalysis",
        "HlsSegment",
        "WrittenSegmentRecord",
        "PlaylistDownloadResult",
        "DownloadedAudioTrackResult",
        "SavedSubtitleMeta",
        "OutputTarget",
        "HlsEncryption",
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

.field private static final CONCURRENT_AUDIO_WORKERS:I = 0x4

.field private static final CONCURRENT_SINGLE_STREAM_WORKERS:I = 0x10

.field private static final CONCURRENT_VIDEO_WORKERS:I = 0xc

.field public static final INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

.field private static final MAX_WINDOW_SEGMENTS:I = 0x18

.field private static final TAG:Ljava/lang/String; = "HlsVideoDownloader"

.field private static final activeJobs:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field

.field private static final cancellationFlags:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final httpClient$delegate:Lkotlin/Lazy;

.field private static final manifestAnalysisCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;",
            ">;"
        }
    .end annotation
.end field

.field private static final notificationIdGen:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public static synthetic $r8$lambda$A9JEZ-XR-mTVarroYGg3ZYbc6Bk()Lokhttp3/OkHttpClient;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->httpClient_delegate$lambda$0()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$CHX_qdMYAbmh81p32z8BSQ5I_34(Ljava/io/File;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/HlsVideoDownloader;->cleanOrphanTempFiles$lambda$0(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader;

    invoke-direct {v0}, Lcom/gunes/tv/HlsVideoDownloader;-><init>()V

    sput-object v0, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    .line 52
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v1, v2, v1}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-virtual {v0, v1}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/HlsVideoDownloader;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 53
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0x3e8

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/gunes/tv/HlsVideoDownloader;->notificationIdGen:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 56
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/HlsVideoDownloader;->activeJobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 57
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/HlsVideoDownloader;->cancellationFlags:Ljava/util/concurrent/ConcurrentHashMap;

    .line 73
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/HlsVideoDownloader;->manifestAnalysisCache:Ljava/util/concurrent/ConcurrentHashMap;

    .line 75
    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/gunes/tv/HlsVideoDownloader$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/HlsVideoDownloader;->httpClient$delegate:Lkotlin/Lazy;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/HlsVideoDownloader;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final ByteBufferAllocate16(I)[B
    .locals 3

    const/16 v0, 0x10

    .line 1646
    new-array v0, v0, [B

    shr-int/lit8 v1, p1, 0x18

    int-to-byte v1, v1

    const/16 v2, 0xc

    .line 1647
    aput-byte v1, v0, v2

    shr-int/lit8 v1, p1, 0x10

    int-to-byte v1, v1

    const/16 v2, 0xd

    .line 1648
    aput-byte v1, v0, v2

    shr-int/lit8 v1, p1, 0x8

    int-to-byte v1, v1

    const/16 v2, 0xe

    .line 1649
    aput-byte v1, v0, v2

    const/16 v1, 0xf

    int-to-byte p1, p1

    .line 1650
    aput-byte p1, v0, v1

    return-object v0
.end method

.method public static final synthetic access$cleanOrphanTempFiles(Lcom/gunes/tv/HlsVideoDownloader;Landroid/content/Context;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/gunes/tv/HlsVideoDownloader;->cleanOrphanTempFiles(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic access$decryptSegment(Lcom/gunes/tv/HlsVideoDownloader;[BLcom/gunes/tv/HlsVideoDownloader$HlsEncryption;I)[B
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/HlsVideoDownloader;->decryptSegment([BLcom/gunes/tv/HlsVideoDownloader$HlsEncryption;I)[B

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$downloadAndSaveAllSubtitles(Lcom/gunes/tv/HlsVideoDownloader;Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 44
    invoke-direct/range {p0 .. p6}, Lcom/gunes/tv/HlsVideoDownloader;->downloadAndSaveAllSubtitles(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method public static final synthetic access$downloadPlaylistToStream(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 44
    invoke-direct/range {p0 .. p8}, Lcom/gunes/tv/HlsVideoDownloader;->downloadPlaylistToStream(Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$downloadProgressiveToStream(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function3;)V
    .locals 0

    .line 44
    invoke-direct/range {p0 .. p6}, Lcom/gunes/tv/HlsVideoDownloader;->downloadProgressiveToStream(Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function3;)V

    return-void
.end method

.method public static final synthetic access$formatSpeed(Lcom/gunes/tv/HlsVideoDownloader;J)Ljava/lang/String;
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader;->formatSpeed(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getActiveJobs$p()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 44
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->activeJobs:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static final synthetic access$getCancellationFlags$p()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 44
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->cancellationFlags:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static final synthetic access$getManifestAnalysisCache$p()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 44
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->manifestAnalysisCache:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static final synthetic access$getNotificationIdGen$p()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    .line 44
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->notificationIdGen:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method public static final synthetic access$openOutputTarget(Lcom/gunes/tv/HlsVideoDownloader;Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader;->openOutputTarget(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$writeLocalOfflineHlsPackage(Lcom/gunes/tv/HlsVideoDownloader;Ljava/io/File;Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;Ljava/util/List;Ljava/lang/String;J)V
    .locals 0

    .line 44
    invoke-direct/range {p0 .. p7}, Lcom/gunes/tv/HlsVideoDownloader;->writeLocalOfflineHlsPackage(Ljava/io/File;Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;Ljava/util/List;Ljava/lang/String;J)V

    return-void
.end method

.method private final buildByteRangeMediaPlaylist(Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;)Ljava/lang/String;
    .locals 10

    .line 651
    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->getSegments()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;

    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->getDurationSec()D

    move-result-wide v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;

    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->getDurationSec()D

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    goto :goto_0

    :cond_1
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    goto :goto_2

    :cond_2
    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    .line 652
    :goto_2
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 653
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->getSegments()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    mul-int/lit8 v3, v3, 0x60

    add-int/lit16 v3, v3, 0x100

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 654
    const-string v3, "#EXTM3U\n#EXT-X-VERSION:4\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 656
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "#EXT-X-TARGETDURATION:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 657
    const-string v3, "#EXT-X-MEDIA-SEQUENCE:0\n#EXT-X-PLAYLIST-TYPE:VOD\n#EXT-X-INDEPENDENT-SEGMENTS\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 661
    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->getInitLength()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const-string v4, "@"

    if-lez v3, :cond_3

    .line 662
    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->getInitLength()J

    move-result-wide v5

    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->getInitOffset()J

    move-result-wide v7

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "#EXT-X-MAP:URI=\""

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\",BYTERANGE=\""

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "\"\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 665
    :cond_3
    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->getSegments()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;

    .line 666
    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->getHasDiscontinuity()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 667
    const-string v5, "#EXT-X-DISCONTINUITY\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 669
    :cond_4
    sget-object v5, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->getDurationSec()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    const-string v7, "#EXTINF:%.6f,\n"

    invoke-static {v5, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "format(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 670
    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->getLength()J

    move-result-wide v5

    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;->getOffset()J

    move-result-wide v7

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "#EXT-X-BYTERANGE:"

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 671
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 673
    :cond_5
    const-string p1, "#EXT-X-ENDLIST\n"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 674
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "toString(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final buildRequest(Ljava/lang/String;Ljava/util/Map;)Lokhttp3/Request;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lokhttp3/Request;"
        }
    .end annotation

    .line 1768
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v0

    .line 1923
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1770
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1771
    invoke-virtual {v0, v3, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_0

    .line 1774
    :cond_1
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 1925
    instance-of v2, v1, Ljava/util/Collection;

    const-string v3, "User-Agent"

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 1926
    :cond_2
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1774
    invoke-static {v2, v3, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_3

    .line 1775
    :cond_4
    :goto_1
    sget-object v1, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesTvApp$Companion;->getAppContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 1777
    sget-object v2, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/BrowserIdentityProfile;->mobileUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 1779
    :cond_5
    const-string v1, "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Mobile Safari/537.36"

    .line 1781
    :goto_2
    invoke-virtual {v0, v3, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 1783
    :goto_3
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 1928
    instance-of v2, v1, Ljava/util/Collection;

    const-string v3, "Cookie"

    if-eqz v2, :cond_6

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_4

    .line 1929
    :cond_6
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1783
    invoke-static {v2, v3, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_6

    .line 1784
    :cond_8
    :goto_4
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/HlsVideoDownloader;

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_5
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 p1, 0x0

    :cond_9
    check-cast p1, Ljava/lang/String;

    .line 1785
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_b

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_6

    .line 1786
    :cond_a
    invoke-virtual {v0, v3, p1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 1789
    :cond_b
    :goto_6
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1931
    instance-of v1, p1, Ljava/util/Collection;

    const-string v2, "Accept"

    if-eqz v1, :cond_c

    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_7

    .line 1932
    :cond_c
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1789
    invoke-static {v1, v2, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_8

    .line 1790
    :cond_e
    :goto_7
    const-string p1, "*/*"

    invoke-virtual {v0, v2, p1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 1792
    :goto_8
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1934
    instance-of p2, p1, Ljava/util/Collection;

    const-string v1, "Accept-Language"

    if-eqz p2, :cond_f

    move-object p2, p1

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_f

    goto :goto_9

    .line 1935
    :cond_f
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_11

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 1792
    invoke-static {p2, v1, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_10

    goto :goto_a

    .line 1793
    :cond_11
    :goto_9
    const-string/jumbo p1, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7"

    invoke-virtual {v0, v1, p1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 1795
    :goto_a
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method

.method private final cleanOrphanTempFiles(Landroid/content/Context;)V
    .locals 7

    .line 678
    invoke-virtual {p1}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 679
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 680
    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/gunes/tv/HlsVideoDownloader$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1814
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 682
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 683
    const-string v4, "HlsVideoDownloader"

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Temizlenen eski art\u0131k dosya: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static final cleanOrphanTempFiles$lambda$0(Ljava/io/File;)Z
    .locals 6

    .line 680
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getName(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "dl_"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v0, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "temp_"

    invoke-static {p0, v0, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    return v3

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private final decryptSegment([BLcom/gunes/tv/HlsVideoDownloader$HlsEncryption;I)[B
    .locals 3

    .line 1633
    :try_start_0
    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;->getIv()[B

    move-result-object v0

    if-nez v0, :cond_0

    invoke-direct {p0, p3}, Lcom/gunes/tv/HlsVideoDownloader;->ByteBufferAllocate16(I)[B

    move-result-object v0

    .line 1634
    :cond_0
    const-string p3, "AES/CBC/PKCS7Padding"

    invoke-static {p3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p3

    .line 1635
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {p2}, Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;->getKey()[B

    move-result-object p2

    const-string v2, "AES"

    invoke-direct {v1, p2, v2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 1636
    new-instance p2, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {p2, v0}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 1637
    check-cast v1, Ljava/security/Key;

    check-cast p2, Ljava/security/spec/AlgorithmParameterSpec;

    const/4 v0, 0x2

    invoke-virtual {p3, v0, v1, p2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 1638
    invoke-virtual {p3, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p2

    .line 1632
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p2

    .line 1640
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Par\u00e7a \u00e7\u00f6z\u00fclemedi, ham veri yaz\u0131l\u0131yor: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "HlsVideoDownloader"

    invoke-static {p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1
.end method

.method private final defaultBitrateForHeight(I)J
    .locals 2

    const/16 v0, 0x870

    if-lt p1, v0, :cond_0

    const-wide/32 v0, 0x5b8d80

    return-wide v0

    :cond_0
    const/16 v0, 0x5a0

    if-lt p1, v0, :cond_1

    const-wide/32 v0, 0x39fbc0

    return-wide v0

    :cond_1
    const/16 v0, 0x438

    if-lt p1, v0, :cond_2

    const-wide/32 v0, 0x2191c0

    return-wide v0

    :cond_2
    const/16 v0, 0x2d0

    if-lt p1, v0, :cond_3

    const-wide/32 v0, 0x118c30

    return-wide v0

    :cond_3
    const/16 v0, 0x1e0

    if-lt p1, v0, :cond_4

    const-wide/32 v0, 0x975e0

    return-wide v0

    :cond_4
    const-wide/32 v0, 0x5cc60

    return-wide v0
.end method

.method private final downloadAndSaveAllSubtitles(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/io/File;)V
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    move-object/from16 v7, p6

    .line 1262
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    .line 1263
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v0

    check-cast v8, Ljava/util/List;

    .line 1268
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string/jumbo v13, "tr"

    const-string v14, ".vtt"

    const-string v15, "_"

    const-string/jumbo v1, "subtitle_"

    const-string v2, "WEBVTT"

    const-string/jumbo v3, "toString(...)"

    const-string v4, "): "

    const/4 v5, 0x2

    const-string v6, "HlsVideoDownloader"

    const/4 v10, 0x0

    if-eqz v0, :cond_a

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;

    .line 1269
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader;

    move-object/from16 v17, v2

    .line 1270
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;->getUrl()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move/from16 v18, v5

    const/4 v5, 0x4

    move-object/from16 v19, v6

    const/4 v6, 0x0

    move-object/from16 v20, v4

    const/4 v4, 0x0

    move-object/from16 v21, v17

    move-object/from16 v17, v8

    move-object/from16 v8, v21

    move/from16 v21, v18

    move-object/from16 v18, v9

    move/from16 v9, v21

    move-object/from16 v21, v1

    move-object/from16 v22, v3

    move-object/from16 v24, v19

    move-object/from16 v23, v20

    move-object/from16 v1, p0

    move-object/from16 v3, p4

    :try_start_1
    invoke-static/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader;->fetchResponse$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;

    move-result-object v0

    .line 1271
    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->getBody()Ljava/lang/String;

    move-result-object v2

    .line 1272
    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->getFinalUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2}, Lcom/gunes/tv/HlsVideoDownloader;->parseMediaSegments(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1273
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 1274
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WEBVTT\n\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1275
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;

    .line 1276
    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->getUrl()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v25, v2

    move-object v2, v3

    move-object/from16 v3, p4

    invoke-static/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader;->fetchText$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1277
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 1889
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1890
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 1278
    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v8, v10, v9, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "X-TIMESTAMP-MAP"

    invoke-static {v4, v5, v10, v9, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    .line 1890
    :cond_2
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1891
    :cond_3
    check-cast v2, Ljava/util/List;

    .line 1889
    move-object/from16 v26, v2

    check-cast v26, Ljava/lang/Iterable;

    .line 1279
    const-string v1, "\n"

    move-object/from16 v27, v1

    check-cast v27, Ljava/lang/CharSequence;

    const/16 v33, 0x3e

    const/16 v34, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-static/range {v26 .. v34}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, v25

    .line 1280
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p0

    goto/16 :goto_1

    .line 1282
    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v22

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const-string v0, "getBytes(...)"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1283
    array-length v0, v2

    if-nez v0, :cond_5

    const/4 v10, 0x1

    :cond_5
    if-nez v10, :cond_7

    .line 1286
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;->getLanguage()Ljava/lang/String;

    move-result-object v3

    .line 1287
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;->getName()Ljava/lang/String;

    move-result-object v4

    .line 1288
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;->getUrl()Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object/from16 v1, p0

    move-object/from16 v6, v17

    .line 1284
    :try_start_2
    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader;->refineSubtitleLanguageAndLabel([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lkotlin/Pair;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v1, v2

    move-object v2, v6

    :try_start_3
    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1291
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v6, v21

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1292
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v7, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5, v1}, Lkotlin/io/FilesKt;->writeBytes(Ljava/io/File;[B)V

    .line 1293
    new-instance v5, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;

    invoke-direct {v5, v4, v0, v3}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1294
    invoke-static {v3, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    if-nez v11, :cond_6

    move-object v11, v1

    :cond_6
    if-nez v12, :cond_8

    move-object v12, v1

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v2, v6

    goto :goto_4

    :cond_7
    move-object/from16 v2, v17

    .line 1298
    :cond_8
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1269
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object/from16 v2, v17

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object/from16 v23, v4

    move-object/from16 v24, v6

    move-object v2, v8

    move-object/from16 v18, v9

    :goto_4
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1298
    :goto_5
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 1299
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "HLS altyaz\u0131 indirme uyar\u0131s\u0131 ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, v23

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, v24

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    move-object v8, v2

    move-object/from16 v9, v18

    goto/16 :goto_0

    :cond_a
    move-object v9, v6

    move-object v6, v1

    move-object v1, v3

    move-object v3, v9

    move-object v9, v8

    move-object v8, v2

    move-object v2, v9

    move v9, v5

    .line 1304
    move-object/from16 v0, p3

    check-cast v0, Ljava/lang/Iterable;

    .line 1892
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 1893
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 1894
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 1895
    move-object/from16 v17, v10

    check-cast v17, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    move-object/from16 p3, v0

    .line 1304
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v0

    .line 1896
    invoke-virtual {v5, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1897
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    move-object/from16 v0, p3

    const/4 v10, 0x0

    goto :goto_6

    .line 1899
    :cond_c
    check-cast v9, Ljava/util/List;

    .line 1304
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 1305
    invoke-virtual {v10}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v5, ".m3u8"

    check-cast v5, Ljava/lang/CharSequence;

    move-object/from16 v22, v1

    const/4 v1, 0x1

    invoke-static {v0, v5, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_14

    .line 1306
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    move-object/from16 v17, v2

    .line 1307
    :try_start_5
    invoke-virtual {v10}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    const/4 v5, 0x4

    move-object/from16 v21, v6

    const/4 v6, 0x0

    move-object/from16 v20, v4

    const/4 v4, 0x0

    move-object/from16 p3, v20

    move-object/from16 v20, v11

    move-object/from16 v11, p3

    move-object/from16 v1, p0

    move-object/from16 p3, v9

    move-object/from16 v19, v10

    move-object/from16 v9, v21

    move-object/from16 v10, v22

    move-object/from16 v21, v12

    move-object v12, v3

    move-object/from16 v3, p4

    :try_start_6
    invoke-static/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader;->fetchBytes$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)[B

    move-result-object v2

    .line 1308
    array-length v0, v2

    if-nez v0, :cond_d

    const/4 v1, 0x1

    goto :goto_8

    :cond_d
    const/4 v1, 0x0

    :goto_8
    if-nez v1, :cond_11

    .line 1311
    invoke-virtual/range {v19 .. v19}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v3

    .line 1312
    invoke-virtual/range {v19 .. v19}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v4

    .line 1313
    invoke-virtual/range {v19 .. v19}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    move-object/from16 v1, p0

    move-object/from16 v6, v17

    .line 1309
    :try_start_7
    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader;->refineSubtitleLanguageAndLabel([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v4, Ljava/lang/String;

    const/16 v5, 0x20

    .line 1316
    invoke-static {v2, v5}, Lkotlin/collections/ArraysKt;->take([BI)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->toByteArray(Ljava/util/Collection;)[B

    move-result-object v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    move-object/from16 v17, v14

    :try_start_8
    sget-object v14, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v14}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v5, 0x4

    new-array v5, v5, [C

    fill-array-data v5, :array_0

    invoke-static {v4, v5}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    .line 1317
    invoke-static {v4, v8, v5}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-nez v4, :cond_f

    :try_start_9
    invoke-virtual/range {v19 .. v19}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v4

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v5, "ROOT"

    invoke-static {v14, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "toLowerCase(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    move-object/from16 v14, v17

    check-cast v14, Ljava/lang/CharSequence;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    move-object/from16 v16, v8

    const/4 v1, 0x0

    const/4 v5, 0x2

    const/4 v8, 0x0

    :try_start_a
    invoke-static {v4, v14, v8, v5, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    goto :goto_9

    :cond_e
    const-string/jumbo v4, "srt"

    goto :goto_a

    :catchall_4
    move-exception v0

    move-object/from16 v16, v8

    const/4 v1, 0x0

    goto :goto_b

    :cond_f
    move-object/from16 v16, v8

    const/4 v1, 0x0

    const/4 v5, 0x2

    const/4 v8, 0x0

    :goto_9
    const-string/jumbo v4, "vtt"

    .line 1318
    :goto_a
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v14

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "."

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1319
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v7, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v2}, Lkotlin/io/FilesKt;->writeBytes(Ljava/io/File;[B)V

    .line 1320
    new-instance v4, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;

    invoke-direct {v4, v1, v0, v3}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1321
    invoke-static {v3, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    if-nez v20, :cond_10

    move-object/from16 v20, v2

    :cond_10
    if-nez v21, :cond_12

    move-object/from16 v21, v2

    goto :goto_c

    :catchall_5
    move-exception v0

    move-object/from16 v16, v8

    goto :goto_b

    :catchall_6
    move-exception v0

    move-object/from16 v16, v8

    move-object/from16 v17, v14

    :goto_b
    const/4 v5, 0x2

    const/4 v8, 0x0

    goto :goto_e

    :cond_11
    move-object/from16 v16, v8

    move-object/from16 v6, v17

    const/4 v5, 0x2

    const/4 v8, 0x0

    move-object/from16 v17, v14

    .line 1324
    :cond_12
    :goto_c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1306
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    goto :goto_f

    :catchall_7
    move-exception v0

    goto :goto_e

    :catchall_8
    move-exception v0

    move-object/from16 v16, v8

    move-object/from16 v6, v17

    const/4 v5, 0x2

    const/4 v8, 0x0

    goto :goto_d

    :catchall_9
    move-exception v0

    move-object/from16 v16, v8

    move-object/from16 p3, v9

    move-object/from16 v19, v10

    move-object/from16 v20, v11

    move-object/from16 v21, v12

    move-object/from16 v10, v22

    const/4 v5, 0x2

    const/4 v8, 0x0

    move-object v12, v3

    move-object v11, v4

    move-object v9, v6

    move-object/from16 v6, v17

    :goto_d
    move-object/from16 v17, v14

    goto :goto_e

    :catchall_a
    move-exception v0

    move-object/from16 v16, v8

    move-object/from16 p3, v9

    move-object/from16 v19, v10

    move-object/from16 v20, v11

    move-object/from16 v21, v12

    move-object/from16 v17, v14

    move-object/from16 v10, v22

    const/4 v5, 0x2

    const/4 v8, 0x0

    move-object v12, v3

    move-object v11, v4

    move-object v9, v6

    move-object v6, v2

    :goto_e
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1324
    :goto_f
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 1325
    invoke-virtual/range {v19 .. v19}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Harici altyaz\u0131 indirme uyar\u0131s\u0131 ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    move-object v2, v6

    move-object v6, v9

    move-object v1, v10

    move-object v4, v11

    move-object v3, v12

    move-object/from16 v8, v16

    move-object/from16 v14, v17

    move-object/from16 v11, v20

    move-object/from16 v12, v21

    move-object/from16 v9, p3

    goto/16 :goto_7

    :cond_14
    move-object/from16 v16, v8

    move-object/from16 v20, v11

    move-object/from16 v21, v12

    const/4 v8, 0x0

    move-object/from16 v8, v16

    move-object/from16 v1, v22

    goto/16 :goto_7

    :cond_15
    move-object v10, v1

    move-object v6, v2

    move-object/from16 v20, v11

    move-object/from16 v21, v12

    move-object v12, v3

    .line 1329
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    :cond_16
    move-object/from16 v1, p0

    goto/16 :goto_13

    .line 1332
    :cond_17
    move-object v8, v6

    check-cast v8, Ljava/lang/Iterable;

    .line 1333
    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$downloadAndSaveAllSubtitles$$inlined$compareBy$1;

    invoke-direct {v0}, Lcom/gunes/tv/HlsVideoDownloader$downloadAndSaveAllSubtitles$$inlined$compareBy$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    .line 1332
    invoke-static {v8, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 1343
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 1344
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;

    .line 1345
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 1346
    const-string v5, "fileName"

    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getFileName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1347
    const-string v5, "label"

    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLabel()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1348
    const-string v5, "language"

    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1350
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_10

    .line 1352
    :cond_18
    new-instance v2, Ljava/io/File;

    const-string/jumbo v3, "subtitles.json"

    invoke-direct {v2, v7, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v2, v1, v3}, Lkotlin/io/FilesKt;->writeText(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    .line 1353
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    check-cast v0, Ljava/lang/Iterable;

    .line 1900
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 1901
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1902
    check-cast v3, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;

    .line 1353
    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLabel()Ljava/lang/String;

    move-result-object v3

    .line 1902
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 1903
    :cond_19
    check-cast v2, Ljava/util/List;

    .line 1900
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u2705 Toplam "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " altyaz\u0131 \u00e7evrimd\u0131\u015f\u0131 pakete kaydedildi: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1353
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v20, :cond_1a

    move-object/from16 v11, v21

    goto :goto_12

    :cond_1a
    move-object/from16 v11, v20

    :goto_12
    if-eqz v11, :cond_16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p5

    .line 1358
    invoke-direct {v1, v2, v3, v11, v7}, Lcom/gunes/tv/HlsVideoDownloader;->savePrimarySubtitleFile(Landroid/content/Context;Ljava/lang/String;[BLjava/io/File;)V

    :goto_13
    return-void

    :array_0
    .array-data 2
        -0x101s
        0x20s
        0xas
        0xds
    .end array-data
.end method

.method public static synthetic downloadHls$default(Lcom/gunes/tv/HlsVideoDownloader;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 15

    move/from16 v0, p13

    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_0

    .line 177
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    move-object v8, v1

    goto :goto_0

    :cond_0
    move-object/from16 v8, p6

    :goto_0
    and-int/lit8 v1, v0, 0x40

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v9, v2

    goto :goto_1

    :cond_1
    move-object/from16 v9, p7

    :goto_1
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_2

    move-object v10, v2

    goto :goto_2

    :cond_2
    move-object/from16 v10, p8

    :goto_2
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_3

    move-object v11, v2

    goto :goto_3

    :cond_3
    move-object/from16 v11, p9

    :goto_3
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_4

    move-object v12, v2

    goto :goto_4

    :cond_4
    move-object/from16 v12, p10

    :goto_4
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_5

    move-object v13, v2

    goto :goto_5

    :cond_5
    move-object/from16 v13, p11

    :goto_5
    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_6

    move-object v14, v2

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object v2, p0

    goto :goto_6

    :cond_6
    move-object/from16 v14, p12

    move-object v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    .line 171
    :goto_6
    invoke-virtual/range {v2 .. v14}, Lcom/gunes/tv/HlsVideoDownloader;->downloadHls(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private final downloadPlaylistToStream(Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/OutputStream;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p8

    instance-of v3, v2, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;

    iget v4, v3, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_0

    iget v2, v3, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;

    invoke-direct {v3, v0, v2}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;-><init>(Lcom/gunes/tv/HlsVideoDownloader;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v3

    iget-object v2, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    .line 689
    iget v3, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->label:I

    const/4 v8, 0x1

    if-eqz v3, :cond_2

    if-ne v3, v8, :cond_1

    iget-wide v3, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->J$0:J

    iget v1, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->I$1:I

    iget v1, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->I$0:I

    iget-object v1, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$16:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    iget-object v5, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$15:Ljava/lang/Object;

    check-cast v5, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v5, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$14:Ljava/lang/Object;

    check-cast v5, Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v5, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$13:Ljava/lang/Object;

    check-cast v5, Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v5, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$12:Ljava/lang/Object;

    check-cast v5, Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$11:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$10:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$9:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$8:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$7:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$6:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$5:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/functions/Function2;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$3:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$2:Ljava/lang/Object;

    check-cast v7, Ljava/io/OutputStream;

    iget-object v7, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/util/Map;

    iget-object v6, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$0:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 698
    sget-object v2, Lcom/gunes/tv/HlsVideoDownloader;->manifestAnalysisCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;

    .line 699
    const-string v10, "HlsVideoDownloader"

    if-eqz v9, :cond_3

    invoke-virtual {v9}, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->getRawContent()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 700
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u26a1 Playlist i\u00e7eri\u011fi \u00f6nbellekten al\u0131nd\u0131 (0ms): "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 701
    new-instance v2, Lkotlin/Pair;

    invoke-virtual {v9}, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->getRawContent()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9}, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->getFinalUrl()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object/from16 v2, p2

    .line 703
    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/HlsVideoDownloader;->fetchResponse$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;

    move-result-object v3

    .line 704
    new-instance v2, Lkotlin/Pair;

    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->getBody()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->getFinalUrl()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 699
    :goto_1
    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Ljava/lang/String;

    .line 706
    invoke-direct {v0, v12, v11}, Lcom/gunes/tv/HlsVideoDownloader;->parseMediaSegments(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v17

    .line 707
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    .line 711
    invoke-direct {v0, v12, v11}, Lcom/gunes/tv/HlsVideoDownloader;->parseInitSegmentUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p2

    .line 712
    invoke-direct {v0, v12, v11, v2}, Lcom/gunes/tv/HlsVideoDownloader;->parseEncryptionInfo(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

    move-result-object v13

    .line 713
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v14

    .line 714
    new-instance v15, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v15}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 718
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    if-eqz v3, :cond_7

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_3

    .line 719
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\ud83d\udce6 Init Segment (#EXT-X-MAP) indiriliyor: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v3, v4

    const/4 v4, 0x4

    const/4 v5, 0x0

    move v10, v3

    const/4 v3, 0x0

    .line 720
    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/HlsVideoDownloader;->fetchBytes$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)[B

    move-result-object v3

    if-eqz v13, :cond_6

    .line 721
    array-length v2, v3

    if-nez v2, :cond_5

    move v4, v8

    goto :goto_2

    :cond_5
    move v4, v10

    :goto_2
    if-nez v4, :cond_6

    .line 722
    invoke-direct {v0, v3, v13, v10}, Lcom/gunes/tv/HlsVideoDownloader;->decryptSegment([BLcom/gunes/tv/HlsVideoDownloader$HlsEncryption;I)[B

    move-result-object v3

    :cond_6
    move-object/from16 v2, p3

    .line 724
    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write([B)V

    .line 725
    array-length v3, v3

    int-to-long v3, v3

    move-object v5, v9

    .line 726
    iget-wide v8, v15, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    add-long/2addr v8, v3

    iput-wide v8, v15, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    move-object/from16 v8, p6

    .line 727
    invoke-virtual {v8, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    goto :goto_4

    :cond_7
    :goto_3
    move-object/from16 v2, p3

    move-object/from16 v8, p6

    move v10, v4

    move-object v5, v9

    const-wide/16 v3, 0x0

    .line 730
    :goto_4
    new-instance v16, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct/range {v16 .. v16}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 731
    new-instance v9, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v9, v10}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 732
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v10}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 733
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v14}, Ljava/util/ArrayList;-><init>(I)V

    move-object/from16 v18, v11

    .line 735
    new-instance v11, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;

    const/16 v26, 0x0

    move-object/from16 v23, p2

    move-object/from16 v21, p7

    move-object/from16 v25, v8

    move-object/from16 v22, v9

    move-object/from16 v19, v10

    move-object/from16 v24, v13

    move v13, v14

    move-object/from16 v20, v15

    move-object/from16 v15, p4

    move-object v14, v0

    move-object/from16 v0, v18

    move-object/from16 v18, v2

    move-object v2, v12

    move/from16 v12, p5

    invoke-direct/range {v11 .. v26}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;-><init>(IILjava/util/concurrent/atomic/AtomicInteger;Ljava/lang/String;Ljava/util/concurrent/ConcurrentHashMap;Ljava/util/List;Ljava/io/OutputStream;Ljava/util/ArrayList;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/functions/Function2;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/Map;Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v8, v19

    move-object/from16 v9, v20

    check-cast v11, Lkotlin/jvm/functions/Function2;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$0:Ljava/lang/Object;

    invoke-static/range {p2 .. p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$1:Ljava/lang/Object;

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$2:Ljava/lang/Object;

    invoke-static/range {p4 .. p4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$3:Ljava/lang/Object;

    invoke-static/range {p6 .. p6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$4:Ljava/lang/Object;

    invoke-static/range {p7 .. p7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$5:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$6:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$7:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$8:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$9:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$10:Ljava/lang/Object;

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$11:Ljava/lang/Object;

    iput-object v9, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$12:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$13:Ljava/lang/Object;

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$14:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$15:Ljava/lang/Object;

    iput-object v8, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->L$16:Ljava/lang/Object;

    iput v12, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->I$0:I

    iput v13, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->I$1:I

    iput-wide v3, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->J$0:J

    const/4 v0, 0x1

    iput v0, v6, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$1;->label:I

    invoke-static {v11, v6}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_8

    return-object v7

    :cond_8
    move-object v1, v8

    move-object v5, v9

    .line 798
    :goto_5
    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    .line 801
    check-cast v1, Ljava/util/List;

    .line 802
    iget-wide v5, v5, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    const-wide/16 v7, 0x0

    move-object/from16 p1, v0

    move-object/from16 p6, v1

    move-wide/from16 p4, v3

    move-wide/from16 p7, v5

    move-wide/from16 p2, v7

    .line 798
    invoke-direct/range {p1 .. p8}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;-><init>(JJLjava/util/List;J)V

    return-object v0

    :cond_9
    move-object v2, v12

    .line 708
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Playlist i\u00e7inde indirilecek par\u00e7a bulunamad\u0131: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final downloadProgressiveToStream(Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function3;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/OutputStream;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p1

    const-string v1, "Bo\u015f video yan\u0131t\u0131: "

    const-string v2, "HTTP "

    .line 832
    invoke-direct/range {p0 .. p2}, Lcom/gunes/tv/HlsVideoDownloader;->buildRequest(Ljava/lang/String;Ljava/util/Map;)Lokhttp3/Request;

    move-result-object v3

    .line 833
    invoke-direct/range {p0 .. p0}, Lcom/gunes/tv/HlsVideoDownloader;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v4

    invoke-virtual {v4, v3}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v3

    invoke-interface {v3}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v3

    check-cast v3, Ljava/io/Closeable;

    :try_start_0
    move-object v4, v3

    check-cast v4, Lokhttp3/Response;

    .line 834
    invoke-virtual {v4}, Lokhttp3/Response;->isSuccessful()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 837
    invoke-virtual {v4}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 838
    invoke-virtual {v2}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v0

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    const/4 v7, 0x1

    const-wide/32 v8, 0x100000

    const/4 v10, 0x0

    if-lez v6, :cond_0

    .line 839
    div-long v11, v0, v8

    long-to-int v11, v11

    invoke-static {v11, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v11

    goto :goto_0

    :cond_0
    move v11, v10

    :goto_0
    const/high16 v12, 0x10000

    .line 840
    new-array v12, v12, [B

    .line 842
    invoke-virtual {v2}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v2

    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v13, v2

    check-cast v13, Ljava/io/InputStream;

    .line 844
    :goto_1
    sget-object v14, Lcom/gunes/tv/HlsVideoDownloader;->cancellationFlags:Ljava/util/concurrent/ConcurrentHashMap;

    move-object/from16 v15, p4

    invoke-virtual {v14, v15}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    move/from16 p1, v7

    invoke-static/range {p1 .. p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v14, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 847
    invoke-virtual {v13, v12}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v14, -0x1

    if-eq v7, v14, :cond_3

    if-lez v7, :cond_2

    move-object/from16 v14, p3

    .line 850
    invoke-virtual {v14, v12, v10, v7}, Ljava/io/OutputStream;->write([BII)V

    move-wide/from16 v16, v8

    int-to-long v8, v7

    add-long/2addr v4, v8

    move-object/from16 v7, p5

    .line 852
    invoke-virtual {v7, v8, v9}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 853
    div-long v8, v4, v16

    long-to-int v8, v8

    if-lez v6, :cond_1

    const-wide/16 v18, 0x63

    mul-long v18, v18, v4

    move v9, v11

    .line 855
    div-long v10, v18, v0

    long-to-int v10, v10

    const/16 v11, 0x63

    move-wide/from16 v18, v0

    const/4 v0, 0x0

    invoke-static {v10, v0, v11}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    goto :goto_2

    :cond_1
    move-wide/from16 v18, v0

    move v0, v10

    move v9, v11

    move v1, v0

    .line 859
    :goto_2
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object/from16 v11, p6

    invoke-interface {v11, v1, v8, v10}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v7, p1

    move v10, v0

    move v11, v9

    move-wide/from16 v8, v16

    move-wide/from16 v0, v18

    goto :goto_1

    :cond_2
    move-object/from16 v14, p3

    move-object/from16 v7, p5

    move-wide/from16 v16, v8

    move v9, v11

    move-object/from16 v11, p6

    move/from16 v7, p1

    move v11, v9

    move-wide/from16 v8, v16

    goto :goto_1

    .line 862
    :cond_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x0

    .line 842
    :try_start_2
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 863
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 833
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-void

    .line 845
    :cond_4
    :try_start_3
    new-instance v0, Ljava/util/concurrent/CancellationException;

    const-string v1, "Kullan\u0131c\u0131 taraf\u0131ndan iptal edildi"

    invoke-direct {v0, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 842
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-static {v2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 837
    :cond_5
    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 835
    :cond_6
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v4}, Lokhttp3/Response;->code()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    move-object v1, v0

    .line 833
    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception v0

    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private final extractResolutionFromUrl(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 4

    .line 1166
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(?:b|_|/|-|res|q)(2160|1440|1080|720|540|480|360|240)p?(?:$|[/?._&-]|l\\d)"

    sget-object v2, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, p1, v1, v2, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1167
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_0

    invoke-static {p1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v3
.end method

.method private final fetchBytes(Ljava/lang/String;Ljava/util/Map;I)[B
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;I)[B"
        }
    .end annotation

    move-object/from16 v1, p1

    move/from16 v2, p3

    .line 1737
    const-string v3, "/"

    const-string v4, "HlsVideoDownloader"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v0, v5

    move-object v7, v6

    :goto_0
    if-ge v0, v2, :cond_8

    add-int/lit8 v7, v0, 0x1

    .line 1742
    :try_start_0
    invoke-direct/range {p0 .. p2}, Lcom/gunes/tv/HlsVideoDownloader;->buildRequest(Ljava/lang/String;Ljava/util/Map;)Lokhttp3/Request;

    move-result-object v0

    .line 1743
    invoke-direct/range {p0 .. p0}, Lcom/gunes/tv/HlsVideoDownloader;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v8

    invoke-virtual {v8, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    move-object v0, v8

    check-cast v0, Lokhttp3/Response;

    .line 1744
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v9

    if-nez v9, :cond_4

    .line 1745
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v10, 0x1ad

    const-string v11, "HTTP "

    if-eq v9, v10, :cond_1

    :try_start_2
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v9

    const/16 v10, 0x1f4

    if-lt v9, v10, :cond_0

    goto :goto_1

    .line 1752
    :cond_0
    new-instance v9, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v9, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 1746
    :cond_1
    :goto_1
    const-string v9, "Retry-After"

    const/4 v10, 0x2

    invoke-static {v0, v9, v6, v10, v6}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_2

    invoke-static {v9}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v9

    goto :goto_2

    :cond_2
    move-object v9, v6

    :goto_2
    if-eqz v9, :cond_3

    .line 1747
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    const-wide/16 v12, 0x3e8

    mul-long/2addr v9, v12

    goto :goto_3

    :cond_3
    const-wide/16 v9, 0x320

    int-to-long v12, v7

    mul-long/2addr v9, v12

    :goto_3
    move-wide v12, v9

    const-wide/16 v14, 0x258

    const-wide/16 v16, 0x1388

    invoke-static/range {v12 .. v17}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v9

    .line 1748
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Par\u00e7a iste\u011fi HTTP "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " d\u00f6nd\u00fc ("

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "), "

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, "ms bekleniyor..."

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v4, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1749
    :try_start_3
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1750
    :catch_0
    :try_start_4
    new-instance v9, Ljava/io/IOException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v9, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 1754
    :cond_4
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v0

    if-nez v0, :cond_6

    :cond_5
    new-array v0, v5, [B
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1743
    :cond_6
    :try_start_5
    invoke-static {v8, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    return-object v0

    :catchall_0
    move-exception v0

    move-object v9, v0

    :try_start_6
    throw v9
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-static {v8, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    :catch_1
    move-exception v0

    if-ge v7, v2, :cond_7

    .line 1759
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Par\u00e7a indirme uyar\u0131s\u0131 ("

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "): "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", yeniden deneniyor..."

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v8, 0x190

    int-to-long v10, v7

    mul-long/2addr v10, v8

    .line 1760
    :try_start_8
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_8} :catch_2

    :catch_2
    :cond_7
    move/from16 v18, v7

    move-object v7, v0

    move/from16 v0, v18

    goto/16 :goto_0

    :cond_8
    if-eqz v7, :cond_9

    .line 1764
    check-cast v7, Ljava/lang/Throwable;

    goto :goto_4

    :cond_9
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Segment indirilemedi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    move-object v7, v0

    check-cast v7, Ljava/lang/Throwable;

    :goto_4
    throw v7
.end method

.method static synthetic fetchBytes$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)[B
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x5

    .line 1736
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/HlsVideoDownloader;->fetchBytes(Ljava/lang/String;Ljava/util/Map;I)[B

    move-result-object p0

    return-object p0
.end method

.method private final fetchResponse(Ljava/lang/String;Ljava/util/Map;I)Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;I)",
            "Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;"
        }
    .end annotation

    move-object/from16 v1, p1

    move/from16 v2, p3

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v0, v3

    move-object v5, v4

    :goto_0
    if-ge v0, v2, :cond_c

    add-int/lit8 v5, v0, 0x1

    const/4 v6, 0x2

    .line 1689
    :try_start_0
    invoke-direct/range {p0 .. p2}, Lcom/gunes/tv/HlsVideoDownloader;->buildRequest(Ljava/lang/String;Ljava/util/Map;)Lokhttp3/Request;

    move-result-object v0

    .line 1690
    invoke-direct/range {p0 .. p0}, Lcom/gunes/tv/HlsVideoDownloader;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v7

    invoke-virtual {v7, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    move-object v0, v7

    check-cast v0, Lokhttp3/Response;

    .line 1691
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v8

    if-nez v8, :cond_4

    .line 1692
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v9, 0x1ad

    const-string v10, ": "

    const-string v11, "HTTP "

    if-eq v8, v9, :cond_1

    :try_start_2
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v8

    const/16 v9, 0x1f4

    if-lt v8, v9, :cond_0

    goto :goto_1

    .line 1699
    :cond_0
    new-instance v8, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 1693
    :cond_1
    :goto_1
    const-string v8, "Retry-After"

    invoke-static {v0, v8, v4, v6, v4}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_2

    invoke-static {v8}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    goto :goto_2

    :cond_2
    move-object v8, v4

    :goto_2
    const-wide/16 v12, 0x3e8

    if-eqz v8, :cond_3

    .line 1694
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    goto :goto_3

    :cond_3
    int-to-long v8, v5

    :goto_3
    mul-long/2addr v8, v12

    move-wide v12, v8

    const-wide/16 v14, 0x320

    const-wide/16 v16, 0x1388

    invoke-static/range {v12 .. v17}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v8

    .line 1695
    const-string v12, "HlsVideoDownloader"

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Manifest metin iste\u011fi HTTP "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, " d\u00f6nd\u00fc ("

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, "/"

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, "), "

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, "ms beklenip yeniden denenecek: "

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1696
    :try_start_3
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1697
    :catch_0
    :try_start_4
    new-instance v8, Ljava/io/IOException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 1701
    :cond_4
    invoke-virtual {v0}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v8

    invoke-virtual {v8}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v8

    invoke-virtual {v8}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1702
    const-string v8, "Content-Type"

    invoke-static {v0, v8, v4, v6, v4}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 1703
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v9

    if-eqz v9, :cond_5

    invoke-virtual {v9}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v9

    goto :goto_4

    :cond_5
    const-wide/16 v9, -0x1

    :goto_4
    move-wide v13, v9

    .line 1704
    sget-object v9, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    invoke-direct {v9, v11, v8, v13, v14}, Lcom/gunes/tv/HlsVideoDownloader;->isDirectProgressiveContent(Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 1705
    new-instance v9, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;

    .line 1706
    const-string v10, ""

    const/4 v12, 0x1

    .line 1705
    invoke-direct/range {v9 .. v14}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;-><init>(Ljava/lang/String;Ljava/lang/String;ZJ)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1690
    :try_start_5
    invoke-static {v7, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    return-object v9

    .line 1712
    :cond_6
    :try_start_6
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_7
    move-object v0, v4

    :goto_5
    if-nez v0, :cond_8

    const-string v0, ""

    :cond_8
    move-object v10, v0

    .line 1713
    new-instance v9, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;-><init>(Ljava/lang/String;Ljava/lang/String;ZJ)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 1690
    :try_start_7
    invoke-static {v7, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    return-object v9

    :catchall_0
    move-exception v0

    move-object v8, v0

    :try_start_8
    throw v8
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_9
    invoke-static {v7, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    :catch_1
    move-exception v0

    if-ge v5, v2, :cond_a

    .line 1722
    instance-of v7, v0, Ljava/io/IOException;

    if-nez v7, :cond_9

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_a

    check-cast v7, Ljava/lang/CharSequence;

    const-string v8, "429"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v7, v8, v3, v6, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_a

    :cond_9
    const-wide/16 v6, 0x258

    int-to-long v8, v5

    mul-long/2addr v8, v6

    .line 1723
    :try_start_a
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_a} :catch_2

    goto :goto_6

    .line 1724
    :cond_a
    instance-of v6, v0, Ljava/io/IOException;

    if-eqz v6, :cond_b

    :catch_2
    :goto_6
    move/from16 v18, v5

    move-object v5, v0

    move/from16 v0, v18

    goto/16 :goto_0

    .line 1725
    :cond_b
    throw v0

    :cond_c
    if-eqz v5, :cond_d

    .line 1729
    check-cast v5, Ljava/lang/Throwable;

    goto :goto_7

    :cond_d
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Manifest metin i\u00e7eri\u011fi al\u0131namad\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    move-object v5, v0

    check-cast v5, Ljava/lang/Throwable;

    :goto_7
    throw v5
.end method

.method static synthetic fetchResponse$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;
    .locals 0

    const/4 p5, 0x4

    and-int/2addr p4, p5

    if-eqz p4, :cond_0

    move p3, p5

    .line 1683
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/HlsVideoDownloader;->fetchResponse(Ljava/lang/String;Ljava/util/Map;I)Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;

    move-result-object p0

    return-object p0
.end method

.method private final fetchText(Ljava/lang/String;Ljava/util/Map;I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1733
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/HlsVideoDownloader;->fetchResponse(Ljava/lang/String;Ljava/util/Map;I)Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->getBody()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method static synthetic fetchText$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    const/4 p5, 0x4

    and-int/2addr p4, p5

    if-eqz p4, :cond_0

    move p3, p5

    .line 1732
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/HlsVideoDownloader;->fetchText(Ljava/lang/String;Ljava/util/Map;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final formatQualityLabel(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0xf0

    if-eq p1, v0, :cond_7

    const/16 v0, 0x168

    if-eq p1, v0, :cond_6

    const/16 v0, 0x1e0

    if-eq p1, v0, :cond_5

    const/16 v0, 0x21c

    if-eq p1, v0, :cond_4

    const/16 v0, 0x2d0

    if-eq p1, v0, :cond_3

    const/16 v0, 0x438

    if-eq p1, v0, :cond_2

    const/16 v0, 0x5a0

    if-eq p1, v0, :cond_1

    const/16 v0, 0x870

    if-eq p1, v0, :cond_0

    .line 1201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "p"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1193
    :cond_0
    const-string p1, "4K Ultra HD (2160p)"

    return-object p1

    .line 1194
    :cond_1
    const-string p1, "2K QHD (1440p)"

    return-object p1

    .line 1195
    :cond_2
    const-string p1, "1080p Full HD"

    return-object p1

    .line 1196
    :cond_3
    const-string p1, "720p HD"

    return-object p1

    .line 1197
    :cond_4
    const-string p1, "540p qHD"

    return-object p1

    .line 1198
    :cond_5
    const-string p1, "480p SD (Daha Az Yer Kaplar)"

    return-object p1

    .line 1199
    :cond_6
    const-string p1, "360p D\u00fc\u015f\u00fck Boyut"

    return-object p1

    .line 1200
    :cond_7
    const-string p1, "240p \u00c7ok D\u00fc\u015f\u00fck Boyut"

    return-object p1
.end method

.method private final formatSpeed(J)Ljava/lang/String;
    .locals 5

    const-wide/32 v0, 0x100000

    cmp-long v0, p1, v0

    .line 1475
    const-string v1, "format(...)"

    const/4 v2, 0x1

    if-ltz v0, :cond_0

    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p1, p1

    const-wide/high16 v3, 0x4130000000000000L    # 1048576.0

    div-double/2addr p1, v3

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.1f MB/s"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :cond_0
    const-wide/16 v3, 0x400

    cmp-long v0, p1, v3

    if-ltz v0, :cond_1

    .line 1476
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/16 v3, 0x400

    int-to-long v3, v3

    div-long/2addr p1, v3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%d KB/s"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 1477
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " B/s"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final getHttpClient()Lokhttp3/OkHttpClient;
    .locals 1

    .line 75
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->httpClient$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private final hexStringToByteArray(Ljava/lang/String;)[B
    .locals 7

    .line 1655
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 1656
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 1659
    div-int/lit8 v3, v2, 0x2

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    add-int/lit8 v6, v2, 0x1

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    add-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static final httpClient_delegate$lambda$0()Lokhttp3/OkHttpClient;
    .locals 6

    .line 76
    new-instance v0, Lokhttp3/Dispatcher;

    invoke-direct {v0}, Lokhttp3/Dispatcher;-><init>()V

    const/16 v1, 0x40

    .line 77
    invoke-virtual {v0, v1}, Lokhttp3/Dispatcher;->setMaxRequests(I)V

    const/16 v1, 0x18

    .line 78
    invoke-virtual {v0, v1}, Lokhttp3/Dispatcher;->setMaxRequestsPerHost(I)V

    .line 80
    invoke-static {}, Lcom/gunes/tv/AppHttpSecurityKt;->newAppOkHttpBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v2

    .line 81
    invoke-virtual {v2, v0}, Lokhttp3/OkHttpClient$Builder;->dispatcher(Lokhttp3/Dispatcher;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 82
    new-instance v2, Lokhttp3/ConnectionPool;

    const-wide/16 v3, 0x3c

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-direct {v2, v1, v3, v4, v5}, Lokhttp3/ConnectionPool;-><init>(IJLjava/util/concurrent/TimeUnit;)V

    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient$Builder;->connectionPool(Lokhttp3/ConnectionPool;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0x14

    .line 83
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0x2d

    .line 84
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0x1e

    .line 85
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 86
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 87
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->followSslRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 88
    new-instance v2, Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;

    invoke-direct {v2}, Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;-><init>()V

    check-cast v2, Lokhttp3/Interceptor;

    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 89
    new-instance v2, Lcom/gunes/tv/CronetBridgeInterceptor;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v1, v3}, Lcom/gunes/tv/CronetBridgeInterceptor;-><init>(Landroid/content/Context;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v2, Lokhttp3/Interceptor;

    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method private final inferHeightFromBandwidth(J)I
    .locals 4

    const-wide/32 v0, 0x2191c0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const/16 p1, 0x438

    return p1

    :cond_0
    const-wide/32 v0, 0xdbba0

    cmp-long v0, p1, v0

    const/16 v1, 0x2d0

    if-ltz v0, :cond_1

    return v1

    :cond_1
    const-wide/32 v2, 0x6ddd0

    cmp-long v0, p1, v2

    if-ltz v0, :cond_2

    const/16 p1, 0x1e0

    return p1

    :cond_2
    const-wide/16 v2, 0x0

    cmp-long p1, p1, v2

    if-lez p1, :cond_3

    const/16 p1, 0x168

    return p1

    :cond_3
    return v1
.end method

.method private final isDirectProgressiveContent(Ljava/lang/String;Ljava/lang/String;J)Z
    .locals 8

    .line 807
    const-string/jumbo v0, "toLowerCase(...)"

    const-string v1, "ROOT"

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object p2, v2

    :goto_0
    if-nez p2, :cond_1

    const-string p2, ""

    .line 808
    :cond_1
    move-object v3, p2

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "mpegurl"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v3, v4, v5, v6, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string/jumbo v4, "x-mpegurl"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5, v6, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto/16 :goto_1

    .line 809
    :cond_2
    const-string/jumbo v4, "video/"

    invoke-static {p2, v4, v5, v6, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    const/4 v7, 0x1

    if-eqz v4, :cond_3

    const-string v4, "mp2t"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v5, v6, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v7

    :cond_3
    const-wide/32 v3, 0x800000

    cmp-long p3, p3, v3

    if-lez p3, :cond_4

    return v7

    .line 812
    :cond_4
    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p3, 0x3f

    invoke-static {p1, p3, v2, v6, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 813
    move-object p3, p1

    check-cast p3, Ljava/lang/CharSequence;

    const-string p4, ".m3u8"

    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p3, p4, v5, v6, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_7

    const-string p4, "/hls/"

    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p3, p4, v5, v6, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_7

    .line 814
    const-string p4, "master.txt"

    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p3, p4, v5, v6, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_7

    const-string p4, "playlist.txt"

    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p3, p4, v5, v6, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    goto :goto_1

    .line 815
    :cond_5
    const-string/jumbo p3, "text/"

    invoke-static {p2, p3, v5, v6, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    .line 816
    const-string p2, ".mp4"

    invoke-static {p1, p2, v5, v6, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    const-string p2, ".mkv"

    invoke-static {p1, p2, v5, v6, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    const-string p2, ".webm"

    invoke-static {p1, p2, v5, v6, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 817
    const-string p2, ".mov"

    invoke-static {p1, p2, v5, v6, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    const-string p2, ".avi"

    invoke-static {p1, p2, v5, v6, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    :cond_6
    return v7

    :cond_7
    :goto_1
    return v5
.end method

.method private final normalizeAudioLanguageAndName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lkotlin/Pair;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1211
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1212
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1213
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1215
    const-string/jumbo v0, "tr"

    const/4 v1, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {p1, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_1

    .line 1216
    const-string/jumbo v5, "tur"

    invoke-static {p1, v5, v1, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1217
    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    const-string/jumbo v7, "t\u00fcrk"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v5, v7, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 1218
    const-string/jumbo v7, "turk"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v5, v7, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 1219
    const-string v7, "dublaj"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v5, v7, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1220
    move-object v5, p3

    check-cast v5, Ljava/lang/CharSequence;

    const-string/jumbo v7, "tra1"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v5, v7, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 1221
    const-string/jumbo v7, "tra0"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v5, v7, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 1222
    const-string v7, "_tr"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v5, v7, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    move v5, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v5, v6

    .line 1224
    :goto_1
    const-string v7, "en"

    invoke-static {p1, v7, v1, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    const-string v9, "english"

    if-nez v8, :cond_3

    .line 1225
    const-string v8, "eng"

    invoke-static {p1, v8, v1, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 1226
    move-object v8, v2

    check-cast v8, Ljava/lang/CharSequence;

    const-string v10, "ingiliz"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    .line 1227
    move-object v10, v9

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    .line 1228
    const-string v10, "orijinal"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    .line 1229
    const-string v10, "original"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 1230
    check-cast p3, Ljava/lang/CharSequence;

    const-string v8, "ena1"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {p3, v8, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 1231
    const-string v8, "ena0"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {p3, v8, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 1232
    const-string v8, "_en"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {p3, v8, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_2

    :cond_2
    move p3, v1

    goto :goto_3

    :cond_3
    :goto_2
    move p3, v6

    :goto_3
    if-eqz v5, :cond_5

    .line 1235
    move-object p1, p2

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-static {p2, v0, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_4

    :cond_4
    const-string p2, "T\u00fcrk\u00e7e Dublaj"

    :goto_4
    invoke-static {v0, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1

    :cond_5
    if-eqz p3, :cond_7

    .line 1236
    move-object p1, p2

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    invoke-static {p2, v7, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_6

    invoke-static {p2, v9, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_5

    :cond_6
    const-string/jumbo p2, "\u0130ngilizce (Orijinal)"

    :goto_5
    invoke-static {v7, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1

    .line 1237
    :cond_7
    const-string p3, "de"

    invoke-static {p1, p3, v1, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    check-cast v2, Ljava/lang/CharSequence;

    const-string v0, "german"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "almanca"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto/16 :goto_a

    .line 1238
    :cond_8
    const-string p3, "fr"

    invoke-static {p1, p3, v1, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "french"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "frans\u0131z"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto/16 :goto_9

    .line 1239
    :cond_9
    const-string p3, "es"

    invoke-static {p1, p3, v1, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string/jumbo v0, "spanish"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "ispanyol"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_8

    .line 1240
    :cond_a
    const-string/jumbo p3, "ru"

    invoke-static {p1, p3, v1, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string/jumbo v0, "russian"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string/jumbo v0, "rus\u00e7a"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_7

    .line 1241
    :cond_b
    const-string p3, "ar"

    invoke-static {p1, p3, v1, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "arabic"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "arap\u00e7a"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_6

    .line 1243
    :cond_c
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_d

    const-string/jumbo p1, "und"

    :cond_d
    check-cast p1, Ljava/lang/String;

    .line 1244
    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_e

    add-int/2addr p4, v6

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Ses Kanal\u0131 #"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_e
    check-cast p2, Ljava/lang/String;

    .line 1245
    invoke-static {p1, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1

    .line 1241
    :cond_f
    :goto_6
    const-string p1, "Arap\u00e7a"

    invoke-static {p3, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1

    .line 1240
    :cond_10
    :goto_7
    const-string p1, "Rus\u00e7a"

    invoke-static {p3, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1

    .line 1239
    :cond_11
    :goto_8
    const-string/jumbo p1, "\u0130spanyolca"

    invoke-static {p3, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1

    .line 1238
    :cond_12
    :goto_9
    const-string p1, "Frans\u0131zca"

    invoke-static {p3, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1

    .line 1237
    :cond_13
    :goto_a
    const-string p1, "Almanca"

    invoke-static {p3, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1
.end method

.method private final normalizeResolutionHeight(II)I
    .locals 2

    .line 1150
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1151
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 p2, 0xed8

    if-ge v0, p2, :cond_11

    const/16 p2, 0x7d0

    if-lt p1, p2, :cond_0

    goto/16 :goto_8

    :cond_0
    const/16 p2, 0x9c4

    if-ge v0, p2, :cond_10

    const/16 p2, 0x546

    if-lt p1, p2, :cond_1

    goto :goto_7

    :cond_1
    const/16 p2, 0x758

    if-ge v0, p2, :cond_f

    const/16 p2, 0x3e8

    if-lt p1, p2, :cond_2

    goto :goto_6

    :cond_2
    const/16 p2, 0x4d8

    const/16 v1, 0x2d0

    if-ge v0, p2, :cond_e

    const/16 p2, 0x2a8

    if-lt p1, p2, :cond_3

    goto :goto_5

    :cond_3
    const/16 p2, 0x3ac

    if-ge v0, p2, :cond_d

    const/16 p2, 0x208

    if-lt p1, p2, :cond_4

    goto :goto_4

    :cond_4
    const/16 p2, 0x334

    if-ge v0, p2, :cond_c

    const/16 p2, 0x1c2

    if-lt p1, p2, :cond_5

    goto :goto_3

    :cond_5
    const/16 p2, 0x258

    if-ge v0, p2, :cond_b

    const/16 p2, 0x154

    if-lt p1, p2, :cond_6

    goto :goto_2

    :cond_6
    const/16 p2, 0x190

    if-ge v0, p2, :cond_a

    const/16 p2, 0xdc

    if-lt p1, p2, :cond_7

    goto :goto_1

    .line 1161
    :cond_7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    if-lez p2, :cond_8

    goto :goto_0

    :cond_8
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_9
    return v1

    :cond_a
    :goto_1
    const/16 p1, 0xf0

    return p1

    :cond_b
    :goto_2
    const/16 p1, 0x168

    return p1

    :cond_c
    :goto_3
    const/16 p1, 0x1e0

    return p1

    :cond_d
    :goto_4
    const/16 p1, 0x21c

    return p1

    :cond_e
    :goto_5
    return v1

    :cond_f
    :goto_6
    const/16 p1, 0x438

    return p1

    :cond_10
    :goto_7
    const/16 p1, 0x5a0

    return p1

    :cond_11
    :goto_8
    const/16 p1, 0x870

    return p1
.end method

.method private final openOutputTarget(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;
    .locals 11

    .line 1520
    const-string v1, "HlsVideoDownloader"

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/GunesTV"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1521
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x0

    if-lt v0, v3, :cond_2

    .line 1522
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 1523
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader;

    .line 1525
    invoke-static {}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m()Landroid/net/Uri;

    move-result-object v0

    .line 1526
    const-string v1, "_display_name = ?"

    .line 1527
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v3

    .line 1524
    invoke-virtual {p1, v0, v1, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 1528
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1523
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1530
    :goto_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1531
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1532
    const-string v1, "mime_type"

    const-string/jumbo v3, "video/mp4"

    invoke-virtual {v0, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1533
    const-string/jumbo v1, "relative_path"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 1534
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "is_pending"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1536
    invoke-static {}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 1538
    const-string/jumbo v0, "rwt"

    invoke-virtual {p1, v8, v0}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v10

    if-eqz v10, :cond_0

    .line 1543
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-virtual {v10}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 1544
    new-instance v5, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    move-object v6, p1

    check-cast v6, Ljava/io/OutputStream;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;-><init>(Ljava/io/OutputStream;Ljava/lang/String;Landroid/net/Uri;Ljava/io/File;Landroid/os/ParcelFileDescriptor;)V

    return-object v5

    .line 1539
    :cond_0
    move-object p2, p0

    check-cast p2, Lcom/gunes/tv/HlsVideoDownloader;

    .line 1540
    invoke-virtual {p1, v8, v4, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1541
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string/jumbo p2, "\u0130ndirme dosyas\u0131 a\u00e7\u0131lamad\u0131"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1537
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string/jumbo p2, "\u0130ndirilenler klas\u00f6r\u00fcnde dosya olu\u015fturulamad\u0131"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1548
    :cond_2
    sget-object v0, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/VideoDownloadManager;->getLegacyDownloadCandidateDirs(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/io/File;

    .line 1550
    :try_start_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 1551
    :cond_4
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_1

    .line 1552
    :cond_5
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v2, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1553
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v3, 0x0

    invoke-direct {v0, v9, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 1554
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\ud83d\udcbe \u0130ndirme hedefi a\u00e7\u0131ld\u0131: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1555
    new-instance v5, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;

    move-object v6, v0

    check-cast v6, Ljava/io/OutputStream;

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    const-string v0, "getAbsolutePath(...)"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;-><init>(Ljava/io/OutputStream;Ljava/lang/String;Landroid/net/Uri;Ljava/io/File;Landroid/os/ParcelFileDescriptor;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v5

    :catch_0
    move-exception v0

    move-object v4, v0

    .line 1558
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u0130ndirme klas\u00f6r\u00fc yaz\u0131lamad\u0131 ("

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "), alternatif deneniyor: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_6
    if-eqz v4, :cond_7

    .line 1561
    check-cast v4, Ljava/lang/Throwable;

    goto :goto_2

    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Yaz\u0131labilir indirme klas\u00f6r\u00fc bulunamad\u0131"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    move-object v4, p1

    check-cast v4, Ljava/lang/Throwable;

    :goto_2
    throw v4
.end method

.method private final parseEncryptionInfo(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;"
        }
    .end annotation

    .line 1618
    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    .line 1921
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    .line 1618
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "#EXT-X-KEY"

    invoke-static {v4, v5, v2, v1, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_1
    move-object v0, v3

    :goto_0
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_2

    return-object v3

    .line 1619
    :cond_2
    check-cast v0, Ljava/lang/CharSequence;

    const-string p2, "METHOD=AES-128"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {v0, p2, v2, v1, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    return-object v3

    .line 1621
    :cond_3
    new-instance p2, Lkotlin/text/Regex;

    const-string v4, "URI=\"([^\"]+)\""

    invoke-direct {p2, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {p2, v0, v2, v1, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p2

    if-eqz p2, :cond_7

    invoke-interface {p2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_7

    const/4 v4, 0x1

    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-nez p2, :cond_4

    goto :goto_2

    .line 1622
    :cond_4
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader;->resolveAbsoluteUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v5, p0

    move-object v7, p3

    .line 1623
    invoke-static/range {v5 .. v10}, Lcom/gunes/tv/HlsVideoDownloader;->fetchBytes$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)[B

    move-result-object p1

    .line 1625
    new-instance p2, Lkotlin/text/Regex;

    const-string p3, "IV=0x([0-9a-fA-F]+)"

    invoke-direct {p2, p3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {p2, v0, v2, v1, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p2

    if-eqz p2, :cond_5

    invoke-interface {p2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_5

    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    goto :goto_1

    :cond_5
    move-object p2, v3

    :goto_1
    if-eqz p2, :cond_6

    .line 1626
    sget-object p3, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    invoke-direct {p3, p2}, Lcom/gunes/tv/HlsVideoDownloader;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v3

    .line 1628
    :cond_6
    new-instance p2, Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

    invoke-direct {p2, p1, v3}, Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;-><init>([B[B)V

    return-object p2

    :cond_7
    :goto_2
    return-object v3
.end method

.method private final parseInitSegmentUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 1565
    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    .line 1919
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 1565
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "#EXT-X-MAP"

    invoke-static {v3, v4, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_2

    return-object v2

    .line 1566
    :cond_2
    new-instance p2, Lkotlin/text/Regex;

    const-string v3, "URI=[\"\']([^\"\']+)[\"\']"

    invoke-direct {p2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {p2, v0, v3, v4, v2}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-interface {p2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-nez p2, :cond_3

    goto :goto_1

    .line 1567
    :cond_3
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader;->resolveAbsoluteUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    :goto_1
    return-object v2
.end method

.method private final parseMediaSegments(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;",
            ">;"
        }
    .end annotation

    .line 1575
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 1576
    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v1

    .line 1581
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    const/4 v4, 0x0

    move-wide v8, v2

    move v5, v4

    move v10, v5

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1582
    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1583
    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_1

    :cond_0
    move-object/from16 v12, p0

    move-object/from16 v13, p1

    goto :goto_0

    .line 1585
    :cond_1
    const-string v7, "#EXT-X-MEDIA-SEQUENCE:"

    const/4 v11, 0x1

    invoke-static {v6, v7, v11}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    const-string v12, ":"

    const/4 v13, 0x2

    const/4 v14, 0x0

    if-eqz v7, :cond_3

    .line 1586
    invoke-static {v6, v12, v14, v13, v14}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1587
    invoke-static {v5}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_0

    :cond_2
    move v5, v4

    goto :goto_0

    .line 1589
    :cond_3
    const-string v7, "#EXT-X-DISCONTINUITY"

    invoke-static {v6, v7, v11}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 1590
    const-string v7, "#EXT-X-DISCONTINUITY-SEQUENCE"

    invoke-static {v6, v7, v11}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_4

    move v10, v11

    goto :goto_0

    .line 1593
    :cond_4
    const-string v7, "#EXTINF:"

    invoke-static {v6, v7, v11}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 1594
    invoke-static {v6, v12, v14, v13, v14}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v7, ","

    invoke-static {v6, v7, v14, v13, v14}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1595
    invoke-static {v6}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v6

    if-eqz v6, :cond_6

    move-object v7, v6

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    const-wide/16 v11, 0x0

    cmpl-double v7, v7, v11

    if-lez v7, :cond_5

    move-object v14, v6

    :cond_5
    if-eqz v14, :cond_6

    invoke-virtual {v14}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    move-wide v8, v6

    goto/16 :goto_0

    :cond_6
    move-wide v8, v2

    goto/16 :goto_0

    .line 1597
    :cond_7
    const-string v7, "#"

    invoke-static {v6, v7, v4, v13, v14}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 1598
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    add-int v11, v5, v7

    .line 1600
    new-instance v7, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    .line 1601
    invoke-direct {v12, v13, v6}, Lcom/gunes/tv/HlsVideoDownloader;->resolveAbsoluteUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v15, v7

    move-object v7, v6

    move-object v6, v15

    .line 1600
    invoke-direct/range {v6 .. v11}, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;-><init>(Ljava/lang/String;DZI)V

    .line 1599
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-wide v8, v2

    move v10, v4

    goto/16 :goto_0

    :cond_8
    move-object/from16 v12, p0

    return-object v0
.end method

.method private final refineSubtitleLanguageAndLabel([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lkotlin/Pair;
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;",
            ">;)",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p3

    .line 1369
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader;

    .line 1799
    new-instance v0, Ljava/lang/String;

    .line 1369
    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    move-object/from16 v3, p1

    invoke-direct {v0, v3, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v0, ""

    :cond_0
    check-cast v0, Ljava/lang/String;

    .line 1370
    new-instance v2, Lkotlin/text/Regex;

    const-string v3, "-->"

    invoke-direct {v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v2, v3, v4, v5, v6}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->count(Lkotlin/sequences/Sequence;)I

    move-result v2

    const/16 v3, 0x1770

    .line 1371
    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "ROOT"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1372
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1373
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v9, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v10, p2

    invoke-virtual {v10, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1374
    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v7, p4

    invoke-virtual {v7, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1376
    check-cast v8, Ljava/lang/CharSequence;

    const-string v3, "forced"

    move-object v10, v3

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    .line 1377
    const-string/jumbo v10, "tabela"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    .line 1378
    check-cast v7, Ljava/lang/CharSequence;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v7, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v3, 0x1

    .line 1381
    :goto_2
    const-string/jumbo v7, "tr"

    invoke-static {v9, v7, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    const-string/jumbo v12, "und"

    const-string/jumbo v13, "ru"

    const-string v14, "fr"

    const-string v15, "es"

    const-string v11, "de"

    const-string v4, "ar"

    const-string v5, "en"

    if-nez v10, :cond_10

    const-string/jumbo v10, "tur"

    move-object/from16 v17, v0

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {v9, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_11

    const-string/jumbo v10, "t\u00fcrk"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_11

    const-string/jumbo v10, "turk"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    goto/16 :goto_9

    .line 1382
    :cond_3
    invoke-static {v9, v5, v1, v0, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_f

    const-string v10, "eng"

    invoke-static {v9, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_f

    const-string v10, "ingiliz"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_f

    const-string v10, "english"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    goto/16 :goto_8

    .line 1383
    :cond_4
    invoke-static {v9, v11, v1, v0, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_e

    const-string v10, "almanca"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_e

    const-string v10, "german"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    goto/16 :goto_7

    .line 1384
    :cond_5
    invoke-static {v9, v14, v1, v0, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_d

    const-string v10, "frans\u0131z"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_d

    const-string v10, "french"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    goto :goto_6

    .line 1385
    :cond_6
    invoke-static {v9, v15, v1, v0, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_c

    const-string v10, "ispanyol"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_c

    const-string/jumbo v10, "spanish"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    goto :goto_5

    .line 1386
    :cond_7
    invoke-static {v9, v13, v1, v0, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string/jumbo v10, "rus\u00e7a"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string/jumbo v10, "russian"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v8, v10, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    goto :goto_4

    .line 1387
    :cond_8
    invoke-static {v9, v4, v1, v0, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a

    const-string v9, "arap\u00e7a"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v8, v9, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a

    const-string v9, "arabic"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v8, v9, v1, v0, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    goto :goto_3

    :cond_9
    move-object v0, v12

    goto :goto_a

    :cond_a
    :goto_3
    move-object v0, v4

    goto :goto_a

    :cond_b
    :goto_4
    move-object v0, v13

    goto :goto_a

    :cond_c
    :goto_5
    move-object v0, v15

    goto :goto_a

    :cond_d
    :goto_6
    move-object v0, v14

    goto :goto_a

    :cond_e
    :goto_7
    move-object v0, v11

    goto :goto_a

    :cond_f
    :goto_8
    move-object v0, v5

    goto :goto_a

    :cond_10
    move-object/from16 v17, v0

    :cond_11
    :goto_9
    move-object v0, v7

    .line 1392
    :goto_a
    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 1393
    move-object/from16 v0, v17

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v8, 0x0

    .line 1905
    :goto_b
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-ge v1, v9, :cond_14

    invoke-interface {v0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    const/16 v10, 0x11f

    if-eq v9, v10, :cond_12

    const/16 v10, 0x15f

    if-eq v9, v10, :cond_12

    const/16 v10, 0x131

    if-eq v9, v10, :cond_12

    const/16 v10, 0xe7

    if-eq v9, v10, :cond_12

    const/16 v10, 0xf6

    if-eq v9, v10, :cond_12

    const/16 v10, 0xfc

    if-ne v9, v10, :cond_13

    :cond_12
    add-int/lit8 v8, v8, 0x1

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 1394
    :cond_14
    const-string v27, " var "

    const-string v28, " yok "

    const-string v17, " bir "

    const-string v18, " de\u011fil"

    const-string v19, " i\u00e7in "

    const-string v20, " evet"

    const-string v21, " hay\u0131r"

    const-string v22, " ne "

    const-string v23, " bu "

    const-string v24, " ben "

    const-string v25, " sen "

    const-string v26, " ama "

    filled-new-array/range {v17 .. v28}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 1907
    instance-of v9, v1, Ljava/util/Collection;

    if-eqz v9, :cond_15

    move-object v9, v1

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_15

    const/4 v1, 0x0

    :goto_c
    const/4 v12, 0x0

    goto :goto_e

    .line 1909
    :cond_15
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v9, 0x0

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_17

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 1395
    check-cast v10, Ljava/lang/CharSequence;

    move-object/from16 p2, v1

    const/4 v1, 0x2

    const/4 v12, 0x0

    invoke-static {v0, v10, v12, v1, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_16

    add-int/lit8 v9, v9, 0x1

    if-gez v9, :cond_16

    .line 1909
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    :cond_16
    move-object/from16 v1, p2

    goto :goto_d

    :cond_17
    move v1, v9

    goto :goto_c

    .line 1396
    :goto_e
    const-string v26, " don\'t "

    const-string v27, " I\'m "

    const-string v17, " the "

    const-string v18, " you "

    const-string v19, " that "

    const-string v20, " with "

    const-string v21, " this "

    const-string v22, " what "

    const-string v23, " have "

    const-string v24, " from "

    const-string v25, " your "

    filled-new-array/range {v17 .. v27}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .line 1911
    instance-of v10, v9, Ljava/util/Collection;

    if-eqz v10, :cond_18

    move-object v10, v9

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_18

    move v10, v12

    goto :goto_10

    .line 1913
    :cond_18
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move v10, v12

    :goto_f
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1a

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/String;

    .line 1397
    move-object/from16 v6, v16

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v12, 0x1

    invoke-static {v0, v6, v12}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_19

    add-int/lit8 v10, v10, 0x1

    if-gez v10, :cond_19

    .line 1913
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    :cond_19
    const/4 v6, 0x0

    const/4 v12, 0x0

    goto :goto_f

    :cond_1a
    :goto_10
    const/4 v0, 0x3

    if-ge v8, v0, :cond_1c

    const/4 v6, 0x2

    if-lt v1, v6, :cond_1b

    goto :goto_11

    :cond_1b
    if-lt v10, v0, :cond_1c

    move-object v0, v5

    goto :goto_12

    :cond_1c
    :goto_11
    move-object v0, v7

    .line 1406
    :cond_1d
    :goto_12
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/16 v6, 0xc31

    if-eq v1, v6, :cond_2a

    const/16 v4, 0xc81

    if-eq v1, v4, :cond_28

    const/16 v4, 0xca9

    if-eq v1, v4, :cond_26

    const/16 v4, 0xcae

    if-eq v1, v4, :cond_24

    const/16 v4, 0xccc

    if-eq v1, v4, :cond_22

    const/16 v4, 0xe43

    if-eq v1, v4, :cond_20

    const/16 v4, 0xe7e

    if-eq v1, v4, :cond_1e

    goto :goto_13

    :cond_1e
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f

    goto :goto_13

    .line 1407
    :cond_1f
    const-string v1, "T\u00fcrk\u00e7e"

    goto/16 :goto_15

    .line 1406
    :cond_20
    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    goto :goto_13

    .line 1412
    :cond_21
    const-string v1, "Rus\u00e7a"

    goto :goto_15

    .line 1406
    :cond_22
    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    goto :goto_13

    .line 1410
    :cond_23
    const-string v1, "Frans\u0131zca"

    goto :goto_15

    .line 1406
    :cond_24
    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    goto :goto_13

    .line 1411
    :cond_25
    const-string/jumbo v1, "\u0130spanyolca"

    goto :goto_15

    .line 1406
    :cond_26
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_27

    goto :goto_13

    .line 1408
    :cond_27
    const-string/jumbo v1, "\u0130ngilizce"

    goto :goto_15

    .line 1406
    :cond_28
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29

    goto :goto_13

    .line 1409
    :cond_29
    const-string v1, "Almanca"

    goto :goto_15

    .line 1406
    :cond_2a
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    .line 1414
    :goto_13
    move-object/from16 v1, p3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2b

    const-string v4, "bilinmeyen"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v12, 0x1

    invoke-static {v1, v4, v12}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_2b

    move-object/from16 v17, p3

    goto :goto_14

    :cond_2b
    const/16 v17, 0x0

    :goto_14
    if-nez v17, :cond_2c

    const-string v1, "Altyaz\u0131"

    goto :goto_15

    :cond_2c
    move-object/from16 v1, v17

    goto :goto_15

    .line 1413
    :cond_2d
    const-string v1, "Arap\u00e7a"

    .line 1417
    :goto_15
    move-object/from16 v4, p5

    check-cast v4, Ljava/lang/Iterable;

    .line 1915
    instance-of v5, v4, Ljava/util/Collection;

    if-eqz v5, :cond_2e

    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2e

    const/4 v4, 0x0

    goto :goto_17

    .line 1917
    :cond_2e
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/16 v16, 0x0

    :cond_2f
    :goto_16
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_30

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;

    .line 1417
    invoke-virtual {v5}, Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2f

    add-int/lit8 v16, v16, 0x1

    if-gez v16, :cond_2f

    .line 1917
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_16

    :cond_30
    move/from16 v4, v16

    :goto_17
    if-nez v3, :cond_33

    .line 1419
    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/4 v12, 0x1

    if-eqz v3, :cond_31

    if-lt v4, v12, :cond_31

    if-gt v12, v2, :cond_31

    const/16 v3, 0xb5

    if-ge v2, v3, :cond_31

    goto :goto_18

    :cond_31
    if-nez v4, :cond_32

    goto :goto_19

    :cond_32
    add-int/2addr v4, v12

    .line 1421
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " #"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_19

    .line 1419
    :cond_33
    :goto_18
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (Forced / Tabela)"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1424
    :goto_19
    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method private final resolveAbsoluteUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1666
    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1667
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1669
    :try_start_0
    const-string v0, "http://"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "https://"

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1672
    :cond_0
    invoke-static {p1}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1671
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :cond_1
    :goto_0
    return-object p2

    .line 1676
    :catch_0
    :try_start_1
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, p2}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1674
    :catch_1
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p2
.end method

.method private final savePrimarySubtitleFile(Landroid/content/Context;Ljava/lang/String;[BLjava/io/File;)V
    .locals 8

    .line 1428
    const-string v0, "is_pending"

    const-string v1, "HlsVideoDownloader"

    .line 0
    const-string/jumbo v2, "\u2705 Birincil altyaz\u0131 MediaStore\'a kaydedildi: "

    const-string/jumbo v3, "\u2705 Birincil altyaz\u0131 dosyaya kaydedildi: "

    .line 1428
    array-length v4, p3

    if-nez v4, :cond_0

    return-void

    .line 1430
    :cond_0
    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/gunes/tv/HlsVideoDownloader;

    .line 1431
    invoke-virtual {p4}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {p4}, Ljava/io/File;->mkdirs()Z

    .line 1432
    :cond_1
    new-instance v4, Ljava/io/File;

    const-string/jumbo v5, "subtitle.vtt"

    invoke-direct {v4, p4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, p3}, Lkotlin/io/FilesKt;->writeBytes(Ljava/io/File;[B)V

    .line 1433
    sget-object p4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1430
    invoke-static {p4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p4

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p4

    invoke-static {p4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1435
    :goto_0
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".vtt"

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1436
    sget-object p4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "/GunesTV"

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 1438
    :try_start_1
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/16 v5, 0x1d

    const-string/jumbo v6, "text/vtt"

    const/4 v7, 0x0

    if-lt v4, v5, :cond_3

    .line 1439
    :try_start_2
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1440
    :try_start_3
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/gunes/tv/HlsVideoDownloader;

    .line 1442
    invoke-static {}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m()Landroid/net/Uri;

    move-result-object v3

    .line 1443
    const-string v4, "_display_name = ?"

    .line 1444
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v5

    .line 1441
    invoke-virtual {p1, v3, v4, v5}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 1445
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 1440
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_4
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1447
    :goto_1
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 1448
    const-string v4, "_display_name"

    invoke-virtual {v3, v4, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1449
    const-string v4, "mime_type"

    invoke-virtual {v3, v4, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1450
    const-string/jumbo v4, "relative_path"

    invoke-virtual {v3, v4, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p4, 0x1

    .line 1451
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {v3, v0, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1453
    invoke-static {}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m()Landroid/net/Uri;

    move-result-object p4

    invoke-virtual {p1, p4, v3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p4

    if-eqz p4, :cond_4

    .line 1455
    const-string/jumbo v4, "w"

    invoke-virtual {p1, p4, v4}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v4

    if-eqz v4, :cond_2

    check-cast v4, Ljava/io/Closeable;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    move-object v5, v4

    check-cast v5, Ljava/io/OutputStream;

    invoke-virtual {v5, p3}, Ljava/io/OutputStream;->write([B)V

    sget-object p3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-static {v4, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_2

    :catchall_2
    move-exception p1

    :try_start_7
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception p2

    :try_start_8
    invoke-static {v4, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    .line 1456
    :cond_2
    :goto_2
    invoke-virtual {v3}, Landroid/content/ContentValues;->clear()V

    const/4 p3, 0x0

    .line 1457
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v3, v0, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1458
    invoke-virtual {p1, p4, v3, v7, v7}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1459
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 1462
    :cond_3
    sget-object p4, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    invoke-virtual {p4, p1}, Lcom/gunes/tv/VideoDownloadManager;->resolveWritableLegacyDownloadDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p4

    .line 1463
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p4, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1464
    invoke-static {v0, p3}, Lkotlin/io/FilesKt;->writeBytes(Ljava/io/File;[B)V

    .line 1465
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3, v7}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 1466
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    .line 1469
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Altyaz\u0131 kaydedilemedi: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_3
    return-void
.end method

.method private final writeLocalOfflineHlsPackage(Ljava/io/File;Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;Ljava/util/List;Ljava/lang/String;J)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;",
            ">;",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 588
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 590
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string/jumbo v3, "video.m3u8"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    .line 592
    invoke-direct {v0, v3, v4}, Lcom/gunes/tv/HlsVideoDownloader;->buildByteRangeMediaPlaylist(Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;)Ljava/lang/String;

    move-result-object v3

    .line 593
    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 591
    invoke-static {v2, v3, v4}, Lkotlin/io/FilesKt;->writeText(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    .line 596
    move-object/from16 v2, p4

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    .line 597
    move-object/from16 v3, p4

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v6, 0x0

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string/jumbo v8, "toString(...)"

    if-eqz v7, :cond_1

    add-int/lit8 v7, v6, 0x1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;

    .line 598
    new-instance v10, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "audio_"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ".m3u8"

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v10, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 599
    invoke-virtual {v9}, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->getFile()Ljava/io/File;

    move-result-object v6

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 601
    invoke-virtual {v9}, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->getResult()Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    move-result-object v8

    invoke-direct {v0, v6, v8}, Lcom/gunes/tv/HlsVideoDownloader;->buildByteRangeMediaPlaylist(Ljava/lang/String;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;)Ljava/lang/String;

    move-result-object v6

    .line 602
    sget-object v8, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 600
    invoke-static {v10, v6, v8}, Lkotlin/io/FilesKt;->writeText(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    move v6, v7

    goto :goto_0

    .line 606
    :cond_1
    move-object/from16 v4, p5

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v6, 0x0

    if-nez v4, :cond_2

    move-object/from16 v4, p5

    goto :goto_1

    :cond_2
    move-object v4, v6

    :goto_1
    if-nez v4, :cond_3

    const-string v4, "avc1.64001f,mp4a.40.2"

    :cond_3
    if-nez v2, :cond_4

    .line 608
    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    const-string v9, "mp4a"

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v10, 0x1

    invoke-static {v7, v9, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-nez v9, :cond_4

    .line 609
    const-string v9, "ac-3"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v7, v9, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-nez v9, :cond_4

    .line 610
    const-string v9, "ec-3"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v7, v9, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_4

    .line 612
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ",mp4a.40.2"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 616
    :cond_4
    invoke-static/range {p6 .. p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-lez v9, :cond_5

    goto :goto_2

    :cond_5
    move-object v7, v6

    :goto_2
    if-eqz v7, :cond_6

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    goto :goto_3

    :cond_6
    const-wide/32 v9, 0x2625a0

    .line 618
    :goto_3
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "#EXTM3U\n#EXT-X-VERSION:4\n#EXT-X-INDEPENDENT-SEGMENTS\n"

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 622
    const-string v11, ",CODECS=\""

    const-string v12, "#EXT-X-STREAM-INF:BANDWIDTH="

    if-nez v2, :cond_12

    .line 1801
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v13, 0x0

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    const/4 v15, -0x1

    if-eqz v14, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 1802
    check-cast v14, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;

    .line 623
    invoke-virtual {v14}, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->getTrack()Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    move-result-object v14

    invoke-virtual {v14}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getLanguage()Ljava/lang/String;

    move-result-object v14

    const-string/jumbo v5, "tr"

    invoke-static {v14, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_5

    :cond_7
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    :cond_8
    move v13, v15

    :goto_5
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 624
    move-object v5, v2

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-ltz v5, :cond_9

    goto :goto_6

    :cond_9
    move-object v2, v6

    :goto_6
    if-eqz v2, :cond_a

    .line 623
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_9

    .line 1808
    :cond_a
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 1809
    check-cast v13, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;

    .line 625
    invoke-virtual {v13}, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->getTrack()Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    move-result-object v13

    invoke-virtual {v13}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->isDefault()Z

    move-result v13

    if-eqz v13, :cond_b

    move v15, v5

    goto :goto_8

    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_c
    :goto_8
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-ltz v5, :cond_d

    move-object v6, v2

    :cond_d
    if-eqz v6, :cond_e

    .line 623
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_9

    :cond_e
    const/4 v2, 0x0

    .line 628
    :goto_9
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v5, 0x0

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_11

    add-int/lit8 v6, v5, 0x1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;

    .line 629
    invoke-virtual {v13}, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->getTrack()Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    move-result-object v14

    invoke-virtual {v14}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getName()Ljava/lang/String;

    move-result-object v15

    const/16 v19, 0x4

    const/16 v20, 0x0

    const-string v16, "\""

    const-string v17, "\'"

    const/16 v18, 0x0

    invoke-static/range {v15 .. v20}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .line 630
    invoke-virtual {v13}, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->getTrack()Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    move-result-object v13

    invoke-virtual {v13}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getLanguage()Ljava/lang/String;

    move-result-object v15

    const-string v16, "\""

    const-string v17, ""

    invoke-static/range {v15 .. v20}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_f

    const-string/jumbo v13, "und"

    :cond_f
    check-cast v13, Ljava/lang/String;

    if-ne v5, v2, :cond_10

    .line 631
    const-string v15, "YES"

    goto :goto_b

    :cond_10
    const-string v15, "NO"

    .line 633
    :goto_b
    new-instance v0, Ljava/lang/StringBuilder;

    move/from16 v16, v2

    const-string v2, "#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID=\"audio\",NAME=\""

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",LANGUAGE=\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",DEFAULT="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",AUTOSELECT=YES,URI=\"audio_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".m3u8\"\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 632
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v0, p0

    move v5, v6

    move/from16 v2, v16

    goto :goto_a

    .line 636
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",AUDIO=\"audio\"\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_c

    .line 638
    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\"\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 640
    :goto_c
    const-string/jumbo v0, "video.m3u8\n"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 642
    new-instance v0, Ljava/io/File;

    const-string v2, "master.m3u8"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 643
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v0, v1, v2}, Lkotlin/io/FilesKt;->writeText(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    .line 644
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u26a1 Yerel #EXT-X-BYTERANGE HLS paketi olu\u015fturuldu: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (Ses Dili Say\u0131s\u0131: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HlsVideoDownloader"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public final analyzeMasterManifest(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;
    .locals 44
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;"
        }
    .end annotation

    move-object/from16 v1, p1

    const-string/jumbo v0, "url"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 871
    sget-object v8, Lcom/gunes/tv/HlsVideoDownloader;->manifestAnalysisCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v8, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;

    .line 872
    const-string v7, "HlsVideoDownloader"

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->getTimestamp()J

    move-result-wide v9

    sub-long/2addr v4, v9

    const-wide/32 v9, 0x1d4c0

    cmp-long v2, v4, v9

    if-gez v2, :cond_0

    .line 873
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u26a1 Master manifesto \u00f6nbellekten (cache) al\u0131nd\u0131 (0ms): "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 874
    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->getAnalysis()Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v2, v1

    move-object/from16 v1, p0

    .line 877
    invoke-static/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader;->fetchResponse$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;

    move-result-object v0

    move-object v10, v1

    .line 878
    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->getBody()Ljava/lang/String;

    move-result-object v11

    .line 879
    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->getFinalUrl()Ljava/lang/String;

    move-result-object v6

    .line 880
    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->isProgressive()Z

    move-result v1

    const/4 v9, 0x1

    if-nez v1, :cond_5b

    move-object v1, v11

    check-cast v1, Ljava/lang/CharSequence;

    const-string v12, "#EXTM3U"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v1, v12, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v12

    if-nez v12, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->getContentLength()J

    move-result-wide v12

    const-wide/32 v14, 0x80000

    cmp-long v12, v12, v14

    if-lez v12, :cond_1

    goto/16 :goto_3a

    .line 914
    :cond_1
    const-string v0, "#EXT-X-STREAM-INF"

    move-object v8, v0

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v1, v8, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    const-wide/high16 v14, 0x404e000000000000L    # 60.0

    const-wide/16 v16, 0x0

    const-wide v18, 0x40b5180000000000L    # 5400.0

    const-wide/high16 v20, 0x4160000000000000L    # 8388608.0

    const/4 v12, 0x0

    if-nez v8, :cond_7

    .line 915
    invoke-direct {v10, v6, v11}, Lcom/gunes/tv/HlsVideoDownloader;->parseMediaSegments(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 916
    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;

    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->getDurationSec()D

    move-result-wide v1

    add-double v16, v16, v1

    goto :goto_0

    :cond_2
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    cmpl-double v1, v1, v14

    if-lez v1, :cond_3

    move-object v12, v0

    :cond_3
    if-eqz v12, :cond_4

    invoke-virtual {v12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v18

    :cond_4
    move-wide/from16 v0, v18

    .line 917
    invoke-direct {v10, v6}, Lcom/gunes/tv/HlsVideoDownloader;->extractResolutionFromUrl(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_5

    :goto_1
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move v14, v4

    goto :goto_2

    :cond_5
    invoke-direct/range {p0 .. p1}, Lcom/gunes/tv/HlsVideoDownloader;->extractResolutionFromUrl(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_6

    goto :goto_1

    :cond_6
    const/16 v14, 0x2d0

    .line 918
    :goto_2
    invoke-direct {v10, v14}, Lcom/gunes/tv/HlsVideoDownloader;->defaultBitrateForHeight(I)J

    move-result-wide v2

    long-to-double v4, v2

    mul-double/2addr v4, v0

    div-double v4, v4, v20

    double-to-int v4, v4

    const/16 v5, 0x32

    .line 919
    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v21

    .line 920
    new-instance v4, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    .line 923
    new-instance v12, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    .line 924
    invoke-direct {v10, v14}, Lcom/gunes/tv/HlsVideoDownloader;->formatQualityLabel(I)Ljava/lang/String;

    move-result-object v13

    const/16 v19, 0x0

    const/16 v20, 0x0

    .line 923
    const-string v17, "avc1.64001f,mp4a.40.2"

    move-wide v15, v2

    move-object/from16 v18, v6

    invoke-direct/range {v12 .. v21}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;-><init>(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 922
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 934
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    move-wide v5, v0

    move-object v0, v4

    .line 935
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    const/16 v8, 0x20

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p1

    .line 920
    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v8, v1

    .line 938
    sget-object v1, Lcom/gunes/tv/HlsVideoDownloader;->manifestAnalysisCache:Ljava/util/concurrent/ConcurrentHashMap;

    move-object v7, v1

    check-cast v7, Ljava/util/Map;

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;

    .line 939
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    move-object v4, v0

    move-object v5, v11

    move-object/from16 v6, v18

    .line 938
    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;-><init>(JLcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v7, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_7
    move-object/from16 v8, p1

    move-object v13, v6

    .line 956
    invoke-static {v1}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v1

    .line 959
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/List;

    .line 960
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_3
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    const-wide/16 v24, 0x0

    const-string v2, "LANGUAGE=[\"\']([^\"\']+)[\"\']"

    const-string v3, "NAME=[\"\']([^\"\']+)[\"\']"

    const-string v4, "URI=[\"\']([^\"\']+)[\"\']"

    move-wide/from16 v27, v14

    const-string v14, "#EXT-X-MEDIA"

    const-string v15, ""

    if-eqz v23, :cond_13

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Ljava/lang/String;

    .line 961
    check-cast v23, Ljava/lang/CharSequence;

    invoke-static/range {v23 .. v23}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 962
    invoke-static {v5, v14, v9}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v14, :cond_12

    check-cast v5, Ljava/lang/CharSequence;

    const-string v14, "TYPE=AUDIO"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v5, v14, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v14

    if-eqz v14, :cond_12

    .line 963
    new-instance v14, Lkotlin/text/Regex;

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v14, v4, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const/4 v4, 0x2

    const/4 v9, 0x0

    invoke-static {v14, v5, v9, v4, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v14

    if-eqz v14, :cond_8

    invoke-interface {v14}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_8

    const/4 v9, 0x1

    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_4

    :cond_8
    move-object v4, v12

    .line 964
    :goto_4
    move-object v9, v4

    check-cast v9, Ljava/lang/CharSequence;

    if-eqz v9, :cond_11

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_9

    goto/16 :goto_b

    .line 965
    :cond_9
    new-instance v9, Lkotlin/text/Regex;

    const-string v14, "GROUP-ID=[\"\']([^\"\']+)[\"\']"

    sget-object v8, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v9, v14, v8}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const/4 v8, 0x2

    const/4 v14, 0x0

    invoke-static {v9, v5, v14, v8, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v9

    if-eqz v9, :cond_a

    invoke-interface {v9}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v8

    if-eqz v8, :cond_a

    const/4 v9, 0x1

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    move-object/from16 v32, v8

    goto :goto_5

    :cond_a
    move-object/from16 v32, v12

    .line 966
    :goto_5
    new-instance v8, Lkotlin/text/Regex;

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v8, v3, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const/4 v3, 0x2

    const/4 v14, 0x0

    invoke-static {v8, v5, v14, v3, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v8

    if-eqz v8, :cond_b

    invoke-interface {v8}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_b

    const/4 v9, 0x1

    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_6

    :cond_b
    move-object v3, v12

    :goto_6
    if-nez v3, :cond_c

    move-object v3, v15

    :cond_c
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 967
    new-instance v8, Lkotlin/text/Regex;

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v8, v2, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const/4 v2, 0x2

    const/4 v14, 0x0

    invoke-static {v8, v5, v14, v2, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v2

    if-eqz v2, :cond_d

    invoke-interface {v2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_d

    const/4 v9, 0x1

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_7

    :cond_d
    move-object v2, v12

    :goto_7
    if-nez v2, :cond_e

    goto :goto_8

    :cond_e
    move-object v15, v2

    :goto_8
    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 968
    const-string v8, "DEFAULT=YES"

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v9, 0x1

    invoke-static {v5, v8, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_10

    const-string v8, "AUTOSELECT=YES"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v5, v8, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-eqz v5, :cond_f

    goto :goto_9

    :cond_f
    const/16 v35, 0x0

    goto :goto_a

    :cond_10
    :goto_9
    const/16 v35, 0x1

    .line 969
    :goto_a
    invoke-direct {v10, v13, v4}, Lcom/gunes/tv/HlsVideoDownloader;->resolveAbsoluteUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 971
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v10, v2, v3, v4, v5}, Lcom/gunes/tv/HlsVideoDownloader;->normalizeAudioLanguageAndName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lkotlin/Pair;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v34, v3

    check-cast v34, Ljava/lang/String;

    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v33, v2

    check-cast v33, Ljava/lang/String;

    .line 973
    new-instance v31, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    move-object/from16 v36, v4

    invoke-direct/range {v31 .. v36}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    move-object/from16 v2, v31

    .line 972
    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    :goto_b
    move-object/from16 v8, p1

    move-wide/from16 v14, v27

    const/4 v9, 0x1

    goto/16 :goto_3

    :cond_12
    move-object/from16 v8, p1

    move-wide/from16 v14, v27

    goto/16 :goto_3

    .line 986
    :cond_13
    check-cast v6, Ljava/lang/Iterable;

    .line 1816
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 1817
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1818
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_15

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 1819
    move-object/from16 v22, v9

    check-cast v22, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    .line 987
    invoke-virtual/range {v22 .. v22}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getUrl()Ljava/lang/String;

    move-result-object v12

    .line 1820
    invoke-virtual {v5, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_14

    .line 1821
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_14
    const/4 v12, 0x0

    goto :goto_c

    .line 1823
    :cond_15
    check-cast v8, Ljava/util/List;

    check-cast v8, Ljava/lang/Iterable;

    .line 989
    new-instance v5, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$$inlined$compareBy$1;

    invoke-direct {v5}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$$inlined$compareBy$1;-><init>()V

    check-cast v5, Ljava/util/Comparator;

    .line 988
    invoke-static {v8, v5}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v8

    .line 999
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v5

    check-cast v9, Ljava/util/List;

    .line 1000
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_16
    :goto_d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1001
    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v12, 0x1

    .line 1002
    invoke-static {v6, v14, v12}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v22

    if-eqz v22, :cond_16

    check-cast v6, Ljava/lang/CharSequence;

    const-string v22, "TYPE=SUBTITLES"

    move-object/from16 v32, v5

    move-object/from16 v5, v22

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v6, v5, v12}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-eqz v5, :cond_29

    .line 1003
    new-instance v5, Lkotlin/text/Regex;

    sget-object v12, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v5, v4, v12}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    move-object/from16 v22, v4

    move-object/from16 v33, v8

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x2

    invoke-static {v5, v6, v4, v12, v8}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v5

    if-eqz v5, :cond_17

    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_17

    const/4 v12, 0x1

    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_e

    :cond_17
    const/4 v4, 0x0

    .line 1004
    :goto_e
    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    if-eqz v5, :cond_28

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_18

    goto/16 :goto_17

    .line 1005
    :cond_18
    new-instance v5, Lkotlin/text/Regex;

    sget-object v8, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v5, v3, v8}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    move-object/from16 v34, v3

    const/4 v3, 0x0

    const/4 v8, 0x2

    const/4 v12, 0x0

    invoke-static {v5, v6, v12, v8, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v5

    if-eqz v5, :cond_19

    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_19

    const/4 v12, 0x1

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_f

    :cond_19
    const/4 v3, 0x0

    :goto_f
    if-nez v3, :cond_1a

    move-object v3, v15

    :cond_1a
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1006
    new-instance v5, Lkotlin/text/Regex;

    sget-object v8, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v5, v2, v8}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    move-object/from16 v35, v2

    const/4 v2, 0x0

    const/4 v8, 0x2

    const/4 v12, 0x0

    invoke-static {v5, v6, v12, v8, v2}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v5

    if-eqz v5, :cond_1b

    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_1b

    const/4 v12, 0x1

    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_10

    :cond_1b
    const/4 v2, 0x0

    :goto_10
    if-nez v2, :cond_1c

    move-object v2, v15

    :cond_1c
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1007
    const-string/jumbo v5, "tr"

    const/4 v12, 0x1

    invoke-static {v2, v5, v12}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_1e

    move-object v6, v3

    check-cast v6, Ljava/lang/CharSequence;

    const-string/jumbo v8, "t\u00fcrk"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v6, v8, v12}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_1e

    const-string/jumbo v8, "turk"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v6, v8, v12}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_1d

    goto :goto_11

    :cond_1d
    const/4 v6, 0x0

    goto :goto_12

    :cond_1e
    :goto_11
    move v6, v12

    .line 1008
    :goto_12
    const-string v8, "en"

    invoke-static {v2, v8, v12}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v23

    if-nez v23, :cond_20

    move-object v12, v3

    check-cast v12, Ljava/lang/CharSequence;

    const-string v36, "eng"

    move-object/from16 v37, v3

    move-object/from16 v3, v36

    check-cast v3, Ljava/lang/CharSequence;

    move-object/from16 v36, v5

    const/4 v5, 0x1

    invoke-static {v12, v3, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_21

    const-string v3, "ingiliz"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v12, v3, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_1f

    goto :goto_13

    :cond_1f
    const/4 v3, 0x0

    goto :goto_14

    :cond_20
    move-object/from16 v37, v3

    move-object/from16 v36, v5

    :cond_21
    :goto_13
    const/4 v3, 0x1

    :goto_14
    if-eqz v6, :cond_22

    move-object/from16 v5, v36

    goto :goto_15

    :cond_22
    if-eqz v3, :cond_23

    move-object v5, v8

    goto :goto_15

    .line 1012
    :cond_23
    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_24

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v8, "ROOT"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_15

    .line 1013
    :cond_24
    const-string/jumbo v5, "und"

    .line 1016
    :goto_15
    move-object/from16 v2, v37

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_25

    move-object/from16 v3, v37

    goto :goto_16

    :cond_25
    if-eqz v6, :cond_26

    .line 1017
    const-string v3, "T\u00fcrk\u00e7e"

    goto :goto_16

    :cond_26
    if-eqz v3, :cond_27

    .line 1018
    const-string/jumbo v3, "\u0130ngilizce"

    goto :goto_16

    .line 1019
    :cond_27
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    const/16 v23, 0x1

    add-int/lit8 v2, v2, 0x1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Altyaz\u0131 #"

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1022
    :goto_16
    new-instance v2, Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;

    .line 1025
    invoke-direct {v10, v13, v4}, Lcom/gunes/tv/HlsVideoDownloader;->resolveAbsoluteUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1022
    invoke-direct {v2, v3, v5, v4}, Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1021
    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_28
    :goto_17
    move-object/from16 v35, v2

    move-object/from16 v34, v3

    :goto_18
    move-object/from16 v4, v22

    move-object/from16 v5, v32

    move-object/from16 v8, v33

    move-object/from16 v3, v34

    move-object/from16 v2, v35

    goto/16 :goto_d

    :cond_29
    move-object/from16 v5, v32

    goto/16 :goto_d

    :cond_2a
    move-object/from16 v33, v8

    .line 1033
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 1034
    move-object v3, v1

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_19
    if-ge v4, v3, :cond_3f

    .line 1035
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v12, 0x1

    .line 1036
    invoke-static {v5, v0, v12}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_3e

    .line 1037
    new-instance v6, Lkotlin/text/Regex;

    const-string v8, "AVERAGE-BANDWIDTH=(\\d+)"

    sget-object v14, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v6, v8, v14}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v8, 0x2

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-static {v6, v5, v14, v8, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    if-eqz v6, :cond_2b

    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_2b

    const/4 v12, 0x1

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_2b

    invoke-static {v6}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    goto :goto_1a

    :cond_2b
    const/4 v6, 0x0

    .line 1038
    :goto_1a
    new-instance v8, Lkotlin/text/Regex;

    const-string v12, "(?<!AVERAGE-)BANDWIDTH=(\\d+)"

    sget-object v14, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v8, v12, v14}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    move/from16 v22, v3

    const/4 v3, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v8, v5, v14, v12, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v8

    if-eqz v8, :cond_2c

    invoke-interface {v8}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_2c

    const/4 v12, 0x1

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_2c

    invoke-static {v3}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    goto :goto_1b

    :cond_2c
    const/4 v3, 0x0

    :goto_1b
    if-eqz v6, :cond_2d

    .line 1039
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v34

    :goto_1c
    move v6, v4

    move-wide/from16 v3, v34

    goto :goto_1d

    :cond_2d
    if-eqz v3, :cond_2e

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v34

    goto :goto_1c

    :cond_2e
    move v6, v4

    move-wide/from16 v3, v24

    .line 1040
    :goto_1d
    new-instance v8, Lkotlin/text/Regex;

    const-string v12, "CODECS=[\"\']([^\"\']+)[\"\']"

    sget-object v14, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v8, v12, v14}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    move/from16 v32, v6

    const/4 v6, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v8, v5, v14, v12, v6}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v8

    if-eqz v8, :cond_2f

    invoke-interface {v8}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_2f

    const/4 v12, 0x1

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    goto :goto_1e

    :cond_2f
    const/4 v6, 0x0

    :goto_1e
    if-nez v6, :cond_30

    move-object v6, v15

    .line 1041
    :cond_30
    new-instance v8, Lkotlin/text/Regex;

    const-string v12, "AUDIO=[\"\']([^\"\']+)[\"\']"

    sget-object v14, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v8, v12, v14}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    move-object/from16 v34, v6

    const/4 v6, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-static {v8, v5, v14, v12, v6}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v8

    if-eqz v8, :cond_31

    invoke-interface {v8}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_31

    const/4 v12, 0x1

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object/from16 v42, v6

    goto :goto_1f

    :cond_31
    const/16 v42, 0x0

    .line 1042
    :goto_1f
    new-instance v6, Lkotlin/text/Regex;

    const-string v8, "SUBTITLES=[\"\']([^\"\']+)[\"\']"

    sget-object v12, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v6, v8, v12}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const/4 v8, 0x2

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-static {v6, v5, v14, v8, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    if-eqz v6, :cond_32

    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_32

    const/4 v12, 0x1

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object/from16 v43, v6

    goto :goto_20

    :cond_32
    const/16 v43, 0x0

    .line 1044
    :goto_20
    new-instance v6, Lkotlin/text/Regex;

    const-string v8, "RESOLUTION=(\\d+)x(\\d+)"

    sget-object v12, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v6, v8, v12}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const/4 v8, 0x2

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-static {v6, v5, v14, v8, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    .line 1045
    new-instance v8, Lkotlin/text/Regex;

    const-string v12, "NAME=[\"\']?(\\d{3,4})p?[\"\']?"

    move-object/from16 v35, v0

    sget-object v0, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v8, v12, v0}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    move-object v0, v6

    const/4 v6, 0x0

    const/4 v12, 0x2

    invoke-static {v8, v5, v14, v12, v6}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v5

    add-int/lit8 v6, v32, 0x1

    .line 1050
    :goto_21
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_34

    .line 1051
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1052
    move-object v12, v8

    check-cast v12, Ljava/lang/CharSequence;

    invoke-interface {v12}, Ljava/lang/CharSequence;->length()I

    move-result v12

    if-nez v12, :cond_33

    add-int/lit8 v6, v6, 0x1

    goto :goto_21

    .line 1056
    :cond_33
    const-string v6, "#"

    move-object/from16 v29, v0

    const/4 v0, 0x2

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-static {v8, v6, v14, v0, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_35

    goto :goto_22

    :cond_34
    move-object/from16 v29, v0

    const/4 v12, 0x0

    const/4 v14, 0x0

    :cond_35
    move-object v8, v15

    .line 1062
    :goto_22
    move-object v0, v8

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 1063
    invoke-direct {v10, v13, v8}, Lcom/gunes/tv/HlsVideoDownloader;->resolveAbsoluteUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v29, :cond_38

    .line 1066
    invoke-interface/range {v29 .. v29}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x1

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_36

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_23

    :cond_36
    move v5, v14

    .line 1067
    :goto_23
    invoke-interface/range {v29 .. v29}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    const/4 v8, 0x2

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_37

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_24

    :cond_37
    move v6, v14

    .line 1068
    :goto_24
    invoke-direct {v10, v5, v6}, Lcom/gunes/tv/HlsVideoDownloader;->normalizeResolutionHeight(II)I

    move-result v5

    goto :goto_25

    :cond_38
    const/4 v8, 0x2

    if-eqz v5, :cond_3a

    .line 1070
    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x1

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_39

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_25

    :cond_39
    const/16 v38, 0x2d0

    goto :goto_26

    .line 1071
    :cond_3a
    invoke-direct {v10, v0}, Lcom/gunes/tv/HlsVideoDownloader;->extractResolutionFromUrl(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_3b

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_25

    :cond_3b
    invoke-direct {v10, v3, v4}, Lcom/gunes/tv/HlsVideoDownloader;->inferHeightFromBandwidth(J)I

    move-result v5

    :goto_25
    move/from16 v38, v5

    .line 1078
    :goto_26
    move-object/from16 v6, v34

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3c

    const-string v6, "avc1.64001f,mp4a.40.2"

    :cond_3c
    move-object/from16 v41, v6

    check-cast v41, Ljava/lang/String;

    .line 1074
    new-instance v36, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    move-object/from16 v37, v0

    move-wide/from16 v39, v3

    invoke-direct/range {v36 .. v43}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;-><init>(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v36

    .line 1073
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_3d
    const/4 v8, 0x2

    goto :goto_27

    :cond_3e
    move-object/from16 v35, v0

    move/from16 v22, v3

    move/from16 v32, v4

    const/4 v8, 0x2

    const/4 v12, 0x0

    const/4 v14, 0x0

    :goto_27
    add-int/lit8 v4, v32, 0x1

    move/from16 v3, v22

    move-object/from16 v0, v35

    goto/16 :goto_19

    :cond_3f
    const/4 v12, 0x0

    .line 1088
    check-cast v2, Ljava/lang/Iterable;

    .line 1824
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    .line 1825
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_41

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1826
    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    .line 1089
    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getHeight()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 1828
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_40

    .line 1827
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 1831
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1827
    :cond_40
    check-cast v4, Ljava/util/List;

    .line 1835
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_28

    .line 1838
    :cond_41
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1839
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1840
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 1091
    check-cast v2, Ljava/lang/Iterable;

    .line 1841
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 1842
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_42
    :goto_2a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_44

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    .line 1091
    invoke-virtual {v6}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getCodecs()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    const-string v14, "avc"

    check-cast v14, Ljava/lang/CharSequence;

    const/4 v15, 0x1

    invoke-static {v8, v14, v15}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_43

    invoke-virtual {v6}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getCodecs()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    const-string v8, "h264"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v6, v8, v15}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_42

    .line 1842
    :cond_43
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    .line 1843
    :cond_44
    check-cast v3, Ljava/util/List;

    .line 1093
    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_49

    check-cast v3, Ljava/lang/Iterable;

    .line 1844
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 1845
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_45

    move-object v8, v12

    goto :goto_2b

    .line 1846
    :cond_45
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1847
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_46

    goto :goto_2b

    .line 1848
    :cond_46
    move-object v2, v8

    check-cast v2, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    .line 1093
    invoke-virtual {v2}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getBandwidth()J

    move-result-wide v4

    .line 1850
    :cond_47
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1851
    move-object v6, v2

    check-cast v6, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    .line 1093
    invoke-virtual {v6}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getBandwidth()J

    move-result-wide v14

    cmp-long v6, v4, v14

    if-gez v6, :cond_48

    move-object v8, v2

    move-wide v4, v14

    .line 1856
    :cond_48
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_47

    .line 1857
    :goto_2b
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v8, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    goto :goto_2d

    .line 1858
    :cond_49
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 1859
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4a

    move-object v8, v12

    goto :goto_2c

    .line 1860
    :cond_4a
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1861
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4b

    goto :goto_2c

    .line 1862
    :cond_4b
    move-object v3, v8

    check-cast v3, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    .line 1094
    invoke-virtual {v3}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getBandwidth()J

    move-result-wide v3

    .line 1864
    :cond_4c
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1865
    move-object v6, v5

    check-cast v6, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    .line 1094
    invoke-virtual {v6}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getBandwidth()J

    move-result-wide v14

    cmp-long v6, v3, v14

    if-gez v6, :cond_4d

    move-object v8, v5

    move-wide v3, v14

    .line 1870
    :cond_4d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_4c

    .line 1871
    :goto_2c
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v8, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    .line 1840
    :goto_2d
    invoke-interface {v1, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_29

    .line 1872
    :cond_4e
    check-cast v1, Ljava/util/List;

    .line 1838
    check-cast v1, Ljava/lang/Iterable;

    .line 1097
    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$$inlined$compareByDescending$1;

    invoke-direct {v0}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$$inlined$compareByDescending$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    new-instance v2, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$$inlined$thenByDescending$1;

    invoke-direct {v2, v0}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$$inlined$thenByDescending$1;-><init>(Ljava/util/Comparator;)V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v8

    .line 1100
    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getUrl()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    goto :goto_2e

    :cond_4f
    move-object v2, v12

    .line 1101
    :goto_2e
    move-object v0, v2

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_54

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_50

    goto :goto_33

    .line 1102
    :cond_50
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v10

    check-cast v0, Lcom/gunes/tv/HlsVideoDownloader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v3, p2

    move-object v1, v10

    .line 1103
    :try_start_1
    invoke-static/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader;->fetchText$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1104
    :try_start_2
    invoke-direct {v10, v2, v0}, Lcom/gunes/tv/HlsVideoDownloader;->parseMediaSegments(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1105
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;

    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->getDurationSec()D

    move-result-wide v1

    add-double v16, v16, v1

    goto :goto_2f

    :cond_51
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 1106
    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    cmpl-double v1, v1, v27

    if-lez v1, :cond_52

    goto :goto_30

    :cond_52
    move-object v0, v12

    .line 1102
    :goto_30
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_32

    :catchall_0
    move-exception v0

    move-object v10, v1

    goto :goto_31

    :catchall_1
    move-exception v0

    :goto_31
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1107
    :goto_32
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    move-object v0, v12

    :cond_53
    check-cast v0, Ljava/lang/Double;

    if-eqz v0, :cond_54

    .line 1102
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v18

    :cond_54
    :goto_33
    move-wide/from16 v5, v18

    .line 1112
    invoke-interface/range {v33 .. v33}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0x1f400

    mul-long/2addr v0, v2

    .line 1113
    check-cast v8, Ljava/lang/Iterable;

    .line 1873
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v8, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 1874
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_34
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_57

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1875
    check-cast v8, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;

    .line 1114
    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getBandwidth()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    move-result-wide v15

    const-wide/32 v17, 0x186a0

    cmp-long v15, v15, v17

    if-lez v15, :cond_55

    goto :goto_35

    :cond_55
    move-object v14, v12

    :goto_35
    if-eqz v14, :cond_56

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    goto :goto_36

    :cond_56
    sget-object v14, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getHeight()I

    move-result v15

    invoke-direct {v14, v15}, Lcom/gunes/tv/HlsVideoDownloader;->defaultBitrateForHeight(I)J

    move-result-wide v14

    :goto_36
    move-wide/from16 v25, v14

    add-long v14, v25, v0

    long-to-double v14, v14

    mul-double/2addr v14, v5

    div-double v14, v14, v20

    double-to-int v14, v14

    const/16 v15, 0x19

    .line 1115
    invoke-static {v14, v15}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v31

    .line 1116
    new-instance v22, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    .line 1117
    sget-object v14, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getHeight()I

    move-result v15

    invoke-direct {v14, v15}, Lcom/gunes/tv/HlsVideoDownloader;->formatQualityLabel(I)Ljava/lang/String;

    move-result-object v23

    .line 1118
    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getHeight()I

    move-result v24

    .line 1120
    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getCodecs()Ljava/lang/String;

    move-result-object v27

    .line 1121
    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getUrl()Ljava/lang/String;

    move-result-object v28

    .line 1122
    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getAudioGroup()Ljava/lang/String;

    move-result-object v29

    .line 1123
    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;->getSubtitleGroup()Ljava/lang/String;

    move-result-object v30

    .line 1116
    invoke-direct/range {v22 .. v31}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;-><init>(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    move-object/from16 v8, v22

    .line 1875
    invoke-interface {v2, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_34

    .line 1876
    :cond_57
    check-cast v2, Ljava/util/List;

    .line 1128
    const-string/jumbo v0, "\ud83c\udfac HLS Manifest Analizi Tamamland\u0131:"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1129
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    move-object v1, v2

    check-cast v1, Ljava/lang/Iterable;

    .line 1877
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v4, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 1878
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_37
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_58

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1879
    check-cast v8, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    .line 1129
    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getLabel()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;->getEstimatedSizeMb()I

    move-result v8

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " (~"

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " MB)"

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1879
    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_37

    .line 1880
    :cond_58
    check-cast v4, Ljava/util/List;

    .line 1877
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v8, "  -> Kaliteler ("

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "): "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1129
    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1130
    invoke-interface/range {v33 .. v33}, Ljava/util/List;->size()I

    move-result v1

    move-object/from16 v8, v33

    check-cast v8, Ljava/lang/Iterable;

    .line 1881
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v8, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v4, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 1882
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_38
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_59

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 1883
    check-cast v12, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    .line 1130
    invoke-virtual {v12}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->getLanguage()Ljava/lang/String;

    move-result-object v12

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " ["

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "]"

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1883
    invoke-interface {v4, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_38

    .line 1884
    :cond_59
    check-cast v4, Ljava/util/List;

    .line 1881
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v12, "  -> Ses Dilleri ("

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1130
    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1131
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v1

    move-object v4, v9

    check-cast v4, Ljava/lang/Iterable;

    .line 1885
    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v4, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v8, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .line 1886
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_39
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1887
    check-cast v4, Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;

    .line 1131
    invoke-virtual {v4}, Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;->getName()Ljava/lang/String;

    move-result-object v4

    .line 1887
    invoke-interface {v8, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_39

    .line 1888
    :cond_5a
    check-cast v8, Ljava/util/List;

    .line 1885
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "  -> G\u00f6m\u00fcl\u00fc Altyaz\u0131lar ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1131
    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1133
    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    const/16 v8, 0x20

    move-object v4, v9

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p1

    move-object/from16 v3, v33

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v7, v1

    .line 1140
    sget-object v1, Lcom/gunes/tv/HlsVideoDownloader;->manifestAnalysisCache:Ljava/util/concurrent/ConcurrentHashMap;

    move-object v8, v1

    check-cast v8, Ljava/util/Map;

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;

    .line 1141
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    move-object v4, v0

    move-object v5, v11

    move-object v6, v13

    .line 1140
    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;-><init>(JLcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v8, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_5b
    :goto_3a
    move-object/from16 v7, p1

    const/4 v14, 0x0

    const-wide/16 v24, 0x0

    .line 881
    invoke-direct {v10, v6}, Lcom/gunes/tv/HlsVideoDownloader;->extractResolutionFromUrl(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_5c

    :goto_3b
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_3c

    :cond_5c
    invoke-direct/range {p0 .. p1}, Lcom/gunes/tv/HlsVideoDownloader;->extractResolutionFromUrl(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_5d

    goto :goto_3b

    :cond_5d
    const/16 v4, 0x2d0

    .line 882
    :goto_3c
    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->getContentLength()J

    move-result-wide v1

    cmp-long v1, v1, v24

    if-lez v1, :cond_5e

    .line 883
    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;->getContentLength()J

    move-result-wide v0

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    long-to-int v0, v0

    const/4 v12, 0x1

    invoke-static {v0, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    move/from16 v21, v5

    goto :goto_3d

    :cond_5e
    move/from16 v21, v14

    .line 887
    :goto_3d
    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    .line 890
    new-instance v12, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-string v13, "Do\u011frudan Video"

    const-wide/16 v15, 0x0

    const-string v17, "avc1.64001f,mp4a.40.2"

    move v14, v4

    move-object/from16 v18, v6

    invoke-direct/range {v12 .. v21}, Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;-><init>(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 889
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 901
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    .line 902
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    const-wide/16 v5, 0x0

    const/4 v7, 0x1

    move-object/from16 v1, p1

    .line 887
    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZ)V

    move-object v7, v1

    .line 906
    check-cast v8, Ljava/util/Map;

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;

    .line 907
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 909
    const-string v5, ""

    move-object v4, v0

    move-object/from16 v6, v18

    .line 906
    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;-><init>(JLcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v8, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public final cancel(Ljava/lang/String;)V
    .locals 4

    const-string/jumbo v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->cancellationFlags:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v0, Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->activeJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 96
    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\ud83d\uded1 \u0130ndirme iptal edildi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "HlsVideoDownloader"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final downloadHls(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v0, "context"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "title"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "m3u8Url"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    move-object/from16 v9, p4

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileName"

    move-object/from16 v8, p5

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "subtitles"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 185
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->cancellationFlags:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v0, Ljava/util/Map;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v0, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->notificationIdGen:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v11

    .line 187
    invoke-static {v1}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object v10

    const-string v0, "from(...)"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 190
    sget-object v0, Lcom/gunes/tv/HlsDownloadService;->Companion:Lcom/gunes/tv/HlsDownloadService$Companion;

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/HlsDownloadService$Companion;->createCancelPendingIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v0

    .line 192
    new-instance v5, Landroidx/core/app/NotificationCompat$Builder;

    const-string v6, "gunes_tv_video_downloads"

    invoke-direct {v5, v1, v6}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 193
    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v12, "\u0130ndiriliyor: "

    invoke-direct {v6, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v5

    .line 194
    const-string v6, "Ak\u0131\u015f manifestosu \u00e7\u00f6z\u00fcmleniyor..."

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v5

    .line 195
    sget v6, Lcom/gunes/tv/R$drawable;->ic_file_download:I

    invoke-virtual {v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v5

    const/4 v6, 0x1

    .line 196
    invoke-virtual {v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v5

    .line 197
    invoke-virtual {v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v5

    const/16 v12, 0x64

    .line 198
    invoke-virtual {v5, v12, v3, v6}, Landroidx/core/app/NotificationCompat$Builder;->setProgress(IIZ)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 199
    sget v5, Lcom/gunes/tv/R$drawable;->ic_close:I

    const-string/jumbo v6, "\u0130ptal Et"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5, v6, v0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v13

    const-string v0, "addAction(...)"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 202
    :try_start_0
    invoke-virtual {v13}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {v10, v11, v0}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 204
    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Bildirim izni verilmemi\u015f olabilir: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "HlsVideoDownloader"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    :goto_0
    sget-object v0, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    new-instance v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;

    invoke-direct {v3, v2}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;-><init>(Ljava/lang/String;)V

    check-cast v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    invoke-virtual {v0, v2, v3}, Lcom/gunes/tv/VideoDownloadManager;->updateStatus(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)V

    .line 209
    sget-object v17, Lcom/gunes/tv/HlsVideoDownloader;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;

    const/16 v16, 0x0

    move-object/from16 v3, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object/from16 v15, p10

    move-object/from16 v14, p11

    move-object/from16 v12, p12

    invoke-direct/range {v0 .. v16}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/util/List;Ljava/lang/String;Ljava/util/Map;Landroidx/core/app/NotificationManagerCompat;ILkotlin/jvm/functions/Function0;Landroidx/core/app/NotificationCompat$Builder;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 p6, v0

    move/from16 p7, v1

    move-object/from16 p8, v3

    move-object/from16 p4, v4

    move-object/from16 p5, v5

    move-object/from16 p3, v17

    invoke-static/range {p3 .. p8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 577
    sget-object v1, Lcom/gunes/tv/HlsVideoDownloader;->activeJobs:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final isDownloading(Ljava/lang/String;)Z
    .locals 2

    const-string/jumbo v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 101
    sget-object v0, Lcom/gunes/tv/HlsVideoDownloader;->activeJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlinx/coroutines/Job;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    return v1

    :cond_0
    return v0
.end method
