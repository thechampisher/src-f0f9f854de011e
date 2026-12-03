.class public final Lcom/gunes/tv/WebBrowserFragment$BrowserTab;
.super Ljava/lang/Object;
.source "WebBrowserFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/WebBrowserFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BrowserTab"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000l\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0010#\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008j\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u00d1\u0002\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e\u0012\u000e\u0008\u0002\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010\u0012\u000e\u0008\u0002\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0010\u0012\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0003\u0012\u0014\u0008\u0002\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0016\u0012\u000e\u0008\u0002\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0018\u0012\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010\u001a\u001a\u00020\u000b\u0012\n\u0008\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001d\u0012\u0008\u0008\u0002\u0010\u001e\u001a\u00020\u000e\u0012\u0008\u0008\u0002\u0010\u001f\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010 \u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010!\u001a\u00020\u000b\u0012\n\u0008\u0002\u0010\"\u001a\u0004\u0018\u00010#\u0012\u0008\u0008\u0002\u0010$\u001a\u00020\u000e\u0012\u0008\u0008\u0002\u0010%\u001a\u00020&\u0012\u0008\u0008\u0002\u0010\'\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010(\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010)\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010*\u001a\u00020\u000b\u0012\n\u0008\u0002\u0010+\u001a\u0004\u0018\u00010,\u00a2\u0006\u0004\u0008-\u0010.J\t\u0010t\u001a\u00020\u0003H\u00c6\u0003J\t\u0010u\u001a\u00020\u0005H\u00c6\u0003J\t\u0010v\u001a\u00020\u0007H\u00c6\u0003J\t\u0010w\u001a\u00020\u0003H\u00c6\u0003J\t\u0010x\u001a\u00020\u0003H\u00c6\u0003J\t\u0010y\u001a\u00020\u000bH\u00c6\u0003J\t\u0010z\u001a\u00020\u000bH\u00c6\u0003J\t\u0010{\u001a\u00020\u000eH\u00c6\u0003J\u000f\u0010|\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010H\u00c6\u0003J\u000f\u0010}\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0010H\u00c6\u0003J\u000b\u0010~\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u007f\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0016H\u00c6\u0003J\u0010\u0010\u0080\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0018H\u00c6\u0003J\n\u0010\u0081\u0001\u001a\u00020\u000bH\u00c6\u0003J\n\u0010\u0082\u0001\u001a\u00020\u000bH\u00c6\u0003J\u000c\u0010\u0083\u0001\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000c\u0010\u0084\u0001\u001a\u0004\u0018\u00010\u001dH\u00c6\u0003J\n\u0010\u0085\u0001\u001a\u00020\u000eH\u00c6\u0003J\n\u0010\u0086\u0001\u001a\u00020\u000bH\u00c6\u0003J\n\u0010\u0087\u0001\u001a\u00020\u000bH\u00c6\u0003J\n\u0010\u0088\u0001\u001a\u00020\u000bH\u00c6\u0003J\u000c\u0010\u0089\u0001\u001a\u0004\u0018\u00010#H\u00c6\u0003J\n\u0010\u008a\u0001\u001a\u00020\u000eH\u00c6\u0003J\n\u0010\u008b\u0001\u001a\u00020&H\u00c6\u0003J\n\u0010\u008c\u0001\u001a\u00020\u0003H\u00c6\u0003J\u000c\u0010\u008d\u0001\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000c\u0010\u008e\u0001\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\n\u0010\u008f\u0001\u001a\u00020\u000bH\u00c6\u0003J\u000c\u0010\u0090\u0001\u001a\u0004\u0018\u00010,H\u00c6\u0003J\u00d8\u0002\u0010\u0091\u0001\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e2\u000e\u0008\u0002\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00102\u000e\u0008\u0002\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u00102\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00032\u0014\u0008\u0002\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00162\u000e\u0008\u0002\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00182\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u001a\u001a\u00020\u000b2\n\u0008\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001d2\u0008\u0008\u0002\u0010\u001e\u001a\u00020\u000e2\u0008\u0008\u0002\u0010\u001f\u001a\u00020\u000b2\u0008\u0008\u0002\u0010 \u001a\u00020\u000b2\u0008\u0008\u0002\u0010!\u001a\u00020\u000b2\n\u0008\u0002\u0010\"\u001a\u0004\u0018\u00010#2\u0008\u0008\u0002\u0010$\u001a\u00020\u000e2\u0008\u0008\u0002\u0010%\u001a\u00020&2\u0008\u0008\u0002\u0010\'\u001a\u00020\u00032\n\u0008\u0002\u0010(\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010)\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010*\u001a\u00020\u000b2\n\u0008\u0002\u0010+\u001a\u0004\u0018\u00010,H\u00c6\u0001J\u0015\u0010\u0092\u0001\u001a\u00020\u000b2\t\u0010\u0093\u0001\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\n\u0010\u0094\u0001\u001a\u00020\u000eH\u00d6\u0001J\n\u0010\u0095\u0001\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008/\u00100R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00081\u00102R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00083\u00104R\u001a\u0010\u0008\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00085\u00100\"\u0004\u00086\u00107R\u001a\u0010\t\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00088\u00100\"\u0004\u00089\u00107R\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008:\u0010;\"\u0004\u0008<\u0010=R\u001a\u0010\u000c\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008>\u0010;\"\u0004\u0008?\u0010=R\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008@\u0010A\"\u0004\u0008B\u0010CR\u0017\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008D\u0010ER\u0017\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008F\u0010ER\u001c\u0010\u0014\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008G\u00100\"\u0004\u0008H\u00107R&\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0016X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008I\u0010J\"\u0004\u0008K\u0010LR\u0017\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0018\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008M\u0010NR\u001a\u0010\u0019\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010;\"\u0004\u0008O\u0010=R\u001a\u0010\u001a\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008P\u0010;\"\u0004\u0008Q\u0010=R\u001c\u0010\u001b\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008R\u00100\"\u0004\u0008S\u00107R\u001c\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008T\u0010U\"\u0004\u0008V\u0010WR\u001a\u0010\u001e\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008X\u0010A\"\u0004\u0008Y\u0010CR\u001a\u0010\u001f\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010;\"\u0004\u0008Z\u0010=R\u001a\u0010 \u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008[\u0010;\"\u0004\u0008\\\u0010=R\u001a\u0010!\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008!\u0010;\"\u0004\u0008]\u0010=R\u001c\u0010\"\u001a\u0004\u0018\u00010#X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008^\u0010_\"\u0004\u0008`\u0010aR\u001a\u0010$\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008b\u0010A\"\u0004\u0008c\u0010CR\u001a\u0010%\u001a\u00020&X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008d\u0010e\"\u0004\u0008f\u0010gR\u001a\u0010\'\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008h\u00100\"\u0004\u0008i\u00107R\u001c\u0010(\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008j\u00100\"\u0004\u0008k\u00107R\u001c\u0010)\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008l\u00100\"\u0004\u0008m\u00107R\u001a\u0010*\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008n\u0010;\"\u0004\u0008o\u0010=R\u001c\u0010+\u001a\u0004\u0018\u00010,X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008p\u0010q\"\u0004\u0008r\u0010s\u00a8\u0006\u0096\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/WebBrowserFragment$BrowserTab;",
        "",
        "id",
        "",
        "geckoView",
        "Lorg/mozilla/geckoview/GeckoView;",
        "session",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "url",
        "title",
        "canGoBack",
        "",
        "canGoForward",
        "scrollY",
        "",
        "sniffedVideos",
        "Ljava/util/concurrent/CopyOnWriteArrayList;",
        "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
        "sniffedSubtitles",
        "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
        "detectedPlayerIframeUrl",
        "detectedPlayerIframeHeaders",
        "",
        "attemptedNativeIframes",
        "",
        "isDesktopMode",
        "manualDesktopOverrideForYouTube",
        "posterUrl",
        "activeMediaSession",
        "Lorg/mozilla/geckoview/MediaSession;",
        "nativeMediaDurationSec",
        "isPageLoading",
        "hasLoadError",
        "isPageNavReady",
        "lastTapTarget",
        "Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;",
        "autoTapCount",
        "pageSessionId",
        "",
        "lastCommittedLocationUrl",
        "stalePageUrlFromPreviousPage",
        "staleIframeUrlFromPreviousPage",
        "needsProcessRecovery",
        "savedSessionState",
        "Lorg/mozilla/geckoview/GeckoSession$SessionState;",
        "<init>",
        "(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/concurrent/CopyOnWriteArrayList;Ljava/util/concurrent/CopyOnWriteArrayList;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;ZZLjava/lang/String;Lorg/mozilla/geckoview/MediaSession;IZZZLcom/gunes/tv/WebBrowserFragment$TapTargetCoords;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$SessionState;)V",
        "getId",
        "()Ljava/lang/String;",
        "getGeckoView",
        "()Lorg/mozilla/geckoview/GeckoView;",
        "getSession",
        "()Lorg/mozilla/geckoview/GeckoSession;",
        "getUrl",
        "setUrl",
        "(Ljava/lang/String;)V",
        "getTitle",
        "setTitle",
        "getCanGoBack",
        "()Z",
        "setCanGoBack",
        "(Z)V",
        "getCanGoForward",
        "setCanGoForward",
        "getScrollY",
        "()I",
        "setScrollY",
        "(I)V",
        "getSniffedVideos",
        "()Ljava/util/concurrent/CopyOnWriteArrayList;",
        "getSniffedSubtitles",
        "getDetectedPlayerIframeUrl",
        "setDetectedPlayerIframeUrl",
        "getDetectedPlayerIframeHeaders",
        "()Ljava/util/Map;",
        "setDetectedPlayerIframeHeaders",
        "(Ljava/util/Map;)V",
        "getAttemptedNativeIframes",
        "()Ljava/util/Set;",
        "setDesktopMode",
        "getManualDesktopOverrideForYouTube",
        "setManualDesktopOverrideForYouTube",
        "getPosterUrl",
        "setPosterUrl",
        "getActiveMediaSession",
        "()Lorg/mozilla/geckoview/MediaSession;",
        "setActiveMediaSession",
        "(Lorg/mozilla/geckoview/MediaSession;)V",
        "getNativeMediaDurationSec",
        "setNativeMediaDurationSec",
        "setPageLoading",
        "getHasLoadError",
        "setHasLoadError",
        "setPageNavReady",
        "getLastTapTarget",
        "()Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;",
        "setLastTapTarget",
        "(Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;)V",
        "getAutoTapCount",
        "setAutoTapCount",
        "getPageSessionId",
        "()J",
        "setPageSessionId",
        "(J)V",
        "getLastCommittedLocationUrl",
        "setLastCommittedLocationUrl",
        "getStalePageUrlFromPreviousPage",
        "setStalePageUrlFromPreviousPage",
        "getStaleIframeUrlFromPreviousPage",
        "setStaleIframeUrlFromPreviousPage",
        "getNeedsProcessRecovery",
        "setNeedsProcessRecovery",
        "getSavedSessionState",
        "()Lorg/mozilla/geckoview/GeckoSession$SessionState;",
        "setSavedSessionState",
        "(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "component12",
        "component13",
        "component14",
        "component15",
        "component16",
        "component17",
        "component18",
        "component19",
        "component20",
        "component21",
        "component22",
        "component23",
        "component24",
        "component25",
        "component26",
        "component27",
        "component28",
        "component29",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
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
.field public static final $stable:I = 0x8


# instance fields
.field private activeMediaSession:Lorg/mozilla/geckoview/MediaSession;

.field private final attemptedNativeIframes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private autoTapCount:I

.field private canGoBack:Z

.field private canGoForward:Z

.field private volatile detectedPlayerIframeHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private detectedPlayerIframeUrl:Ljava/lang/String;

.field private final geckoView:Lorg/mozilla/geckoview/GeckoView;

.field private volatile hasLoadError:Z

.field private final id:Ljava/lang/String;

.field private isDesktopMode:Z

.field private volatile isPageLoading:Z

.field private volatile isPageNavReady:Z

.field private volatile lastCommittedLocationUrl:Ljava/lang/String;

.field private lastTapTarget:Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;

.field private manualDesktopOverrideForYouTube:Z

.field private volatile nativeMediaDurationSec:I

.field private volatile needsProcessRecovery:Z

.field private volatile pageSessionId:J

.field private posterUrl:Ljava/lang/String;

.field private volatile savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

.field private scrollY:I

.field private final session:Lorg/mozilla/geckoview/GeckoSession;

.field private final sniffedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field private final sniffedVideos:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            ">;"
        }
    .end annotation
.end field

.field private volatile staleIframeUrlFromPreviousPage:Ljava/lang/String;

.field private volatile stalePageUrlFromPreviousPage:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/concurrent/CopyOnWriteArrayList;Ljava/util/concurrent/CopyOnWriteArrayList;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;ZZLjava/lang/String;Lorg/mozilla/geckoview/MediaSession;IZZZLcom/gunes/tv/WebBrowserFragment$TapTargetCoords;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/GeckoView;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZI",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            ">;",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;ZZ",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/MediaSession;",
            "IZZZ",
            "Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;",
            "IJ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lorg/mozilla/geckoview/GeckoSession$SessionState;",
            ")V"
        }
    .end annotation

    move-object v0, p10

    move-object/from16 v1, p12

    move-object/from16 v2, p13

    move-object/from16 v3, p26

    const-string v4, "id"

    invoke-static {p1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "geckoView"

    invoke-static {p2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v4, "session"

    invoke-static {p3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v4, "url"

    invoke-static {p4, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v4, "title"

    invoke-static {p5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v4, "sniffedVideos"

    invoke-static {p9, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v4, "sniffedSubtitles"

    invoke-static {p10, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "detectedPlayerIframeHeaders"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "attemptedNativeIframes"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "lastCommittedLocationUrl"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 377
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 378
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->id:Ljava/lang/String;

    .line 379
    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    .line 380
    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 381
    iput-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->url:Ljava/lang/String;

    .line 382
    iput-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->title:Ljava/lang/String;

    .line 383
    iput-boolean p6, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoBack:Z

    .line 384
    iput-boolean p7, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoForward:Z

    .line 385
    iput p8, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->scrollY:I

    .line 386
    iput-object p9, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedVideos:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 387
    iput-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    move-object/from16 p1, p11

    .line 388
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeUrl:Ljava/lang/String;

    .line 389
    iput-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeHeaders:Ljava/util/Map;

    .line 390
    iput-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->attemptedNativeIframes:Ljava/util/Set;

    move/from16 p1, p14

    .line 391
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode:Z

    move/from16 p1, p15

    .line 392
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->manualDesktopOverrideForYouTube:Z

    move-object/from16 p1, p16

    .line 393
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->posterUrl:Ljava/lang/String;

    move-object/from16 p1, p17

    .line 394
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->activeMediaSession:Lorg/mozilla/geckoview/MediaSession;

    move/from16 p1, p18

    .line 395
    iput p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->nativeMediaDurationSec:I

    move/from16 p1, p19

    .line 396
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageLoading:Z

    move/from16 p1, p20

    .line 397
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->hasLoadError:Z

    move/from16 p1, p21

    .line 398
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageNavReady:Z

    move-object/from16 p1, p22

    .line 399
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastTapTarget:Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;

    move/from16 p1, p23

    .line 400
    iput p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->autoTapCount:I

    move-wide/from16 p1, p24

    .line 401
    iput-wide p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->pageSessionId:J

    .line 402
    iput-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastCommittedLocationUrl:Ljava/lang/String;

    move-object/from16 p1, p27

    .line 403
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->stalePageUrlFromPreviousPage:Ljava/lang/String;

    move-object/from16 p1, p28

    .line 404
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->staleIframeUrlFromPreviousPage:Ljava/lang/String;

    move/from16 p1, p29

    .line 405
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->needsProcessRecovery:Z

    move-object/from16 p1, p30

    .line 406
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/concurrent/CopyOnWriteArrayList;Ljava/util/concurrent/CopyOnWriteArrayList;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;ZZLjava/lang/String;Lorg/mozilla/geckoview/MediaSession;IZZZLcom/gunes/tv/WebBrowserFragment$TapTargetCoords;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$SessionState;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 34

    move/from16 v0, p31

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    .line 378
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v1

    goto :goto_0

    :cond_0
    move-object/from16 v4, p1

    :goto_0
    and-int/lit8 v1, v0, 0x8

    .line 377
    const-string v2, ""

    if-eqz v1, :cond_1

    move-object v7, v2

    goto :goto_1

    :cond_1
    move-object/from16 v7, p4

    :goto_1
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_2

    move-object v8, v2

    goto :goto_2

    :cond_2
    move-object/from16 v8, p5

    :goto_2
    and-int/lit8 v1, v0, 0x20

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    move v9, v3

    goto :goto_3

    :cond_3
    move/from16 v9, p6

    :goto_3
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_4

    move v10, v3

    goto :goto_4

    :cond_4
    move/from16 v10, p7

    :goto_4
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_5

    move v11, v3

    goto :goto_5

    :cond_5
    move/from16 v11, p8

    :goto_5
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_6

    .line 386
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    move-object v12, v1

    goto :goto_6

    :cond_6
    move-object/from16 v12, p9

    :goto_6
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_7

    .line 387
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    move-object v13, v1

    goto :goto_7

    :cond_7
    move-object/from16 v13, p10

    :goto_7
    and-int/lit16 v1, v0, 0x400

    const/4 v5, 0x0

    if-eqz v1, :cond_8

    move-object v14, v5

    goto :goto_8

    :cond_8
    move-object/from16 v14, p11

    :goto_8
    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_9

    .line 389
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    move-object v15, v1

    goto :goto_9

    :cond_9
    move-object/from16 v15, p12

    :goto_9
    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_a

    .line 390
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v1

    const-string v6, "newKeySet(...)"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/Set;

    move-object/from16 v16, v1

    goto :goto_a

    :cond_a
    move-object/from16 v16, p13

    :goto_a
    and-int/lit16 v1, v0, 0x2000

    const/4 v6, 0x1

    if-eqz v1, :cond_b

    move/from16 v17, v6

    goto :goto_b

    :cond_b
    move/from16 v17, p14

    :goto_b
    and-int/lit16 v1, v0, 0x4000

    if-eqz v1, :cond_c

    move/from16 v18, v3

    goto :goto_c

    :cond_c
    move/from16 v18, p15

    :goto_c
    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_d

    move-object/from16 v19, v5

    goto :goto_d

    :cond_d
    move-object/from16 v19, p16

    :goto_d
    const/high16 v1, 0x10000

    and-int/2addr v1, v0

    if-eqz v1, :cond_e

    move-object/from16 v20, v5

    goto :goto_e

    :cond_e
    move-object/from16 v20, p17

    :goto_e
    const/high16 v1, 0x20000

    and-int/2addr v1, v0

    if-eqz v1, :cond_f

    move/from16 v21, v3

    goto :goto_f

    :cond_f
    move/from16 v21, p18

    :goto_f
    const/high16 v1, 0x40000

    and-int/2addr v1, v0

    if-eqz v1, :cond_10

    move/from16 v22, v6

    goto :goto_10

    :cond_10
    move/from16 v22, p19

    :goto_10
    const/high16 v1, 0x80000

    and-int/2addr v1, v0

    if-eqz v1, :cond_11

    move/from16 v23, v3

    goto :goto_11

    :cond_11
    move/from16 v23, p20

    :goto_11
    const/high16 v1, 0x100000

    and-int/2addr v1, v0

    if-eqz v1, :cond_12

    move/from16 v24, v3

    goto :goto_12

    :cond_12
    move/from16 v24, p21

    :goto_12
    const/high16 v1, 0x200000

    and-int/2addr v1, v0

    if-eqz v1, :cond_13

    move-object/from16 v25, v5

    goto :goto_13

    :cond_13
    move-object/from16 v25, p22

    :goto_13
    const/high16 v1, 0x400000

    and-int/2addr v1, v0

    if-eqz v1, :cond_14

    move/from16 v26, v3

    goto :goto_14

    :cond_14
    move/from16 v26, p23

    :goto_14
    const/high16 v1, 0x800000

    and-int/2addr v1, v0

    if-eqz v1, :cond_15

    const-wide/16 v27, 0x0

    goto :goto_15

    :cond_15
    move-wide/from16 v27, p24

    :goto_15
    const/high16 v1, 0x1000000

    and-int/2addr v1, v0

    if-eqz v1, :cond_16

    move-object/from16 v29, v2

    goto :goto_16

    :cond_16
    move-object/from16 v29, p26

    :goto_16
    const/high16 v1, 0x2000000

    and-int/2addr v1, v0

    if-eqz v1, :cond_17

    move-object/from16 v30, v5

    goto :goto_17

    :cond_17
    move-object/from16 v30, p27

    :goto_17
    const/high16 v1, 0x4000000

    and-int/2addr v1, v0

    if-eqz v1, :cond_18

    move-object/from16 v31, v5

    goto :goto_18

    :cond_18
    move-object/from16 v31, p28

    :goto_18
    const/high16 v1, 0x8000000

    and-int/2addr v1, v0

    if-eqz v1, :cond_19

    move/from16 v32, v3

    goto :goto_19

    :cond_19
    move/from16 v32, p29

    :goto_19
    const/high16 v1, 0x10000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1a

    move-object/from16 v33, v5

    move-object/from16 v3, p0

    move-object/from16 v6, p3

    move-object/from16 v5, p2

    goto :goto_1a

    :cond_1a
    move-object/from16 v33, p30

    move-object/from16 v3, p0

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    .line 377
    :goto_1a
    invoke-direct/range {v3 .. v33}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/concurrent/CopyOnWriteArrayList;Ljava/util/concurrent/CopyOnWriteArrayList;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;ZZLjava/lang/String;Lorg/mozilla/geckoview/MediaSession;IZZZLcom/gunes/tv/WebBrowserFragment$TapTargetCoords;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$SessionState;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/WebBrowserFragment$BrowserTab;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/concurrent/CopyOnWriteArrayList;Ljava/util/concurrent/CopyOnWriteArrayList;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;ZZLjava/lang/String;Lorg/mozilla/geckoview/MediaSession;IZZZLcom/gunes/tv/WebBrowserFragment$TapTargetCoords;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$SessionState;ILjava/lang/Object;)Lcom/gunes/tv/WebBrowserFragment$BrowserTab;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p31

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->id:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->session:Lorg/mozilla/geckoview/GeckoSession;

    goto :goto_2

    :cond_2
    move-object/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->url:Ljava/lang/String;

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->title:Ljava/lang/String;

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-boolean v7, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoBack:Z

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-boolean v8, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoForward:Z

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget v9, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->scrollY:I

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-object v10, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedVideos:Ljava/util/concurrent/CopyOnWriteArrayList;

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget-object v11, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    goto :goto_9

    :cond_9
    move-object/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget-object v12, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeUrl:Ljava/lang/String;

    goto :goto_a

    :cond_a
    move-object/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget-object v13, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeHeaders:Ljava/util/Map;

    goto :goto_b

    :cond_b
    move-object/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget-object v14, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->attemptedNativeIframes:Ljava/util/Set;

    goto :goto_c

    :cond_c
    move-object/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget-boolean v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode:Z

    goto :goto_d

    :cond_d
    move/from16 v15, p14

    :goto_d
    move-object/from16 p1, v2

    and-int/lit16 v2, v1, 0x4000

    if-eqz v2, :cond_e

    iget-boolean v2, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->manualDesktopOverrideForYouTube:Z

    goto :goto_e

    :cond_e
    move/from16 v2, p15

    :goto_e
    const v16, 0x8000

    and-int v16, v1, v16

    if-eqz v16, :cond_f

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->posterUrl:Ljava/lang/String;

    goto :goto_f

    :cond_f
    move-object/from16 v1, p16

    :goto_f
    const/high16 v16, 0x10000

    and-int v16, p31, v16

    move-object/from16 p2, v1

    if-eqz v16, :cond_10

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->activeMediaSession:Lorg/mozilla/geckoview/MediaSession;

    goto :goto_10

    :cond_10
    move-object/from16 v1, p17

    :goto_10
    const/high16 v16, 0x20000

    and-int v16, p31, v16

    move-object/from16 p3, v1

    if-eqz v16, :cond_11

    iget v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->nativeMediaDurationSec:I

    goto :goto_11

    :cond_11
    move/from16 v1, p18

    :goto_11
    const/high16 v16, 0x40000

    and-int v16, p31, v16

    move/from16 p4, v1

    if-eqz v16, :cond_12

    iget-boolean v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageLoading:Z

    goto :goto_12

    :cond_12
    move/from16 v1, p19

    :goto_12
    const/high16 v16, 0x80000

    and-int v16, p31, v16

    move/from16 p5, v1

    if-eqz v16, :cond_13

    iget-boolean v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->hasLoadError:Z

    goto :goto_13

    :cond_13
    move/from16 v1, p20

    :goto_13
    const/high16 v16, 0x100000

    and-int v16, p31, v16

    move/from16 p6, v1

    if-eqz v16, :cond_14

    iget-boolean v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageNavReady:Z

    goto :goto_14

    :cond_14
    move/from16 v1, p21

    :goto_14
    const/high16 v16, 0x200000

    and-int v16, p31, v16

    move/from16 p7, v1

    if-eqz v16, :cond_15

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastTapTarget:Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;

    goto :goto_15

    :cond_15
    move-object/from16 v1, p22

    :goto_15
    const/high16 v16, 0x400000

    and-int v16, p31, v16

    move-object/from16 p8, v1

    if-eqz v16, :cond_16

    iget v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->autoTapCount:I

    goto :goto_16

    :cond_16
    move/from16 v1, p23

    :goto_16
    const/high16 v16, 0x800000

    and-int v16, p31, v16

    move/from16 p10, v1

    move/from16 p9, v2

    if-eqz v16, :cond_17

    iget-wide v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->pageSessionId:J

    goto :goto_17

    :cond_17
    move-wide/from16 v1, p24

    :goto_17
    const/high16 v16, 0x1000000

    and-int v16, p31, v16

    move-wide/from16 p11, v1

    if-eqz v16, :cond_18

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastCommittedLocationUrl:Ljava/lang/String;

    goto :goto_18

    :cond_18
    move-object/from16 v1, p26

    :goto_18
    const/high16 v2, 0x2000000

    and-int v2, p31, v2

    if-eqz v2, :cond_19

    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->stalePageUrlFromPreviousPage:Ljava/lang/String;

    goto :goto_19

    :cond_19
    move-object/from16 v2, p27

    :goto_19
    const/high16 v16, 0x4000000

    and-int v16, p31, v16

    move-object/from16 p13, v1

    if-eqz v16, :cond_1a

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->staleIframeUrlFromPreviousPage:Ljava/lang/String;

    goto :goto_1a

    :cond_1a
    move-object/from16 v1, p28

    :goto_1a
    const/high16 v16, 0x8000000

    and-int v16, p31, v16

    move-object/from16 p14, v1

    if-eqz v16, :cond_1b

    iget-boolean v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->needsProcessRecovery:Z

    goto :goto_1b

    :cond_1b
    move/from16 v1, p29

    :goto_1b
    const/high16 v16, 0x10000000

    and-int v16, p31, v16

    if-eqz v16, :cond_1c

    move/from16 p15, v1

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move/from16 p30, p15

    move-object/from16 p31, v1

    goto :goto_1c

    :cond_1c
    move-object/from16 p31, p30

    move/from16 p30, v1

    :goto_1c
    move-object/from16 p17, p2

    move-object/from16 p18, p3

    move/from16 p19, p4

    move/from16 p20, p5

    move/from16 p21, p6

    move/from16 p22, p7

    move-object/from16 p23, p8

    move/from16 p16, p9

    move/from16 p24, p10

    move-wide/from16 p25, p11

    move-object/from16 p27, p13

    move-object/from16 p29, p14

    move-object/from16 p28, v2

    move-object/from16 p3, v3

    move-object/from16 p4, v4

    move-object/from16 p5, v5

    move-object/from16 p6, v6

    move/from16 p7, v7

    move/from16 p8, v8

    move/from16 p9, v9

    move-object/from16 p10, v10

    move-object/from16 p11, v11

    move-object/from16 p12, v12

    move-object/from16 p13, v13

    move-object/from16 p14, v14

    move/from16 p15, v15

    move-object/from16 p2, p1

    move-object/from16 p1, v0

    invoke-virtual/range {p1 .. p31}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->copy(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/concurrent/CopyOnWriteArrayList;Ljava/util/concurrent/CopyOnWriteArrayList;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;ZZLjava/lang/String;Lorg/mozilla/geckoview/MediaSession;IZZZLcom/gunes/tv/WebBrowserFragment$TapTargetCoords;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$SessionState;)Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final component11()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component12()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public final component13()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->attemptedNativeIframes:Ljava/util/Set;

    return-object v0
.end method

.method public final component14()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode:Z

    return v0
.end method

.method public final component15()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->manualDesktopOverrideForYouTube:Z

    return v0
.end method

.method public final component16()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->posterUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component17()Lorg/mozilla/geckoview/MediaSession;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->activeMediaSession:Lorg/mozilla/geckoview/MediaSession;

    return-object v0
.end method

.method public final component18()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->nativeMediaDurationSec:I

    return v0
.end method

.method public final component19()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageLoading:Z

    return v0
.end method

.method public final component2()Lorg/mozilla/geckoview/GeckoView;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    return-object v0
.end method

.method public final component20()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->hasLoadError:Z

    return v0
.end method

.method public final component21()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageNavReady:Z

    return v0
.end method

.method public final component22()Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastTapTarget:Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;

    return-object v0
.end method

.method public final component23()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->autoTapCount:I

    return v0
.end method

.method public final component24()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->pageSessionId:J

    return-wide v0
.end method

.method public final component25()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastCommittedLocationUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component26()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->stalePageUrlFromPreviousPage:Ljava/lang/String;

    return-object v0
.end method

.method public final component27()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->staleIframeUrlFromPreviousPage:Ljava/lang/String;

    return-object v0
.end method

.method public final component28()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->needsProcessRecovery:Z

    return v0
.end method

.method public final component29()Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    return-object v0
.end method

.method public final component3()Lorg/mozilla/geckoview/GeckoSession;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->session:Lorg/mozilla/geckoview/GeckoSession;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoBack:Z

    return v0
.end method

.method public final component7()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoForward:Z

    return v0
.end method

.method public final component8()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->scrollY:I

    return v0
.end method

.method public final component9()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedVideos:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/concurrent/CopyOnWriteArrayList;Ljava/util/concurrent/CopyOnWriteArrayList;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;ZZLjava/lang/String;Lorg/mozilla/geckoview/MediaSession;IZZZLcom/gunes/tv/WebBrowserFragment$TapTargetCoords;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$SessionState;)Lcom/gunes/tv/WebBrowserFragment$BrowserTab;
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/GeckoView;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZI",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            ">;",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;ZZ",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/MediaSession;",
            "IZZZ",
            "Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;",
            "IJ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lorg/mozilla/geckoview/GeckoSession$SessionState;",
            ")",
            "Lcom/gunes/tv/WebBrowserFragment$BrowserTab;"
        }
    .end annotation

    const-string v0, "id"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "geckoView"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "session"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "url"

    move-object/from16 v5, p4

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "title"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "sniffedVideos"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "sniffedSubtitles"

    move-object/from16 v11, p10

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "detectedPlayerIframeHeaders"

    move-object/from16 v13, p12

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attemptedNativeIframes"

    move-object/from16 v14, p13

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lastCommittedLocationUrl"

    move-object/from16 v1, p26

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v12, p11

    move/from16 v15, p14

    move/from16 v16, p15

    move-object/from16 v17, p16

    move-object/from16 v18, p17

    move/from16 v19, p18

    move/from16 v20, p19

    move/from16 v21, p20

    move/from16 v22, p21

    move-object/from16 v23, p22

    move/from16 v24, p23

    move-wide/from16 v25, p24

    move-object/from16 v27, p26

    move-object/from16 v28, p27

    move-object/from16 v29, p28

    move/from16 v30, p29

    move-object/from16 v31, p30

    invoke-direct/range {v1 .. v31}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/concurrent/CopyOnWriteArrayList;Ljava/util/concurrent/CopyOnWriteArrayList;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;ZZLjava/lang/String;Lorg/mozilla/geckoview/MediaSession;IZZZLcom/gunes/tv/WebBrowserFragment$TapTargetCoords;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$SessionState;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->id:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->session:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->url:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->url:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoBack:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoBack:Z

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoForward:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoForward:Z

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->scrollY:I

    iget v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->scrollY:I

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedVideos:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedVideos:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    return v2

    :cond_b
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    return v2

    :cond_c
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeHeaders:Ljava/util/Map;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeHeaders:Ljava/util/Map;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    return v2

    :cond_d
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->attemptedNativeIframes:Ljava/util/Set;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->attemptedNativeIframes:Ljava/util/Set;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    return v2

    :cond_e
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode:Z

    if-eq v1, v3, :cond_f

    return v2

    :cond_f
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->manualDesktopOverrideForYouTube:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->manualDesktopOverrideForYouTube:Z

    if-eq v1, v3, :cond_10

    return v2

    :cond_10
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->posterUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->posterUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    return v2

    :cond_11
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->activeMediaSession:Lorg/mozilla/geckoview/MediaSession;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->activeMediaSession:Lorg/mozilla/geckoview/MediaSession;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    return v2

    :cond_12
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->nativeMediaDurationSec:I

    iget v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->nativeMediaDurationSec:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageLoading:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageLoading:Z

    if-eq v1, v3, :cond_14

    return v2

    :cond_14
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->hasLoadError:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->hasLoadError:Z

    if-eq v1, v3, :cond_15

    return v2

    :cond_15
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageNavReady:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageNavReady:Z

    if-eq v1, v3, :cond_16

    return v2

    :cond_16
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastTapTarget:Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastTapTarget:Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->autoTapCount:I

    iget v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->autoTapCount:I

    if-eq v1, v3, :cond_18

    return v2

    :cond_18
    iget-wide v3, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->pageSessionId:J

    iget-wide v5, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->pageSessionId:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_19

    return v2

    :cond_19
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastCommittedLocationUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastCommittedLocationUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    return v2

    :cond_1a
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->stalePageUrlFromPreviousPage:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->stalePageUrlFromPreviousPage:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    return v2

    :cond_1b
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->staleIframeUrlFromPreviousPage:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->staleIframeUrlFromPreviousPage:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    return v2

    :cond_1c
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->needsProcessRecovery:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->needsProcessRecovery:Z

    if-eq v1, v3, :cond_1d

    return v2

    :cond_1d
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    iget-object p1, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1e

    return v2

    :cond_1e
    return v0
.end method

.method public final getActiveMediaSession()Lorg/mozilla/geckoview/MediaSession;
    .locals 1

    .line 394
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->activeMediaSession:Lorg/mozilla/geckoview/MediaSession;

    return-object v0
.end method

.method public final getAttemptedNativeIframes()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 390
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->attemptedNativeIframes:Ljava/util/Set;

    return-object v0
.end method

.method public final getAutoTapCount()I
    .locals 1

    .line 400
    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->autoTapCount:I

    return v0
.end method

.method public final getCanGoBack()Z
    .locals 1

    .line 383
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoBack:Z

    return v0
.end method

.method public final getCanGoForward()Z
    .locals 1

    .line 384
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoForward:Z

    return v0
.end method

.method public final getDetectedPlayerIframeHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 389
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public final getDetectedPlayerIframeUrl()Ljava/lang/String;
    .locals 1

    .line 388
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getGeckoView()Lorg/mozilla/geckoview/GeckoView;
    .locals 1

    .line 379
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    return-object v0
.end method

.method public final getHasLoadError()Z
    .locals 1

    .line 397
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->hasLoadError:Z

    return v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 378
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastCommittedLocationUrl()Ljava/lang/String;
    .locals 1

    .line 402
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastCommittedLocationUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastTapTarget()Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastTapTarget:Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;

    return-object v0
.end method

.method public final getManualDesktopOverrideForYouTube()Z
    .locals 1

    .line 392
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->manualDesktopOverrideForYouTube:Z

    return v0
.end method

.method public final getNativeMediaDurationSec()I
    .locals 1

    .line 395
    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->nativeMediaDurationSec:I

    return v0
.end method

.method public final getNeedsProcessRecovery()Z
    .locals 1

    .line 405
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->needsProcessRecovery:Z

    return v0
.end method

.method public final getPageSessionId()J
    .locals 2

    .line 401
    iget-wide v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->pageSessionId:J

    return-wide v0
.end method

.method public final getPosterUrl()Ljava/lang/String;
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->posterUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getSavedSessionState()Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    return-object v0
.end method

.method public final getScrollY()I
    .locals 1

    .line 385
    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->scrollY:I

    return v0
.end method

.method public final getSession()Lorg/mozilla/geckoview/GeckoSession;
    .locals 1

    .line 380
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->session:Lorg/mozilla/geckoview/GeckoSession;

    return-object v0
.end method

.method public final getSniffedSubtitles()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation

    .line 387
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final getSniffedVideos()Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            ">;"
        }
    .end annotation

    .line 386
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedVideos:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public final getStaleIframeUrlFromPreviousPage()Ljava/lang/String;
    .locals 1

    .line 404
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->staleIframeUrlFromPreviousPage:Ljava/lang/String;

    return-object v0
.end method

.method public final getStalePageUrlFromPreviousPage()Ljava/lang/String;
    .locals 1

    .line 403
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->stalePageUrlFromPreviousPage:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 382
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    .line 381
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 5

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoView;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->url:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoBack:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoForward:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->scrollY:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedVideos:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeUrl:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeHeaders:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->attemptedNativeIframes:Ljava/util/Set;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->manualDesktopOverrideForYouTube:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->posterUrl:Ljava/lang/String;

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->activeMediaSession:Lorg/mozilla/geckoview/MediaSession;

    if-nez v1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Lorg/mozilla/geckoview/MediaSession;->hashCode()I

    move-result v1

    :goto_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->nativeMediaDurationSec:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageLoading:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->hasLoadError:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageNavReady:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastTapTarget:Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;

    if-nez v1, :cond_3

    move v1, v2

    goto :goto_3

    :cond_3
    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;->hashCode()I

    move-result v1

    :goto_3
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->autoTapCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v3, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->pageSessionId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastCommittedLocationUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->stalePageUrlFromPreviousPage:Ljava/lang/String;

    if-nez v1, :cond_4

    move v1, v2

    goto :goto_4

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->stalePageUrlFromPreviousPage:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_4
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->staleIframeUrlFromPreviousPage:Ljava/lang/String;

    if-nez v1, :cond_5

    move v1, v2

    goto :goto_5

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->staleIframeUrlFromPreviousPage:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_5
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->needsProcessRecovery:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    if-nez v1, :cond_6

    goto :goto_6

    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->hashCode()I

    move-result v2

    :goto_6
    add-int/2addr v0, v2

    return v0
.end method

.method public final isDesktopMode()Z
    .locals 1

    .line 391
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode:Z

    return v0
.end method

.method public final isPageLoading()Z
    .locals 1

    .line 396
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageLoading:Z

    return v0
.end method

.method public final isPageNavReady()Z
    .locals 1

    .line 398
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageNavReady:Z

    return v0
.end method

.method public final setActiveMediaSession(Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 394
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->activeMediaSession:Lorg/mozilla/geckoview/MediaSession;

    return-void
.end method

.method public final setAutoTapCount(I)V
    .locals 0

    .line 400
    iput p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->autoTapCount:I

    return-void
.end method

.method public final setCanGoBack(Z)V
    .locals 0

    .line 383
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoBack:Z

    return-void
.end method

.method public final setCanGoForward(Z)V
    .locals 0

    .line 384
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoForward:Z

    return-void
.end method

.method public final setDesktopMode(Z)V
    .locals 0

    .line 391
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode:Z

    return-void
.end method

.method public final setDetectedPlayerIframeHeaders(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 389
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeHeaders:Ljava/util/Map;

    return-void
.end method

.method public final setDetectedPlayerIframeUrl(Ljava/lang/String;)V
    .locals 0

    .line 388
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeUrl:Ljava/lang/String;

    return-void
.end method

.method public final setHasLoadError(Z)V
    .locals 0

    .line 397
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->hasLoadError:Z

    return-void
.end method

.method public final setLastCommittedLocationUrl(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 402
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastCommittedLocationUrl:Ljava/lang/String;

    return-void
.end method

.method public final setLastTapTarget(Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;)V
    .locals 0

    .line 399
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastTapTarget:Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;

    return-void
.end method

.method public final setManualDesktopOverrideForYouTube(Z)V
    .locals 0

    .line 392
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->manualDesktopOverrideForYouTube:Z

    return-void
.end method

.method public final setNativeMediaDurationSec(I)V
    .locals 0

    .line 395
    iput p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->nativeMediaDurationSec:I

    return-void
.end method

.method public final setNeedsProcessRecovery(Z)V
    .locals 0

    .line 405
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->needsProcessRecovery:Z

    return-void
.end method

.method public final setPageLoading(Z)V
    .locals 0

    .line 396
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageLoading:Z

    return-void
.end method

.method public final setPageNavReady(Z)V
    .locals 0

    .line 398
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageNavReady:Z

    return-void
.end method

.method public final setPageSessionId(J)V
    .locals 0

    .line 401
    iput-wide p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->pageSessionId:J

    return-void
.end method

.method public final setPosterUrl(Ljava/lang/String;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->posterUrl:Ljava/lang/String;

    return-void
.end method

.method public final setSavedSessionState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 0

    .line 406
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    return-void
.end method

.method public final setScrollY(I)V
    .locals 0

    .line 385
    iput p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->scrollY:I

    return-void
.end method

.method public final setStaleIframeUrlFromPreviousPage(Ljava/lang/String;)V
    .locals 0

    .line 404
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->staleIframeUrlFromPreviousPage:Ljava/lang/String;

    return-void
.end method

.method public final setStalePageUrlFromPreviousPage(Ljava/lang/String;)V
    .locals 0

    .line 403
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->stalePageUrlFromPreviousPage:Ljava/lang/String;

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 382
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->title:Ljava/lang/String;

    return-void
.end method

.method public final setUrl(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 381
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->url:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 32

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->id:Ljava/lang/String;

    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->session:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->url:Ljava/lang/String;

    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->title:Ljava/lang/String;

    iget-boolean v6, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoBack:Z

    iget-boolean v7, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->canGoForward:Z

    iget v8, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->scrollY:I

    iget-object v9, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedVideos:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v10, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->sniffedSubtitles:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v11, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeUrl:Ljava/lang/String;

    iget-object v12, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->detectedPlayerIframeHeaders:Ljava/util/Map;

    iget-object v13, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->attemptedNativeIframes:Ljava/util/Set;

    iget-boolean v14, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isDesktopMode:Z

    iget-boolean v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->manualDesktopOverrideForYouTube:Z

    move/from16 v16, v15

    iget-object v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->posterUrl:Ljava/lang/String;

    move-object/from16 v17, v15

    iget-object v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->activeMediaSession:Lorg/mozilla/geckoview/MediaSession;

    move-object/from16 v18, v15

    iget v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->nativeMediaDurationSec:I

    move/from16 v19, v15

    iget-boolean v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageLoading:Z

    move/from16 v20, v15

    iget-boolean v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->hasLoadError:Z

    move/from16 v21, v15

    iget-boolean v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->isPageNavReady:Z

    move/from16 v22, v15

    iget-object v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastTapTarget:Lcom/gunes/tv/WebBrowserFragment$TapTargetCoords;

    move-object/from16 v23, v15

    iget v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->autoTapCount:I

    move/from16 v24, v14

    move/from16 v25, v15

    iget-wide v14, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->pageSessionId:J

    move-wide/from16 v26, v14

    iget-object v14, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->lastCommittedLocationUrl:Ljava/lang/String;

    iget-object v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->stalePageUrlFromPreviousPage:Ljava/lang/String;

    move-object/from16 v28, v15

    iget-object v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->staleIframeUrlFromPreviousPage:Ljava/lang/String;

    move-object/from16 v29, v15

    iget-boolean v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->needsProcessRecovery:Z

    move/from16 v30, v15

    iget-object v15, v0, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->savedSessionState:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v31, v15

    const-string v15, "BrowserTab(id="

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", geckoView="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", canGoBack="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", canGoForward="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", scrollY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sniffedVideos="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", sniffedSubtitles="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", detectedPlayerIframeUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", detectedPlayerIframeHeaders="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", attemptedNativeIframes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isDesktopMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", manualDesktopOverrideForYouTube="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", posterUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", activeMediaSession="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", nativeMediaDurationSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isPageLoading="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", hasLoadError="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isPageNavReady="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", lastTapTarget="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", autoTapCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v25

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", pageSessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v1, v26

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastCommittedLocationUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", stalePageUrlFromPreviousPage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", staleIframeUrlFromPreviousPage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", needsProcessRecovery="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", savedSessionState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
