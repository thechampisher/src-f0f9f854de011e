.class public final Lcom/gunes/tv/GunesAudioStudioOverlay;
.super Ljava/lang/Object;
.source "GunesAudioStudioOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGunesAudioStudioOverlay.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GunesAudioStudioOverlay.kt\ncom/gunes/tv/GunesAudioStudioOverlay\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1073:1\n1#2:1074\n1869#3,2:1075\n1869#3,2:1077\n1869#3,2:1079\n774#3:1081\n865#3,2:1082\n774#3:1084\n865#3,2:1085\n774#3:1087\n865#3,2:1088\n774#3:1090\n865#3,2:1091\n*S KotlinDebug\n*F\n+ 1 GunesAudioStudioOverlay.kt\ncom/gunes/tv/GunesAudioStudioOverlay\n*L\n747#1:1075,2\n749#1:1077,2\n751#1:1079,2\n666#1:1081\n666#1:1082,2\n667#1:1084\n667#1:1085,2\n670#1:1087\n670#1:1088,2\n674#1:1090\n674#1:1091,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0095\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0008\u0010\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0017\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005*\u0001?\u0008\u0007\u0018\u00002\u00020\u0001:\u0001tBW\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005\u0012\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005\u0012\u000e\u0008\u0002\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005\u0012\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u0006\u0010A\u001a\u00020;J\u0006\u0010B\u001a\u00020;J\u0006\u0010C\u001a\u00020;J\u0006\u0010D\u001a\u00020\u0008J\u0010\u0010E\u001a\u00020\u00082\u0008\u0008\u0002\u0010F\u001a\u00020;J\u0006\u0010G\u001a\u00020;J\u0006\u0010H\u001a\u00020\u0008J\u0008\u0010I\u001a\u00020\u0008H\u0002J\u0010\u0010J\u001a\u00020\u00082\u0006\u0010K\u001a\u000203H\u0002J\u0008\u0010L\u001a\u00020\u0008H\u0002J\u0018\u0010M\u001a\u00020\u00082\u0006\u0010N\u001a\u00020O2\u0006\u0010P\u001a\u00020QH\u0002J\u0008\u0010R\u001a\u00020\u0008H\u0002J\u0006\u0010S\u001a\u00020\u0008J\u0008\u0010T\u001a\u00020\u0008H\u0002J\u0008\u0010U\u001a\u00020\u0008H\u0002J\u0018\u0010V\u001a\u00020\u00082\u0006\u0010W\u001a\u00020\u00192\u0006\u0010X\u001a\u000206H\u0002J\u0018\u0010Y\u001a\u00020\u00082\u0006\u0010Z\u001a\u0002062\u0006\u0010[\u001a\u00020;H\u0002J\u0010\u0010\\\u001a\u00020\u00132\u0006\u0010K\u001a\u000203H\u0002J \u0010]\u001a\u00020\u00082\u0006\u0010^\u001a\u00020\u00132\u0006\u0010_\u001a\u00020;2\u0006\u0010[\u001a\u00020;H\u0002J \u0010`\u001a\u00020\u00152\u0006\u0010a\u001a\u00020O2\u0006\u0010N\u001a\u00020O2\u0006\u0010b\u001a\u00020OH\u0002J\u0018\u0010c\u001a\u00020\u00082\u0006\u0010Z\u001a\u00020\u00152\u0006\u0010d\u001a\u00020;H\u0002J\u001e\u0010e\u001a\u00020\u00152\u0006\u0010a\u001a\u00020O2\u000c\u0010f\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005H\u0002J\u0018\u0010g\u001a\u00020\u00082\u0006\u0010Z\u001a\u00020\u00152\u0006\u0010d\u001a\u00020;H\u0002JH\u0010h\u001a\u0014\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\'\u0012\u0004\u0012\u00020\u00150i2\u0006\u0010j\u001a\u00020O2\u0006\u0010k\u001a\u00020Q2\u0008\u0008\u0002\u0010l\u001a\u00020Q2\u0012\u0010m\u001a\u000e\u0012\u0004\u0012\u00020Q\u0012\u0004\u0012\u00020\u00080nH\u0002J\u0012\u0010o\u001a\u00020p2\u0008\u0008\u0002\u0010q\u001a\u00020QH\u0002J\u0010\u0010r\u001a\u00020Q2\u0006\u0010s\u001a\u00020QH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R*\u00101\u001a\u001e\u0012\u0004\u0012\u000203\u0012\u0004\u0012\u00020\u001302j\u000e\u0012\u0004\u0012\u000203\u0012\u0004\u0012\u00020\u0013`4X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u000106X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00107\u001a\u0004\u0018\u000106X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00108\u001a\u0004\u0018\u000106X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00109\u001a\u0004\u0018\u000106X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020;X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020;X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020;X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010>\u001a\u00020?X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010@\u00a8\u0006u"
    }
    d2 = {
        "Lcom/gunes/tv/GunesAudioStudioOverlay;",
        "",
        "rootLayout",
        "Landroid/view/ViewGroup;",
        "contextStateProvider",
        "Lkotlin/Function0;",
        "Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;",
        "onOpenAudioTrackPickerRequested",
        "",
        "onHideOtherOverlaysRequested",
        "onDrawerClosed",
        "onStateChanged",
        "<init>",
        "(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V",
        "ctx",
        "Landroid/content/Context;",
        "mainHandler",
        "Landroid/os/Handler;",
        "drawerContainer",
        "Landroid/widget/LinearLayout;",
        "tvTelemetryPill",
        "Landroid/widget/TextView;",
        "tvPresetSubtitle",
        "btnCloseDrawer",
        "presetScroll",
        "Landroid/widget/HorizontalScrollView;",
        "boostersScroll",
        "actionsScroll",
        "presetCardsRow",
        "btnBoostDialogue",
        "btnBoostNightGuard",
        "btnBoostSurround3d",
        "btnBoostDeepBass",
        "btnAbCompareToggle",
        "btnTrackLanguagePicker",
        "btnPinChannelToggle",
        "btnSlidersToggle",
        "slidersSection",
        "seekBass",
        "Landroid/widget/SeekBar;",
        "tvBassVal",
        "seekTreble",
        "tvTrebleVal",
        "seekVocal",
        "tvVocalVal",
        "seekSurround",
        "tvSurroundVal",
        "seekNight",
        "tvNightVal",
        "presetCardViews",
        "Ljava/util/LinkedHashMap;",
        "Lcom/gunes/tv/GunesAudioProEngine$Preset;",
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
        "com/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1",
        "Lcom/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1;",
        "isStudioOpen",
        "hasFocusInsideDrawer",
        "ensureFocusInsideDrawer",
        "showStudioDrawer",
        "hideStudioDrawer",
        "notifyClosed",
        "handleBackPress",
        "release",
        "ensureActivePresetBeforeCompare",
        "selectPresetFromUser",
        "preset",
        "seedSlidersFromCurrentParamsIfNotCustom",
        "onUserAdjustedCustomSlider",
        "prefKey",
        "",
        "pct",
        "",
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
        "createBoosterPill",
        "text",
        "toastOn",
        "styleBoosterPill",
        "isActive",
        "createActionPill",
        "onClick",
        "styleTogglePill",
        "createSliderRow",
        "Lkotlin/Triple;",
        "label",
        "initialProgress",
        "labelWidthDp",
        "onProgress",
        "Lkotlin/Function1;",
        "actionLayoutParams",
        "Landroid/widget/LinearLayout$LayoutParams;",
        "marginEndDp",
        "dp",
        "value",
        "AudioContextSnapshot",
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

.field private final boostersScroll:Landroid/widget/HorizontalScrollView;

.field private final btnAbCompareToggle:Landroid/widget/TextView;

.field private final btnBoostDeepBass:Landroid/widget/TextView;

.field private final btnBoostDialogue:Landroid/widget/TextView;

.field private final btnBoostNightGuard:Landroid/widget/TextView;

.field private final btnBoostSurround3d:Landroid/widget/TextView;

.field private final btnCloseDrawer:Landroid/widget/TextView;

.field private final btnPinChannelToggle:Landroid/widget/TextView;

.field private final btnSlidersToggle:Landroid/widget/TextView;

.field private final btnTrackLanguagePicker:Landroid/widget/TextView;

.field private final contextStateProvider:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;",
            ">;"
        }
    .end annotation
.end field

.field private final ctx:Landroid/content/Context;

.field private final drawerContainer:Landroid/widget/LinearLayout;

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

.field private final onHideOtherOverlaysRequested:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onOpenAudioTrackPickerRequested:Lkotlin/jvm/functions/Function0;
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

.field private final presetCardViews:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/gunes/tv/GunesAudioProEngine$Preset;",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation
.end field

.field private final presetCardsRow:Landroid/widget/LinearLayout;

.field private final presetScroll:Landroid/widget/HorizontalScrollView;

.field private final rootLayout:Landroid/view/ViewGroup;

.field private final seekBass:Landroid/widget/SeekBar;

.field private final seekNight:Landroid/widget/SeekBar;

.field private final seekSurround:Landroid/widget/SeekBar;

.field private final seekTreble:Landroid/widget/SeekBar;

.field private final seekVocal:Landroid/widget/SeekBar;

.field private final slidersSection:Landroid/widget/LinearLayout;

.field private suppressSliderCallbacks:Z

.field private final telemetryTicker:Lcom/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1;

.field private final tvBassVal:Landroid/widget/TextView;

.field private final tvNightVal:Landroid/widget/TextView;

.field private final tvPresetSubtitle:Landroid/widget/TextView;

.field private final tvSurroundVal:Landroid/widget/TextView;

.field private final tvTelemetryPill:Landroid/widget/TextView;

.field private final tvTrebleVal:Landroid/widget/TextView;

.field private final tvVocalVal:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$1S-Kk4AcCyfIY0L9X1WyDmk3XEE(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$19(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3BpVRFBObr-LuOwQ4nrqMiobdkI(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createSliderRow$lambda$3$0(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$495heaz1vZWQm2ahDvOOXtDrWZE(Lcom/gunes/tv/GunesAudioStudioOverlay;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->showStudioDrawer$lambda$1(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    return-void
.end method

.method public static synthetic $r8$lambda$612OnsU3FyRE4OK9g-6sYAyIWEE(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createActionPill$lambda$0$1(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6qGuNtfw-2MpgSgJ6Twmb_BsZqc(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createBoosterPill$lambda$0$0(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$8KKfMhwHYkVS2JvHkYu59tatqqs(Lcom/gunes/tv/GunesAudioStudioOverlay;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->showStudioDrawer$lambda$0(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    return-void
.end method

.method public static synthetic $r8$lambda$CZxDHANIib6G5t8MnJr6BBQlRDM(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$27(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$EWU6x0VRS78uFghHLGA0VFGSZY4(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$lambda$3(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Hg8AAsJCwmN7KQ4DX5LVyBJsHfc(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$22(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JRcVi5xOL3P-g1yy-IL3BSGKZe0(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/LinearLayout;Lcom/gunes/tv/GunesAudioProEngine$Preset;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createPresetCard$lambda$2(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/LinearLayout;Lcom/gunes/tv/GunesAudioProEngine$Preset;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$WGsa038m42osLKg3aIFgY47xA-0(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$7(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Y8OCnToReTaFxE4efmz0sbpj2dU(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;)Landroid/view/View$OnKeyListener;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$lambda$8(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;)Landroid/view/View$OnKeyListener;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Yb9SYhb55mrU7FamQednNewS_VM(Lcom/gunes/tv/GunesAudioStudioOverlay;Lcom/gunes/tv/GunesAudioProEngine$Preset;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createPresetCard$lambda$3(Lcom/gunes/tv/GunesAudioStudioOverlay;Lcom/gunes/tv/GunesAudioProEngine$Preset;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZrSwfC4gGIMmSfFTGBZBb9_OzU0(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->scrollChildIntoHorizontalCenter$lambda$0(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_NotU3VSMd_j02ReJiKl3sPd_iU(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createBoosterPill$lambda$0$1(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_RLem1BPOFG5dlPE1_AHYnbGPLw(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$28(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$aZuSBBu92aSQ5fCfCfUPS-zn264(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createActionPill$lambda$0$0(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$cdWsrNciFTyTyoStWwEz0fXRuz8(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$30(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$dvKdqPhYbd4I4EyxFOIO5th9ar0(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$20(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ePSkaOMIIweZl_PUe6VcnVrdlWg()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$0()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$j4wBPag_RhnEyjFEt1zkxTloo6U(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$21(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mkaM28esMfar2xeNXwXyjlQ0Siw(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$lambda$2(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mxyUjnqMSCqCSdxry3kkNq-hFFo(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$29(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$o9pW8cQjVri36P6bd6cyLfbGzHM(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$lambda$1(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rGM9qnnSCV-ts6QVUzmhRR5Bd2E(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/TextView;Lkotlin/jvm/functions/Function1;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createSliderRow$lambda$3$1(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/TextView;Lkotlin/jvm/functions/Function1;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$twsDolxyTWstTC6SJb4XhOD79ig(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$lambda$4(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$u-kOyPRlpmcG0r4P_D5e_TJbRzk(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$lambda$0(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$u-zXIWx1wc1tznN3uujVoVneMII(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->_init_$lambda$26(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yhYTYWXPPAobJ76ZXhFNjysGIs4(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$lambda$8$0(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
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

    move-object/from16 v6, p6

    const-string/jumbo v7, "rootLayout"

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "contextStateProvider"

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "onOpenAudioTrackPickerRequested"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "onHideOtherOverlaysRequested"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "onDrawerClosed"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "onStateChanged"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    .line 35
    iput-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    .line 36
    iput-object v3, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onOpenAudioTrackPickerRequested:Lkotlin/jvm/functions/Function0;

    .line 37
    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onHideOtherOverlaysRequested:Lkotlin/jvm/functions/Function0;

    .line 38
    iput-object v5, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onDrawerClosed:Lkotlin/jvm/functions/Function0;

    .line 39
    iput-object v6, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    .line 50
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    .line 51
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->mainHandler:Landroid/os/Handler;

    .line 84
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    .line 93
    new-instance v2, Lcom/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1;

    invoke-direct {v2, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    iput-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->telemetryTicker:Lcom/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1;

    .line 102
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 103
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x8

    .line 104
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 105
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/4 v8, 0x0

    .line 106
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    const/high16 v4, 0x40000

    .line 107
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 108
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 109
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    const/16 v4, 0x10

    .line 110
    invoke-direct {v0, v4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v5

    const/16 v9, 0xc

    invoke-direct {v0, v9}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v10

    const/16 v11, 0xe

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v11

    invoke-virtual {v2, v5, v6, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 111
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    .line 112
    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 113
    const-string v10, "#F2060B16"

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    const-string v11, "#DC0C1629"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    filled-new-array {v10, v11}, [I

    move-result-object v10

    .line 111
    invoke-direct {v5, v6, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v6, 0x14

    .line 116
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v10

    int-to-float v10, v10

    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v11

    int-to-float v11, v11

    .line 117
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v12

    int-to-float v12, v12

    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v6

    int-to-float v6, v6

    .line 118
    new-array v13, v7, [F

    aput v10, v13, v8

    aput v11, v13, v3

    const/4 v10, 0x2

    aput v12, v13, v10

    const/4 v11, 0x3

    aput v6, v13, v11

    const/4 v6, 0x4

    const/4 v12, 0x0

    aput v12, v13, v6

    const/4 v14, 0x5

    aput v12, v13, v14

    const/4 v15, 0x6

    aput v12, v13, v15

    move/from16 p1, v6

    const/4 v6, 0x7

    aput v12, v13, v6

    .line 115
    invoke-virtual {v5, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 120
    invoke-direct {v0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v12

    const-string v13, "#6638BDF8"

    move/from16 p2, v14

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v5, v12, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 114
    check-cast v5, Landroid/graphics/drawable/Drawable;

    .line 111
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 102
    iput-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    .line 125
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 127
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 128
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 129
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 132
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 133
    const-string/jumbo v14, "\ud83c\udfa7 G\u00fcne\u015f Ses Pro"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v14, -0x1

    .line 134
    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41700000    # 15.0f

    .line 135
    invoke-virtual {v12, v10, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 136
    invoke-virtual {v12}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v12, v9, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 138
    check-cast v12, Landroid/view/View;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 p4, v7

    const/4 v7, -0x2

    invoke-direct {v9, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move/from16 p5, v15

    const/16 v15, 0xa

    .line 141
    invoke-direct {v0, v15}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v4

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v9, Landroid/view/ViewGroup$LayoutParams;

    .line 138
    invoke-virtual {v5, v12, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 144
    const-string v9, "St\u00fcdyo DSP Haz\u0131r"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    const-string v9, "#7DD3FC"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41300000    # 11.0f

    .line 146
    invoke-virtual {v4, v10, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 147
    invoke-virtual {v4}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v4, v12, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 148
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 149
    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 v12, 0x9

    .line 150
    invoke-direct {v0, v12}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v9

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v12}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v10

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v12

    invoke-virtual {v4, v9, v6, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 151
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 152
    invoke-direct {v0, v15}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 153
    const-string v9, "#330284C7"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 154
    invoke-direct {v0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v9

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v6, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 151
    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 143
    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvTelemetryPill:Landroid/widget/TextView;

    .line 157
    check-cast v4, Landroid/view/View;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 161
    invoke-direct {v0, v15}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v10

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    .line 157
    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    new-instance v4, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda21;

    invoke-direct {v4, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda21;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const-string/jumbo v6, "\u2715 Gizle"

    invoke-direct {v0, v6, v4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    .line 166
    check-cast v4, Landroid/view/View;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x1e

    .line 168
    invoke-direct {v0, v10}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v10

    .line 166
    invoke-direct {v6, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    check-cast v5, Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 176
    const-string v5, ""

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    const-string v5, "#94A3B8"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41380000    # 11.5f

    const/4 v6, 0x2

    .line 178
    invoke-virtual {v4, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 179
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 180
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 181
    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v5

    const/4 v6, 0x7

    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v10

    invoke-virtual {v4, v8, v5, v8, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 175
    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvPresetSubtitle:Landroid/widget/TextView;

    .line 183
    check-cast v4, Landroid/view/View;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 190
    invoke-virtual {v2, v8}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 191
    invoke-virtual {v2, v8}, Landroid/widget/HorizontalScrollView;->setFocusable(Z)V

    .line 192
    invoke-virtual {v2, v8}, Landroid/widget/HorizontalScrollView;->setClipChildren(Z)V

    .line 193
    invoke-virtual {v2, v8}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 189
    iput-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetScroll:Landroid/widget/HorizontalScrollView;

    .line 195
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 196
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 197
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 198
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 199
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 200
    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v1

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v4

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v5

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v6

    invoke-virtual {v2, v1, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 195
    iput-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardsRow:Landroid/widget/LinearLayout;

    const/16 v1, 0x9

    .line 203
    new-array v1, v1, [Lcom/gunes/tv/GunesAudioProEngine$Preset;

    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    aput-object v2, v1, v8

    .line 204
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->DIALOGUE_CRYSTAL:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    aput-object v2, v1, v3

    .line 205
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->NIGHT_CINEMA:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    const/16 v18, 0x2

    aput-object v2, v1, v18

    .line 206
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->CINEMA_3D_FX:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    aput-object v2, v1, v11

    .line 207
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->MUSIC_INSTRUMENT_HIFI:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    aput-object v2, v1, p1

    .line 208
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->VOCAL_STAGE:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    aput-object v2, v1, p2

    .line 209
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->STADIUM_ARENA:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    aput-object v2, v1, p5

    .line 210
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->CUSTOM_MIXER:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    const/16 v17, 0x7

    aput-object v2, v1, v17

    .line 211
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->OFF:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    aput-object v2, v1, p4

    .line 202
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 213
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 214
    invoke-direct {v0, v2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createPresetCard(Lcom/gunes/tv/GunesAudioProEngine$Preset;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 215
    iget-object v5, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardsRow:Landroid/widget/LinearLayout;

    check-cast v4, Landroid/view/View;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x28

    .line 218
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v6

    .line 216
    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x7

    .line 219
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    .line 216
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 221
    :cond_0
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetScroll:Landroid/widget/HorizontalScrollView;

    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardsRow:Landroid/widget/LinearLayout;

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 222
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetScroll:Landroid/widget/HorizontalScrollView;

    check-cast v2, Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move/from16 v5, p5

    .line 225
    invoke-direct {v0, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    .line 222
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    new-instance v1, Landroid/widget/HorizontalScrollView;

    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 229
    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 230
    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->setFocusable(Z)V

    .line 231
    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->setClipChildren(Z)V

    .line 232
    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 228
    iput-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->boostersScroll:Landroid/widget/HorizontalScrollView;

    .line 234
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 235
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 236
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 237
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 238
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 239
    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v4

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v5

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v10

    invoke-virtual {v2, v4, v5, v6, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 241
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 242
    const-string/jumbo v5, "\u26a1 Ekstra:"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    const-string v5, "#6EE7B7"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41300000    # 11.0f

    const/4 v6, 0x2

    .line 244
    invoke-virtual {v4, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 245
    invoke-virtual {v4}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 246
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v5

    move/from16 v6, p4

    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v10

    invoke-virtual {v4, v5, v8, v10, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 248
    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    const-string v4, "audio_boost_dialogue"

    .line 253
    const-string/jumbo v5, "\ud83d\udde3\ufe0f Net Diyalog+ A\u00e7\u0131k: Konu\u015fma ve vokal frekanslar\u0131 \u00f6ne \u00e7\u0131kar\u0131ld\u0131"

    .line 250
    const-string/jumbo v6, "\ud83d\udde3\ufe0f Net Diyalog+"

    invoke-direct {v0, v6, v4, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createBoosterPill(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostDialogue:Landroid/widget/TextView;

    .line 255
    check-cast v4, Landroid/view/View;

    const/4 v5, 0x0

    invoke-static {v0, v8, v3, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesAudioStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    const-string v4, "audio_boost_night_guard"

    .line 260
    const-string/jumbo v6, "\ud83c\udf19 Gece Patlama Korumas\u0131 A\u00e7\u0131k: Ani g\u00fcr\u00fclt\u00fcler bast\u0131r\u0131l\u0131yor, f\u0131s\u0131lt\u0131lar dengeleniyor"

    .line 257
    const-string/jumbo v10, "\ud83c\udf19 Patlama Koruma"

    invoke-direct {v0, v10, v4, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createBoosterPill(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostNightGuard:Landroid/widget/TextView;

    .line 262
    check-cast v4, Landroid/view/View;

    invoke-static {v0, v8, v3, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesAudioStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    const-string v4, "audio_boost_surround_3d"

    .line 267
    const-string/jumbo v6, "\ud83d\udd0a 3B Surround Efekt A\u00e7\u0131k: Geni\u015f \u00e7evresel sahne ve oda ambiyans\u0131 aktif"

    .line 264
    const-string/jumbo v10, "\ud83d\udd0a 3B Surround Efekt"

    invoke-direct {v0, v10, v4, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createBoosterPill(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostSurround3d:Landroid/widget/TextView;

    .line 269
    check-cast v4, Landroid/view/View;

    invoke-static {v0, v8, v3, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesAudioStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    const-string v4, "audio_boost_deep_bass"

    .line 274
    const-string/jumbo v6, "\ud83c\udfb8 Derin Sub-Bass A\u00e7\u0131k: Tok alt frekanslar g\u00fc\u00e7lendirildi"

    .line 271
    const-string/jumbo v10, "\ud83c\udfb8 Derin Bas+"

    invoke-direct {v0, v10, v4, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createBoosterPill(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostDeepBass:Landroid/widget/TextView;

    .line 276
    check-cast v4, Landroid/view/View;

    invoke-direct {v0, v8}, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 279
    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    check-cast v1, Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x6

    .line 282
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    .line 279
    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    new-instance v1, Landroid/widget/HorizontalScrollView;

    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 286
    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 287
    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->setFocusable(Z)V

    .line 288
    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->setClipChildren(Z)V

    .line 289
    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 285
    iput-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionsScroll:Landroid/widget/HorizontalScrollView;

    .line 291
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 292
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 293
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 294
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 295
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 296
    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v4

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v10

    invoke-direct {v0, v11}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v11

    invoke-virtual {v2, v4, v6, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 299
    new-instance v4, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda22;

    invoke-direct {v4, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda22;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const-string/jumbo v6, "\ud83c\udf10 Ses Dili / Par\u00e7as\u0131 Se\u00e7"

    invoke-direct {v0, v6, v4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnTrackLanguagePicker:Landroid/widget/TextView;

    .line 303
    check-cast v4, Landroid/view/View;

    invoke-static {v0, v8, v3, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesAudioStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    new-instance v4, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda23;

    invoke-direct {v4, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda23;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const-string/jumbo v6, "\ud83c\udf9a\ufe0f Ekolayz\u0131r & Ambians"

    invoke-direct {v0, v6, v4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnSlidersToggle:Landroid/widget/TextView;

    .line 309
    check-cast v4, Landroid/view/View;

    invoke-static {v0, v8, v3, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesAudioStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    new-instance v4, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda24;

    invoke-direct {v4, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda24;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const-string/jumbo v6, "\ud83d\udc42 Orijinal ile Test Et"

    invoke-direct {v0, v6, v4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnAbCompareToggle:Landroid/widget/TextView;

    .line 324
    check-cast v4, Landroid/view/View;

    invoke-static {v0, v8, v3, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionLayoutParams$default(Lcom/gunes/tv/GunesAudioStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    new-instance v4, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda25;

    invoke-direct {v4, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda25;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const-string/jumbo v5, "\ud83d\udccc Kanala Sabitle"

    invoke-direct {v0, v5, v4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createActionPill(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    .line 343
    check-cast v4, Landroid/view/View;

    invoke-direct {v0, v8}, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 346
    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    check-cast v1, Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 353
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x8

    .line 354
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 355
    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v1

    invoke-virtual {v10, v8, v1, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 352
    iput-object v10, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->slidersSection:Landroid/widget/LinearLayout;

    .line 358
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 359
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 363
    sget-object v1, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    const-string v3, "audio_custom_bass"

    const/16 v13, 0x37

    invoke-virtual {v1, v2, v3, v13}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 361
    new-instance v4, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda26;

    invoke-direct {v4, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda26;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string/jumbo v1, "\ud83c\udfb8 Bas (Sub)"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createSliderRow$default(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;IILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v15

    .line 366
    invoke-virtual {v15}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    iput-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekBass:Landroid/widget/SeekBar;

    .line 367
    invoke-virtual {v15}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvBassVal:Landroid/widget/TextView;

    .line 371
    sget-object v1, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    const-string v3, "audio_custom_treble"

    invoke-virtual {v1, v2, v3, v13}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 369
    new-instance v4, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda27;

    invoke-direct {v4, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda27;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const-string/jumbo v1, "\u2728 Tiz & Enstr."

    const/4 v3, 0x0

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createSliderRow$default(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;IILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v13

    .line 374
    invoke-virtual {v13}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    iput-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekTreble:Landroid/widget/SeekBar;

    .line 375
    invoke-virtual {v13}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvTrebleVal:Landroid/widget/TextView;

    .line 379
    sget-object v1, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    const-string v3, "audio_custom_vocal"

    const/16 v4, 0x3c

    invoke-virtual {v1, v2, v3, v4}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 377
    new-instance v4, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda28;

    invoke-direct {v4, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda28;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const-string/jumbo v1, "\ud83c\udfa4 Vokal/Konu\u015fma"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createSliderRow$default(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;IILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v16

    .line 382
    invoke-virtual/range {v16 .. v16}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    iput-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekVocal:Landroid/widget/SeekBar;

    .line 383
    invoke-virtual/range {v16 .. v16}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvVocalVal:Landroid/widget/TextView;

    .line 387
    sget-object v1, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    const-string v3, "audio_custom_surround"

    const/16 v4, 0x32

    invoke-virtual {v1, v2, v3, v4}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 385
    new-instance v4, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const-string/jumbo v1, "\ud83c\udf0c 3B Efekt/Oda"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createSliderRow$default(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;IILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Triple;

    move-result-object v1

    .line 390
    invoke-virtual {v1}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/SeekBar;

    iput-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekSurround:Landroid/widget/SeekBar;

    .line 391
    invoke-virtual {v1}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvSurroundVal:Landroid/widget/TextView;

    .line 395
    sget-object v2, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v3, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    const-string v4, "audio_custom_night"

    invoke-virtual {v2, v3, v4, v8}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 393
    new-instance v3, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const-string/jumbo v4, "\ud83c\udf19 Gece Patlama Dengesi"

    const/16 v5, 0x94

    invoke-direct {v0, v4, v2, v5, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createSliderRow(Ljava/lang/String;IILkotlin/jvm/functions/Function1;)Lkotlin/Triple;

    move-result-object v2

    .line 399
    invoke-virtual {v2}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/SeekBar;

    iput-object v3, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekNight:Landroid/widget/SeekBar;

    .line 400
    invoke-virtual {v2}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvNightVal:Landroid/widget/TextView;

    .line 402
    invoke-virtual {v15}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v6, 0x8

    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v11, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    invoke-virtual {v13}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v11, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    invoke-virtual/range {v16 .. v16}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v6, 0x8

    invoke-direct {v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v12, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    invoke-virtual {v1}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v12, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 407
    check-cast v11, Landroid/view/View;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 408
    check-cast v12, Landroid/view/View;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v10, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    invoke-virtual {v2}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    check-cast v10, Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 416
    invoke-direct {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation()V

    .line 418
    iget-object v1, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    .line 419
    iget-object v2, v0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    check-cast v2, Landroid/view/View;

    .line 420
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v14, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xc

    .line 424
    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 425
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 423
    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    .line 418
    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_0

    .line 38
    new-instance p5, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda17;

    invoke-direct {p5}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda17;-><init>()V

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 33
    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;-><init>(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final _init_$lambda$0()Lkotlin/Unit;
    .locals 1

    .line 38
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final _init_$lambda$19(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 300
    invoke-static {p0, v2, v0, v1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesAudioStudioOverlay;ZILjava/lang/Object;)V

    .line 301
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onOpenAudioTrackPickerRequested:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 302
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$20(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;
    .locals 1

    .line 306
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isSlidersExpanded:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isSlidersExpanded:Z

    .line 307
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->syncAllUiStates()V

    .line 308
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$21(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;
    .locals 3

    .line 312
    invoke-direct {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->ensureActivePresetBeforeCompare()V

    .line 313
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine;->getCompareRawBypassActive()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    .line 314
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/GunesAudioProEngine;->setCompareRawBypassActive(Z)V

    .line 316
    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 317
    const-string/jumbo v0, "\ud83d\udc42 \u015eu an HAM OR\u0130J\u0130NAL sesi duyuyorsunuz (Tekrar dokununca Ses Pro devreye girer)"

    goto :goto_0

    .line 318
    :cond_0
    const-string/jumbo v0, "\ud83c\udfa7 G\u00fcne\u015f Ses Pro tekrar devrede!"

    :goto_0
    check-cast v0, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    .line 315
    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 320
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 321
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->syncAllUiStates()V

    .line 322
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 323
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$22(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;
    .locals 5

    .line 327
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;

    .line 328
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_4

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 329
    :cond_0
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/GunesAudioProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 331
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget-object v4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0, v3}, Lcom/gunes/tv/GunesAudioProEngine;->setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesAudioProEngine$Preset;)V

    .line 332
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    const-string v1, "Kanal \u00f6zel ses haf\u0131zas\u0131 kald\u0131r\u0131ld\u0131"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 334
    :cond_1
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v1

    sget-object v4, Lcom/gunes/tv/GunesAudioProEngine$Preset;->OFF:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-eq v1, v4, :cond_2

    move-object v3, v1

    :cond_2
    if-nez v3, :cond_3

    .line 335
    sget-object v3, Lcom/gunes/tv/GunesAudioProEngine$Preset;->DIALOGUE_CRYSTAL:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 336
    :cond_3
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget-object v4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0, v3}, Lcom/gunes/tv/GunesAudioProEngine;->setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesAudioProEngine$Preset;)V

    .line 337
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getShortChip()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\ud83d\udccc Bu kanal i\u00e7in \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' ses modu sabitlendi"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 339
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->applyCurrentContextToEngine()V

    .line 340
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->syncAllUiStates()V

    .line 341
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 342
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 328
    :cond_4
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$26(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;
    .locals 1

    .line 364
    const-string v0, "audio_custom_bass"

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->onUserAdjustedCustomSlider(Ljava/lang/String;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$27(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;
    .locals 1

    .line 372
    const-string v0, "audio_custom_treble"

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->onUserAdjustedCustomSlider(Ljava/lang/String;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$28(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;
    .locals 1

    .line 380
    const-string v0, "audio_custom_vocal"

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->onUserAdjustedCustomSlider(Ljava/lang/String;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$29(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;
    .locals 1

    .line 388
    const-string v0, "audio_custom_surround"

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->onUserAdjustedCustomSlider(Ljava/lang/String;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$30(Lcom/gunes/tv/GunesAudioStudioOverlay;I)Lkotlin/Unit;
    .locals 1

    .line 397
    const-string v0, "audio_custom_night"

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->onUserAdjustedCustomSlider(Ljava/lang/String;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$7(Lcom/gunes/tv/GunesAudioStudioOverlay;)Lkotlin/Unit;
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 164
    invoke-static {p0, v2, v0, v1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesAudioStudioOverlay;ZILjava/lang/Object;)V

    .line 165
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$getMainHandler$p(Lcom/gunes/tv/GunesAudioStudioOverlay;)Landroid/os/Handler;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$isDrawerOpen$p(Lcom/gunes/tv/GunesAudioStudioOverlay;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    return p0
.end method

.method public static final synthetic access$refreshTelemetryAndBadges(Lcom/gunes/tv/GunesAudioStudioOverlay;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->refreshTelemetryAndBadges()V

    return-void
.end method

.method private final actionLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1057
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x20

    .line 1059
    invoke-direct {p0, v1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v1

    const/4 v2, -0x2

    .line 1057
    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1061
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    return-object v0
.end method

.method static synthetic actionLayoutParams$default(Lcom/gunes/tv/GunesAudioStudioOverlay;IILjava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x6

    .line 1056
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method private final applyCurrentContextToEngine()V
    .locals 8

    .line 590
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;

    .line 591
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    .line 592
    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    .line 593
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive()Z

    move-result v3

    .line 594
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio()Z

    move-result v4

    .line 595
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v5

    .line 596
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getTitle()Ljava/lang/String;

    move-result-object v6

    .line 597
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getCategory()Ljava/lang/String;

    move-result-object v7

    .line 591
    invoke-virtual/range {v1 .. v7}, Lcom/gunes/tv/GunesAudioProEngine;->syncAndApply(Landroid/content/Context;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final applyTvFocusElevationAndScale(Landroid/view/View;Z)V
    .locals 3

    if-eqz p2, :cond_0

    const v0, 0x3f87ae14    # 1.06f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 764
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 765
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 766
    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 767
    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x6e

    .line 768
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 769
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    if-eqz p2, :cond_1

    const/4 p2, 0x6

    .line 770
    invoke-direct {p0, p2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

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

    .line 892
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 893
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 894
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 895
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    const/16 v1, 0x11

    .line 896
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, -0x1

    .line 897
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x2

    const/high16 v2, 0x41380000    # 11.5f

    .line 898
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 899
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p1, 0xb

    .line 900
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v1

    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 901
    new-instance p1, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 915
    new-instance p1, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda11;

    invoke-direct {p1, p2}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda11;-><init>(Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 916
    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    return-object v0
.end method

.method private static final createActionPill$lambda$0$0(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/view/View;Z)V
    .locals 1

    if-eqz p2, :cond_0

    .line 903
    iput-object p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    .line 904
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    if-eq p1, v0, :cond_0

    .line 905
    iput-object p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedActionView:Landroid/view/View;

    .line 906
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->actionsScroll:Landroid/widget/HorizontalScrollView;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->scrollChildIntoHorizontalCenter(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    .line 909
    :cond_0
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->applyTvFocusElevationAndScale(Landroid/view/View;Z)V

    .line 910
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->syncAllUiStates()V

    .line 911
    iget-object p2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    if-ne p1, p2, :cond_1

    .line 912
    check-cast p1, Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    :cond_1
    return-void
.end method

.method private static final createActionPill$lambda$0$1(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V
    .locals 0

    .line 915
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final createBoosterPill(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 834
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 835
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 836
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 837
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    const/16 v1, 0x11

    .line 838
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, -0x1

    .line 839
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x2

    const/high16 v2, 0x41380000    # 11.5f

    .line 840
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 841
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p1, 0xb

    .line 842
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v1

    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 843
    new-instance p1, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0, p2}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda14;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 852
    new-instance p1, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda15;

    invoke-direct {p1, p0, p2, p3}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda15;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 863
    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    return-object v0
.end method

.method private static final createBoosterPill$lambda$0$0(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;Landroid/view/View;Z)V
    .locals 1

    if-eqz p3, :cond_0

    .line 845
    iput-object p2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedBoosterView:Landroid/view/View;

    .line 846
    iput-object p2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    .line 847
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->boostersScroll:Landroid/widget/HorizontalScrollView;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v0, p2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->scrollChildIntoHorizontalCenter(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    .line 849
    :cond_0
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p2, p3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->applyTvFocusElevationAndScale(Landroid/view/View;Z)V

    .line 850
    check-cast p2, Landroid/widget/TextView;

    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {p3, v0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    return-void
.end method

.method private static final createBoosterPill$lambda$0$1(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 4

    .line 853
    sget-object p3, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Lcom/gunes/tv/GunesAudioProEngine;->setCompareRawBypassActive(Z)V

    .line 854
    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {p3, v1, p1}, Lcom/gunes/tv/PlayerSettingsManager;->isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p3

    xor-int/lit8 v1, p3, 0x1

    .line 855
    sget-object v2, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v2, v3, p1, v1}, Lcom/gunes/tv/PlayerSettingsManager;->setAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 856
    invoke-direct {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->applyCurrentContextToEngine()V

    if-nez p3, :cond_0

    .line 858
    iget-object p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 860
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->syncAllUiStates()V

    .line 861
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final createPresetCard(Lcom/gunes/tv/GunesAudioProEngine$Preset;)Landroid/widget/LinearLayout;
    .locals 7

    .line 774
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 775
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 776
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x1

    .line 777
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 778
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    const/16 v3, 0xc

    .line 779
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v4

    const/4 v5, 0x6

    invoke-direct {p0, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v0, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 781
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 782
    invoke-virtual {p1}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getShortChip()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, -0x1

    .line 783
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x2

    const/high16 v5, 0x41480000    # 12.5f

    .line 784
    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 785
    invoke-virtual {v3}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 787
    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 788
    new-instance v2, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/LinearLayout;Lcom/gunes/tv/GunesAudioProEngine$Preset;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 797
    new-instance v2, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;Lcom/gunes/tv/GunesAudioProEngine$Preset;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 800
    invoke-direct {p0, v0, v1, v1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->stylePresetCard(Landroid/widget/LinearLayout;ZZ)V

    return-object v0
.end method

.method private static final createPresetCard$lambda$2(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/LinearLayout;Lcom/gunes/tv/GunesAudioProEngine$Preset;Landroid/view/View;Z)V
    .locals 1

    if-eqz p4, :cond_0

    .line 790
    move-object p3, p1

    check-cast p3, Landroid/view/View;

    iput-object p3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedPresetView:Landroid/view/View;

    .line 791
    iput-object p3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    .line 792
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetScroll:Landroid/widget/HorizontalScrollView;

    invoke-direct {p0, v0, p3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->scrollChildIntoHorizontalCenter(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    .line 794
    :cond_0
    move-object p3, p1

    check-cast p3, Landroid/view/View;

    invoke-direct {p0, p3, p4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->applyTvFocusElevationAndScale(Landroid/view/View;Z)V

    .line 795
    sget-object p3, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {p3}, Lcom/gunes/tv/GunesAudioProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object p3

    if-ne p2, p3, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    invoke-direct {p0, p1, p2, p4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->stylePresetCard(Landroid/widget/LinearLayout;ZZ)V

    return-void
.end method

.method private static final createPresetCard$lambda$3(Lcom/gunes/tv/GunesAudioStudioOverlay;Lcom/gunes/tv/GunesAudioProEngine$Preset;Landroid/view/View;)V
    .locals 0

    .line 798
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->selectPresetFromUser(Lcom/gunes/tv/GunesAudioProEngine$Preset;)V

    return-void
.end method

.method private final createSliderRow(Ljava/lang/String;IILkotlin/jvm/functions/Function1;)Lkotlin/Triple;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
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

    .line 950
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 951
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 952
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x6

    .line 953
    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v3

    const/4 v4, 0x3

    invoke-direct {p0, v4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 954
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v3, 0x8

    .line 955
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 956
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 954
    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 959
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 960
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 961
    const-string p1, "#CBD5E1"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    .line 962
    invoke-virtual {v2, p1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v4, 0x1

    .line 963
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 964
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 966
    move-object v5, v2

    check-cast v5, Landroid/view/View;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result p3

    const/4 v7, -0x2

    invoke-direct {v6, p3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 968
    new-instance p3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {p3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 969
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "%"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {p3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 970
    const-string v5, "#7DD3FC"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 971
    invoke-virtual {p3, p1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 972
    invoke-virtual {p3}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p3, p1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const p1, 0x800005

    .line 973
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 976
    new-instance p1, Landroid/widget/SeekBar;

    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-direct {p1, v3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x64

    .line 977
    invoke-virtual {p1, v3}, Landroid/widget/SeekBar;->setMax(I)V

    const/4 v5, 0x5

    .line 978
    invoke-virtual {p1, v5}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    .line 979
    invoke-static {p2, v1, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 980
    invoke-virtual {p1, v4}, Landroid/widget/SeekBar;->setFocusable(Z)V

    .line 981
    new-instance p2, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda18;

    invoke-direct {p2, p0, v2, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda18;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 995
    new-instance p2, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda19;

    invoke-direct {p2, p0, p3, p4}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda19;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/TextView;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1040
    new-instance p2, Lcom/gunes/tv/GunesAudioStudioOverlay$createSliderRow$seek$1$3;

    invoke-direct {p2, p3, p4}, Lcom/gunes/tv/GunesAudioStudioOverlay$createSliderRow$seek$1$3;-><init>(Landroid/widget/TextView;Lkotlin/jvm/functions/Function1;)V

    check-cast p2, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1051
    move-object p2, p1

    check-cast p2, Landroid/view/View;

    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p4, v1, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast p4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1052
    move-object p2, p3

    check-cast p2, Landroid/view/View;

    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x24

    invoke-direct {p0, v1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v1

    invoke-direct {p4, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast p4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1053
    new-instance p2, Lkotlin/Triple;

    invoke-direct {p2, v0, p1, p3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p2
.end method

.method static synthetic createSliderRow$default(Lcom/gunes/tv/GunesAudioStudioOverlay;Ljava/lang/String;IILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlin/Triple;
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/16 p3, 0x68

    .line 944
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->createSliderRow(Ljava/lang/String;IILkotlin/jvm/functions/Function1;)Lkotlin/Triple;

    move-result-object p0

    return-object p0
.end method

.method private static final createSliderRow$lambda$3$0(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/view/View;Z)V
    .locals 1

    if-eqz p4, :cond_0

    .line 983
    iput-object p3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    :cond_0
    const/4 p3, -0x1

    if-eqz p4, :cond_1

    move v0, p3

    goto :goto_0

    .line 985
    :cond_1
    const-string v0, "#CBD5E1"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x0

    .line 986
    invoke-virtual {p1, v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 987
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v0, 0x8

    .line 988
    invoke-direct {p0, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p4, :cond_2

    .line 989
    const-string v0, "#330284C7"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p4, :cond_3

    const/4 p4, 0x2

    .line 991
    invoke-direct {p0, p4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result p0

    invoke-virtual {p1, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 987
    :cond_3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static final createSliderRow$lambda$3$1(Lcom/gunes/tv/GunesAudioStudioOverlay;Landroid/widget/TextView;Lkotlin/jvm/functions/Function1;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4

    .line 996
    const-string v0, "null cannot be cast to non-null type android.widget.SeekBar"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Landroid/widget/SeekBar;

    const/16 v0, 0x6f

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p4, v0, :cond_1

    .line 998
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    invoke-static {p0, v2, v3, v1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesAudioStudioOverlay;ZILjava/lang/Object;)V

    :cond_0
    return v3

    :cond_1
    packed-switch p4, :pswitch_data_0

    return v2

    .line 1003
    :pswitch_0
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_3

    const/16 p0, 0x16

    if-ne p4, p0, :cond_2

    const/4 p0, 0x5

    goto :goto_0

    :cond_2
    const/4 p0, -0x5

    .line 1005
    :goto_0
    invoke-virtual {p3}, Landroid/widget/SeekBar;->getProgress()I

    move-result p4

    add-int/2addr p4, p0

    const/16 p0, 0x64

    invoke-static {p4, v2, p0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    .line 1006
    invoke-virtual {p3}, Landroid/widget/SeekBar;->getProgress()I

    move-result p4

    if-eq p0, p4, :cond_3

    .line 1007
    invoke-virtual {p3, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1008
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "%"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1009
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return v3

    .line 1028
    :pswitch_1
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_4

    .line 1029
    iget-object p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekBass:Landroid/widget/SeekBar;

    iget-object p2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekTreble:Landroid/widget/SeekBar;

    iget-object p4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekVocal:Landroid/widget/SeekBar;

    iget-object p5, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekSurround:Landroid/widget/SeekBar;

    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekNight:Landroid/widget/SeekBar;

    filled-new-array {p1, p2, p4, p5, p0}, [Landroid/widget/SeekBar;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 1030
    invoke-interface {p0, p3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_4

    .line 1031
    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result p2

    if-ge p1, p2, :cond_4

    add-int/2addr p1, v3

    .line 1032
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->requestFocus()Z

    :cond_4
    return v3

    .line 1015
    :pswitch_2
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_9

    .line 1016
    iget-object p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekBass:Landroid/widget/SeekBar;

    iget-object p2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekTreble:Landroid/widget/SeekBar;

    iget-object p4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekVocal:Landroid/widget/SeekBar;

    iget-object p5, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekSurround:Landroid/widget/SeekBar;

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekNight:Landroid/widget/SeekBar;

    filled-new-array {p1, p2, p4, p5, v0}, [Landroid/widget/SeekBar;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 1017
    invoke-interface {p1, p3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p2

    if-lez p2, :cond_5

    sub-int/2addr p2, v3

    .line 1019
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->requestFocus()Z

    goto :goto_1

    .line 1021
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedActionView:Landroid/view/View;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p2

    if-nez p2, :cond_6

    move-object v1, p1

    :cond_6
    if-nez v1, :cond_8

    :cond_7
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnSlidersToggle:Landroid/widget/TextView;

    move-object v1, p0

    check-cast v1, Landroid/view/View;

    .line 1022
    :cond_8
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    :cond_9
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

    .line 1069
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    .line 1066
    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private final ensureActivePresetBeforeCompare()V
    .locals 2

    .line 514
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine;->isProcessingActive()Z

    move-result v0

    if-nez v0, :cond_2

    .line 515
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;

    .line 517
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine$Preset;->MUSIC_INSTRUMENT_HIFI:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    goto :goto_0

    .line 518
    :cond_0
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    goto :goto_0

    .line 519
    :cond_1
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine$Preset;->CINEMA_3D_FX:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 521
    :goto_0
    invoke-direct {p0, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->selectPresetFromUser(Lcom/gunes/tv/GunesAudioProEngine$Preset;)V

    :cond_2
    return-void
.end method

.method public static synthetic hideStudioDrawer$default(Lcom/gunes/tv/GunesAudioStudioOverlay;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    .line 487
    :cond_0
    invoke-virtual {p0, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->hideStudioDrawer(Z)V

    return-void
.end method

.method private final onUserAdjustedCustomSlider(Ljava/lang/String;I)V
    .locals 4

    .line 567
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->suppressSliderCallbacks:Z

    if-eqz v0, :cond_0

    return-void

    .line 568
    :cond_0
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesAudioProEngine;->setCompareRawBypassActive(Z)V

    .line 569
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->CUSTOM_MIXER:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-eq v0, v1, :cond_2

    .line 570
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekBass:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    const-string v3, "audio_custom_bass"

    invoke-virtual {v0, v1, v3, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 571
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekTreble:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    const-string v3, "audio_custom_treble"

    invoke-virtual {v0, v1, v3, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 572
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekVocal:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    const-string v3, "audio_custom_vocal"

    invoke-virtual {v0, v1, v3, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 573
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekSurround:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    const-string v3, "audio_custom_surround"

    invoke-virtual {v0, v1, v3, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 574
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekNight:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    const-string v3, "audio_custom_night"

    invoke-virtual {v0, v1, v3, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 575
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->CUSTOM_MIXER:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/PlayerSettingsManager;->setAudioProMode(Landroid/content/Context;Ljava/lang/String;)V

    .line 576
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;

    .line 577
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_2

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 578
    :cond_1
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/GunesAudioProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 580
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lcom/gunes/tv/GunesAudioProEngine$Preset;->CUSTOM_MIXER:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    invoke-virtual {v1, v2, v0, v3}, Lcom/gunes/tv/GunesAudioProEngine;->setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesAudioProEngine$Preset;)V

    .line 583
    :cond_2
    :goto_0
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v1, p1, p2}, Lcom/gunes/tv/PlayerSettingsManager;->setAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V

    .line 584
    invoke-direct {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->applyCurrentContextToEngine()V

    .line 585
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->syncAllUiStates()V

    .line 586
    iget-object p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final refreshTelemetryAndBadges()V
    .locals 8

    .line 631
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesAudioProEngine;->snapshotTelemetry(Landroid/content/Context;)Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;

    move-result-object v0

    .line 632
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getResolvedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v1

    .line 633
    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvPresetSubtitle:Landroid/widget/TextView;

    .line 634
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getAbCompareRawHold()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string/jumbo v3, "\ud83d\udc42 Kar\u015f\u0131la\u015ft\u0131rma Modu: \u015eu an i\u015flenmemi\u015f ham yay\u0131n sesini dinliyorsunuz"

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_0

    .line 635
    :cond_0
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v3

    sget-object v4, Lcom/gunes/tv/GunesAudioProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-ne v3, v4, :cond_1

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getSubtitle()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\ud83e\udd16 AI Ses Alg\u0131lad\u0131: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2014 "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_0

    .line 636
    :cond_1
    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getSubtitle()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    .line 633
    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 639
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getChannelCount()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_5

    const/4 v4, 0x2

    if-eq v2, v4, :cond_4

    const/4 v4, 0x6

    if-eq v2, v4, :cond_3

    const/16 v4, 0x8

    if-eq v2, v4, :cond_2

    .line 644
    const-string v2, "PCM"

    goto :goto_1

    .line 641
    :cond_2
    const-string v2, "7.1 Surround"

    goto :goto_1

    .line 640
    :cond_3
    const-string v2, "5.1 Surround"

    goto :goto_1

    .line 642
    :cond_4
    const-string v2, "Stereo"

    goto :goto_1

    .line 643
    :cond_5
    const-string v2, "Mono"

    .line 646
    :goto_1
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getSampleRateHz()I

    move-result v4

    if-lez v4, :cond_6

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getSampleRateHz()I

    move-result v4

    div-int/lit16 v4, v4, 0x3e8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "kHz "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_6
    const-string v2, "DSP Haz\u0131r"

    .line 647
    :goto_2
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getBoosters()Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    move-result-object v4

    invoke-virtual {v4}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->getActiveCount()I

    move-result v4

    .line 648
    const-string v5, ""

    if-lez v4, :cond_7

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " +"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\u26a1"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_7
    move-object v6, v5

    .line 650
    :goto_3
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getAbCompareRawHold()Z

    move-result v7

    if-eqz v7, :cond_8

    const-string v1, "HAM OR\u0130J\u0130NAL"

    goto :goto_4

    .line 651
    :cond_8
    sget-object v7, Lcom/gunes/tv/GunesAudioProEngine$Preset;->OFF:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-ne v1, v7, :cond_9

    if-lez v4, :cond_9

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "Ekstra ("

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u26a1)"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 652
    :cond_9
    sget-object v4, Lcom/gunes/tv/GunesAudioProEngine$Preset;->OFF:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-ne v1, v4, :cond_a

    const-string v1, "Kapal\u0131"

    goto :goto_4

    .line 653
    :cond_a
    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getShortChip()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 655
    :goto_4
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getLiveGainReductionDb()F

    move-result v4

    const v6, 0x3f4ccccd    # 0.8f

    cmpl-float v4, v4, v6

    if-ltz v4, :cond_b

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getAbCompareRawHold()Z

    move-result v4

    if-nez v4, :cond_b

    .line 656
    sget-object v4, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getLiveGainReductionDb()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v6, " \u2022 \ud83d\udee1\ufe0f -%.1fdB Patlama Bast\u0131r\u0131ld\u0131"

    invoke-static {v4, v6, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "format(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_5

    :cond_b
    move-object v3, v5

    .line 658
    :goto_5
    sget-object v4, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v4}, Lcom/gunes/tv/GunesAudioProEngine;->isProcessingActive()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getAbCompareRawHold()Z

    move-result v4

    if-nez v4, :cond_c

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->getSampleRateHz()I

    move-result v0

    if-lez v0, :cond_c

    const-string/jumbo v5, "\ud83d\udfe2 "

    .line 659
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2022 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 660
    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvTelemetryPill:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    .line 661
    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvTelemetryPill:Landroid/widget/TextView;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_d
    return-void
.end method

.method private final scrollChildIntoHorizontalCenter(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V
    .locals 1

    .line 755
    new-instance v0, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda16;

    invoke-direct {v0, p1, p2}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda16;-><init>(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final scrollChildIntoHorizontalCenter$lambda$0(Landroid/widget/HorizontalScrollView;Landroid/view/View;)V
    .locals 1

    .line 756
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    .line 757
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

    .line 758
    invoke-static {v0, p1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    invoke-virtual {p0, v0, p1}, Landroid/widget/HorizontalScrollView;->smoothScrollTo(II)V

    return-void
.end method

.method private final seedSlidersFromCurrentParamsIfNotCustom()V
    .locals 9

    const-string v0, "%"

    .line 547
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v1

    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;->CUSTOM_MIXER:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-ne v1, v2, :cond_0

    return-void

    .line 548
    :cond_0
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine;->getActiveParams()Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    move-result-object v1

    const/4 v2, 0x1

    .line 549
    iput-boolean v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->suppressSliderCallbacks:Z

    const/4 v2, 0x0

    .line 551
    :try_start_0
    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getBassDb()F

    move-result v3

    const/high16 v4, 0x40f00000    # 7.5f

    div-float/2addr v3, v4

    const/high16 v4, 0x42480000    # 50.0f

    mul-float/2addr v3, v4

    add-float/2addr v3, v4

    invoke-static {v3}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v3

    const/16 v5, 0x64

    invoke-static {v3, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    .line 552
    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getTrebleAirDb()F

    move-result v6

    const v7, 0x40d9999a    # 6.8f

    div-float/2addr v6, v7

    mul-float/2addr v6, v4

    add-float/2addr v6, v4

    invoke-static {v6}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v6

    invoke-static {v6, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    .line 553
    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getVocalPresenceDb()F

    move-result v7

    const/high16 v8, 0x40e00000    # 7.0f

    div-float/2addr v7, v8

    mul-float/2addr v7, v4

    add-float/2addr v7, v4

    invoke-static {v7}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    invoke-static {v4, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    .line 554
    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getSurroundWidth()F

    move-result v7

    const v8, 0x3f59999a    # 0.85f

    div-float/2addr v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    invoke-static {v7}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v7

    invoke-static {v7, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    .line 555
    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getNightLeveler()F

    move-result v1

    mul-float/2addr v1, v8

    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    invoke-static {v1, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    .line 556
    iget-object v5, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekBass:Landroid/widget/SeekBar;

    invoke-virtual {v5, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v5, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvBassVal:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 557
    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekTreble:Landroid/widget/SeekBar;

    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvTrebleVal:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 558
    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekVocal:Landroid/widget/SeekBar;

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvVocalVal:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 559
    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekSurround:Landroid/widget/SeekBar;

    invoke-virtual {v3, v7}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvSurroundVal:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 560
    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekNight:Landroid/widget/SeekBar;

    invoke-virtual {v3, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->tvNightVal:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 562
    iput-boolean v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->suppressSliderCallbacks:Z

    return-void

    :catchall_0
    move-exception v0

    iput-boolean v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->suppressSliderCallbacks:Z

    throw v0
.end method

.method private final selectPresetFromUser(Lcom/gunes/tv/GunesAudioProEngine$Preset;)V
    .locals 4

    .line 526
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;

    .line 527
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/gunes/tv/GunesAudioProEngine;->setCompareRawBypassActive(Z)V

    .line 528
    sget-object v1, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/PlayerSettingsManager;->setAudioProMode(Landroid/content/Context;Ljava/lang/String;)V

    .line 529
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_2

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 530
    :cond_0
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/GunesAudioProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 532
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->OFF:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-ne p1, v1, :cond_1

    .line 533
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Lcom/gunes/tv/GunesAudioProEngine;->setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesAudioProEngine$Preset;)V

    goto :goto_0

    .line 535
    :cond_1
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0, p1}, Lcom/gunes/tv/GunesAudioProEngine;->setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesAudioProEngine$Preset;)V

    .line 538
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->applyCurrentContextToEngine()V

    .line 539
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine$Preset;->CUSTOM_MIXER:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-eq p1, v0, :cond_3

    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine$Preset;->OFF:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-eq p1, v0, :cond_3

    .line 540
    invoke-direct {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->seedSlidersFromCurrentParamsIfNotCustom()V

    .line 542
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->syncAllUiStates()V

    .line 543
    iget-object p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final setupTvRemoteNavigation()V
    .locals 8

    .line 666
    new-instance v0, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    .line 667
    new-instance v4, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    .line 668
    new-instance v5, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    .line 672
    new-instance v6, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda6;

    invoke-direct {v6, p0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    .line 676
    new-instance v3, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    .line 697
    new-instance v1, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda8;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .line 746
    iget-object v3, v2, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View$OnKeyListener;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 747
    iget-object v0, v2, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v3, "<get-values>(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 1075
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

    .line 747
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7, v4}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View$OnKeyListener;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    goto :goto_0

    .line 748
    :cond_0
    iget-object v0, v2, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostDialogue:Landroid/widget/TextView;

    iget-object v3, v2, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostNightGuard:Landroid/widget/TextView;

    iget-object v4, v2, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostSurround3d:Landroid/widget/TextView;

    iget-object v7, v2, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostDeepBass:Landroid/widget/TextView;

    filled-new-array {v0, v3, v4, v7}, [Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1077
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

    .line 749
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v5}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View$OnKeyListener;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    goto :goto_1

    .line 750
    :cond_1
    iget-object v0, v2, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnTrackLanguagePicker:Landroid/widget/TextView;

    iget-object v3, v2, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnSlidersToggle:Landroid/widget/TextView;

    iget-object v4, v2, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnAbCompareToggle:Landroid/widget/TextView;

    iget-object v5, v2, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    filled-new-array {v0, v3, v4, v5}, [Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1079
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

    .line 751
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

.method private static final setupTvRemoteNavigation$lambda$0(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;
    .locals 3

    .line 666
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 1081
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1082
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

    .line 666
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 1082
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1083
    :cond_1
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final setupTvRemoteNavigation$lambda$1(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;
    .locals 3

    .line 667
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    const-string v0, "<get-values>(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Iterable;

    .line 1084
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1085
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

    .line 667
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 1085
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1086
    :cond_1
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final setupTvRemoteNavigation$lambda$2(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;
    .locals 3

    .line 669
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostDialogue:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostNightGuard:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostSurround3d:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostDeepBass:Landroid/widget/TextView;

    filled-new-array {v0, v1, v2, p0}, [Landroid/widget/TextView;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 1087
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1088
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

    .line 670
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 1088
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1089
    :cond_1
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final setupTvRemoteNavigation$lambda$3(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;
    .locals 3

    .line 673
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnTrackLanguagePicker:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnSlidersToggle:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnAbCompareToggle:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    filled-new-array {v0, v1, v2, p0}, [Landroid/widget/TextView;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 1090
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1091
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

    .line 674
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 1091
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1092
    :cond_1
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final setupTvRemoteNavigation$lambda$4(Lcom/gunes/tv/GunesAudioStudioOverlay;)Ljava/util/List;
    .locals 4

    .line 677
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->slidersSection:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 678
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 680
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekBass:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekTreble:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekVocal:Landroid/widget/SeekBar;

    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekSurround:Landroid/widget/SeekBar;

    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->seekNight:Landroid/widget/SeekBar;

    filled-new-array {v0, v1, v2, v3, p0}, [Landroid/widget/SeekBar;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static final setupTvRemoteNavigation$lambda$8(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;)Landroid/view/View$OnKeyListener;
    .locals 9

    const-string v0, "itemsProvider"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 698
    new-instance v1, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda20;

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    move v4, p5

    move-object v3, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda20;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    return-object v1
.end method

.method private static final setupTvRemoteNavigation$lambda$8$0(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4

    const/16 v0, 0x6f

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p8, v0, :cond_1

    .line 700
    invoke-virtual {p9}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-static {p0, v1, v2, p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesAudioStudioOverlay;ZILjava/lang/Object;)V

    :cond_0
    return v2

    :cond_1
    const/4 v0, 0x3

    const/4 v3, 0x2

    packed-switch p8, :pswitch_data_0

    return v1

    .line 713
    :pswitch_0
    invoke-virtual {p9}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_2

    .line 714
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 715
    invoke-interface {p0, p7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_2

    .line 716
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

    .line 705
    :pswitch_1
    invoke-virtual {p9}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_3

    .line 706
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 707
    invoke-interface {p0, p7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-lez p1, :cond_3

    sub-int/2addr p1, v2

    .line 708
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_3
    return v2

    .line 731
    :pswitch_2
    invoke-virtual {p9}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_8

    if-eqz p2, :cond_7

    if-eq p2, v2, :cond_6

    if-eq p2, v3, :cond_5

    if-eq p2, v0, :cond_4

    goto :goto_0

    .line 736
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

    .line 735
    :cond_5
    invoke-static {p0, p6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$preferredAction(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 734
    :cond_6
    invoke-static {p0, p5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$preferredBooster(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 733
    :cond_7
    invoke-static {p0, p4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$preferredPreset(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_8
    :goto_0
    return v2

    .line 721
    :pswitch_3
    invoke-virtual {p9}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_c

    if-eq p2, v2, :cond_b

    if-eq p2, v3, :cond_a

    if-eq p2, v0, :cond_9

    goto :goto_1

    .line 725
    :cond_9
    invoke-static {p0, p5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$preferredBooster(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 724
    :cond_a
    invoke-static {p0, p4}, Lcom/gunes/tv/GunesAudioStudioOverlay;->setupTvRemoteNavigation$preferredPreset(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    .line 723
    :cond_b
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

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

.method private static final setupTvRemoteNavigation$preferredAction(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/GunesAudioStudioOverlay;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Ljava/util/List<",
            "+",
            "Landroid/widget/TextView;",
            ">;>;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 694
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedActionView:Landroid/view/View;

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

    .line 695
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

.method private static final setupTvRemoteNavigation$preferredBooster(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/GunesAudioStudioOverlay;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Ljava/util/List<",
            "+",
            "Landroid/widget/TextView;",
            ">;>;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 690
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedBoosterView:Landroid/view/View;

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

    .line 691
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

.method private static final setupTvRemoteNavigation$preferredPreset(Lcom/gunes/tv/GunesAudioStudioOverlay;Lkotlin/jvm/functions/Function0;)Landroid/view/View;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/GunesAudioStudioOverlay;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Ljava/util/List<",
            "+",
            "Landroid/widget/LinearLayout;",
            ">;>;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 685
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedPresetView:Landroid/view/View;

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

    .line 686
    :cond_2
    :goto_1
    iget-object p0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    if-eqz p0, :cond_3

    .line 685
    check-cast p0, Landroid/view/View;

    return-object p0

    .line 687
    :cond_3
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method private static final showStudioDrawer$lambda$0(Lcom/gunes/tv/GunesAudioStudioOverlay;)V
    .locals 1

    .line 476
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    if-eqz v0, :cond_0

    .line 477
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->ensureFocusInsideDrawer()Z

    :cond_0
    return-void
.end method

.method private static final showStudioDrawer$lambda$1(Lcom/gunes/tv/GunesAudioStudioOverlay;)V
    .locals 1

    .line 481
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    if-eqz v0, :cond_0

    .line 482
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->ensureFocusInsideDrawer()Z

    :cond_0
    return-void
.end method

.method private final styleBoosterPill(Landroid/widget/TextView;Z)V
    .locals 4

    .line 868
    invoke-virtual {p1}, Landroid/widget/TextView;->hasFocus()Z

    move-result v0

    if-eqz p2, :cond_0

    .line 869
    const-string v1, "#D1FAE5"

    goto :goto_0

    :cond_0
    const-string v1, "#E2E8F0"

    :goto_0
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 870
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v2, 0x9

    .line 871
    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 874
    const-string v2, "#334155"

    if-eqz p2, :cond_1

    if-eqz v0, :cond_1

    const-string v3, "#66059669"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_1
    if-eqz p2, :cond_2

    .line 875
    const-string v3, "#4D059669"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    .line 876
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    .line 877
    :cond_3
    const-string v3, "#172033"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 872
    :goto_1
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz v0, :cond_4

    const/4 v3, 0x3

    goto :goto_2

    :cond_4
    const/4 v3, 0x1

    .line 881
    :goto_2
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v3

    if-eqz v0, :cond_5

    const/4 p2, -0x1

    goto :goto_3

    :cond_5
    if-eqz p2, :cond_6

    .line 884
    const-string p2, "#10B981"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    goto :goto_3

    .line 885
    :cond_6
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    .line 880
    :goto_3
    invoke-virtual {v1, v3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 870
    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private final stylePresetCard(Landroid/widget/LinearLayout;ZZ)V
    .locals 4

    const/4 v0, 0x0

    .line 805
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

    .line 808
    const-string v2, "#082F49"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    goto :goto_1

    :cond_1
    if-eqz p3, :cond_2

    .line 809
    const-string v2, "#E0F2FE"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    goto :goto_1

    :cond_2
    move v2, v1

    .line 806
    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 813
    :cond_3
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v2, 0xb

    .line 814
    invoke-direct {p0, v2}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 817
    const-string v2, "#334155"

    if-eqz p2, :cond_4

    const-string v3, "#38BDF8"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_2

    :cond_4
    if-eqz p3, :cond_5

    .line 818
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_2

    .line 819
    :cond_5
    const-string v3, "#1E293B"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 815
    :goto_2
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p3, :cond_6

    const/4 v3, 0x3

    goto :goto_3

    :cond_6
    const/4 v3, 0x1

    .line 823
    :goto_3
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v3

    if-eqz p3, :cond_7

    goto :goto_4

    :cond_7
    if-eqz p2, :cond_8

    .line 826
    const-string p2, "#7DD3FC"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    goto :goto_4

    .line 827
    :cond_8
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 822
    :goto_4
    invoke-virtual {v0, v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 813
    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private final styleTogglePill(Landroid/widget/TextView;Z)V
    .locals 4

    .line 921
    invoke-virtual {p1}, Landroid/widget/TextView;->hasFocus()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz p2, :cond_0

    .line 922
    const-string v2, "#E0F2FE"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 923
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v3, 0x9

    .line 924
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_1

    if-eqz v0, :cond_1

    .line 927
    const-string v3, "#660284C7"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_1
    if-eqz p2, :cond_2

    .line 928
    const-string v3, "#440284C7"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    .line 929
    const-string v3, "#334155"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    .line 930
    :cond_3
    const-string v3, "#1E293B"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 925
    :goto_1
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz v0, :cond_4

    const/4 v3, 0x3

    goto :goto_2

    :cond_4
    const/4 v3, 0x1

    .line 934
    :goto_2
    invoke-direct {p0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->dp(I)I

    move-result v3

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    if-eqz p2, :cond_6

    .line 937
    const-string p2, "#38BDF8"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    goto :goto_3

    .line 938
    :cond_6
    const-string p2, "#475569"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 933
    :goto_3
    invoke-virtual {v2, v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 923
    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public final ensureFocusInsideDrawer()Z
    .locals 2

    .line 443
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 444
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->hasFocusInsideDrawer()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    .line 445
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    const/high16 v1, 0x40000

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    .line 446
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 447
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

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

    .line 448
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_4

    .line 447
    :goto_1
    check-cast v0, Landroid/view/View;

    goto :goto_2

    .line 449
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    goto :goto_1

    .line 450
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    check-cast v0, Landroid/view/View;

    .line 451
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

    .line 500
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 501
    invoke-static {p0, v1, v2, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesAudioStudioOverlay;ZILjava/lang/Object;)V

    return v2

    :cond_0
    return v1
.end method

.method public final hasFocusInsideDrawer()Z
    .locals 3

    .line 432
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 433
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->findFocus()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    :goto_0
    if-eqz v0, :cond_4

    .line 436
    iget-object v2, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    if-ne v0, v2, :cond_2

    const/4 v0, 0x1

    return v0

    .line 437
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

    .line 488
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 489
    iput-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    .line 490
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/GunesAudioProEngine;->setCompareRawBypassActive(Z)V

    .line 491
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 492
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->telemetryTicker:Lcom/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 493
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onStateChanged:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    if-eqz p1, :cond_1

    .line 495
    iget-object p1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onDrawerClosed:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method public final isStudioOpen()Z
    .locals 1

    .line 429
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    return v0
.end method

.method public final release()V
    .locals 2

    .line 508
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->telemetryTicker:Lcom/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 509
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesAudioProEngine;->setCompareRawBypassActive(Z)V

    .line 510
    iput-boolean v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    return-void
.end method

.method public final showStudioDrawer()V
    .locals 4

    const/4 v0, 0x1

    .line 455
    iput-boolean v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isDrawerOpen:Z

    .line 456
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->rootLayout:Landroid/view/ViewGroup;

    const/high16 v1, 0x40000

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    .line 457
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 458
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->onHideOtherOverlaysRequested:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 459
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesAudioProEngine;->setCompareRawBypassActive(Z)V

    .line 460
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 461
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 462
    invoke-direct {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->applyCurrentContextToEngine()V

    .line 463
    invoke-direct {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->seedSlidersFromCurrentParamsIfNotCustom()V

    .line 464
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->syncAllUiStates()V

    .line 466
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->telemetryTicker:Lcom/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 467
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->telemetryTicker:Lcom/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 469
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    :goto_0
    check-cast v0, Landroid/view/View;

    goto :goto_1

    .line 470
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 471
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnCloseDrawer:Landroid/widget/TextView;

    check-cast v0, Landroid/view/View;

    .line 472
    :goto_1
    iput-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedPresetView:Landroid/view/View;

    .line 473
    iput-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->lastFocusedDrawerView:Landroid/view/View;

    .line 474
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 475
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->drawerContainer:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 480
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/gunes/tv/GunesAudioStudioOverlay$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/GunesAudioStudioOverlay;)V

    const-wide/16 v2, 0x5a

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final syncAllUiStates()V
    .locals 8

    .line 602
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine;->getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v0

    .line 603
    iget-object v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->contextStateProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;

    .line 604
    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive()Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/gunes/tv/GunesAudioProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 606
    :goto_0
    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->presetCardViews:Ljava/util/LinkedHashMap;

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gunes/tv/GunesAudioProEngine$Preset;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    if-ne v7, v0, :cond_1

    goto :goto_2

    :cond_1
    move v5, v6

    .line 607
    :goto_2
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->hasFocus()Z

    move-result v6

    invoke-direct {p0, v4, v5, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->stylePresetCard(Landroid/widget/LinearLayout;ZZ)V

    goto :goto_1

    .line 610
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostDialogue:Landroid/widget/TextView;

    sget-object v3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    const-string v7, "audio_boost_dialogue"

    invoke-virtual {v3, v4, v7}, Lcom/gunes/tv/PlayerSettingsManager;->isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    .line 611
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostNightGuard:Landroid/widget/TextView;

    sget-object v3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    const-string v7, "audio_boost_night_guard"

    invoke-virtual {v3, v4, v7}, Lcom/gunes/tv/PlayerSettingsManager;->isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    .line 612
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostSurround3d:Landroid/widget/TextView;

    sget-object v3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    const-string v7, "audio_boost_surround_3d"

    invoke-virtual {v3, v4, v7}, Lcom/gunes/tv/PlayerSettingsManager;->isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    .line 613
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnBoostDeepBass:Landroid/widget/TextView;

    sget-object v3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v4, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->ctx:Landroid/content/Context;

    const-string v7, "audio_boost_deep_bass"

    invoke-virtual {v3, v4, v7}, Lcom/gunes/tv/PlayerSettingsManager;->isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleBoosterPill(Landroid/widget/TextView;Z)V

    .line 615
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine;->getCompareRawBypassActive()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine;->isProcessingActive()Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v5

    goto :goto_3

    :cond_3
    move v0, v6

    .line 616
    :goto_3
    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnAbCompareToggle:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    const-string/jumbo v4, "\ud83d\udc42 \u015eu An: Orijinal (Kapat)"

    goto :goto_4

    :cond_4
    const-string/jumbo v4, "\ud83d\udc42 Orijinal ile Test Et"

    :goto_4
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 617
    iget-object v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnAbCompareToggle:Landroid/widget/TextView;

    invoke-direct {p0, v3, v0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    .line 618
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnSlidersToggle:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isSlidersExpanded:Z

    invoke-direct {p0, v0, v3}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    .line 619
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnTrackLanguagePicker:Landroid/widget/TextView;

    invoke-direct {p0, v0, v6}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    .line 621
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnTrackLanguagePicker:Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isRadio()Z

    move-result v3

    const/16 v4, 0x8

    if-eqz v3, :cond_5

    move v3, v4

    goto :goto_5

    :cond_5
    move v3, v6

    :goto_5
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 622
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->isLive()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;->getChannelId()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_7

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_6

    :cond_6
    move v1, v6

    goto :goto_7

    :cond_7
    :goto_6
    move v1, v4

    :goto_7
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 623
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    if-eqz v2, :cond_8

    const-string/jumbo v1, "\ud83d\udccc Kanal Haf\u0131zas\u0131nda \u2713"

    goto :goto_8

    :cond_8
    const-string/jumbo v1, "\ud83d\udccc Kanala Sabitle"

    :goto_8
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 624
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->btnPinChannelToggle:Landroid/widget/TextView;

    if-eqz v2, :cond_9

    goto :goto_9

    :cond_9
    move v5, v6

    :goto_9
    invoke-direct {p0, v0, v5}, Lcom/gunes/tv/GunesAudioStudioOverlay;->styleTogglePill(Landroid/widget/TextView;Z)V

    .line 626
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->slidersSection:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioStudioOverlay;->isSlidersExpanded:Z

    if-eqz v1, :cond_a

    goto :goto_a

    :cond_a
    move v6, v4

    :goto_a
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 627
    invoke-direct {p0}, Lcom/gunes/tv/GunesAudioStudioOverlay;->refreshTelemetryAndBadges()V

    return-void
.end method
