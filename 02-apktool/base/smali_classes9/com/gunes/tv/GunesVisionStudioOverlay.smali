.class public final Lcom/gunes/tv/GunesVisionStudioOverlay;
.super Ljava/lang/Object;
.source "GunesVisionStudioOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;,
        Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGunesVisionStudioOverlay.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GunesVisionStudioOverlay.kt\ncom/gunes/tv/GunesVisionStudioOverlay\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1416:1\n1#2:1417\n1869#3,2:1418\n1869#3,2:1420\n1869#3,2:1422\n774#3:1424\n865#3,2:1425\n774#3:1427\n865#3,2:1428\n774#3:1430\n865#3,2:1431\n774#3:1433\n865#3,2:1434\n*S KotlinDebug\n*F\n+ 1 GunesVisionStudioOverlay.kt\ncom/gunes/tv/GunesVisionStudioOverlay\n*L\n910#1:1418,2\n912#1:1420,2\n914#1:1422,2\n823#1:1424\n823#1:1425,2\n824#1:1427\n824#1:1428,2\n827#1:1430\n827#1:1431,2\n831#1:1433\n831#1:1434,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00bb\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0008\u000c\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000e\n\u0002\u0008\u0018\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006*\u0001L\u0008\u0007\u0018\u00002\u00020\u0001:\u0004\u0087\u0001\u0088\u0001B{\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u000e\u0010\u0006\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00080\u0007\u0012\u000e\u0010\t\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\n0\u0007\u0012\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0007\u0012\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e\u0012\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u0007\u0012\u000e\u0008\u0002\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u0007\u0012\u000c\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u0007\u00a2\u0006\u0004\u0008\u0013\u0010\u0014J\u0006\u0010N\u001a\u00020HJ\u0006\u0010O\u001a\u00020HJ\u0006\u0010P\u001a\u00020HJ\u0006\u0010Q\u001a\u00020HJ\u0006\u0010R\u001a\u00020\u0010J\u0010\u0010S\u001a\u00020\u00102\u0008\u0008\u0002\u0010T\u001a\u00020HJ\u0006\u0010U\u001a\u00020HJ\u0016\u0010V\u001a\u00020H2\u0006\u0010W\u001a\u00020X2\u0006\u0010Y\u001a\u00020ZJ\u0006\u0010[\u001a\u00020\u0010J\u0008\u0010\\\u001a\u00020\u0010H\u0002J\u0010\u0010]\u001a\u00020\u00102\u0006\u0010^\u001a\u00020@H\u0002J\u0008\u0010_\u001a\u00020\u0010H\u0002J\u0018\u0010`\u001a\u00020\u00102\u0006\u0010a\u001a\u00020b2\u0006\u0010c\u001a\u00020XH\u0002J\u0008\u0010d\u001a\u00020\u0010H\u0002J\u0006\u0010e\u001a\u00020\u0010J\u0008\u0010f\u001a\u00020\u0010H\u0002J\u0008\u0010g\u001a\u00020\u0010H\u0002J\u0018\u0010h\u001a\u00020\u00102\u0006\u0010i\u001a\u00020#2\u0006\u0010j\u001a\u00020CH\u0002J\u0018\u0010k\u001a\u00020\u00102\u0006\u0010l\u001a\u00020C2\u0006\u0010m\u001a\u00020HH\u0002J\u0010\u0010n\u001a\u00020\u001c2\u0006\u0010^\u001a\u00020@H\u0002J \u0010o\u001a\u00020\u00102\u0006\u0010p\u001a\u00020\u001c2\u0006\u0010q\u001a\u00020H2\u0006\u0010m\u001a\u00020HH\u0002J\u001e\u0010r\u001a\u00020\u001e2\u0006\u0010s\u001a\u00020b2\u000c\u0010t\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u0007H\u0002J \u0010u\u001a\u00020\u001e2\u0006\u0010s\u001a\u00020b2\u0006\u0010a\u001a\u00020b2\u0006\u0010v\u001a\u00020bH\u0002J\u0018\u0010w\u001a\u00020\u00102\u0006\u0010l\u001a\u00020\u001e2\u0006\u0010x\u001a\u00020HH\u0002J\u0018\u0010y\u001a\u00020\u00102\u0006\u0010l\u001a\u00020\u001e2\u0006\u0010x\u001a\u00020HH\u0002JT\u0010z\u001a\u0014\u0012\u0004\u0012\u00020\u001c\u0012\u0004\u0012\u000204\u0012\u0004\u0012\u00020\u001e0{2\u0006\u0010|\u001a\u00020b2\u0006\u0010}\u001a\u00020X2\u0008\u0008\u0002\u0010~\u001a\u00020X2\u0008\u0008\u0002\u0010\u007f\u001a\u00020X2\u0014\u0010\u0080\u0001\u001a\u000f\u0012\u0004\u0012\u00020X\u0012\u0004\u0012\u00020\u00100\u0081\u0001H\u0002J\u0015\u0010\u0082\u0001\u001a\u00030\u0083\u00012\t\u0008\u0002\u0010\u0084\u0001\u001a\u00020XH\u0002J\u0012\u0010\u0085\u0001\u001a\u00020X2\u0007\u0010\u0086\u0001\u001a\u00020XH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\t\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\n0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0019\u001a\u00060\u001aR\u00020\u0000X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u000204X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000204X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00108\u001a\u000204X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u000204X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u000204X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R*\u0010>\u001a\u001e\u0012\u0004\u0012\u00020@\u0012\u0004\u0012\u00020\u001c0?j\u000e\u0012\u0004\u0012\u00020@\u0012\u0004\u0012\u00020\u001c`AX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010B\u001a\u0004\u0018\u00010CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010D\u001a\u0004\u0018\u00010CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010E\u001a\u0004\u0018\u00010CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010F\u001a\u0004\u0018\u00010CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010G\u001a\u00020HX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010I\u001a\u00020HX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020HX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010K\u001a\u00020LX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010M\u00a8\u0006\u0089\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/GunesVisionStudioOverlay;",
        "",
        "rootLayout",
        "Landroid/view/ViewGroup;",
        "playerView",
        "Landroidx/media3/ui/PlayerView;",
        "playerProvider",
        "Lkotlin/Function0;",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "activityProvider",
        "Landroid/app/Activity;",
        "contextStateProvider",
        "Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;",
        "ambilightController",
        "Lcom/gunes/tv/AmbilightCinemaController;",
        "onHidePlayerControlsRequested",
        "",
        "onDrawerClosed",
        "onStateChanged",
        "<init>",
        "(Landroid/view/ViewGroup;Landroidx/media3/ui/PlayerView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AmbilightCinemaController;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V",
        "ctx",
        "Landroid/content/Context;",
        "mainHandler",
        "Landroid/os/Handler;",
        "wipeInteractiveLayer",
        "Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;",
        "drawerContainer",
        "Landroid/widget/LinearLayout;",
        "tvTelemetryPill",
        "Landroid/widget/TextView;",
        "tvPresetSubtitle",
        "btnCloseDrawer",
        "presetCardsRow",
        "presetScroll",
        "Landroid/widget/HorizontalScrollView;",
        "boostersScroll",
        "actionsScroll",
        "btnWipeToggle",
        "btnLoupeToggle",
        "btnAmbilightToggle",
        "btnAfrToggle",
        "btnPinChannelToggle",
        "btnSlidersToggle",
        "floatingExitCompareBtn",
        "btnBoostMotion",
        "btnBoostHdr",
        "btnBoostCrystalHd",
        "btnBoostQuantumColor",
        "slidersSection",
        "wipeSliderRow",
        "seekWipePos",
        "Landroid/widget/SeekBar;",
        "tvWipePct",
        "seekTurf",
        "tvTurfVal",
        "seekSharp",
        "tvSharpVal",
        "seekClean",
        "tvCleanVal",
        "seekHdr",
        "tvHdrVal",
        "presetCardViews",
        "Ljava/util/LinkedHashMap;",
        "Lcom/gunes/tv/GunesVisionProEngine$Preset;",
        "Lkotlin/collections/LinkedHashMap;",
        "lastFocusedPresetView",
        "Landroid/view/View;",
        "lastFocusedBoosterView",
        "lastFocusedActionView",
        "lastFocusedDrawerView",
        "isDrawerOpen",
        "",
        "isSlidersExpanded",
        "suppressSliderCallbacks",
        "telemetryTicker",
        "com/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1",
        "Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;",
        "isStudioOpen",
        "isComparisonOverlayActive",
        "hasFocusInsideDrawer",
        "ensureFocusInsideDrawer",
        "showStudioDrawer",
        "hideStudioDrawer",
        "notifyClosed",
        "handleBackPress",
        "handleTvKeyWhenDrawerClosed",
        "keyCode",
        "",
        "event",
        "Landroid/view/KeyEvent;",
        "release",
        "ensureActivePresetBeforeCompare",
        "selectPresetFromUser",
        "preset",
        "seedSlidersFromCurrentParamsIfNotCustom",
        "onUserAdjustedCustomSlider",
        "prefKey",
        "",
        "pct",
        "applyCurrentContextToEngine",
        "syncAllUiStates",
        "refreshTelemetryAndBadges",
        "setupTvRemoteNavigation",
        "scrollChildIntoHorizontalCenter",
        "scrollView",
        "child",
        "applyTvFocusElevationAndScale",
        "view",
        "hasFocus",
        "createPresetCard",
        "stylePresetCard",
        "card",
        "isSelected",
        "createActionPill",
        "text",
        "onClick",
        "createBoosterPill",
        "toastOn",
        "styleBoosterPill",
        "isActive",
        "styleTogglePill",
        "createSliderRow",
        "Lkotlin/Triple;",
        "label",
        "initialProgress",
        "minPct",
        "maxPct",
        "onProgress",
        "Lkotlin/Function1;",
        "actionLayoutParams",
        "Landroid/widget/LinearLayout$LayoutParams;",
        "marginEndDp",
        "dp",
        "value",
        "PlaybackContextSnapshot",
        "WipeCurtainHudView",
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
.field private final actionsScroll:Landroid/widget/HorizontalScrollView;

.field private final activityProvider:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final ambilightController:Lcom/gunes/tv/AmbilightCinemaController;

.field private final boostersScroll:Landroid/widget/HorizontalScrollView;

.field private final btnAfrToggle:Landroid/widget/TextView;

.field private final btnAmbilightToggle:Landroid/widget/TextView;

.field private final btnBoostCrystalHd:Landroid/widget/TextView;

.field private final btnBoostHdr:Landroid/widget/TextView;

.field private final btnBoostMotion:Landroid/widget/TextView;

.field private final btnBoostQuantumColor:Landroid/widget/TextView;

.field private final btnCloseDrawer:Landroid/widget/TextView;

.field private final btnLoupeToggle:Landroid/widget/TextView;

.field private final btnPinChannelToggle:Landroid/widget/TextView;

.field private final btnSlidersToggle:Landroid/widget/TextView;

.field private final btnWipeToggle:Landroid/widget/TextView;

.field private final contextStateProvider:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;",
            ">;"
        }
    .end annotation
.end field

.field private final ctx:Landroid/content/Context;

.field private final drawerContainer:Landroid/widget/LinearLayout;

.field private final floatingExitCompareBtn:Landroid/widget/TextView;

.field private isDrawerOpen:Z

.field private isSlidersExpanded:Z

.field private lastFocusedActionView:Landroid/view/View;

.field private lastFocusedBoosterView:Landroid/view/View;

.field private lastFocusedDrawerView:Landroid/view/View;

.field private lastFocusedPresetView:Landroid/view/View;

.field private final mainHandler:Landroid/os/Handler;

.field private final onDrawerClosed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onHidePlayerControlsRequested:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onStateChanged:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final playerProvider:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/media3/exoplayer/ExoPlayer;",
            ">;"
        }
    .end annotation
.end field

.field private final playerView:Landroidx/media3/ui/PlayerView;

.field private final presetCardViews:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/gunes/tv/GunesVisionProEngine$Preset;",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation
.end field

.field private final presetCardsRow:Landroid/widget/LinearLayout;

.field private final presetScroll:Landroid/widget/HorizontalScrollView;

.field private final rootLayout:Landroid/view/ViewGroup;

.field private final seekClean:Landroid/widget/SeekBar;

.field private final seekHdr:Landroid/widget/SeekBar;

.field private final seekSharp:Landroid/widget/SeekBar;

.field private final seekTurf:Landroid/widget/SeekBar;

.field private final seekWipePos:Landroid/widget/SeekBar;

.field private final slidersSection:Landroid/widget/LinearLayout;

.field private suppressSliderCallbacks:Z

.field private final telemetryTicker:Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;

.field private final tvCleanVal:Landroid/widget/TextView;

.field private final tvHdrVal:Landroid/widget/TextView;

.field private final tvPresetSubtitle:Landroid/widget/TextView;

.field private final tvSharpVal:Landroid/widget/TextView;

.field private final tvTelemetryPill:Landroid/widget/TextView;

.field private final tvTurfVal:Landroid/widget/TextView;

.field private final tvWipePct:Landroid/widget/TextView;

.field private final wipeInteractiveLayer:Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;

.field private final wipeSliderRow:Landroid/widget/LinearLayout;


# direct methods
.method public static synthetic $r8$lambda$1TzZWmQanF-uCLIKXJpx-ETTOaY(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$11(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3iAw7biMj2kj37Bs0JN0F8MyNdw(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/widget/LinearLayout;Lcom/gunes/tv/GunesVisionProEngine$Preset;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createPresetCard$lambda$2(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/widget/LinearLayout;Lcom/gunes/tv/GunesVisionProEngine$Preset;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$3njhzD7z9n-X4t_qCJJd4dNoTRM(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$lambda$8$0(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$4RBRZpZ7gAkFOny2N-KYuyM5wHs(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$26(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6Igsipzv2wmVgK3V3XrK6tMyRlQ(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createBoosterPill$lambda$0$1(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6N96ilq-Wpw0I120NvLJHrCRzcc(Lcom/gunes/tv/GunesVisionStudioOverlay;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->showStudioDrawer$lambda$1(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8gXKWKNWxKJfDEI1inTlYQE7G4E(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$2(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BD9rq2lf3zUx9xrbWMdLmFAvAQE(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$35(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$DlnhxHusmn_oynGaqdD4HvLsuBk(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$28(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$EOKsY6_3N3Ziwa661EqkdgEwLxA(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->scrollChildIntoHorizontalCenter$lambda$0(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Kz0mxc80Nu8R2go2NXQtLPVnpTg(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$27(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$NkUkXWiJGuSLsnGEddU-JUS-Ink(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createBoosterPill$lambda$0$0(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$SleZmS7vO8EZIKwkA1WkqXS8-RQ(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$34(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UBdfsjlG4oBTlDWN9j4i4YJlC_U(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$23(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UV33SS_kufOvLKnwtzS7wXO_OEs(Lcom/gunes/tv/GunesVisionStudioOverlay;IILandroid/widget/TextView;Lkotlin/jvm/functions/Function1;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createSliderRow$lambda$3$1(Lcom/gunes/tv/GunesVisionStudioOverlay;IILandroid/widget/TextView;Lkotlin/jvm/functions/Function1;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$V6hoEqMAoahVreFYMA9Hk1fc0_A(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$lambda$3(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Vhrk2Uz8wHf5vBPG2EdY5pqIrGc(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$25(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WT2DS-ySDVHjBKg7Fq2mOXAU5LQ(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$24(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_0SjZMo1oeUmspBz05DJnvzswEM(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createSliderRow$lambda$3$0(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$bgXz_ceNIpUy99tOjIA5q9pK9ZM(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$33(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gdJlCP8Yb2ENzVjJ1Vi9OPSg8IA()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$0()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$h_x9KCz6sFr_-bZfxkGKCvgnktY(Lcom/gunes/tv/GunesVisionStudioOverlay;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->showStudioDrawer$lambda$0(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hv8LuPhj7ov0ts1d9JeElzf-86M(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$lambda$0(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jij-cfe1Km-JTe9_kKMjTLUJ7Hw(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;)Landroid/view/View$OnKeyListener;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$lambda$8(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;)Landroid/view/View$OnKeyListener;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$n6OcbBDVJwjOYnM9zhyhzqYrlK8(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createActionPill$lambda$0$0(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$prpG3ZYG8IWu11YxTjWAY-g3LIw(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$36(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rMRvvnL0Ha8zCdeo1emwZY5J770(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$lambda$2(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tdHBJOK7CZeyWybmoezP7kNzOqI(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$lambda$1(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uhjVlwtOyGbtgq9fCerAbi_LYtI(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->_init_$lambda$30(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vDaRvFDAyyIXIT_b0Ro7jQOrW6g(Lcom/gunes/tv/GunesVisionStudioOverlay;Lcom/gunes/tv/GunesVisionProEngine$Preset;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createPresetCard$lambda$3(Lcom/gunes/tv/GunesVisionStudioOverlay;Lcom/gunes/tv/GunesVisionProEngine$Preset;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vPe62L61oJi6BEq8HgZ58c_XMoY(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$lambda$4(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$weY8QTXzakfJZsE-D7Jqp4ouG8c(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createActionPill$lambda$0$1(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup;Landroidx/media3/ui/PlayerView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AmbilightCinemaController;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Landroidx/media3/ui/PlayerView;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroidx/media3/exoplayer/ExoPlayer;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroid/app/Activity;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;",
            ">;",
            "Lcom/gunes/tv/AmbilightCinemaController;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    const-string/jumbo v9, "rootLayout"

    invoke-static {v1, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "playerView"

    invoke-static {v2, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "playerProvider"

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "activityProvider"

    invoke-static {v4, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "contextStateProvider"

    invoke-static {v5, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "onHidePlayerControlsRequested"

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "onDrawerClosed"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "onStateChanged"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object v1, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    .line 46
    iput-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->playerView:Landroidx/media3/ui/PlayerView;

    .line 47
    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->playerProvider:Lkotlin/jvm/functions/Function0;

    .line 48
    iput-object v4, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->activityProvider:Lkotlin/jvm/functions/Function0;

    .line 49
    iput-object v5, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    move-object/from16 v3, p6

    .line 50
    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ambilightController:Lcom/gunes/tv/AmbilightCinemaController;

    .line 51
    iput-object v6, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onHidePlayerControlsRequested:Lkotlin/jvm/functions/Function0;

    .line 52
    iput-object v7, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onDrawerClosed:Lkotlin/jvm/functions/Function0;

    .line 53
    iput-object v8, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    .line 63
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    .line 64
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v4, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->mainHandler:Landroid/os/Handler;

    .line 104
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v4, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    .line 113
    new-instance v4, Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;

    invoke-direct {v4, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    iput-object v4, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->telemetryTicker:Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;

    .line 125
    new-instance v4, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;

    invoke-direct {v4, v0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/content/Context;)V

    const/16 v5, 0x8

    .line 126
    invoke-virtual {v4, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->setVisibility(I)V

    .line 125
    iput-object v4, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeInteractiveLayer:Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;

    .line 128
    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    .line 129
    new-instance v6, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v8, 0x1

    if-ltz v2, :cond_0

    .line 134
    check-cast v4, Landroid/view/View;

    add-int/2addr v2, v8

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v4, v2, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 136
    :cond_0
    check-cast v4, Landroid/view/View;

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    :goto_0
    new-instance v2, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const-string/jumbo v4, "\u2715 Kar\u015f\u0131la\u015ft\u0131rmay\u0131 Kapat"

    invoke-direct {v0, v4, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v2

    .line 146
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v4, 0x0

    .line 147
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 140
    iput-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->floatingExitCompareBtn:Landroid/widget/TextView;

    .line 150
    check-cast v2, Landroid/view/View;

    .line 151
    new-instance v6, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v9, 0x22

    .line 153
    invoke-direct {v0, v9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v9

    const/4 v10, -0x2

    .line 151
    invoke-direct {v6, v10, v9}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v9, 0xa

    .line 155
    invoke-virtual {v6, v9}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v11, 0x15

    .line 156
    invoke-virtual {v6, v11}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v11, 0x12

    .line 157
    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v12

    iput v12, v6, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 158
    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v11

    invoke-virtual {v6, v11}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginEnd(I)V

    .line 159
    sget-object v11, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 154
    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    .line 149
    invoke-virtual {v1, v2, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 164
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 165
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 166
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 167
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    const/high16 v2, 0x40000

    .line 168
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 169
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 170
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    const/16 v2, 0x10

    .line 171
    invoke-direct {v0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v6

    const/16 v11, 0xc

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v12

    invoke-direct {v0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v13

    const/16 v14, 0xe

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v14

    invoke-virtual {v1, v6, v12, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 172
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    .line 173
    sget-object v12, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 174
    const-string v13, "#F0070B14"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    const-string v14, "#D80F172A"

    invoke-static {v14}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v14

    filled-new-array {v13, v14}, [I

    move-result-object v13

    .line 172
    invoke-direct {v6, v12, v13}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v12, 0x14

    .line 177
    invoke-direct {v0, v12}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v13

    int-to-float v13, v13

    invoke-direct {v0, v12}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v14

    int-to-float v14, v14

    .line 178
    invoke-direct {v0, v12}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v15

    int-to-float v15, v15

    invoke-direct {v0, v12}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v12

    int-to-float v12, v12

    .line 179
    new-array v11, v5, [F

    aput v13, v11, v4

    aput v14, v11, v8

    const/4 v13, 0x2

    aput v15, v11, v13

    const/4 v14, 0x3

    aput v12, v11, v14

    const/4 v12, 0x4

    const/4 v15, 0x0

    aput v15, v11, v12

    const/16 v16, 0x5

    aput v15, v11, v16

    move/from16 p1, v12

    const/4 v12, 0x6

    aput v15, v11, v12

    move/from16 p2, v15

    const/4 v15, 0x7

    aput p2, v11, v15

    .line 176
    invoke-virtual {v6, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 181
    invoke-direct {v0, v8}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v11

    const-string v17, "#55F59E0B"

    move/from16 v18, v5

    invoke-static/range {v17 .. v17}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v6, v11, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 175
    check-cast v6, Landroid/graphics/drawable/Drawable;

    .line 172
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 163
    iput-object v1, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    .line 186
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 187
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 188
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 189
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 190
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 193
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 194
    const-string/jumbo v11, "\u2728 G\u00fcne\u015f Vision Pro"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41700000    # 15.0f

    .line 196
    invoke-virtual {v6, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 197
    invoke-virtual {v6}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v6, v11, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 199
    check-cast v6, Landroid/view/View;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move/from16 p2, v12

    .line 202
    invoke-direct {v0, v9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v11, Landroid/view/ViewGroup$LayoutParams;

    .line 199
    invoke-virtual {v5, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 205
    const-string v11, "S\u00fcper \u00c7\u00f6z\u00fcn\u00fcrl\u00fck Haz\u0131r"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    const-string v11, "#FBBF24"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41300000    # 11.0f

    .line 207
    invoke-virtual {v6, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 208
    invoke-virtual {v6}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v6, v12, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 209
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 210
    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 v12, 0x9

    .line 211
    invoke-direct {v0, v12}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v11

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v2

    invoke-direct {v0, v12}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v15

    move/from16 p6, v12

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v12

    invoke-virtual {v6, v11, v2, v15, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 212
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 213
    invoke-direct {v0, v9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v2, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 214
    const-string v11, "#33F59E0B"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v2, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 215
    invoke-direct {v0, v8}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v11

    const-string v12, "#66F59E0B"

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v2, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 212
    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 204
    iput-object v6, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvTelemetryPill:Landroid/widget/TextView;

    .line 218
    check-cast v6, Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 222
    invoke-direct {v0, v9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v12

    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    .line 218
    invoke-virtual {v5, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    new-instance v2, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const-string/jumbo v6, "\u2715 Gizle"

    invoke-direct {v0, v6, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    .line 227
    check-cast v2, Landroid/view/View;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x1e

    .line 229
    invoke-direct {v0, v12}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v12

    .line 227
    invoke-direct {v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    check-cast v5, Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 237
    const-string v5, ""

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    const-string v5, "#94A3B8"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41380000    # 11.5f

    .line 239
    invoke-virtual {v2, v13, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 240
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 241
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 242
    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v5

    const/4 v6, 0x7

    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v12

    invoke-virtual {v2, v4, v5, v4, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 236
    iput-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvPresetSubtitle:Landroid/widget/TextView;

    .line 244
    check-cast v2, Landroid/view/View;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 251
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 252
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setFocusable(Z)V

    .line 253
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setClipChildren(Z)V

    .line 254
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 250
    iput-object v1, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetScroll:Landroid/widget/HorizontalScrollView;

    .line 256
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 257
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 258
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 259
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 260
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 261
    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v2

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v5

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v6

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 256
    iput-object v1, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardsRow:Landroid/widget/LinearLayout;

    .line 264
    new-array v1, v9, [Lcom/gunes/tv/GunesVisionProEngine$Preset;

    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    aput-object v2, v1, v4

    .line 265
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->STADIUM_ULTRA:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    aput-object v2, v1, v8

    .line 266
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->CINEMA_OLED_HDR:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    aput-object v2, v1, v13

    .line 267
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->NIGHT_SHADOW_LIFT:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    aput-object v2, v1, v14

    .line 268
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->STUDIO_NEWS_CRYSTAL:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    aput-object v2, v1, p1

    .line 269
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->SD_RESTORATION:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    aput-object v2, v1, v16

    .line 270
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->DOCUMENTARY_VIVID:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    aput-object v2, v1, p2

    .line 271
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->ANIME_LINE_ART:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    const/4 v6, 0x7

    aput-object v2, v1, v6

    .line 272
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->CUSTOM_STUDIO:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    aput-object v2, v1, v18

    .line 273
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->OFF:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    aput-object v2, v1, p6

    .line 263
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 275
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;

    .line 276
    invoke-direct {v0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createPresetCard(Lcom/gunes/tv/GunesVisionProEngine$Preset;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 277
    iget-object v5, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    iget-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardsRow:Landroid/widget/LinearLayout;

    check-cast v3, Landroid/view/View;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x28

    .line 280
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v6

    .line 278
    invoke-direct {v5, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x7

    .line 281
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v9

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    .line 278
    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 283
    :cond_1
    iget-object v1, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetScroll:Landroid/widget/HorizontalScrollView;

    iget-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardsRow:Landroid/widget/LinearLayout;

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 284
    iget-object v1, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetScroll:Landroid/widget/HorizontalScrollView;

    check-cast v2, Landroid/view/View;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move/from16 v5, p2

    .line 287
    invoke-direct {v0, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    .line 284
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    new-instance v1, Landroid/widget/HorizontalScrollView;

    iget-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 291
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 292
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setFocusable(Z)V

    .line 293
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setClipChildren(Z)V

    .line 294
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 290
    iput-object v1, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->boostersScroll:Landroid/widget/HorizontalScrollView;

    .line 296
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 297
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 298
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 299
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 300
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 301
    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v5

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v9

    invoke-virtual {v2, v3, v5, v6, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 303
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 304
    const-string/jumbo v5, "\u26a1 Ekstra:"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 305
    const-string v5, "#6EE7B7"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41300000    # 11.0f

    .line 306
    invoke-virtual {v3, v13, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 307
    invoke-virtual {v3}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 308
    invoke-direct {v0, v13}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v5

    move/from16 v6, v18

    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v9

    invoke-virtual {v3, v5, v4, v9, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 310
    check-cast v3, Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 314
    const-string/jumbo v3, "vision_boost_motion_deblur"

    .line 315
    const-string/jumbo v5, "\ud83c\udfc3 Anti-Flu Hareket A\u00e7\u0131k: Kamera kayarken \u00e7im ve hareket bulan\u0131kl\u0131\u011f\u0131 kesiliyor!"

    .line 312
    const-string/jumbo v6, "\ud83c\udfc3 Anti-Flu Hareket"

    invoke-direct {v0, v6, v3, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createBoosterPill(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostMotion:Landroid/widget/TextView;

    .line 317
    check-cast v3, Landroid/view/View;

    const/4 v5, 0x0

    invoke-static {v0, v4, v8, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesVisionStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    const-string/jumbo v3, "vision_boost_hdr_tone"

    .line 322
    const-string/jumbo v6, "\u2600\ufe0f HDR10+ Dinamik Tonlama A\u00e7\u0131k: Derin siyah ve parlak \u0131\u015f\u0131k derinli\u011fi aktif!"

    .line 319
    const-string/jumbo v9, "\u2600\ufe0f HDR10+ I\u015f\u0131lt\u0131"

    invoke-direct {v0, v9, v3, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createBoosterPill(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostHdr:Landroid/widget/TextView;

    .line 324
    check-cast v3, Landroid/view/View;

    invoke-static {v0, v4, v8, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesVisionStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    const-string/jumbo v3, "vision_boost_crystal_hd"

    .line 329
    const-string/jumbo v6, "\ud83d\udc8e Kristal HD+ A\u00e7\u0131k: Sinema ve TV i\u00e7in ekstra 4K mikro-doku netli\u011fi aktif!"

    .line 326
    const-string/jumbo v9, "\ud83d\udc8e Kristal HD+"

    invoke-direct {v0, v9, v3, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createBoosterPill(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostCrystalHd:Landroid/widget/TextView;

    .line 331
    check-cast v3, Landroid/view/View;

    invoke-static {v0, v4, v8, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesVisionStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    const-string/jumbo v3, "vision_boost_quantum_color"

    .line 336
    const-string/jumbo v6, "\ud83c\udfa8 Quantum Canl\u0131 Renk A\u00e7\u0131k: Ten rengi korumal\u0131 zengin renk gam\u0131 aktif!"

    .line 333
    const-string/jumbo v9, "\ud83c\udfa8 Quantum Renk"

    invoke-direct {v0, v9, v3, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createBoosterPill(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostQuantumColor:Landroid/widget/TextView;

    .line 338
    check-cast v3, Landroid/view/View;

    invoke-direct {v0, v4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 341
    iget-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    check-cast v1, Landroid/view/View;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x6

    .line 344
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    .line 341
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    new-instance v1, Landroid/widget/HorizontalScrollView;

    iget-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 348
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 349
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setFocusable(Z)V

    .line 350
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setClipChildren(Z)V

    .line 351
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 347
    iput-object v1, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionsScroll:Landroid/widget/HorizontalScrollView;

    .line 353
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 354
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 355
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 356
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 357
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 358
    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v9

    invoke-direct {v0, v14}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v12

    invoke-virtual {v2, v3, v6, v9, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 361
    new-instance v3, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda9;

    invoke-direct {v3, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const-string/jumbo v6, "\ud83c\udf13 Canl\u0131 Perde (S\u00fcr\u00fckle)"

    invoke-direct {v0, v6, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnWipeToggle:Landroid/widget/TextView;

    .line 379
    check-cast v3, Landroid/view/View;

    invoke-static {v0, v4, v8, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesVisionStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 381
    new-instance v3, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda10;

    invoke-direct {v3, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const-string/jumbo v6, "\ud83d\udd0d 2.5\u00d7 B\u00fcy\u00fcte\u00e7"

    invoke-direct {v0, v6, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnLoupeToggle:Landroid/widget/TextView;

    .line 391
    check-cast v3, Landroid/view/View;

    invoke-static {v0, v4, v8, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesVisionStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 393
    new-instance v3, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda12;

    invoke-direct {v3, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const-string/jumbo v6, "\ud83c\udf08 Ambilight"

    invoke-direct {v0, v6, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnAmbilightToggle:Landroid/widget/TextView;

    .line 410
    check-cast v3, Landroid/view/View;

    invoke-static {v0, v4, v8, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesVisionStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    new-instance v3, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda13;

    invoke-direct {v3, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const-string/jumbo v6, "\ud83c\udf9e\ufe0f 50/24Hz Ak\u0131c\u0131l\u0131k"

    invoke-direct {v0, v6, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnAfrToggle:Landroid/widget/TextView;

    .line 423
    check-cast v3, Landroid/view/View;

    invoke-static {v0, v4, v8, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesVisionStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    new-instance v3, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda14;

    invoke-direct {v3, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const-string/jumbo v6, "\ud83d\udccc Kanala Sabitle"

    invoke-direct {v0, v6, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    .line 442
    check-cast v3, Landroid/view/View;

    invoke-static {v0, v4, v8, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesVisionStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    new-instance v3, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda15;

    invoke-direct {v3, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const-string/jumbo v5, "\ud83c\udf9a\ufe0f \u0130nce Ayar"

    invoke-direct {v0, v5, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnSlidersToggle:Landroid/widget/TextView;

    .line 448
    check-cast v3, Landroid/view/View;

    invoke-direct {v0, v4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 451
    iget-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    check-cast v1, Landroid/view/View;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 458
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x8

    .line 459
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 460
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v2

    invoke-virtual {v1, v4, v2, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 457
    iput-object v1, v0, Lcom/gunes/tv/GunesVisionStudioOverlay;->slidersSection:Landroid/widget/LinearLayout;

    .line 463
    new-instance v2, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda16;

    invoke-direct {v2, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda16;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const-string/jumbo v3, "\ud83c\udf13 Perde Konumu"

    const/16 v5, 0x32

    const/4 v6, 0x5

    const/16 v8, 0x5f

    move-object/from16 p1, v0

    move-object/from16 p6, v2

    move-object/from16 p2, v3

    move/from16 p3, v5

    move/from16 p4, v6

    move/from16 p5, v8

    invoke-direct/range {p1 .. p6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createSliderRow(Ljava/lang/String;IIILkotlin/jvm/functions/Function1;)Lkotlin/Triple;

    move-result-object v0

    move-object/from16 v2, p1

    .line 473
    invoke-virtual {v0}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iput-object v3, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeSliderRow:Landroid/widget/LinearLayout;

    .line 474
    invoke-virtual {v0}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/SeekBar;

    iput-object v5, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekWipePos:Landroid/widget/SeekBar;

    .line 475
    invoke-virtual {v0}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvWipePct:Landroid/widget/TextView;

    .line 476
    check-cast v3, Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 479
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 480
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 484
    sget-object v5, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v6, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    const-string/jumbo v8, "vision_custom_turf"

    const/16 v9, 0x41

    invoke-virtual {v5, v6, v8, v9}, Lcom/gunes/tv/PlayerSettingsManager;->getVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 482
    new-instance v6, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda17;

    invoke-direct {v6, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda17;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const/16 v8, 0xc

    const/4 v9, 0x0

    const-string/jumbo v12, "\ud83c\udf31 \u00c7im Dokusu"

    const/4 v13, 0x0

    const/4 v14, 0x0

    move/from16 p3, v5

    move-object/from16 p6, v6

    move/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p2, v12

    move/from16 p4, v13

    move/from16 p5, v14

    invoke-static/range {p1 .. p8}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createSliderRow$default(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;IIILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v2

    move-object/from16 v5, p1

    .line 487
    invoke-virtual {v2}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/SeekBar;

    iput-object v6, v5, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekTurf:Landroid/widget/SeekBar;

    .line 488
    invoke-virtual {v2}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v5, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvTurfVal:Landroid/widget/TextView;

    .line 492
    sget-object v6, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v8, v5, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    const-string/jumbo v9, "vision_custom_sharp"

    const/16 v12, 0x44

    invoke-virtual {v6, v8, v9, v12}, Lcom/gunes/tv/PlayerSettingsManager;->getVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    .line 490
    new-instance v8, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda5;

    invoke-direct {v8, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const/16 v9, 0xc

    const/4 v12, 0x0

    const-string/jumbo v13, "\ud83d\udd2a Netlik & SR"

    const/4 v15, 0x0

    move/from16 p3, v6

    move-object/from16 p6, v8

    move/from16 p7, v9

    move-object/from16 p8, v12

    move-object/from16 p2, v13

    move/from16 p4, v14

    move/from16 p5, v15

    invoke-static/range {p1 .. p8}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createSliderRow$default(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;IIILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v5

    move-object/from16 v6, p1

    .line 495
    invoke-virtual {v5}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/widget/SeekBar;

    iput-object v8, v6, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekSharp:Landroid/widget/SeekBar;

    .line 496
    invoke-virtual {v5}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    iput-object v8, v6, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvSharpVal:Landroid/widget/TextView;

    .line 500
    sget-object v8, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v9, v6, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    const-string/jumbo v12, "vision_custom_clean"

    const/16 v13, 0x3a

    invoke-virtual {v8, v9, v12, v13}, Lcom/gunes/tv/PlayerSettingsManager;->getVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v8

    .line 498
    new-instance v9, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda6;

    invoke-direct {v9, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const/16 v12, 0xc

    const/4 v13, 0x0

    const-string/jumbo v14, "\ud83e\uddf9 Blok/Parazit"

    const/16 v16, 0x0

    move/from16 p3, v8

    move-object/from16 p6, v9

    move/from16 p7, v12

    move-object/from16 p8, v13

    move-object/from16 p2, v14

    move/from16 p4, v15

    move/from16 p5, v16

    invoke-static/range {p1 .. p8}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createSliderRow$default(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;IIILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v6

    move-object/from16 v8, p1

    .line 503
    invoke-virtual {v6}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/widget/SeekBar;

    iput-object v9, v8, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekClean:Landroid/widget/SeekBar;

    .line 504
    invoke-virtual {v6}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    iput-object v9, v8, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvCleanVal:Landroid/widget/TextView;

    .line 508
    sget-object v9, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v12, v8, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    const-string/jumbo v13, "vision_custom_hdr"

    const/16 v14, 0x40

    invoke-virtual {v9, v12, v13, v14}, Lcom/gunes/tv/PlayerSettingsManager;->getVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v9

    .line 506
    new-instance v12, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda7;

    invoke-direct {v12, v8}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const/16 v13, 0xc

    const/4 v14, 0x0

    const-string/jumbo v15, "\ud83d\udda4 OLED HDR"

    const/16 v17, 0x0

    move/from16 p3, v9

    move-object/from16 p6, v12

    move/from16 p7, v13

    move-object/from16 p8, v14

    move-object/from16 p2, v15

    move/from16 p4, v16

    move/from16 p5, v17

    invoke-static/range {p1 .. p8}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createSliderRow$default(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;IIILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v8

    move-object/from16 v9, p1

    .line 511
    invoke-virtual {v8}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/widget/SeekBar;

    iput-object v12, v9, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekHdr:Landroid/widget/SeekBar;

    .line 512
    invoke-virtual {v8}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    iput-object v12, v9, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvHdrVal:Landroid/widget/TextView;

    .line 514
    invoke-virtual {v2}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v13, 0x8

    invoke-direct {v9, v13}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v14

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v13, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v12, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    invoke-virtual {v5}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    invoke-virtual {v6}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v6, 0x8

    invoke-direct {v9, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    invoke-virtual {v8}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 519
    check-cast v0, Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 520
    check-cast v3, Landroid/view/View;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    iget-object v0, v9, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    check-cast v1, Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 526
    invoke-direct {v9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation()V

    .line 528
    iget-object v0, v9, Lcom/gunes/tv/GunesVisionStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    .line 529
    iget-object v1, v9, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    check-cast v1, Landroid/view/View;

    .line 530
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v7, v10}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    .line 534
    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 535
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 533
    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    .line 528
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/ViewGroup;Landroidx/media3/ui/PlayerView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AmbilightCinemaController;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 11

    move/from16 v0, p10

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_0

    .line 52
    new-instance v0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda3;-><init>()V

    move-object v9, v0

    goto :goto_0

    :cond_0
    move-object/from16 v9, p8

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v10, p9

    .line 44
    invoke-direct/range {v1 .. v10}, Lcom/gunes/tv/GunesVisionStudioOverlay;-><init>(Landroid/view/ViewGroup;Landroidx/media3/ui/PlayerView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AmbilightCinemaController;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final _init_$lambda$0()Lkotlin/Unit;
    .locals 1

    .line 52
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final _init_$lambda$11(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 225
    invoke-static {p0, v2, v0, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesVisionStudioOverlay;ZILjava/lang/Object;)V

    .line 226
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$2(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 2

    .line 141
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesVisionProEngine;->setInteractiveWipeEnabled(Z)V

    .line 142
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesVisionProEngine;->setZoomLoupeEnabled(Z)V

    .line 143
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 144
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 145
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$23(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 3

    .line 362
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->ensureActivePresetBeforeCompare()V

    .line 363
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipeEnabled()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    .line 364
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/GunesVisionProEngine;->setInteractiveWipeEnabled(Z)V

    if-nez v0, :cond_1

    .line 366
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesVisionProEngine;->setZoomLoupeEnabled(Z)V

    .line 367
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipePosition()F

    move-result v0

    const v2, 0x3dcccccd    # 0.1f

    cmpg-float v2, v2, v0

    if-gtz v2, :cond_0

    const v2, 0x3f666666    # 0.9f

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    goto :goto_0

    .line 368
    :cond_0
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-virtual {v0, v2}, Lcom/gunes/tv/GunesVisionProEngine;->setInteractiveWipePosition(F)V

    .line 371
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    .line 372
    const-string/jumbo v2, "\ud83c\udf13 Alt\u0131n \u00e7izgiyi parma\u011f\u0131n\u0131zla veya Sol/Sa\u011f tu\u015flar\u0131yla s\u00fcr\u00fckleyin!"

    check-cast v2, Ljava/lang/CharSequence;

    .line 370
    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 374
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 376
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 377
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 378
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$24(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 3

    .line 382
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->ensureActivePresetBeforeCompare()V

    .line 383
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getZoomLoupeEnabled()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    .line 384
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/GunesVisionProEngine;->setZoomLoupeEnabled(Z)V

    if-nez v0, :cond_0

    .line 386
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesVisionProEngine;->setInteractiveWipeEnabled(Z)V

    .line 388
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 389
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 390
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$25(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 5

    .line 394
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionAmbilightEnabled(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    .line 395
    sget-object v2, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v2, v3, v1}, Lcom/gunes/tv/PlayerSettingsManager;->setVisionAmbilightEnabled(Landroid/content/Context;Z)V

    .line 396
    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ambilightController:Lcom/gunes/tv/AmbilightCinemaController;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v1}, Lcom/gunes/tv/AmbilightCinemaController;->setEnabled(Z)V

    .line 397
    :cond_0
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v1}, Landroidx/media3/ui/PlayerView;->getVideoSurfaceView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 398
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    if-lez v3, :cond_1

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v3

    if-lez v3, :cond_1

    .line 399
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getWidth()I

    move-result v4

    add-int/lit8 v4, v4, -0x8

    if-lt v3, v4, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v3

    add-int/lit8 v3, v3, -0x8

    if-lt v1, v3, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    if-eqz v0, :cond_2

    .line 402
    const-string v0, "Ambilight Kapat\u0131ld\u0131"

    goto :goto_1

    :cond_2
    if-eqz v1, :cond_3

    .line 403
    const-string/jumbo v0, "\ud83c\udf08 Ambilight A\u00e7\u0131k (Kenar bo\u015flu\u011fu i\u00e7in Dikey veya Orijinal/FIT moduna ge\u00e7in)"

    goto :goto_1

    .line 404
    :cond_3
    const-string/jumbo v0, "\ud83c\udf08 Sinema Ambilight A\u00e7\u0131k (Siyah ekran alanlar\u0131 canl\u0131 ayd\u0131nlat\u0131l\u0131yor)"

    .line 406
    :goto_1
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 407
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 408
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 409
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$26(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 9

    .line 413
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionAfrEnabled(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/lit8 v5, v0, 0x1

    .line 414
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v2, v5}, Lcom/gunes/tv/PlayerSettingsManager;->setVisionAfrEnabled(Landroid/content/Context;Z)V

    .line 415
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->playerProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v4, :cond_0

    .line 417
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->activityProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/app/Activity;

    const/16 v7, 0x8

    const/4 v8, 0x0

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lcom/gunes/tv/GunesVisionProEngine;->applyFrameRateMatching$default(Lcom/gunes/tv/GunesVisionProEngine;Landroid/app/Activity;Landroidx/media3/exoplayer/ExoPlayer;ZFILjava/lang/Object;)Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    move-result-object v0

    .line 418
    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;->getSummaryMessage()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 420
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 421
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 422
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$27(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 5

    .line 426
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;

    .line 427
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->isLive()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_4

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 428
    :cond_0
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/GunesVisionProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 430
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0, v3}, Lcom/gunes/tv/GunesVisionProEngine;->setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesVisionProEngine$Preset;)V

    .line 431
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    const-string v1, "Kanal \u00f6zel g\u00f6r\u00fcnt\u00fc haf\u0131zas\u0131 kald\u0131r\u0131ld\u0131"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 433
    :cond_1
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v1

    sget-object v4, Lcom/gunes/tv/GunesVisionProEngine$Preset;->OFF:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-eq v1, v4, :cond_2

    move-object v3, v1

    :cond_2
    if-nez v3, :cond_3

    .line 434
    sget-object v3, Lcom/gunes/tv/GunesVisionProEngine$Preset;->STADIUM_ULTRA:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    .line 435
    :cond_3
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0, v3}, Lcom/gunes/tv/GunesVisionProEngine;->setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesVisionProEngine$Preset;)V

    .line 436
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getShortChip()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\ud83d\udccc Bu kanal i\u00e7in \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' sabitlendi"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 438
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->applyCurrentContextToEngine()V

    .line 439
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 440
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 441
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 427
    :cond_4
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$28(Lcom/gunes/tv/GunesVisionStudioOverlay;)Lkotlin/Unit;
    .locals 1

    .line 445
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isSlidersExpanded:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isSlidersExpanded:Z

    .line 446
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 447
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$30(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;
    .locals 3

    .line 469
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    const v1, 0x3d4ccccd    # 0.05f

    const v2, 0x3f733333    # 0.95f

    invoke-static {p1, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/gunes/tv/GunesVisionProEngine;->setInteractiveWipePosition(F)V

    .line 470
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeInteractiveLayer:Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;

    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->invalidate()V

    .line 471
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$33(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;
    .locals 1

    .line 485
    const-string/jumbo v0, "vision_custom_turf"

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->onUserAdjustedCustomSlider(Ljava/lang/String;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$34(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;
    .locals 1

    .line 493
    const-string/jumbo v0, "vision_custom_sharp"

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->onUserAdjustedCustomSlider(Ljava/lang/String;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$35(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;
    .locals 1

    .line 501
    const-string/jumbo v0, "vision_custom_clean"

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->onUserAdjustedCustomSlider(Ljava/lang/String;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$36(Lcom/gunes/tv/GunesVisionStudioOverlay;I)Lkotlin/Unit;
    .locals 1

    .line 509
    const-string/jumbo v0, "vision_custom_hdr"

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->onUserAdjustedCustomSlider(Ljava/lang/String;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$dp(Lcom/gunes/tv/GunesVisionStudioOverlay;I)I
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getDrawerContainer$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/widget/LinearLayout;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static final synthetic access$getMainHandler$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/os/Handler;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getPlayerView$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroidx/media3/ui/PlayerView;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->playerView:Landroidx/media3/ui/PlayerView;

    return-object p0
.end method

.method public static final synthetic access$getSeekWipePos$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/widget/SeekBar;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekWipePos:Landroid/widget/SeekBar;

    return-object p0
.end method

.method public static final synthetic access$getTvWipePct$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/widget/TextView;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvWipePct:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$getWipeSliderRow$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Landroid/widget/LinearLayout;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeSliderRow:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static final synthetic access$isDrawerOpen$p(Lcom/gunes/tv/GunesVisionStudioOverlay;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    return p0
.end method

.method public static final synthetic access$refreshTelemetryAndBadges(Lcom/gunes/tv/GunesVisionStudioOverlay;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->refreshTelemetryAndBadges()V

    return-void
.end method

.method private final actionLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1233
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x20

    .line 1235
    invoke-direct {p0, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v1

    const/4 v2, -0x2

    .line 1233
    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1237
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    return-object v0
.end method

.method static synthetic actionLayoutParams$default(Lcom/gunes/tv/GunesVisionStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x6

    .line 1232
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method private final applyCurrentContextToEngine()V
    .locals 9

    .line 732
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;

    .line 733
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    .line 734
    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    .line 735
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->playerProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/exoplayer/ExoPlayer;

    .line 736
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->isLive()Z

    move-result v4

    .line 737
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v5

    .line 738
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getTitle()Ljava/lang/String;

    move-result-object v6

    .line 739
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getCategory()Ljava/lang/String;

    move-result-object v7

    .line 740
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->activityProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/app/Activity;

    .line 733
    invoke-virtual/range {v1 .. v8}, Lcom/gunes/tv/GunesVisionProEngine;->syncAndApply(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    return-void
.end method

.method private final applyTvFocusElevationAndScale(Landroid/view/View;Z)V
    .locals 3

    if-eqz p2, :cond_0

    const v0, 0x3f87ae14    # 1.06f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 927
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 928
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 929
    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 930
    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x6e

    .line 931
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 932
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    if-eqz p2, :cond_1

    const/4 p2, 0x6

    .line 933
    invoke-direct {p0, p2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result p2

    int-to-float p2, p2

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {p1, p2}, Landroid/view/View;->setElevation(F)V

    return-void
.end method

.method private final createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)",
            "Landroid/widget/TextView;"
        }
    .end annotation

    .line 997
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 998
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 999
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1000
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    const/16 v1, 0x11

    .line 1001
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, -0x1

    .line 1002
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x2

    const/high16 v2, 0x41380000    # 11.5f

    .line 1003
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1004
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p1, 0xb

    .line 1005
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v1

    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1006
    new-instance p1, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda23;

    invoke-direct {p1, p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1020
    new-instance p1, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda24;

    invoke-direct {p1, p2}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda24;-><init>(Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 1021
    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    return-object v0
.end method

.method private static final createActionPill$lambda$0$0(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/view/View;Z)V
    .locals 1

    if-eqz p2, :cond_0

    .line 1007
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->floatingExitCompareBtn:Landroid/widget/TextView;

    if-eq p1, v0, :cond_0

    .line 1008
    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    .line 1009
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    if-eq p1, v0, :cond_0

    .line 1010
    iput-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedActionView:Landroid/view/View;

    .line 1011
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->actionsScroll:Landroid/widget/HorizontalScrollView;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->scrollChildIntoHorizontalCenter(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    .line 1014
    :cond_0
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->applyTvFocusElevationAndScale(Landroid/view/View;Z)V

    .line 1015
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 1016
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    if-ne p1, p2, :cond_1

    .line 1017
    check-cast p1, Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    :cond_1
    return-void
.end method

.method private static final createActionPill$lambda$0$1(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V
    .locals 0

    .line 1020
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final createBoosterPill(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 1026
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1027
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 1028
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1029
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    const/16 v1, 0x11

    .line 1030
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, -0x1

    .line 1031
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x2

    const/high16 v2, 0x41380000    # 11.5f

    .line 1032
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1033
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p1, 0xb

    .line 1034
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v1

    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1035
    new-instance p1, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda18;

    invoke-direct {p1, p0, p2}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda18;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1044
    new-instance p1, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda19;

    invoke-direct {p1, p0, p2, p3}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda19;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 1054
    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    return-object v0
.end method

.method private static final createBoosterPill$lambda$0$0(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;Landroid/view/View;Z)V
    .locals 1

    if-eqz p3, :cond_0

    .line 1037
    iput-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedBoosterView:Landroid/view/View;

    .line 1038
    iput-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    .line 1039
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->boostersScroll:Landroid/widget/HorizontalScrollView;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v0, p2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->scrollChildIntoHorizontalCenter(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    .line 1041
    :cond_0
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p2, p3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->applyTvFocusElevationAndScale(Landroid/view/View;Z)V

    .line 1042
    check-cast p2, Landroid/widget/TextView;

    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {p3, v0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    return-void
.end method

.method private static final createBoosterPill$lambda$0$1(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 3

    .line 1045
    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {p3, v0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p3

    xor-int/lit8 v0, p3, 0x1

    .line 1046
    sget-object v1, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v2, p1, v0}, Lcom/gunes/tv/PlayerSettingsManager;->setVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 1047
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->applyCurrentContextToEngine()V

    if-nez p3, :cond_0

    .line 1049
    iget-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    check-cast p2, Ljava/lang/CharSequence;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1051
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 1052
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final createPresetCard(Lcom/gunes/tv/GunesVisionProEngine$Preset;)Landroid/widget/LinearLayout;
    .locals 7

    .line 937
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 938
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 939
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x1

    .line 940
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 941
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    const/16 v3, 0xc

    .line 942
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v4

    const/4 v5, 0x6

    invoke-direct {p0, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v0, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 944
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 945
    invoke-virtual {p1}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getShortChip()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, -0x1

    .line 946
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x2

    const/high16 v5, 0x41480000    # 12.5f

    .line 947
    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 948
    invoke-virtual {v3}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 950
    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 951
    new-instance v2, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda30;

    invoke-direct {v2, p0, v0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda30;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/widget/LinearLayout;Lcom/gunes/tv/GunesVisionProEngine$Preset;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 960
    new-instance v2, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda31;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda31;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;Lcom/gunes/tv/GunesVisionProEngine$Preset;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 963
    invoke-direct {p0, v0, v1, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->stylePresetCard(Landroid/widget/LinearLayout;ZZ)V

    return-object v0
.end method

.method private static final createPresetCard$lambda$2(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/widget/LinearLayout;Lcom/gunes/tv/GunesVisionProEngine$Preset;Landroid/view/View;Z)V
    .locals 1

    if-eqz p4, :cond_0

    .line 953
    move-object p3, p1

    check-cast p3, Landroid/view/View;

    iput-object p3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedPresetView:Landroid/view/View;

    .line 954
    iput-object p3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    .line 955
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetScroll:Landroid/widget/HorizontalScrollView;

    invoke-direct {p0, v0, p3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->scrollChildIntoHorizontalCenter(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    .line 957
    :cond_0
    move-object p3, p1

    check-cast p3, Landroid/view/View;

    invoke-direct {p0, p3, p4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->applyTvFocusElevationAndScale(Landroid/view/View;Z)V

    .line 958
    sget-object p3, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {p3}, Lcom/gunes/tv/GunesVisionProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object p3

    if-ne p2, p3, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    invoke-direct {p0, p1, p2, p4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->stylePresetCard(Landroid/widget/LinearLayout;ZZ)V

    return-void
.end method

.method private static final createPresetCard$lambda$3(Lcom/gunes/tv/GunesVisionStudioOverlay;Lcom/gunes/tv/GunesVisionProEngine$Preset;Landroid/view/View;)V
    .locals 0

    .line 961
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->selectPresetFromUser(Lcom/gunes/tv/GunesVisionProEngine$Preset;)V

    return-void
.end method

.method private final createSliderRow(Ljava/lang/String;IIILkotlin/jvm/functions/Function1;)Lkotlin/Triple;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "III",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)",
            "Lkotlin/Triple<",
            "Landroid/widget/LinearLayout;",
            "Landroid/widget/SeekBar;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation

    .line 1113
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    .line 1114
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    .line 1115
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v0, 0x6

    .line 1116
    invoke-direct {p0, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v2

    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v0

    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    invoke-virtual {v6, v2, v4, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1117
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v2, 0x8

    .line 1118
    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1119
    invoke-virtual {v0, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1117
    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1122
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1123
    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1124
    const-string v2, "#CBD5E1"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    .line 1125
    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v4, 0x1

    .line 1126
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1127
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1129
    move-object v5, v0

    check-cast v5, Landroid/view/View;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x62

    invoke-direct {p0, v9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v9

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v6, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1131
    new-instance v5, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1132
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "%"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1133
    const-string v8, "#FBBF24"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1134
    invoke-virtual {v5, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1135
    invoke-virtual {v5}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v5, v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const v2, 0x800005

    .line 1136
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1139
    new-instance v8, Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v8, v2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x64

    .line 1140
    invoke-virtual {v8, v2}, Landroid/widget/SeekBar;->setMax(I)V

    const/4 v2, 0x5

    .line 1141
    invoke-virtual {v8, v2}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    .line 1142
    invoke-static/range {p2 .. p4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    invoke-virtual {v8, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1143
    invoke-virtual {v8, v4}, Landroid/widget/SeekBar;->setFocusable(Z)V

    .line 1144
    new-instance v2, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0, v0, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda28;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    invoke-virtual {v8, v2}, Landroid/widget/SeekBar;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1158
    new-instance v0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;

    move-object v1, p0

    move v2, p3

    move v3, p4

    move-object v4, v5

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda29;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;IILandroid/widget/TextView;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v8, v0}, Landroid/widget/SeekBar;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1215
    new-instance v0, Lcom/gunes/tv/GunesVisionStudioOverlay$createSliderRow$seek$1$3;

    invoke-direct {v0, p3, p4, v4, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay$createSliderRow$seek$1$3;-><init>(IILandroid/widget/TextView;Lkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v8, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1227
    move-object v0, v8

    check-cast v0, Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v7, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v6, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1228
    move-object v5, v4

    check-cast v5, Landroid/view/View;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x24

    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v2

    invoke-direct {v0, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v6, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1229
    new-instance v0, Lkotlin/Triple;

    invoke-direct {v0, v6, v8, v4}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method static synthetic createSliderRow$default(Lcom/gunes/tv/GunesVisionStudioOverlay;Ljava/lang/String;IIILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Triple;
    .locals 6

    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_0

    const/4 p3, 0x0

    :cond_0
    move v3, p3

    and-int/lit8 p3, p6, 0x8

    if-eqz p3, :cond_1

    const/16 p4, 0x64

    :cond_1
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, p4

    move-object v5, p5

    .line 1106
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->createSliderRow(Ljava/lang/String;IIILkotlin/jvm/functions/Function1;)Lkotlin/Triple;

    move-result-object p0

    return-object p0
.end method

.method private static final createSliderRow$lambda$3$0(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/view/View;Z)V
    .locals 1

    if-eqz p4, :cond_0

    .line 1146
    iput-object p3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    :cond_0
    const/4 p3, -0x1

    if-eqz p4, :cond_1

    move v0, p3

    goto :goto_0

    .line 1148
    :cond_1
    const-string v0, "#CBD5E1"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x0

    .line 1149
    invoke-virtual {p1, v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1150
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v0, 0x8

    .line 1151
    invoke-direct {p0, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p4, :cond_2

    .line 1152
    const-string v0, "#33F59E0B"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p4, :cond_3

    const/4 p4, 0x2

    .line 1154
    invoke-direct {p0, p4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result p0

    invoke-virtual {p1, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1150
    :cond_3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static final createSliderRow$lambda$3$1(Lcom/gunes/tv/GunesVisionStudioOverlay;IILandroid/widget/TextView;Lkotlin/jvm/functions/Function1;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4

    .line 1159
    const-string v0, "null cannot be cast to non-null type android.widget.SeekBar"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p5, Landroid/widget/SeekBar;

    const/16 v0, 0x6f

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p6, v0, :cond_1

    .line 1161
    invoke-virtual {p7}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    invoke-static {p0, v2, v3, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesVisionStudioOverlay;ZILjava/lang/Object;)V

    :cond_0
    return v3

    :cond_1
    packed-switch p6, :pswitch_data_0

    return v2

    .line 1166
    :pswitch_0
    invoke-virtual {p7}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_3

    const/16 p0, 0x16

    if-ne p6, p0, :cond_2

    const/4 p0, 0x5

    goto :goto_0

    :cond_2
    const/4 p0, -0x5

    .line 1168
    :goto_0
    invoke-virtual {p5}, Landroid/widget/SeekBar;->getProgress()I

    move-result p6

    add-int/2addr p6, p0

    invoke-static {p6, p1, p2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    .line 1169
    invoke-virtual {p5}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    if-eq p0, p1, :cond_3

    .line 1170
    invoke-virtual {p5, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1171
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "%"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1172
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p4, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return v3

    .line 1197
    :pswitch_1
    invoke-virtual {p7}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_5

    .line 1198
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object p1

    .line 1199
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeSliderRow:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p2

    if-nez p2, :cond_4

    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekWipePos:Landroid/widget/SeekBar;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1200
    :cond_4
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekTurf:Landroid/widget/SeekBar;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1201
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekSharp:Landroid/widget/SeekBar;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1202
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekClean:Landroid/widget/SeekBar;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1203
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekHdr:Landroid/widget/SeekBar;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1198
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 1205
    invoke-interface {p0, p5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_5

    .line 1206
    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result p2

    if-ge p1, p2, :cond_5

    add-int/2addr p1, v3

    .line 1207
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->requestFocus()Z

    :cond_5
    return v3

    .line 1178
    :pswitch_2
    invoke-virtual {p7}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_b

    .line 1179
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object p1

    .line 1180
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeSliderRow:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p2

    if-nez p2, :cond_6

    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekWipePos:Landroid/widget/SeekBar;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1181
    :cond_6
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekTurf:Landroid/widget/SeekBar;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1182
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekSharp:Landroid/widget/SeekBar;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1183
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekClean:Landroid/widget/SeekBar;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1184
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekHdr:Landroid/widget/SeekBar;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1179
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 1186
    invoke-interface {p1, p5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p2

    if-lez p2, :cond_7

    sub-int/2addr p2, v3

    .line 1188
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->requestFocus()Z

    goto :goto_1

    .line 1190
    :cond_7
    iget-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedActionView:Landroid/view/View;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p2

    if-nez p2, :cond_8

    move-object v1, p1

    :cond_8
    if-nez v1, :cond_a

    :cond_9
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnSlidersToggle:Landroid/widget/TextView;

    move-object v1, p0

    check-cast v1, Landroid/view/View;

    .line 1191
    :cond_a
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    :cond_b
    :goto_1
    return v3

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private final dp(I)I
    .locals 2

    int-to-float p1, p1

    .line 1245
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    .line 1242
    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private final ensureActivePresetBeforeCompare()V
    .locals 1

    .line 655
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->isProcessingActive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 656
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;

    .line 657
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->isLive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 658
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    goto :goto_0

    .line 660
    :cond_0
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$Preset;->CINEMA_OLED_HDR:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    .line 662
    :goto_0
    invoke-direct {p0, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->selectPresetFromUser(Lcom/gunes/tv/GunesVisionProEngine$Preset;)V

    :cond_1
    return-void
.end method

.method public static synthetic hideStudioDrawer$default(Lcom/gunes/tv/GunesVisionStudioOverlay;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    .line 601
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->hideStudioDrawer(Z)V

    return-void
.end method

.method private final onUserAdjustedCustomSlider(Ljava/lang/String;I)V
    .locals 4

    .line 710
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->suppressSliderCallbacks:Z

    if-eqz v0, :cond_0

    return-void

    .line 712
    :cond_0
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->CUSTOM_STUDIO:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-eq v0, v1, :cond_2

    .line 713
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekTurf:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    const-string/jumbo v3, "vision_custom_turf"

    invoke-virtual {v0, v1, v3, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 714
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekSharp:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    const-string/jumbo v3, "vision_custom_sharp"

    invoke-virtual {v0, v1, v3, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 715
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekClean:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    const-string/jumbo v3, "vision_custom_clean"

    invoke-virtual {v0, v1, v3, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 716
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekHdr:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    const-string/jumbo v3, "vision_custom_hdr"

    invoke-virtual {v0, v1, v3, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 717
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->CUSTOM_STUDIO:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setVisionProMode(Landroid/content/Context;Ljava/lang/String;)V

    .line 718
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;

    .line 719
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->isLive()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_2

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 720
    :cond_1
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/GunesVisionProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 722
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lcom/gunes/tv/GunesVisionProEngine$Preset;->CUSTOM_STUDIO:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    invoke-virtual {v1, v2, v0, v3}, Lcom/gunes/tv/GunesVisionProEngine;->setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesVisionProEngine$Preset;)V

    .line 725
    :cond_2
    :goto_0
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v1, p1, p2}, Lcom/gunes/tv/PlayerSettingsManager;->setVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 726
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->applyCurrentContextToEngine()V

    .line 727
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 728
    iget-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final refreshTelemetryAndBadges()V
    .locals 9

    .line 792
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesVisionProEngine;->snapshotTelemetry(Landroid/content/Context;)Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;

    move-result-object v0

    .line 793
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;->getResolvedAutoPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v1

    .line 794
    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvPresetSubtitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;->getSelectedPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v3

    sget-object v4, Lcom/gunes/tv/GunesVisionProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-ne v3, v4, :cond_0

    .line 795
    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getSubtitle()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\ud83e\udd16 AI Sahne Alg\u0131lad\u0131: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2014 "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_0

    .line 797
    :cond_0
    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getSubtitle()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    .line 794
    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 801
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;->getAmbilightActive()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;->getSourceHeight()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;->getSourceHeight()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "p + \ud83c\udf08 Ambilight"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 802
    :cond_1
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;->getSourceHeight()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;->getSourceHeight()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "p 60FPS H\u0131zl\u0131 Hat"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 803
    :cond_2
    const-string v2, "60FPS GPU Haz\u0131r"

    .line 805
    :goto_1
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;->getActiveBoosters()Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;->getActiveCount()I

    move-result v3

    .line 806
    const-string v4, ""

    if-lez v3, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, " +"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u26a1"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_3
    move-object v5, v4

    .line 808
    :goto_2
    sget-object v6, Lcom/gunes/tv/GunesVisionProEngine$Preset;->OFF:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-ne v1, v6, :cond_4

    if-lez v3, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "Ekstra ("

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u26a1)"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    .line 809
    :cond_4
    sget-object v3, Lcom/gunes/tv/GunesVisionProEngine$Preset;->OFF:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-ne v1, v3, :cond_5

    const-string v1, "Kapal\u0131"

    goto :goto_3

    .line 810
    :cond_5
    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getShortChip()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 812
    :goto_3
    sget-object v3, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v3}, Lcom/gunes/tv/GunesVisionProEngine;->getRenderedShaderFrames()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-lez v3, :cond_7

    sget-object v3, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v3}, Lcom/gunes/tv/GunesVisionProEngine;->isProcessingActive()Z

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;->getAmbilightActive()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 813
    :cond_6
    const-string/jumbo v4, "\ud83d\udfe2 "

    .line 815
    :cond_7
    sget-object v3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;->getAvgGpuRenderMs()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v5, 0x1

    invoke-static {v0, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v5, "%.1f ms"

    invoke-static {v3, v5, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "format(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 816
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2022 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2022 GPU "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 817
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvTelemetryPill:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 818
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvTelemetryPill:Landroid/widget/TextView;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    return-void
.end method

.method private final scrollChildIntoHorizontalCenter(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V
    .locals 1

    .line 918
    new-instance v0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda20;

    invoke-direct {v0, p1, p2}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda20;-><init>(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final scrollChildIntoHorizontalCenter$lambda$0(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V
    .locals 1

    .line 919
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    .line 920
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    add-int/2addr v0, p1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    sub-int/2addr v0, p1

    const/4 p1, 0x0

    .line 921
    invoke-static {v0, p1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    invoke-virtual {p0, v0, p1}, Landroid/widget/HorizontalScrollView;->smoothScrollTo(II)V

    return-void
.end method

.method private final seedSlidersFromCurrentParamsIfNotCustom()V
    .locals 8

    const-string v0, "%"

    .line 688
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v1

    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;->CUSTOM_STUDIO:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-ne v1, v2, :cond_0

    return-void

    .line 689
    :cond_0
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine;->getActiveParams()Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    move-result-object v1

    const/4 v2, 0x1

    .line 690
    iput-boolean v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->suppressSliderCallbacks:Z

    const/4 v2, 0x0

    .line 692
    :try_start_0
    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getTurfClarity()F

    move-result v3

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v3

    const/16 v5, 0x64

    invoke-static {v3, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    .line 693
    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getSuperResSharpness()F

    move-result v6

    mul-float/2addr v6, v4

    invoke-static {v6}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v6

    invoke-static {v6, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    .line 694
    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getDenoiseDeband()F

    move-result v7

    mul-float/2addr v7, v4

    invoke-static {v7}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v7

    invoke-static {v7, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    .line 695
    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getContrastHdr()F

    move-result v1

    mul-float/2addr v1, v4

    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    invoke-static {v1, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    .line 696
    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekTurf:Landroid/widget/SeekBar;

    invoke-virtual {v4, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 697
    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvTurfVal:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 698
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekSharp:Landroid/widget/SeekBar;

    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 699
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvSharpVal:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 700
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekClean:Landroid/widget/SeekBar;

    invoke-virtual {v3, v7}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 701
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvCleanVal:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 702
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekHdr:Landroid/widget/SeekBar;

    invoke-virtual {v3, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 703
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvHdrVal:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 705
    iput-boolean v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->suppressSliderCallbacks:Z

    return-void

    :catchall_0
    move-exception v0

    iput-boolean v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->suppressSliderCallbacks:Z

    throw v0
.end method

.method private final selectPresetFromUser(Lcom/gunes/tv/GunesVisionProEngine$Preset;)V
    .locals 4

    .line 667
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;

    .line 668
    sget-object v1, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/PlayerSettingsManager;->setVisionProMode(Landroid/content/Context;Ljava/lang/String;)V

    .line 670
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->isLive()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_2

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 671
    :cond_0
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/GunesVisionProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 673
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->OFF:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-ne p1, v1, :cond_1

    .line 674
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Lcom/gunes/tv/GunesVisionProEngine;->setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesVisionProEngine$Preset;)V

    goto :goto_0

    .line 676
    :cond_1
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0, p1}, Lcom/gunes/tv/GunesVisionProEngine;->setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesVisionProEngine$Preset;)V

    .line 679
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->applyCurrentContextToEngine()V

    .line 680
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$Preset;->CUSTOM_STUDIO:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-eq p1, v0, :cond_3

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$Preset;->OFF:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-eq p1, v0, :cond_3

    .line 681
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->seedSlidersFromCurrentParamsIfNotCustom()V

    .line 683
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 684
    iget-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final setupTvRemoteNavigation()V
    .locals 13

    .line 823
    new-instance v0, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    .line 824
    new-instance v4, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda11;

    invoke-direct {v4, p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    .line 825
    new-instance v5, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda22;

    invoke-direct {v5, p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda22;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    .line 829
    new-instance v6, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda25;

    invoke-direct {v6, p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    .line 833
    new-instance v3, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda26;

    invoke-direct {v3, p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda26;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    .line 860
    new-instance v1, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda27;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda27;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .line 909
    iget-object v3, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View$OnKeyListener;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 910
    iget-object v0, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v3, "<get-values>(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 1418
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    const/4 v7, 0x1

    .line 910
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7, v4}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View$OnKeyListener;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    goto :goto_0

    .line 911
    :cond_0
    iget-object v0, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostMotion:Landroid/widget/TextView;

    iget-object v3, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostHdr:Landroid/widget/TextView;

    iget-object v4, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostCrystalHd:Landroid/widget/TextView;

    iget-object v7, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostQuantumColor:Landroid/widget/TextView;

    filled-new-array {v0, v3, v4, v7}, [Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1420
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const/4 v4, 0x2

    .line 912
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v5}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View$OnKeyListener;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    goto :goto_1

    .line 913
    :cond_1
    iget-object v7, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnWipeToggle:Landroid/widget/TextView;

    iget-object v8, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnLoupeToggle:Landroid/widget/TextView;

    iget-object v9, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnAmbilightToggle:Landroid/widget/TextView;

    iget-object v10, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnAfrToggle:Landroid/widget/TextView;

    iget-object v11, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    iget-object v12, v2, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnSlidersToggle:Landroid/widget/TextView;

    filled-new-array/range {v7 .. v12}, [Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1422
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const/4 v4, 0x3

    .line 914
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v6}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View$OnKeyListener;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    goto :goto_2

    :cond_2
    return-void
.end method

.method private static final setupTvRemoteNavigation$lambda$0(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;
    .locals 3

    .line 823
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 1424
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1425
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    .line 823
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 1425
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1426
    :cond_1
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final setupTvRemoteNavigation$lambda$1(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;
    .locals 3

    .line 824
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    const-string v0, "<get-values>(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Iterable;

    .line 1427
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1428
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/widget/LinearLayout;

    .line 824
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 1428
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1429
    :cond_1
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final setupTvRemoteNavigation$lambda$2(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;
    .locals 3

    .line 826
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostMotion:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostHdr:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostCrystalHd:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostQuantumColor:Landroid/widget/TextView;

    filled-new-array {v0, v1, v2, p0}, [Landroid/widget/TextView;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 1430
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1431
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    .line 827
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 1431
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1432
    :cond_1
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final setupTvRemoteNavigation$lambda$3(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;
    .locals 6

    .line 830
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnWipeToggle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnLoupeToggle:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnAmbilightToggle:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnAfrToggle:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnSlidersToggle:Landroid/widget/TextView;

    filled-new-array/range {v0 .. v5}, [Landroid/widget/TextView;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 1433
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1434
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    .line 831
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 1434
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1435
    :cond_1
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final setupTvRemoteNavigation$lambda$4(Lcom/gunes/tv/GunesVisionStudioOverlay;)Ljava/util/List;
    .locals 2

    .line 834
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->slidersSection:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 835
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 837
    :cond_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v0

    .line 838
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeSliderRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekWipePos:Landroid/widget/SeekBar;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 839
    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekTurf:Landroid/widget/SeekBar;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 840
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekSharp:Landroid/widget/SeekBar;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 841
    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekClean:Landroid/widget/SeekBar;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 842
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekHdr:Landroid/widget/SeekBar;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 837
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static final setupTvRemoteNavigation$lambda$8(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;)Landroid/view/View$OnKeyListener;
    .locals 9

    const-string v0, "itemsProvider"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 861
    new-instance v1, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda21;

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    move v4, p5

    move-object v3, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda21;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    return-object v1
.end method

.method private static final setupTvRemoteNavigation$lambda$8$0(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4

    const/16 v0, 0x6f

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p8, v0, :cond_1

    .line 863
    invoke-virtual {p9}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-static {p0, v1, v2, p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesVisionStudioOverlay;ZILjava/lang/Object;)V

    :cond_0
    return v2

    :cond_1
    const/4 v0, 0x3

    const/4 v3, 0x2

    packed-switch p8, :pswitch_data_0

    return v1

    .line 876
    :pswitch_0
    invoke-virtual {p9}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_2

    .line 877
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 878
    invoke-interface {p0, p7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_2

    .line 879
    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result p2

    if-ge p1, p2, :cond_2

    add-int/2addr p1, v2

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_2
    return v2

    .line 868
    :pswitch_1
    invoke-virtual {p9}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_3

    .line 869
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 870
    invoke-interface {p0, p7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-lez p1, :cond_3

    sub-int/2addr p1, v2

    .line 871
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_3
    return v2

    .line 894
    :pswitch_2
    invoke-virtual {p9}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_8

    if-eqz p2, :cond_7

    if-eq p2, v2, :cond_6

    if-eq p2, v3, :cond_5

    if-eq p2, v0, :cond_4

    goto :goto_0

    .line 899
    :cond_4
    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/SeekBar;

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/widget/SeekBar;->requestFocus()Z

    goto :goto_0

    .line 898
    :cond_5
    invoke-static {p0, p6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$preferredAction(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 897
    :cond_6
    invoke-static {p0, p5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$preferredBooster(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 896
    :cond_7
    invoke-static {p0, p4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$preferredPreset(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_8
    :goto_0
    return v2

    .line 884
    :pswitch_3
    invoke-virtual {p9}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_c

    if-eq p2, v2, :cond_b

    if-eq p2, v3, :cond_a

    if-eq p2, v0, :cond_9

    goto :goto_1

    .line 888
    :cond_9
    invoke-static {p0, p5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$preferredBooster(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 887
    :cond_a
    invoke-static {p0, p4}, Lcom/gunes/tv/GunesVisionStudioOverlay;->setupTvRemoteNavigation$preferredPreset(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 886
    :cond_b
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    :cond_c
    :goto_1
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final setupTvRemoteNavigation$preferredAction(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/GunesVisionStudioOverlay;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Ljava/util/List<",
            "+",
            "Landroid/widget/TextView;",
            ">;>;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 857
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedActionView:Landroid/view/View;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    return-object p0

    .line 858
    :cond_2
    :goto_1
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method private static final setupTvRemoteNavigation$preferredBooster(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/GunesVisionStudioOverlay;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Ljava/util/List<",
            "+",
            "Landroid/widget/TextView;",
            ">;>;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 853
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedBoosterView:Landroid/view/View;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    return-object p0

    .line 854
    :cond_2
    :goto_1
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method private static final setupTvRemoteNavigation$preferredPreset(Lcom/gunes/tv/GunesVisionStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/GunesVisionStudioOverlay;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Ljava/util/List<",
            "+",
            "Landroid/widget/LinearLayout;",
            ">;>;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 848
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedPresetView:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    return-object v0

    .line 849
    :cond_2
    :goto_1
    iget-object p0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    if-eqz p0, :cond_3

    .line 848
    check-cast p0, Landroid/view/View;

    return-object p0

    .line 850
    :cond_3
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method private static final showStudioDrawer$lambda$0(Lcom/gunes/tv/GunesVisionStudioOverlay;)V
    .locals 1

    .line 590
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    if-eqz v0, :cond_0

    .line 591
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->ensureFocusInsideDrawer()Z

    :cond_0
    return-void
.end method

.method private static final showStudioDrawer$lambda$1(Lcom/gunes/tv/GunesVisionStudioOverlay;)V
    .locals 1

    .line 595
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    if-eqz v0, :cond_0

    .line 596
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->ensureFocusInsideDrawer()Z

    :cond_0
    return-void
.end method

.method private final styleBoosterPill(Landroid/widget/TextView;Z)V
    .locals 4

    .line 1059
    invoke-virtual {p1}, Landroid/widget/TextView;->hasFocus()Z

    move-result v0

    if-eqz p2, :cond_0

    .line 1060
    const-string v1, "#D1FAE5"

    goto :goto_0

    :cond_0
    const-string v1, "#E2E8F0"

    :goto_0
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1061
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v2, 0x9

    .line 1062
    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1065
    const-string v2, "#334155"

    if-eqz p2, :cond_1

    if-eqz v0, :cond_1

    const-string v3, "#66059669"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_1
    if-eqz p2, :cond_2

    .line 1066
    const-string v3, "#4D059669"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    .line 1067
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    .line 1068
    :cond_3
    const-string v3, "#172033"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 1063
    :goto_1
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz v0, :cond_4

    const/4 v3, 0x3

    goto :goto_2

    :cond_4
    const/4 v3, 0x1

    .line 1072
    :goto_2
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    if-eqz v0, :cond_5

    const/4 p2, -0x1

    goto :goto_3

    :cond_5
    if-eqz p2, :cond_6

    .line 1075
    const-string p2, "#10B981"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    goto :goto_3

    .line 1076
    :cond_6
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    .line 1071
    :goto_3
    invoke-virtual {v1, v3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1061
    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private final stylePresetCard(Landroid/widget/LinearLayout;ZZ)V
    .locals 4

    const/4 v0, 0x0

    .line 968
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, -0x1

    if-eqz v0, :cond_3

    if-eqz p2, :cond_1

    .line 971
    const-string v2, "#0F172A"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    goto :goto_1

    :cond_1
    if-eqz p3, :cond_2

    .line 972
    const-string v2, "#FEF08A"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    goto :goto_1

    :cond_2
    move v2, v1

    .line 969
    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 976
    :cond_3
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v2, 0xb

    .line 977
    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 980
    const-string v2, "#334155"

    if-eqz p2, :cond_4

    const-string v3, "#F59E0B"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_2

    :cond_4
    if-eqz p3, :cond_5

    .line 981
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_2

    .line 982
    :cond_5
    const-string v3, "#1E293B"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 978
    :goto_2
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p3, :cond_6

    const/4 v3, 0x3

    goto :goto_3

    :cond_6
    const/4 v3, 0x1

    .line 986
    :goto_3
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    if-eqz p3, :cond_7

    goto :goto_4

    :cond_7
    if-eqz p2, :cond_8

    .line 989
    const-string p2, "#FBBF24"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    goto :goto_4

    .line 990
    :cond_8
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 985
    :goto_4
    invoke-virtual {v0, v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 976
    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private final styleTogglePill(Landroid/widget/TextView;Z)V
    .locals 4

    .line 1083
    invoke-virtual {p1}, Landroid/widget/TextView;->hasFocus()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz p2, :cond_0

    .line 1084
    const-string v2, "#FEF3C7"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1085
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v3, 0x9

    .line 1086
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_1

    if-eqz v0, :cond_1

    .line 1089
    const-string v3, "#66D97706"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_1
    if-eqz p2, :cond_2

    .line 1090
    const-string v3, "#44D97706"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    .line 1091
    const-string v3, "#334155"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    .line 1092
    :cond_3
    const-string v3, "#1E293B"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 1087
    :goto_1
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz v0, :cond_4

    const/4 v3, 0x3

    goto :goto_2

    :cond_4
    const/4 v3, 0x1

    .line 1096
    :goto_2
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay;->dp(I)I

    move-result v3

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    if-eqz p2, :cond_6

    .line 1099
    const-string p2, "#F59E0B"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    goto :goto_3

    .line 1100
    :cond_6
    const-string p2, "#475569"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 1095
    :goto_3
    invoke-virtual {v2, v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1085
    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public final ensureFocusInsideDrawer()Z
    .locals 2

    .line 556
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 557
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->hasFocusInsideDrawer()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    .line 558
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    const/high16 v1, 0x40000

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    .line 559
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 560
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->isFocusable()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_6

    .line 561
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_4

    .line 560
    :goto_1
    check-cast v0, Landroid/view/View;

    goto :goto_2

    .line 562
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    goto :goto_1

    .line 563
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    check-cast v0, Landroid/view/View;

    .line 564
    :cond_6
    :goto_2
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    move-result v0

    return v0

    :cond_7
    :goto_3
    const/4 v0, 0x0

    return v0
.end method

.method public final handleBackPress()Z
    .locals 3

    .line 613
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 614
    invoke-static {p0, v2, v1, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesVisionStudioOverlay;ZILjava/lang/Object;)V

    return v1

    .line 617
    :cond_0
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipeEnabled()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getZoomLoupeEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return v2

    .line 618
    :cond_2
    :goto_0
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0, v2}, Lcom/gunes/tv/GunesVisionProEngine;->setInteractiveWipeEnabled(Z)V

    .line 619
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0, v2}, Lcom/gunes/tv/GunesVisionProEngine;->setZoomLoupeEnabled(Z)V

    .line 620
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 621
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return v1
.end method

.method public final handleTvKeyWhenDrawerClosed(ILandroid/view/KeyEvent;)Z
    .locals 5

    const-string v0, "event"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 628
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipeEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 629
    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-eqz p2, :cond_1

    return v1

    :cond_1
    const/16 p2, 0x15

    const/4 v0, 0x1

    const v2, 0x3f733333    # 0.95f

    const v3, 0x3d4ccccd    # 0.05f

    const v4, 0x3d23d70a    # 0.04f

    if-eq p1, p2, :cond_3

    const/16 p2, 0x16

    if-eq p1, p2, :cond_2

    return v1

    .line 638
    :cond_2
    sget-object p1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    .line 639
    sget-object p2, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {p2}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipePosition()F

    move-result p2

    add-float/2addr p2, v4

    invoke-static {p2, v3, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p2

    .line 638
    invoke-virtual {p1, p2}, Lcom/gunes/tv/GunesVisionProEngine;->setInteractiveWipePosition(F)V

    .line 640
    iget-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeInteractiveLayer:Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;

    invoke-virtual {p1}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->invalidate()V

    return v0

    .line 632
    :cond_3
    sget-object p1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    .line 633
    sget-object p2, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {p2}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipePosition()F

    move-result p2

    sub-float/2addr p2, v4

    invoke-static {p2, v3, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p2

    .line 632
    invoke-virtual {p1, p2}, Lcom/gunes/tv/GunesVisionProEngine;->setInteractiveWipePosition(F)V

    .line 634
    iget-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeInteractiveLayer:Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;

    invoke-virtual {p1}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->invalidate()V

    return v0
.end method

.method public final hasFocusInsideDrawer()Z
    .locals 3

    .line 545
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 546
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->findFocus()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    :goto_0
    if-eqz v0, :cond_4

    .line 549
    iget-object v2, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    if-ne v0, v2, :cond_2

    const/4 v0, 0x1

    return v0

    .line 550
    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_3

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_0

    :cond_4
    :goto_1
    return v1
.end method

.method public final hideStudioDrawer(Z)V
    .locals 2

    .line 602
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 603
    iput-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    .line 604
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 605
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->telemetryTicker:Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 606
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    if-eqz p1, :cond_1

    .line 608
    iget-object p1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onDrawerClosed:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method public final isComparisonOverlayActive()Z
    .locals 1

    .line 542
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipeEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getZoomLoupeEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public final isStudioOpen()Z
    .locals 1

    .line 539
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    return v0
.end method

.method public final release()V
    .locals 2

    .line 648
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->telemetryTicker:Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 649
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesVisionProEngine;->setInteractiveWipeEnabled(Z)V

    .line 650
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesVisionProEngine;->setZoomLoupeEnabled(Z)V

    .line 651
    iput-boolean v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    return-void
.end method

.method public final showStudioDrawer()V
    .locals 4

    const/4 v0, 0x1

    .line 568
    iput-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    .line 569
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    const/high16 v1, 0x40000

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    .line 570
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 571
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->onHidePlayerControlsRequested:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 572
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 573
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 574
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->floatingExitCompareBtn:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->bringToFront()V

    .line 575
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->applyCurrentContextToEngine()V

    .line 576
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->seedSlidersFromCurrentParamsIfNotCustom()V

    .line 577
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->syncAllUiStates()V

    .line 579
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->telemetryTicker:Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 580
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->telemetryTicker:Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 583
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    :goto_0
    check-cast v0, Landroid/view/View;

    goto :goto_1

    .line 584
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 585
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    check-cast v0, Landroid/view/View;

    .line 586
    :goto_1
    iput-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedPresetView:Landroid/view/View;

    .line 587
    iput-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    .line 588
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 589
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 594
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/gunes/tv/GunesVisionStudioOverlay$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/GunesVisionStudioOverlay;)V

    const-wide/16 v2, 0x5a

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final syncAllUiStates()V
    .locals 13

    .line 745
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v0

    .line 746
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesVisionProEngine;->isProcessingActive()Z

    move-result v1

    .line 747
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipeEnabled()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    if-eqz v1, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 748
    :goto_0
    sget-object v5, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v5}, Lcom/gunes/tv/GunesVisionProEngine;->getZoomLoupeEnabled()Z

    move-result v5

    if-eqz v5, :cond_1

    if-eqz v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v4

    .line 749
    :goto_1
    sget-object v5, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v6, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v5, v6}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionAmbilightEnabled(Landroid/content/Context;)Z

    move-result v5

    .line 750
    sget-object v6, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v7, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v6, v7}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionAfrEnabled(Landroid/content/Context;)Z

    move-result v6

    .line 751
    iget-object v7, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v7}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;

    .line 752
    invoke-virtual {v7}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->isLive()Z

    move-result v8

    if-eqz v8, :cond_2

    sget-object v8, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    iget-object v9, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v7}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lcom/gunes/tv/GunesVisionProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object v8

    goto :goto_2

    :cond_2
    const/4 v8, 0x0

    .line 754
    :goto_2
    iget-object v9, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    check-cast v9, Ljava/util/Map;

    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/gunes/tv/GunesVisionProEngine$Preset;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/widget/LinearLayout;

    if-ne v11, v0, :cond_3

    move v11, v3

    goto :goto_4

    :cond_3
    move v11, v4

    .line 756
    :goto_4
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->hasFocus()Z

    move-result v12

    invoke-direct {p0, v10, v11, v12}, Lcom/gunes/tv/GunesVisionStudioOverlay;->stylePresetCard(Landroid/widget/LinearLayout;ZZ)V

    goto :goto_3

    .line 759
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostMotion:Landroid/widget/TextView;

    sget-object v9, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v10, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    const-string/jumbo v11, "vision_boost_motion_deblur"

    invoke-virtual {v9, v10, v11}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    invoke-direct {p0, v0, v9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    .line 760
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostHdr:Landroid/widget/TextView;

    sget-object v9, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v10, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    const-string/jumbo v11, "vision_boost_hdr_tone"

    invoke-virtual {v9, v10, v11}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    invoke-direct {p0, v0, v9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    .line 761
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostCrystalHd:Landroid/widget/TextView;

    sget-object v9, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v10, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    const-string/jumbo v11, "vision_boost_crystal_hd"

    invoke-virtual {v9, v10, v11}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    invoke-direct {p0, v0, v9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    .line 762
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnBoostQuantumColor:Landroid/widget/TextView;

    sget-object v9, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v10, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->ctx:Landroid/content/Context;

    const-string/jumbo v11, "vision_boost_quantum_color"

    invoke-virtual {v9, v10, v11}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    invoke-direct {p0, v0, v9}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    .line 764
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnWipeToggle:Landroid/widget/TextView;

    invoke-direct {p0, v0, v2}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    .line 765
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnLoupeToggle:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    .line 766
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnAmbilightToggle:Landroid/widget/TextView;

    invoke-direct {p0, v0, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    .line 767
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnAfrToggle:Landroid/widget/TextView;

    invoke-direct {p0, v0, v6}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    .line 769
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    invoke-virtual {v7}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->isLive()Z

    move-result v5

    const/16 v6, 0x8

    if-eqz v5, :cond_6

    invoke-virtual {v7}, Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-eqz v5, :cond_6

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_5

    :cond_5
    move v5, v4

    goto :goto_6

    :cond_6
    :goto_5
    move v5, v6

    :goto_6
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 770
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    if-eqz v8, :cond_7

    const-string/jumbo v5, "\ud83d\udccc Kanal Haf\u0131zas\u0131nda \u2713"

    goto :goto_7

    :cond_7
    const-string/jumbo v5, "\ud83d\udccc Kanala Sabitle"

    :goto_7
    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 771
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    if-eqz v8, :cond_8

    move v5, v3

    goto :goto_8

    :cond_8
    move v5, v4

    :goto_8
    invoke-direct {p0, v0, v5}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    .line 773
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isSlidersExpanded:Z

    if-nez v0, :cond_a

    if-eqz v2, :cond_9

    goto :goto_9

    :cond_9
    move v3, v4

    .line 774
    :cond_a
    :goto_9
    iget-object v5, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->btnSlidersToggle:Landroid/widget/TextView;

    invoke-direct {p0, v5, v0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    .line 775
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->slidersSection:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_b

    move v3, v4

    goto :goto_a

    :cond_b
    move v3, v6

    :goto_a
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 776
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeSliderRow:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_c

    move v3, v4

    goto :goto_b

    :cond_c
    move v3, v6

    :goto_b
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-eqz v2, :cond_e

    .line 779
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipePosition()F

    move-result v0

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v0, v3

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    const/4 v3, 0x5

    const/16 v5, 0x5f

    invoke-static {v0, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 780
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekWipePos:Landroid/widget/SeekBar;

    invoke-virtual {v3}, Landroid/widget/SeekBar;->getProgress()I

    move-result v3

    if-eq v3, v0, :cond_d

    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->seekWipePos:Landroid/widget/SeekBar;

    invoke-virtual {v3, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 781
    :cond_d
    iget-object v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->tvWipePct:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "%"

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 784
    :cond_e
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeInteractiveLayer:Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;

    if-nez v2, :cond_10

    if-eqz v1, :cond_f

    goto :goto_c

    :cond_f
    move v3, v6

    goto :goto_d

    :cond_10
    :goto_c
    move v3, v4

    :goto_d
    invoke-virtual {v0, v3}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->setVisibility(I)V

    .line 785
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->wipeInteractiveLayer:Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;->invalidate()V

    .line 786
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->floatingExitCompareBtn:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/gunes/tv/GunesVisionStudioOverlay;->isDrawerOpen:Z

    if-nez v3, :cond_11

    if-nez v2, :cond_12

    if-eqz v1, :cond_11

    goto :goto_e

    :cond_11
    move v4, v6

    :cond_12
    :goto_e
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 788
    invoke-direct {p0}, Lcom/gunes/tv/GunesVisionStudioOverlay;->refreshTelemetryAndBadges()V

    return-void
.end method
