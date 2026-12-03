package com.gunes.tv;

import android.app.Activity;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.app.NotificationCompat;
import androidx.core.view.GravityCompat;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.ui.PlayerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.messaging.Constants;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Triple;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: GunesVisionStudioOverlay.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000»\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\b\f\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000e\n\u0002\b\u0018\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006*\u0001L\b\u0007\u0018\u00002\u00020\u0001:\u0004\u0087\u0001\u0088\u0001B{\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u000e\u0010\u0006\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\b0\u0007\u0012\u000e\u0010\t\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\n0\u0007\u0012\f\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\f0\u0007\u0012\b\u0010\r\u001a\u0004\u0018\u00010\u000e\u0012\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00100\u0007\u0012\u000e\b\u0002\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00100\u0007\u0012\f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00100\u0007¢\u0006\u0004\b\u0013\u0010\u0014J\u0006\u0010N\u001a\u00020HJ\u0006\u0010O\u001a\u00020HJ\u0006\u0010P\u001a\u00020HJ\u0006\u0010Q\u001a\u00020HJ\u0006\u0010R\u001a\u00020\u0010J\u0010\u0010S\u001a\u00020\u00102\b\b\u0002\u0010T\u001a\u00020HJ\u0006\u0010U\u001a\u00020HJ\u0016\u0010V\u001a\u00020H2\u0006\u0010W\u001a\u00020X2\u0006\u0010Y\u001a\u00020ZJ\u0006\u0010[\u001a\u00020\u0010J\b\u0010\\\u001a\u00020\u0010H\u0002J\u0010\u0010]\u001a\u00020\u00102\u0006\u0010^\u001a\u00020@H\u0002J\b\u0010_\u001a\u00020\u0010H\u0002J\u0018\u0010`\u001a\u00020\u00102\u0006\u0010a\u001a\u00020b2\u0006\u0010c\u001a\u00020XH\u0002J\b\u0010d\u001a\u00020\u0010H\u0002J\u0006\u0010e\u001a\u00020\u0010J\b\u0010f\u001a\u00020\u0010H\u0002J\b\u0010g\u001a\u00020\u0010H\u0002J\u0018\u0010h\u001a\u00020\u00102\u0006\u0010i\u001a\u00020#2\u0006\u0010j\u001a\u00020CH\u0002J\u0018\u0010k\u001a\u00020\u00102\u0006\u0010l\u001a\u00020C2\u0006\u0010m\u001a\u00020HH\u0002J\u0010\u0010n\u001a\u00020\u001c2\u0006\u0010^\u001a\u00020@H\u0002J \u0010o\u001a\u00020\u00102\u0006\u0010p\u001a\u00020\u001c2\u0006\u0010q\u001a\u00020H2\u0006\u0010m\u001a\u00020HH\u0002J\u001e\u0010r\u001a\u00020\u001e2\u0006\u0010s\u001a\u00020b2\f\u0010t\u001a\b\u0012\u0004\u0012\u00020\u00100\u0007H\u0002J \u0010u\u001a\u00020\u001e2\u0006\u0010s\u001a\u00020b2\u0006\u0010a\u001a\u00020b2\u0006\u0010v\u001a\u00020bH\u0002J\u0018\u0010w\u001a\u00020\u00102\u0006\u0010l\u001a\u00020\u001e2\u0006\u0010x\u001a\u00020HH\u0002J\u0018\u0010y\u001a\u00020\u00102\u0006\u0010l\u001a\u00020\u001e2\u0006\u0010x\u001a\u00020HH\u0002JT\u0010z\u001a\u0014\u0012\u0004\u0012\u00020\u001c\u0012\u0004\u0012\u000204\u0012\u0004\u0012\u00020\u001e0{2\u0006\u0010|\u001a\u00020b2\u0006\u0010}\u001a\u00020X2\b\b\u0002\u0010~\u001a\u00020X2\b\b\u0002\u0010\u007f\u001a\u00020X2\u0014\u0010\u0080\u0001\u001a\u000f\u0012\u0004\u0012\u00020X\u0012\u0004\u0012\u00020\u00100\u0081\u0001H\u0002J\u0015\u0010\u0082\u0001\u001a\u00030\u0083\u00012\t\b\u0002\u0010\u0084\u0001\u001a\u00020XH\u0002J\u0012\u0010\u0085\u0001\u001a\u00020X2\u0007\u0010\u0086\u0001\u001a\u00020XH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\t\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\n0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\f0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00100\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00100\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00100\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010\u0019\u001a\u00060\u001aR\u00020\u0000X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u001cX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020#X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020#X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u001cX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u001cX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00103\u001a\u000204X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000204X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00108\u001a\u000204X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u000204X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u000204X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R*\u0010>\u001a\u001e\u0012\u0004\u0012\u00020@\u0012\u0004\u0012\u00020\u001c0?j\u000e\u0012\u0004\u0012\u00020@\u0012\u0004\u0012\u00020\u001c`AX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010B\u001a\u0004\u0018\u00010CX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010D\u001a\u0004\u0018\u00010CX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010E\u001a\u0004\u0018\u00010CX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010F\u001a\u0004\u0018\u00010CX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010G\u001a\u00020HX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010I\u001a\u00020HX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020HX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010K\u001a\u00020LX\u0082\u0004¢\u0006\u0004\n\u0002\u0010M¨\u0006\u0089\u0001"}, d2 = {"Lcom/gunes/tv/GunesVisionStudioOverlay;", "", "rootLayout", "Landroid/view/ViewGroup;", "playerView", "Landroidx/media3/ui/PlayerView;", "playerProvider", "Lkotlin/Function0;", "Landroidx/media3/exoplayer/ExoPlayer;", "activityProvider", "Landroid/app/Activity;", "contextStateProvider", "Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;", "ambilightController", "Lcom/gunes/tv/AmbilightCinemaController;", "onHidePlayerControlsRequested", "", "onDrawerClosed", "onStateChanged", "<init>", "(Landroid/view/ViewGroup;Landroidx/media3/ui/PlayerView;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AmbilightCinemaController;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V", "ctx", "Landroid/content/Context;", "mainHandler", "Landroid/os/Handler;", "wipeInteractiveLayer", "Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;", "drawerContainer", "Landroid/widget/LinearLayout;", "tvTelemetryPill", "Landroid/widget/TextView;", "tvPresetSubtitle", "btnCloseDrawer", "presetCardsRow", "presetScroll", "Landroid/widget/HorizontalScrollView;", "boostersScroll", "actionsScroll", "btnWipeToggle", "btnLoupeToggle", "btnAmbilightToggle", "btnAfrToggle", "btnPinChannelToggle", "btnSlidersToggle", "floatingExitCompareBtn", "btnBoostMotion", "btnBoostHdr", "btnBoostCrystalHd", "btnBoostQuantumColor", "slidersSection", "wipeSliderRow", "seekWipePos", "Landroid/widget/SeekBar;", "tvWipePct", "seekTurf", "tvTurfVal", "seekSharp", "tvSharpVal", "seekClean", "tvCleanVal", "seekHdr", "tvHdrVal", "presetCardViews", "Ljava/util/LinkedHashMap;", "Lcom/gunes/tv/GunesVisionProEngine$Preset;", "Lkotlin/collections/LinkedHashMap;", "lastFocusedPresetView", "Landroid/view/View;", "lastFocusedBoosterView", "lastFocusedActionView", "lastFocusedDrawerView", "isDrawerOpen", "", "isSlidersExpanded", "suppressSliderCallbacks", "telemetryTicker", "com/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1", "Lcom/gunes/tv/GunesVisionStudioOverlay$telemetryTicker$1;", "isStudioOpen", "isComparisonOverlayActive", "hasFocusInsideDrawer", "ensureFocusInsideDrawer", "showStudioDrawer", "hideStudioDrawer", "notifyClosed", "handleBackPress", "handleTvKeyWhenDrawerClosed", "keyCode", "", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "release", "ensureActivePresetBeforeCompare", "selectPresetFromUser", "preset", "seedSlidersFromCurrentParamsIfNotCustom", "onUserAdjustedCustomSlider", "prefKey", "", "pct", "applyCurrentContextToEngine", "syncAllUiStates", "refreshTelemetryAndBadges", "setupTvRemoteNavigation", "scrollChildIntoHorizontalCenter", "scrollView", "child", "applyTvFocusElevationAndScale", "view", "hasFocus", "createPresetCard", "stylePresetCard", "card", "isSelected", "createActionPill", "text", "onClick", "createBoosterPill", "toastOn", "styleBoosterPill", "isActive", "styleTogglePill", "createSliderRow", "Lkotlin/Triple;", Constants.ScionAnalytics.PARAM_LABEL, "initialProgress", "minPct", "maxPct", "onProgress", "Lkotlin/Function1;", "actionLayoutParams", "Landroid/widget/LinearLayout$LayoutParams;", "marginEndDp", "dp", "value", "PlaybackContextSnapshot", "WipeCurtainHudView", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class GunesVisionStudioOverlay {
    public static final int $stable = 8;
    private final HorizontalScrollView actionsScroll;
    private final Function0<Activity> activityProvider;
    private final AmbilightCinemaController ambilightController;
    private final HorizontalScrollView boostersScroll;
    private final TextView btnAfrToggle;
    private final TextView btnAmbilightToggle;
    private final TextView btnBoostCrystalHd;
    private final TextView btnBoostHdr;
    private final TextView btnBoostMotion;
    private final TextView btnBoostQuantumColor;
    private final TextView btnCloseDrawer;
    private final TextView btnLoupeToggle;
    private final TextView btnPinChannelToggle;
    private final TextView btnSlidersToggle;
    private final TextView btnWipeToggle;
    private final Function0<PlaybackContextSnapshot> contextStateProvider;
    private final Context ctx;
    private final LinearLayout drawerContainer;
    private final TextView floatingExitCompareBtn;
    private boolean isDrawerOpen;
    private boolean isSlidersExpanded;
    private View lastFocusedActionView;
    private View lastFocusedBoosterView;
    private View lastFocusedDrawerView;
    private View lastFocusedPresetView;
    private final Handler mainHandler;
    private final Function0<Unit> onDrawerClosed;
    private final Function0<Unit> onHidePlayerControlsRequested;
    private final Function0<Unit> onStateChanged;
    private final Function0<ExoPlayer> playerProvider;
    private final PlayerView playerView;
    private final LinkedHashMap<GunesVisionProEngine.Preset, LinearLayout> presetCardViews;
    private final LinearLayout presetCardsRow;
    private final HorizontalScrollView presetScroll;
    private final ViewGroup rootLayout;
    private final SeekBar seekClean;
    private final SeekBar seekHdr;
    private final SeekBar seekSharp;
    private final SeekBar seekTurf;
    private final SeekBar seekWipePos;
    private final LinearLayout slidersSection;
    private boolean suppressSliderCallbacks;
    private final GunesVisionStudioOverlay$telemetryTicker$1 telemetryTicker;
    private final TextView tvCleanVal;
    private final TextView tvHdrVal;
    private final TextView tvPresetSubtitle;
    private final TextView tvSharpVal;
    private final TextView tvTelemetryPill;
    private final TextView tvTurfVal;
    private final TextView tvWipePct;
    private final WipeCurtainHudView wipeInteractiveLayer;
    private final LinearLayout wipeSliderRow;

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v4, types: [com.gunes.tv.GunesVisionStudioOverlay$telemetryTicker$1] */
    public GunesVisionStudioOverlay(ViewGroup rootLayout, PlayerView playerView, Function0<? extends ExoPlayer> playerProvider, Function0<? extends Activity> activityProvider, Function0<PlaybackContextSnapshot> contextStateProvider, AmbilightCinemaController ambilightCinemaController, Function0<Unit> onHidePlayerControlsRequested, Function0<Unit> onDrawerClosed, Function0<Unit> onStateChanged) {
        Intrinsics.checkNotNullParameter(rootLayout, "rootLayout");
        Intrinsics.checkNotNullParameter(playerView, "playerView");
        Intrinsics.checkNotNullParameter(playerProvider, "playerProvider");
        Intrinsics.checkNotNullParameter(activityProvider, "activityProvider");
        Intrinsics.checkNotNullParameter(contextStateProvider, "contextStateProvider");
        Intrinsics.checkNotNullParameter(onHidePlayerControlsRequested, "onHidePlayerControlsRequested");
        Intrinsics.checkNotNullParameter(onDrawerClosed, "onDrawerClosed");
        Intrinsics.checkNotNullParameter(onStateChanged, "onStateChanged");
        this.rootLayout = rootLayout;
        this.playerView = playerView;
        this.playerProvider = playerProvider;
        this.activityProvider = activityProvider;
        this.contextStateProvider = contextStateProvider;
        this.ambilightController = ambilightCinemaController;
        this.onHidePlayerControlsRequested = onHidePlayerControlsRequested;
        this.onDrawerClosed = onDrawerClosed;
        this.onStateChanged = onStateChanged;
        Context context = rootLayout.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        this.ctx = context;
        this.mainHandler = new Handler(Looper.getMainLooper());
        this.presetCardViews = new LinkedHashMap<>();
        this.telemetryTicker = new Runnable() { // from class: com.gunes.tv.GunesVisionStudioOverlay$telemetryTicker$1
            @Override // java.lang.Runnable
            public void run() {
                if (this.this$0.isDrawerOpen) {
                    this.this$0.refreshTelemetryAndBadges();
                    this.this$0.mainHandler.postDelayed(this, 1200L);
                }
            }
        };
        WipeCurtainHudView wipeCurtainHudView = new WipeCurtainHudView(this, context);
        wipeCurtainHudView.setVisibility(8);
        this.wipeInteractiveLayer = wipeCurtainHudView;
        int iIndexOfChild = rootLayout.indexOfChild(playerView);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        if (iIndexOfChild >= 0) {
            rootLayout.addView(wipeCurtainHudView, iIndexOfChild + 1, layoutParams);
        } else {
            rootLayout.addView(wipeCurtainHudView, layoutParams);
        }
        TextView textViewCreateActionPill = createActionPill("✕ Karşılaştırmayı Kapat", new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay._init_$lambda$2(this.f$0);
            }
        });
        textViewCreateActionPill.setVisibility(8);
        textViewCreateActionPill.setFocusable(false);
        this.floatingExitCompareBtn = textViewCreateActionPill;
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(-2, dp(34));
        layoutParams2.addRule(10);
        layoutParams2.addRule(21);
        layoutParams2.topMargin = dp(18);
        layoutParams2.setMarginEnd(dp(18));
        Unit unit = Unit.INSTANCE;
        rootLayout.addView(textViewCreateActionPill, layoutParams2);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setVisibility(8);
        linearLayout.setClickable(true);
        linearLayout.setFocusable(false);
        linearLayout.setDescendantFocusability(262144);
        linearLayout.setClipChildren(false);
        linearLayout.setClipToPadding(false);
        linearLayout.setPadding(dp(16), dp(12), dp(16), dp(14));
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{Color.parseColor("#F0070B14"), Color.parseColor("#D80F172A")});
        gradientDrawable.setCornerRadii(new float[]{dp(20), dp(20), dp(20), dp(20), 0.0f, 0.0f, 0.0f, 0.0f});
        gradientDrawable.setStroke(dp(1), Color.parseColor("#55F59E0B"));
        linearLayout.setBackground(gradientDrawable);
        this.drawerContainer = linearLayout;
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setClipChildren(false);
        linearLayout2.setClipToPadding(false);
        TextView textView = new TextView(context);
        textView.setText("✨ Güneş Vision Pro");
        textView.setTextColor(-1);
        textView.setTextSize(2, 15.0f);
        textView.setTypeface(textView.getTypeface(), 1);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.setMarginEnd(dp(10));
        Unit unit2 = Unit.INSTANCE;
        linearLayout2.addView(textView, layoutParams3);
        TextView textView2 = new TextView(context);
        textView2.setText("Süper Çözünürlük Hazır");
        textView2.setTextColor(Color.parseColor("#FBBF24"));
        textView2.setTextSize(2, 11.0f);
        textView2.setTypeface(textView2.getTypeface(), 1);
        textView2.setMaxLines(1);
        textView2.setEllipsize(TextUtils.TruncateAt.END);
        textView2.setPadding(dp(9), dp(3), dp(9), dp(3));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setCornerRadius(dp(10));
        gradientDrawable2.setColor(Color.parseColor("#33F59E0B"));
        gradientDrawable2.setStroke(dp(1), Color.parseColor("#66F59E0B"));
        textView2.setBackground(gradientDrawable2);
        this.tvTelemetryPill = textView2;
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams4.setMarginEnd(dp(10));
        Unit unit3 = Unit.INSTANCE;
        linearLayout2.addView(textView2, layoutParams4);
        TextView textViewCreateActionPill2 = createActionPill("✕ Gizle", new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda8
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay._init_$lambda$11(this.f$0);
            }
        });
        this.btnCloseDrawer = textViewCreateActionPill2;
        linearLayout2.addView(textViewCreateActionPill2, new LinearLayout.LayoutParams(-2, dp(30)));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        TextView textView3 = new TextView(context);
        textView3.setText("");
        textView3.setTextColor(Color.parseColor("#94A3B8"));
        textView3.setTextSize(2, 11.5f);
        textView3.setMaxLines(1);
        textView3.setEllipsize(TextUtils.TruncateAt.END);
        textView3.setPadding(0, dp(3), 0, dp(7));
        this.tvPresetSubtitle = textView3;
        linearLayout.addView(textView3, new LinearLayout.LayoutParams(-1, -2));
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(context);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.setFocusable(false);
        horizontalScrollView.setClipChildren(false);
        horizontalScrollView.setClipToPadding(false);
        this.presetScroll = horizontalScrollView;
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.setClipChildren(false);
        linearLayout3.setClipToPadding(false);
        linearLayout3.setPadding(dp(3), dp(3), dp(3), dp(3));
        this.presetCardsRow = linearLayout3;
        for (GunesVisionProEngine.Preset preset : CollectionsKt.listOf((Object[]) new GunesVisionProEngine.Preset[]{GunesVisionProEngine.Preset.AUTO_AI, GunesVisionProEngine.Preset.STADIUM_ULTRA, GunesVisionProEngine.Preset.CINEMA_OLED_HDR, GunesVisionProEngine.Preset.NIGHT_SHADOW_LIFT, GunesVisionProEngine.Preset.STUDIO_NEWS_CRYSTAL, GunesVisionProEngine.Preset.SD_RESTORATION, GunesVisionProEngine.Preset.DOCUMENTARY_VIVID, GunesVisionProEngine.Preset.ANIME_LINE_ART, GunesVisionProEngine.Preset.CUSTOM_STUDIO, GunesVisionProEngine.Preset.OFF})) {
            LinearLayout linearLayoutCreatePresetCard = createPresetCard(preset);
            this.presetCardViews.put(preset, linearLayoutCreatePresetCard);
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-2, dp(40));
            layoutParams5.setMarginEnd(dp(7));
            Unit unit4 = Unit.INSTANCE;
            this.presetCardsRow.addView(linearLayoutCreatePresetCard, layoutParams5);
        }
        this.presetScroll.addView(this.presetCardsRow);
        LinearLayout linearLayout4 = this.drawerContainer;
        HorizontalScrollView horizontalScrollView2 = this.presetScroll;
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams6.bottomMargin = dp(6);
        Unit unit5 = Unit.INSTANCE;
        linearLayout4.addView(horizontalScrollView2, layoutParams6);
        HorizontalScrollView horizontalScrollView3 = new HorizontalScrollView(this.ctx);
        horizontalScrollView3.setHorizontalScrollBarEnabled(false);
        horizontalScrollView3.setFocusable(false);
        horizontalScrollView3.setClipChildren(false);
        horizontalScrollView3.setClipToPadding(false);
        this.boostersScroll = horizontalScrollView3;
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        linearLayout5.setClipChildren(false);
        linearLayout5.setClipToPadding(false);
        linearLayout5.setPadding(dp(3), dp(3), dp(3), dp(3));
        TextView textView4 = new TextView(this.ctx);
        textView4.setText("⚡ Ekstra:");
        textView4.setTextColor(Color.parseColor("#6EE7B7"));
        textView4.setTextSize(2, 11.0f);
        textView4.setTypeface(textView4.getTypeface(), 1);
        textView4.setPadding(dp(2), 0, dp(8), 0);
        linearLayout5.addView(textView4);
        TextView textViewCreateBoosterPill = createBoosterPill("🏃 Anti-Flu Hareket", PlayerSettingsManager.KEY_VISION_BOOST_MOTION, "🏃 Anti-Flu Hareket Açık: Kamera kayarken çim ve hareket bulanıklığı kesiliyor!");
        this.btnBoostMotion = textViewCreateBoosterPill;
        linearLayout5.addView(textViewCreateBoosterPill, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateBoosterPill2 = createBoosterPill("☀️ HDR10+ Işıltı", PlayerSettingsManager.KEY_VISION_BOOST_HDR, "☀️ HDR10+ Dinamik Tonlama Açık: Derin siyah ve parlak ışık derinliği aktif!");
        this.btnBoostHdr = textViewCreateBoosterPill2;
        linearLayout5.addView(textViewCreateBoosterPill2, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateBoosterPill3 = createBoosterPill("💎 Kristal HD+", PlayerSettingsManager.KEY_VISION_BOOST_CRYSTAL_HD, "💎 Kristal HD+ Açık: Sinema ve TV için ekstra 4K mikro-doku netliği aktif!");
        this.btnBoostCrystalHd = textViewCreateBoosterPill3;
        linearLayout5.addView(textViewCreateBoosterPill3, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateBoosterPill4 = createBoosterPill("🎨 Quantum Renk", PlayerSettingsManager.KEY_VISION_BOOST_QUANTUM_COLOR, "🎨 Quantum Canlı Renk Açık: Ten rengi korumalı zengin renk gamı aktif!");
        this.btnBoostQuantumColor = textViewCreateBoosterPill4;
        linearLayout5.addView(textViewCreateBoosterPill4, actionLayoutParams(0));
        horizontalScrollView3.addView(linearLayout5);
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams7.bottomMargin = dp(6);
        Unit unit6 = Unit.INSTANCE;
        this.drawerContainer.addView(horizontalScrollView3, layoutParams7);
        HorizontalScrollView horizontalScrollView4 = new HorizontalScrollView(this.ctx);
        horizontalScrollView4.setHorizontalScrollBarEnabled(false);
        horizontalScrollView4.setFocusable(false);
        horizontalScrollView4.setClipChildren(false);
        horizontalScrollView4.setClipToPadding(false);
        this.actionsScroll = horizontalScrollView4;
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setOrientation(0);
        linearLayout6.setGravity(16);
        linearLayout6.setClipChildren(false);
        linearLayout6.setClipToPadding(false);
        linearLayout6.setPadding(dp(3), dp(3), dp(3), dp(3));
        TextView textViewCreateActionPill3 = createActionPill("🌓 Canlı Perde (Sürükle)", new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay._init_$lambda$23(this.f$0);
            }
        });
        this.btnWipeToggle = textViewCreateActionPill3;
        linearLayout6.addView(textViewCreateActionPill3, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateActionPill4 = createActionPill("🔍 2.5× Büyüteç", new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay._init_$lambda$24(this.f$0);
            }
        });
        this.btnLoupeToggle = textViewCreateActionPill4;
        linearLayout6.addView(textViewCreateActionPill4, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateActionPill5 = createActionPill("🌈 Ambilight", new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay._init_$lambda$25(this.f$0);
            }
        });
        this.btnAmbilightToggle = textViewCreateActionPill5;
        linearLayout6.addView(textViewCreateActionPill5, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateActionPill6 = createActionPill("🎞️ 50/24Hz Akıcılık", new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay._init_$lambda$26(this.f$0);
            }
        });
        this.btnAfrToggle = textViewCreateActionPill6;
        linearLayout6.addView(textViewCreateActionPill6, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateActionPill7 = createActionPill("📌 Kanala Sabitle", new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay._init_$lambda$27(this.f$0);
            }
        });
        this.btnPinChannelToggle = textViewCreateActionPill7;
        linearLayout6.addView(textViewCreateActionPill7, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateActionPill8 = createActionPill("🎚️ İnce Ayar", new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay._init_$lambda$28(this.f$0);
            }
        });
        this.btnSlidersToggle = textViewCreateActionPill8;
        linearLayout6.addView(textViewCreateActionPill8, actionLayoutParams(0));
        horizontalScrollView4.addView(linearLayout6);
        this.drawerContainer.addView(horizontalScrollView4, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout7 = new LinearLayout(this.ctx);
        linearLayout7.setOrientation(1);
        linearLayout7.setVisibility(8);
        linearLayout7.setPadding(0, dp(8), 0, 0);
        this.slidersSection = linearLayout7;
        Triple<LinearLayout, SeekBar, TextView> tripleCreateSliderRow = createSliderRow("🌓 Perde Konumu", 50, 5, 95, new Function1() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda16
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesVisionStudioOverlay._init_$lambda$30(this.f$0, ((Integer) obj).intValue());
            }
        });
        LinearLayout first = tripleCreateSliderRow.getFirst();
        this.wipeSliderRow = first;
        this.seekWipePos = tripleCreateSliderRow.getSecond();
        this.tvWipePct = tripleCreateSliderRow.getThird();
        linearLayout7.addView(first);
        LinearLayout linearLayout8 = new LinearLayout(this.ctx);
        linearLayout8.setOrientation(0);
        LinearLayout linearLayout9 = new LinearLayout(this.ctx);
        linearLayout9.setOrientation(0);
        Triple tripleCreateSliderRow$default = createSliderRow$default(this, "🌱 Çim Dokusu", PlayerSettingsManager.INSTANCE.getVisionCustomSlider(this.ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_TURF, 65), 0, 0, new Function1() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda17
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesVisionStudioOverlay._init_$lambda$33(this.f$0, ((Integer) obj).intValue());
            }
        }, 12, null);
        this.seekTurf = (SeekBar) tripleCreateSliderRow$default.getSecond();
        this.tvTurfVal = (TextView) tripleCreateSliderRow$default.getThird();
        Triple tripleCreateSliderRow$default2 = createSliderRow$default(this, "🔪 Netlik & SR", PlayerSettingsManager.INSTANCE.getVisionCustomSlider(this.ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_SHARP, 68), 0, 0, new Function1() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesVisionStudioOverlay._init_$lambda$34(this.f$0, ((Integer) obj).intValue());
            }
        }, 12, null);
        this.seekSharp = (SeekBar) tripleCreateSliderRow$default2.getSecond();
        this.tvSharpVal = (TextView) tripleCreateSliderRow$default2.getThird();
        Triple tripleCreateSliderRow$default3 = createSliderRow$default(this, "🧹 Blok/Parazit", PlayerSettingsManager.INSTANCE.getVisionCustomSlider(this.ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_CLEAN, 58), 0, 0, new Function1() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesVisionStudioOverlay._init_$lambda$35(this.f$0, ((Integer) obj).intValue());
            }
        }, 12, null);
        this.seekClean = (SeekBar) tripleCreateSliderRow$default3.getSecond();
        this.tvCleanVal = (TextView) tripleCreateSliderRow$default3.getThird();
        Triple tripleCreateSliderRow$default4 = createSliderRow$default(this, "🖤 OLED HDR", PlayerSettingsManager.INSTANCE.getVisionCustomSlider(this.ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_HDR, 64), 0, 0, new Function1() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda7
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesVisionStudioOverlay._init_$lambda$36(this.f$0, ((Integer) obj).intValue());
            }
        }, 12, null);
        this.seekHdr = (SeekBar) tripleCreateSliderRow$default4.getSecond();
        this.tvHdrVal = (TextView) tripleCreateSliderRow$default4.getThird();
        View view = (View) tripleCreateSliderRow$default.getFirst();
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams8.setMarginEnd(dp(8));
        Unit unit7 = Unit.INSTANCE;
        linearLayout8.addView(view, layoutParams8);
        linearLayout8.addView((View) tripleCreateSliderRow$default2.getFirst(), new LinearLayout.LayoutParams(0, -2, 1.0f));
        View view2 = (View) tripleCreateSliderRow$default3.getFirst();
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams9.setMarginEnd(dp(8));
        Unit unit8 = Unit.INSTANCE;
        linearLayout9.addView(view2, layoutParams9);
        linearLayout9.addView((View) tripleCreateSliderRow$default4.getFirst(), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout7.addView(linearLayout8, new LinearLayout.LayoutParams(-1, -2));
        linearLayout7.addView(linearLayout9, new LinearLayout.LayoutParams(-1, -2));
        this.drawerContainer.addView(linearLayout7, new LinearLayout.LayoutParams(-1, -2));
        setupTvRemoteNavigation();
        ViewGroup viewGroup = this.rootLayout;
        LinearLayout linearLayout10 = this.drawerContainer;
        RelativeLayout.LayoutParams layoutParams10 = new RelativeLayout.LayoutParams(-1, -2);
        layoutParams10.addRule(12);
        Unit unit9 = Unit.INSTANCE;
        viewGroup.addView(linearLayout10, layoutParams10);
    }

    public /* synthetic */ GunesVisionStudioOverlay(ViewGroup viewGroup, PlayerView playerView, Function0 function0, Function0 function1, Function0 function2, AmbilightCinemaController ambilightCinemaController, Function0 function3, Function0 function4, Function0 function5, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(viewGroup, playerView, function0, function1, function2, ambilightCinemaController, function3, (i & 128) != 0 ? new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Unit.INSTANCE;
            }
        } : function4, function5);
    }

    /* JADX INFO: compiled from: GunesVisionStudioOverlay.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0011\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0005HÆ\u0003J7\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00032\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0002\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\f¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/GunesVisionStudioOverlay$PlaybackContextSnapshot;", "", "isLive", "", "channelId", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "category", "<init>", "(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "()Z", "getChannelId", "()Ljava/lang/String;", "getTitle", "getCategory", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class PlaybackContextSnapshot {
        public static final int $stable = 0;
        private final String category;
        private final String channelId;
        private final boolean isLive;
        private final String title;

        public static /* synthetic */ PlaybackContextSnapshot copy$default(PlaybackContextSnapshot playbackContextSnapshot, boolean z, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                z = playbackContextSnapshot.isLive;
            }
            if ((i & 2) != 0) {
                str = playbackContextSnapshot.channelId;
            }
            if ((i & 4) != 0) {
                str2 = playbackContextSnapshot.title;
            }
            if ((i & 8) != 0) {
                str3 = playbackContextSnapshot.category;
            }
            return playbackContextSnapshot.copy(z, str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final boolean getIsLive() {
            return this.isLive;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getChannelId() {
            return this.channelId;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getCategory() {
            return this.category;
        }

        public final PlaybackContextSnapshot copy(boolean isLive, String channelId, String title, String category) {
            return new PlaybackContextSnapshot(isLive, channelId, title, category);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PlaybackContextSnapshot)) {
                return false;
            }
            PlaybackContextSnapshot playbackContextSnapshot = (PlaybackContextSnapshot) other;
            return this.isLive == playbackContextSnapshot.isLive && Intrinsics.areEqual(this.channelId, playbackContextSnapshot.channelId) && Intrinsics.areEqual(this.title, playbackContextSnapshot.title) && Intrinsics.areEqual(this.category, playbackContextSnapshot.category);
        }

        public int hashCode() {
            int iHashCode = Boolean.hashCode(this.isLive) * 31;
            String str = this.channelId;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.title;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.category;
            return iHashCode3 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "PlaybackContextSnapshot(isLive=" + this.isLive + ", channelId=" + this.channelId + ", title=" + this.title + ", category=" + this.category + ")";
        }

        public PlaybackContextSnapshot(boolean z, String str, String str2, String str3) {
            this.isLive = z;
            this.channelId = str;
            this.title = str2;
            this.category = str3;
        }

        public final boolean isLive() {
            return this.isLive;
        }

        public final String getChannelId() {
            return this.channelId;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getCategory() {
            return this.category;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$2(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        GunesVisionProEngine.INSTANCE.setInteractiveWipeEnabled(false);
        GunesVisionProEngine.INSTANCE.setZoomLoupeEnabled(false);
        gunesVisionStudioOverlay.syncAllUiStates();
        gunesVisionStudioOverlay.onStateChanged.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$11(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        hideStudioDrawer$default(gunesVisionStudioOverlay, false, 1, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$23(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        gunesVisionStudioOverlay.ensureActivePresetBeforeCompare();
        boolean interactiveWipeEnabled = GunesVisionProEngine.INSTANCE.getInteractiveWipeEnabled();
        GunesVisionProEngine.INSTANCE.setInteractiveWipeEnabled(!interactiveWipeEnabled);
        if (!interactiveWipeEnabled) {
            GunesVisionProEngine.INSTANCE.setZoomLoupeEnabled(false);
            float interactiveWipePosition = GunesVisionProEngine.INSTANCE.getInteractiveWipePosition();
            if (0.1f > interactiveWipePosition || interactiveWipePosition > 0.9f) {
                GunesVisionProEngine.INSTANCE.setInteractiveWipePosition(0.5f);
            }
            Toast.makeText(gunesVisionStudioOverlay.ctx, "🌓 Altın çizgiyi parmağınızla veya Sol/Sağ tuşlarıyla sürükleyin!", 0).show();
        }
        gunesVisionStudioOverlay.syncAllUiStates();
        gunesVisionStudioOverlay.onStateChanged.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$24(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        gunesVisionStudioOverlay.ensureActivePresetBeforeCompare();
        boolean zoomLoupeEnabled = GunesVisionProEngine.INSTANCE.getZoomLoupeEnabled();
        GunesVisionProEngine.INSTANCE.setZoomLoupeEnabled(!zoomLoupeEnabled);
        if (!zoomLoupeEnabled) {
            GunesVisionProEngine.INSTANCE.setInteractiveWipeEnabled(false);
        }
        gunesVisionStudioOverlay.syncAllUiStates();
        gunesVisionStudioOverlay.onStateChanged.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$25(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        String str;
        boolean zIsVisionAmbilightEnabled = PlayerSettingsManager.INSTANCE.isVisionAmbilightEnabled(gunesVisionStudioOverlay.ctx);
        boolean z = !zIsVisionAmbilightEnabled;
        PlayerSettingsManager.INSTANCE.setVisionAmbilightEnabled(gunesVisionStudioOverlay.ctx, z);
        AmbilightCinemaController ambilightCinemaController = gunesVisionStudioOverlay.ambilightController;
        if (ambilightCinemaController != null) {
            ambilightCinemaController.setEnabled(z);
        }
        View videoSurfaceView = gunesVisionStudioOverlay.playerView.getVideoSurfaceView();
        boolean z2 = videoSurfaceView != null && gunesVisionStudioOverlay.rootLayout.getWidth() > 0 && gunesVisionStudioOverlay.rootLayout.getHeight() > 0 && videoSurfaceView.getWidth() >= gunesVisionStudioOverlay.rootLayout.getWidth() + (-8) && videoSurfaceView.getHeight() >= gunesVisionStudioOverlay.rootLayout.getHeight() + (-8);
        if (zIsVisionAmbilightEnabled) {
            str = "Ambilight Kapatıldı";
        } else if (z2) {
            str = "🌈 Ambilight Açık (Kenar boşluğu için Dikey veya Orijinal/FIT moduna geçin)";
        } else {
            str = "🌈 Sinema Ambilight Açık (Siyah ekran alanları canlı aydınlatılıyor)";
        }
        Toast.makeText(gunesVisionStudioOverlay.ctx, str, 0).show();
        gunesVisionStudioOverlay.syncAllUiStates();
        gunesVisionStudioOverlay.onStateChanged.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$26(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        boolean z = !PlayerSettingsManager.INSTANCE.isVisionAfrEnabled(gunesVisionStudioOverlay.ctx);
        PlayerSettingsManager.INSTANCE.setVisionAfrEnabled(gunesVisionStudioOverlay.ctx, z);
        ExoPlayer exoPlayerInvoke = gunesVisionStudioOverlay.playerProvider.invoke();
        if (exoPlayerInvoke != null) {
            Toast.makeText(gunesVisionStudioOverlay.ctx, GunesVisionProEngine.applyFrameRateMatching$default(GunesVisionProEngine.INSTANCE, gunesVisionStudioOverlay.activityProvider.invoke(), exoPlayerInvoke, z, 0.0f, 8, null).getSummaryMessage(), 1).show();
        }
        gunesVisionStudioOverlay.syncAllUiStates();
        gunesVisionStudioOverlay.onStateChanged.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$27(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        String channelId;
        PlaybackContextSnapshot playbackContextSnapshotInvoke = gunesVisionStudioOverlay.contextStateProvider.invoke();
        if (!playbackContextSnapshotInvoke.isLive() || (channelId = playbackContextSnapshotInvoke.getChannelId()) == null || StringsKt.isBlank(channelId)) {
            return Unit.INSTANCE;
        }
        if (GunesVisionProEngine.INSTANCE.getChannelPinnedPreset(gunesVisionStudioOverlay.ctx, playbackContextSnapshotInvoke.getChannelId()) != null) {
            GunesVisionProEngine.INSTANCE.setChannelPinnedPreset(gunesVisionStudioOverlay.ctx, playbackContextSnapshotInvoke.getChannelId(), null);
            Toast.makeText(gunesVisionStudioOverlay.ctx, "Kanal özel görüntü hafızası kaldırıldı", 0).show();
        } else {
            GunesVisionProEngine.Preset selectedPreset = GunesVisionProEngine.INSTANCE.getSelectedPreset();
            GunesVisionProEngine.Preset preset = selectedPreset != GunesVisionProEngine.Preset.OFF ? selectedPreset : null;
            if (preset == null) {
                preset = GunesVisionProEngine.Preset.STADIUM_ULTRA;
            }
            GunesVisionProEngine.INSTANCE.setChannelPinnedPreset(gunesVisionStudioOverlay.ctx, playbackContextSnapshotInvoke.getChannelId(), preset);
            Toast.makeText(gunesVisionStudioOverlay.ctx, "📌 Bu kanal için '" + preset.getShortChip() + "' sabitlendi", 0).show();
        }
        gunesVisionStudioOverlay.applyCurrentContextToEngine();
        gunesVisionStudioOverlay.syncAllUiStates();
        gunesVisionStudioOverlay.onStateChanged.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$28(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        gunesVisionStudioOverlay.isSlidersExpanded = !gunesVisionStudioOverlay.isSlidersExpanded;
        gunesVisionStudioOverlay.syncAllUiStates();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$30(GunesVisionStudioOverlay gunesVisionStudioOverlay, int i) {
        GunesVisionProEngine.INSTANCE.setInteractiveWipePosition(RangesKt.coerceIn(i / 100.0f, 0.05f, 0.95f));
        gunesVisionStudioOverlay.wipeInteractiveLayer.invalidate();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$33(GunesVisionStudioOverlay gunesVisionStudioOverlay, int i) {
        gunesVisionStudioOverlay.onUserAdjustedCustomSlider(PlayerSettingsManager.KEY_VISION_CUSTOM_TURF, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$34(GunesVisionStudioOverlay gunesVisionStudioOverlay, int i) {
        gunesVisionStudioOverlay.onUserAdjustedCustomSlider(PlayerSettingsManager.KEY_VISION_CUSTOM_SHARP, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$35(GunesVisionStudioOverlay gunesVisionStudioOverlay, int i) {
        gunesVisionStudioOverlay.onUserAdjustedCustomSlider(PlayerSettingsManager.KEY_VISION_CUSTOM_CLEAN, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$36(GunesVisionStudioOverlay gunesVisionStudioOverlay, int i) {
        gunesVisionStudioOverlay.onUserAdjustedCustomSlider(PlayerSettingsManager.KEY_VISION_CUSTOM_HDR, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: isStudioOpen, reason: from getter */
    public final boolean getIsDrawerOpen() {
        return this.isDrawerOpen;
    }

    public final boolean isComparisonOverlayActive() {
        return GunesVisionProEngine.INSTANCE.getInteractiveWipeEnabled() || GunesVisionProEngine.INSTANCE.getZoomLoupeEnabled();
    }

    public final boolean hasFocusInsideDrawer() {
        View viewFindFocus;
        if (!this.isDrawerOpen || this.drawerContainer.getVisibility() != 0 || (viewFindFocus = this.rootLayout.findFocus()) == null) {
            return false;
        }
        while (viewFindFocus != null) {
            if (viewFindFocus == this.drawerContainer) {
                return true;
            }
            Object parent = viewFindFocus.getParent();
            viewFindFocus = parent instanceof View ? (View) parent : null;
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0035  */
    /* JADX WARN: Code duplicated, block: B:22:0x0045 A[PHI: r0
      0x0045: PHI (r0v17 android.widget.LinearLayout) = (r0v11 android.widget.LinearLayout), (r0v14 android.widget.LinearLayout) binds: [B:21:0x0043, B:24:0x0052] A[DONT_GENERATE, DONT_INLINE]] */
    public final boolean ensureFocusInsideDrawer() {
        LinearLayout linearLayout;
        if (!this.isDrawerOpen || this.drawerContainer.getVisibility() != 0) {
            return false;
        }
        if (hasFocusInsideDrawer()) {
            return true;
        }
        this.rootLayout.setDescendantFocusability(262144);
        this.drawerContainer.setDescendantFocusability(262144);
        TextView textView = this.lastFocusedDrawerView;
        if (textView == null) {
            linearLayout = this.presetCardViews.get(GunesVisionProEngine.INSTANCE.getSelectedPreset());
            if (linearLayout == null || (linearLayout = this.presetCardViews.get(GunesVisionProEngine.Preset.AUTO_AI)) != null) {
                textView = linearLayout;
            } else {
                textView = this.btnCloseDrawer;
            }
        } else {
            if (!textView.isShown() || !textView.isFocusable()) {
                textView = null;
            }
            if (textView == null) {
                linearLayout = this.presetCardViews.get(GunesVisionProEngine.INSTANCE.getSelectedPreset());
                if (linearLayout == null) {
                    textView = linearLayout;
                } else {
                    textView = this.btnCloseDrawer;
                }
            }
        }
        return textView.requestFocus();
    }

    public final void showStudioDrawer() {
        this.isDrawerOpen = true;
        this.rootLayout.setDescendantFocusability(262144);
        this.drawerContainer.setDescendantFocusability(262144);
        this.onHidePlayerControlsRequested.invoke();
        this.drawerContainer.setVisibility(0);
        this.drawerContainer.bringToFront();
        this.floatingExitCompareBtn.bringToFront();
        applyCurrentContextToEngine();
        seedSlidersFromCurrentParamsIfNotCustom();
        syncAllUiStates();
        this.mainHandler.removeCallbacks(this.telemetryTicker);
        this.mainHandler.post(this.telemetryTicker);
        LinearLayout linearLayout = this.presetCardViews.get(GunesVisionProEngine.INSTANCE.getSelectedPreset());
        TextView textView = (linearLayout == null && (linearLayout = this.presetCardViews.get(GunesVisionProEngine.Preset.AUTO_AI)) == null) ? this.btnCloseDrawer : linearLayout;
        this.lastFocusedPresetView = textView;
        this.lastFocusedDrawerView = textView;
        textView.requestFocus();
        this.drawerContainer.post(new Runnable() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                GunesVisionStudioOverlay.showStudioDrawer$lambda$0(this.f$0);
            }
        });
        this.mainHandler.postDelayed(new Runnable() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                GunesVisionStudioOverlay.showStudioDrawer$lambda$1(this.f$0);
            }
        }, 90L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStudioDrawer$lambda$0(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        if (gunesVisionStudioOverlay.isDrawerOpen) {
            gunesVisionStudioOverlay.ensureFocusInsideDrawer();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStudioDrawer$lambda$1(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        if (gunesVisionStudioOverlay.isDrawerOpen) {
            gunesVisionStudioOverlay.ensureFocusInsideDrawer();
        }
    }

    public static /* synthetic */ void hideStudioDrawer$default(GunesVisionStudioOverlay gunesVisionStudioOverlay, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        gunesVisionStudioOverlay.hideStudioDrawer(z);
    }

    public final void hideStudioDrawer(boolean notifyClosed) {
        if (this.isDrawerOpen) {
            this.isDrawerOpen = false;
            this.drawerContainer.setVisibility(8);
            this.mainHandler.removeCallbacks(this.telemetryTicker);
            syncAllUiStates();
            if (notifyClosed) {
                this.onDrawerClosed.invoke();
            }
        }
    }

    public final boolean handleBackPress() {
        if (this.isDrawerOpen) {
            hideStudioDrawer$default(this, false, 1, null);
            return true;
        }
        if (!GunesVisionProEngine.INSTANCE.getInteractiveWipeEnabled() && !GunesVisionProEngine.INSTANCE.getZoomLoupeEnabled()) {
            return false;
        }
        GunesVisionProEngine.INSTANCE.setInteractiveWipeEnabled(false);
        GunesVisionProEngine.INSTANCE.setZoomLoupeEnabled(false);
        syncAllUiStates();
        this.onStateChanged.invoke();
        return true;
    }

    public final boolean handleTvKeyWhenDrawerClosed(int keyCode, KeyEvent event) {
        Intrinsics.checkNotNullParameter(event, "event");
        if (!GunesVisionProEngine.INSTANCE.getInteractiveWipeEnabled() || event.getAction() != 0) {
            return false;
        }
        if (keyCode == 21) {
            GunesVisionProEngine.INSTANCE.setInteractiveWipePosition(RangesKt.coerceIn(GunesVisionProEngine.INSTANCE.getInteractiveWipePosition() - 0.04f, 0.05f, 0.95f));
            this.wipeInteractiveLayer.invalidate();
            return true;
        }
        if (keyCode != 22) {
            return false;
        }
        GunesVisionProEngine.INSTANCE.setInteractiveWipePosition(RangesKt.coerceIn(GunesVisionProEngine.INSTANCE.getInteractiveWipePosition() + 0.04f, 0.05f, 0.95f));
        this.wipeInteractiveLayer.invalidate();
        return true;
    }

    public final void release() {
        this.mainHandler.removeCallbacks(this.telemetryTicker);
        GunesVisionProEngine.INSTANCE.setInteractiveWipeEnabled(false);
        GunesVisionProEngine.INSTANCE.setZoomLoupeEnabled(false);
        this.isDrawerOpen = false;
    }

    private final void ensureActivePresetBeforeCompare() {
        GunesVisionProEngine.Preset preset;
        if (GunesVisionProEngine.INSTANCE.isProcessingActive()) {
            return;
        }
        if (this.contextStateProvider.invoke().isLive()) {
            preset = GunesVisionProEngine.Preset.AUTO_AI;
        } else {
            preset = GunesVisionProEngine.Preset.CINEMA_OLED_HDR;
        }
        selectPresetFromUser(preset);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void selectPresetFromUser(GunesVisionProEngine.Preset preset) {
        String channelId;
        PlaybackContextSnapshot playbackContextSnapshotInvoke = this.contextStateProvider.invoke();
        PlayerSettingsManager.INSTANCE.setVisionProMode(this.ctx, preset.getId());
        if (playbackContextSnapshotInvoke.isLive() && (channelId = playbackContextSnapshotInvoke.getChannelId()) != null && !StringsKt.isBlank(channelId) && GunesVisionProEngine.INSTANCE.getChannelPinnedPreset(this.ctx, playbackContextSnapshotInvoke.getChannelId()) != null) {
            if (preset == GunesVisionProEngine.Preset.OFF) {
                GunesVisionProEngine.INSTANCE.setChannelPinnedPreset(this.ctx, playbackContextSnapshotInvoke.getChannelId(), null);
            } else {
                GunesVisionProEngine.INSTANCE.setChannelPinnedPreset(this.ctx, playbackContextSnapshotInvoke.getChannelId(), preset);
            }
        }
        applyCurrentContextToEngine();
        if (preset != GunesVisionProEngine.Preset.CUSTOM_STUDIO && preset != GunesVisionProEngine.Preset.OFF) {
            seedSlidersFromCurrentParamsIfNotCustom();
        }
        syncAllUiStates();
        this.onStateChanged.invoke();
    }

    private final void seedSlidersFromCurrentParamsIfNotCustom() {
        if (GunesVisionProEngine.INSTANCE.getSelectedPreset() == GunesVisionProEngine.Preset.CUSTOM_STUDIO) {
            return;
        }
        GunesVisionProEngine.VisionUniformParams activeParams = GunesVisionProEngine.INSTANCE.getActiveParams();
        this.suppressSliderCallbacks = true;
        try {
            int iCoerceIn = RangesKt.coerceIn(MathKt.roundToInt(activeParams.getTurfClarity() * 100.0f), 0, 100);
            int iCoerceIn2 = RangesKt.coerceIn(MathKt.roundToInt(activeParams.getSuperResSharpness() * 100.0f), 0, 100);
            int iCoerceIn3 = RangesKt.coerceIn(MathKt.roundToInt(activeParams.getDenoiseDeband() * 100.0f), 0, 100);
            int iCoerceIn4 = RangesKt.coerceIn(MathKt.roundToInt(activeParams.getContrastHdr() * 100.0f), 0, 100);
            this.seekTurf.setProgress(iCoerceIn);
            this.tvTurfVal.setText("%" + iCoerceIn);
            this.seekSharp.setProgress(iCoerceIn2);
            this.tvSharpVal.setText("%" + iCoerceIn2);
            this.seekClean.setProgress(iCoerceIn3);
            this.tvCleanVal.setText("%" + iCoerceIn3);
            this.seekHdr.setProgress(iCoerceIn4);
            this.tvHdrVal.setText("%" + iCoerceIn4);
        } finally {
            this.suppressSliderCallbacks = false;
        }
    }

    private final void onUserAdjustedCustomSlider(String prefKey, int pct) {
        String channelId;
        if (this.suppressSliderCallbacks) {
            return;
        }
        if (GunesVisionProEngine.INSTANCE.getSelectedPreset() != GunesVisionProEngine.Preset.CUSTOM_STUDIO) {
            PlayerSettingsManager.INSTANCE.setVisionCustomSlider(this.ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_TURF, this.seekTurf.getProgress());
            PlayerSettingsManager.INSTANCE.setVisionCustomSlider(this.ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_SHARP, this.seekSharp.getProgress());
            PlayerSettingsManager.INSTANCE.setVisionCustomSlider(this.ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_CLEAN, this.seekClean.getProgress());
            PlayerSettingsManager.INSTANCE.setVisionCustomSlider(this.ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_HDR, this.seekHdr.getProgress());
            PlayerSettingsManager.INSTANCE.setVisionProMode(this.ctx, GunesVisionProEngine.Preset.CUSTOM_STUDIO.getId());
            PlaybackContextSnapshot playbackContextSnapshotInvoke = this.contextStateProvider.invoke();
            if (playbackContextSnapshotInvoke.isLive() && (channelId = playbackContextSnapshotInvoke.getChannelId()) != null && !StringsKt.isBlank(channelId) && GunesVisionProEngine.INSTANCE.getChannelPinnedPreset(this.ctx, playbackContextSnapshotInvoke.getChannelId()) != null) {
                GunesVisionProEngine.INSTANCE.setChannelPinnedPreset(this.ctx, playbackContextSnapshotInvoke.getChannelId(), GunesVisionProEngine.Preset.CUSTOM_STUDIO);
            }
        }
        PlayerSettingsManager.INSTANCE.setVisionCustomSlider(this.ctx, prefKey, pct);
        applyCurrentContextToEngine();
        syncAllUiStates();
        this.onStateChanged.invoke();
    }

    private final void applyCurrentContextToEngine() {
        PlaybackContextSnapshot playbackContextSnapshotInvoke = this.contextStateProvider.invoke();
        GunesVisionProEngine.INSTANCE.syncAndApply(this.ctx, this.playerProvider.invoke(), playbackContextSnapshotInvoke.isLive(), playbackContextSnapshotInvoke.getChannelId(), playbackContextSnapshotInvoke.getTitle(), playbackContextSnapshotInvoke.getCategory(), this.activityProvider.invoke());
    }

    public final void syncAllUiStates() {
        String channelId;
        GunesVisionProEngine.Preset selectedPreset = GunesVisionProEngine.INSTANCE.getSelectedPreset();
        boolean zIsProcessingActive = GunesVisionProEngine.INSTANCE.isProcessingActive();
        boolean z = true;
        int i = 0;
        boolean z2 = GunesVisionProEngine.INSTANCE.getInteractiveWipeEnabled() && zIsProcessingActive;
        boolean z3 = GunesVisionProEngine.INSTANCE.getZoomLoupeEnabled() && zIsProcessingActive;
        boolean zIsVisionAmbilightEnabled = PlayerSettingsManager.INSTANCE.isVisionAmbilightEnabled(this.ctx);
        boolean zIsVisionAfrEnabled = PlayerSettingsManager.INSTANCE.isVisionAfrEnabled(this.ctx);
        PlaybackContextSnapshot playbackContextSnapshotInvoke = this.contextStateProvider.invoke();
        GunesVisionProEngine.Preset channelPinnedPreset = playbackContextSnapshotInvoke.isLive() ? GunesVisionProEngine.INSTANCE.getChannelPinnedPreset(this.ctx, playbackContextSnapshotInvoke.getChannelId()) : null;
        for (Map.Entry<GunesVisionProEngine.Preset, LinearLayout> entry : this.presetCardViews.entrySet()) {
            GunesVisionProEngine.Preset key = entry.getKey();
            LinearLayout value = entry.getValue();
            stylePresetCard(value, key == selectedPreset, value.hasFocus());
        }
        styleBoosterPill(this.btnBoostMotion, PlayerSettingsManager.INSTANCE.isVisionBoosterEnabled(this.ctx, PlayerSettingsManager.KEY_VISION_BOOST_MOTION));
        styleBoosterPill(this.btnBoostHdr, PlayerSettingsManager.INSTANCE.isVisionBoosterEnabled(this.ctx, PlayerSettingsManager.KEY_VISION_BOOST_HDR));
        styleBoosterPill(this.btnBoostCrystalHd, PlayerSettingsManager.INSTANCE.isVisionBoosterEnabled(this.ctx, PlayerSettingsManager.KEY_VISION_BOOST_CRYSTAL_HD));
        styleBoosterPill(this.btnBoostQuantumColor, PlayerSettingsManager.INSTANCE.isVisionBoosterEnabled(this.ctx, PlayerSettingsManager.KEY_VISION_BOOST_QUANTUM_COLOR));
        styleTogglePill(this.btnWipeToggle, z2);
        styleTogglePill(this.btnLoupeToggle, z3);
        styleTogglePill(this.btnAmbilightToggle, zIsVisionAmbilightEnabled);
        styleTogglePill(this.btnAfrToggle, zIsVisionAfrEnabled);
        this.btnPinChannelToggle.setVisibility((!playbackContextSnapshotInvoke.isLive() || (channelId = playbackContextSnapshotInvoke.getChannelId()) == null || StringsKt.isBlank(channelId)) ? 8 : 0);
        this.btnPinChannelToggle.setText(channelPinnedPreset != null ? "📌 Kanal Hafızasında ✓" : "📌 Kanala Sabitle");
        styleTogglePill(this.btnPinChannelToggle, channelPinnedPreset != null);
        boolean z4 = this.isSlidersExpanded;
        if (!z4 && !z2) {
            z = false;
        }
        styleTogglePill(this.btnSlidersToggle, z4);
        this.slidersSection.setVisibility(z ? 0 : 8);
        this.wipeSliderRow.setVisibility(z2 ? 0 : 8);
        if (z2) {
            int iCoerceIn = RangesKt.coerceIn(MathKt.roundToInt(GunesVisionProEngine.INSTANCE.getInteractiveWipePosition() * 100.0f), 5, 95);
            if (this.seekWipePos.getProgress() != iCoerceIn) {
                this.seekWipePos.setProgress(iCoerceIn);
            }
            this.tvWipePct.setText("%" + iCoerceIn);
        }
        this.wipeInteractiveLayer.setVisibility((z2 || z3) ? 0 : 8);
        this.wipeInteractiveLayer.invalidate();
        TextView textView = this.floatingExitCompareBtn;
        if (this.isDrawerOpen || (!z2 && !z3)) {
            i = 8;
        }
        textView.setVisibility(i);
        refreshTelemetryAndBadges();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void refreshTelemetryAndBadges() {
        String subtitle;
        String str;
        String str2;
        String str3;
        GunesVisionProEngine.VisionTelemetry visionTelemetrySnapshotTelemetry = GunesVisionProEngine.INSTANCE.snapshotTelemetry(this.ctx);
        GunesVisionProEngine.Preset resolvedAutoPreset = visionTelemetrySnapshotTelemetry.getResolvedAutoPreset();
        TextView textView = this.tvPresetSubtitle;
        if (visionTelemetrySnapshotTelemetry.getSelectedPreset() == GunesVisionProEngine.Preset.AUTO_AI) {
            subtitle = "🤖 AI Sahne Algıladı: " + resolvedAutoPreset.getTitle() + " — " + resolvedAutoPreset.getSubtitle();
        } else {
            subtitle = resolvedAutoPreset.getSubtitle();
        }
        textView.setText(subtitle);
        if (visionTelemetrySnapshotTelemetry.getAmbilightActive() && visionTelemetrySnapshotTelemetry.getSourceHeight() > 0) {
            str = visionTelemetrySnapshotTelemetry.getSourceHeight() + "p + 🌈 Ambilight";
        } else if (visionTelemetrySnapshotTelemetry.getSourceHeight() > 0) {
            str = visionTelemetrySnapshotTelemetry.getSourceHeight() + "p 60FPS Hızlı Hat";
        } else {
            str = "60FPS GPU Hazır";
        }
        int activeCount = visionTelemetrySnapshotTelemetry.getActiveBoosters().getActiveCount();
        String str4 = "";
        if (activeCount > 0) {
            str2 = " +" + activeCount + "⚡";
        } else {
            str2 = "";
        }
        if (resolvedAutoPreset == GunesVisionProEngine.Preset.OFF && activeCount > 0) {
            str3 = "Ekstra (" + activeCount + "⚡)";
        } else if (resolvedAutoPreset == GunesVisionProEngine.Preset.OFF) {
            str3 = "Kapalı";
        } else {
            str3 = resolvedAutoPreset.getShortChip() + str2;
        }
        if (GunesVisionProEngine.INSTANCE.getRenderedShaderFrames() > 0 && (GunesVisionProEngine.INSTANCE.isProcessingActive() || visionTelemetrySnapshotTelemetry.getAmbilightActive())) {
            str4 = "🟢 ";
        }
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str5 = String.format(Locale.US, "%.1f ms", Arrays.copyOf(new Object[]{Float.valueOf(visionTelemetrySnapshotTelemetry.getAvgGpuRenderMs())}, 1));
        Intrinsics.checkNotNullExpressionValue(str5, "format(...)");
        String str6 = str4 + str3 + " • " + str + " • GPU " + str5;
        if (Intrinsics.areEqual(this.tvTelemetryPill.getText().toString(), str6)) {
            return;
        }
        this.tvTelemetryPill.setText(str6);
    }

    private final void setupTvRemoteNavigation() {
        Function0 function0 = new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay.setupTvRemoteNavigation$lambda$0(this.f$0);
            }
        };
        final Function0 function1 = new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay.setupTvRemoteNavigation$lambda$1(this.f$0);
            }
        };
        final Function0 function2 = new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda22
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay.setupTvRemoteNavigation$lambda$2(this.f$0);
            }
        };
        final Function0 function3 = new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda25
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay.setupTvRemoteNavigation$lambda$3(this.f$0);
            }
        };
        final Function0 function4 = new Function0() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda26
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesVisionStudioOverlay.setupTvRemoteNavigation$lambda$4(this.f$0);
            }
        };
        Function2 function5 = new Function2() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda27
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return GunesVisionStudioOverlay.setupTvRemoteNavigation$lambda$8(this.f$0, function4, function1, function2, function3, ((Integer) obj).intValue(), (Function0) obj2);
            }
        };
        this.btnCloseDrawer.setOnKeyListener((View.OnKeyListener) function5.invoke(0, function0));
        Collection<LinearLayout> collectionValues = this.presetCardViews.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        Iterator<T> it = collectionValues.iterator();
        while (it.hasNext()) {
            ((LinearLayout) it.next()).setOnKeyListener((View.OnKeyListener) function5.invoke(1, function1));
        }
        Iterator it2 = CollectionsKt.listOf((Object[]) new TextView[]{this.btnBoostMotion, this.btnBoostHdr, this.btnBoostCrystalHd, this.btnBoostQuantumColor}).iterator();
        while (it2.hasNext()) {
            ((TextView) it2.next()).setOnKeyListener((View.OnKeyListener) function5.invoke(2, function2));
        }
        Iterator it3 = CollectionsKt.listOf((Object[]) new TextView[]{this.btnWipeToggle, this.btnLoupeToggle, this.btnAmbilightToggle, this.btnAfrToggle, this.btnPinChannelToggle, this.btnSlidersToggle}).iterator();
        while (it3.hasNext()) {
            ((TextView) it3.next()).setOnKeyListener((View.OnKeyListener) function5.invoke(3, function3));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List setupTvRemoteNavigation$lambda$0(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        List listListOf = CollectionsKt.listOf(gunesVisionStudioOverlay.btnCloseDrawer);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listListOf) {
            if (((TextView) obj).getVisibility() == 0) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List setupTvRemoteNavigation$lambda$1(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        Collection<LinearLayout> collectionValues = gunesVisionStudioOverlay.presetCardViews.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        ArrayList arrayList = new ArrayList();
        for (Object obj : collectionValues) {
            if (((LinearLayout) obj).getVisibility() == 0) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List setupTvRemoteNavigation$lambda$2(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        List listListOf = CollectionsKt.listOf((Object[]) new TextView[]{gunesVisionStudioOverlay.btnBoostMotion, gunesVisionStudioOverlay.btnBoostHdr, gunesVisionStudioOverlay.btnBoostCrystalHd, gunesVisionStudioOverlay.btnBoostQuantumColor});
        ArrayList arrayList = new ArrayList();
        for (Object obj : listListOf) {
            if (((TextView) obj).getVisibility() == 0) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List setupTvRemoteNavigation$lambda$3(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        List listListOf = CollectionsKt.listOf((Object[]) new TextView[]{gunesVisionStudioOverlay.btnWipeToggle, gunesVisionStudioOverlay.btnLoupeToggle, gunesVisionStudioOverlay.btnAmbilightToggle, gunesVisionStudioOverlay.btnAfrToggle, gunesVisionStudioOverlay.btnPinChannelToggle, gunesVisionStudioOverlay.btnSlidersToggle});
        ArrayList arrayList = new ArrayList();
        for (Object obj : listListOf) {
            if (((TextView) obj).getVisibility() == 0) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List setupTvRemoteNavigation$lambda$4(GunesVisionStudioOverlay gunesVisionStudioOverlay) {
        if (gunesVisionStudioOverlay.slidersSection.getVisibility() != 0) {
            return CollectionsKt.emptyList();
        }
        List listCreateListBuilder = CollectionsKt.createListBuilder();
        if (gunesVisionStudioOverlay.wipeSliderRow.getVisibility() == 0) {
            listCreateListBuilder.add(gunesVisionStudioOverlay.seekWipePos);
        }
        listCreateListBuilder.add(gunesVisionStudioOverlay.seekTurf);
        listCreateListBuilder.add(gunesVisionStudioOverlay.seekSharp);
        listCreateListBuilder.add(gunesVisionStudioOverlay.seekClean);
        listCreateListBuilder.add(gunesVisionStudioOverlay.seekHdr);
        return CollectionsKt.build(listCreateListBuilder);
    }

    private static final View setupTvRemoteNavigation$preferredPreset(GunesVisionStudioOverlay gunesVisionStudioOverlay, Function0<? extends List<? extends LinearLayout>> function0) {
        View view = gunesVisionStudioOverlay.lastFocusedPresetView;
        if (view != null) {
            if (view.getVisibility() != 0) {
                view = null;
            }
            if (view != null) {
                return view;
            }
        }
        LinearLayout linearLayout = gunesVisionStudioOverlay.presetCardViews.get(GunesVisionProEngine.INSTANCE.getSelectedPreset());
        if (linearLayout != null) {
            return linearLayout;
        }
        return (View) CollectionsKt.firstOrNull((List) function0.invoke());
    }

    private static final View setupTvRemoteNavigation$preferredBooster(GunesVisionStudioOverlay gunesVisionStudioOverlay, Function0<? extends List<? extends TextView>> function0) {
        View view = gunesVisionStudioOverlay.lastFocusedBoosterView;
        if (view != null) {
            if (view.getVisibility() != 0) {
                view = null;
            }
            if (view != null) {
                return view;
            }
        }
        return (View) CollectionsKt.firstOrNull((List) function0.invoke());
    }

    private static final View setupTvRemoteNavigation$preferredAction(GunesVisionStudioOverlay gunesVisionStudioOverlay, Function0<? extends List<? extends TextView>> function0) {
        View view = gunesVisionStudioOverlay.lastFocusedActionView;
        if (view != null) {
            if (view.getVisibility() != 0) {
                view = null;
            }
            if (view != null) {
                return view;
            }
        }
        return (View) CollectionsKt.firstOrNull((List) function0.invoke());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final View.OnKeyListener setupTvRemoteNavigation$lambda$8(final GunesVisionStudioOverlay gunesVisionStudioOverlay, final Function0 function0, final Function0 function1, final Function0 function2, final Function0 function3, final int i, final Function0 itemsProvider) {
        Intrinsics.checkNotNullParameter(itemsProvider, "itemsProvider");
        return new View.OnKeyListener() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda21
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i2, KeyEvent keyEvent) {
                return GunesVisionStudioOverlay.setupTvRemoteNavigation$lambda$8$0(this.f$0, itemsProvider, i, function0, function1, function2, function3, view, i2, keyEvent);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupTvRemoteNavigation$lambda$8$0(GunesVisionStudioOverlay gunesVisionStudioOverlay, Function0 function0, int i, Function0 function1, Function0 function2, Function0 function3, Function0 function4, View view, int i2, KeyEvent keyEvent) {
        View view2;
        SeekBar seekBar;
        List list;
        int iIndexOf;
        List list2;
        int iIndexOf2;
        if (i2 == 111) {
            if (keyEvent.getAction() == 0) {
                hideStudioDrawer$default(gunesVisionStudioOverlay, false, 1, null);
            }
            return true;
        }
        switch (i2) {
            case 19:
                if (keyEvent.getAction() == 0) {
                    if (i == 1) {
                        gunesVisionStudioOverlay.btnCloseDrawer.requestFocus();
                    } else if (i == 2) {
                        View view3 = setupTvRemoteNavigation$preferredPreset(gunesVisionStudioOverlay, function2);
                        if (view3 != null) {
                            view3.requestFocus();
                        }
                    } else if (i == 3 && (view2 = setupTvRemoteNavigation$preferredBooster(gunesVisionStudioOverlay, function3)) != null) {
                        view2.requestFocus();
                    }
                }
                return true;
            case 20:
                if (keyEvent.getAction() == 0) {
                    if (i == 0) {
                        View view4 = setupTvRemoteNavigation$preferredPreset(gunesVisionStudioOverlay, function2);
                        if (view4 != null) {
                            view4.requestFocus();
                        }
                    } else if (i == 1) {
                        View view5 = setupTvRemoteNavigation$preferredBooster(gunesVisionStudioOverlay, function3);
                        if (view5 != null) {
                            view5.requestFocus();
                        }
                    } else if (i == 2) {
                        View view6 = setupTvRemoteNavigation$preferredAction(gunesVisionStudioOverlay, function4);
                        if (view6 != null) {
                            view6.requestFocus();
                        }
                    } else if (i == 3 && (seekBar = (SeekBar) CollectionsKt.firstOrNull((List) function1.invoke())) != null) {
                        seekBar.requestFocus();
                    }
                }
                return true;
            case 21:
                if (keyEvent.getAction() == 0 && (iIndexOf = (list = (List) function0.invoke()).indexOf(view)) > 0) {
                    ((View) list.get(iIndexOf - 1)).requestFocus();
                }
                return true;
            case 22:
                if (keyEvent.getAction() == 0 && (iIndexOf2 = (list2 = (List) function0.invoke()).indexOf(view)) >= 0 && iIndexOf2 < CollectionsKt.getLastIndex(list2)) {
                    ((View) list2.get(iIndexOf2 + 1)).requestFocus();
                }
                return true;
            default:
                return false;
        }
    }

    private final void scrollChildIntoHorizontalCenter(final HorizontalScrollView scrollView, final View child) {
        scrollView.post(new Runnable() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                GunesVisionStudioOverlay.scrollChildIntoHorizontalCenter$lambda$0(scrollView, child);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void scrollChildIntoHorizontalCenter$lambda$0(HorizontalScrollView horizontalScrollView, View view) {
        if (horizontalScrollView.getWidth() <= 0) {
            return;
        }
        horizontalScrollView.smoothScrollTo(RangesKt.coerceAtLeast((view.getLeft() + (view.getWidth() / 2)) - (horizontalScrollView.getWidth() / 2), 0), 0);
    }

    private final void applyTvFocusElevationAndScale(View view, boolean hasFocus) {
        float f = hasFocus ? 1.06f : 1.0f;
        view.animate().cancel();
        view.animate().scaleX(f).scaleY(f).setDuration(110L).start();
        view.setElevation(hasFocus ? dp(6) : 0.0f);
    }

    private final LinearLayout createPresetCard(final GunesVisionProEngine.Preset preset) {
        final LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setClickable(true);
        linearLayout.setFocusable(true);
        linearLayout.setPadding(dp(12), dp(6), dp(12), dp(6));
        TextView textView = new TextView(this.ctx);
        textView.setText(preset.getShortChip());
        textView.setTextColor(-1);
        textView.setTextSize(2, 12.5f);
        textView.setTypeface(textView.getTypeface(), 1);
        linearLayout.addView(textView);
        linearLayout.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda30
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                GunesVisionStudioOverlay.createPresetCard$lambda$2(this.f$0, linearLayout, preset, view, z);
            }
        });
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.selectPresetFromUser(preset);
            }
        });
        stylePresetCard(linearLayout, false, false);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createPresetCard$lambda$2(GunesVisionStudioOverlay gunesVisionStudioOverlay, LinearLayout linearLayout, GunesVisionProEngine.Preset preset, View view, boolean z) {
        if (z) {
            LinearLayout linearLayout2 = linearLayout;
            gunesVisionStudioOverlay.lastFocusedPresetView = linearLayout2;
            gunesVisionStudioOverlay.lastFocusedDrawerView = linearLayout2;
            gunesVisionStudioOverlay.scrollChildIntoHorizontalCenter(gunesVisionStudioOverlay.presetScroll, linearLayout2);
        }
        gunesVisionStudioOverlay.applyTvFocusElevationAndScale(linearLayout, z);
        gunesVisionStudioOverlay.stylePresetCard(linearLayout, preset == GunesVisionProEngine.INSTANCE.getSelectedPreset(), z);
    }

    private final void stylePresetCard(LinearLayout card, boolean isSelected, boolean hasFocus) {
        int color;
        int color2;
        View childAt = card.getChildAt(0);
        TextView textView = childAt instanceof TextView ? (TextView) childAt : null;
        int color3 = -1;
        if (textView != null) {
            if (isSelected) {
                color2 = Color.parseColor("#0F172A");
            } else {
                color2 = hasFocus ? Color.parseColor("#FEF08A") : -1;
            }
            textView.setTextColor(color2);
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(11));
        if (isSelected) {
            color = Color.parseColor("#F59E0B");
        } else if (hasFocus) {
            color = Color.parseColor("#334155");
        } else {
            color = Color.parseColor("#1E293B");
        }
        gradientDrawable.setColor(color);
        int iDp = dp(hasFocus ? 3 : 1);
        if (!hasFocus) {
            if (isSelected) {
                color3 = Color.parseColor("#FBBF24");
            } else {
                color3 = Color.parseColor("#334155");
            }
        }
        gradientDrawable.setStroke(iDp, color3);
        card.setBackground(gradientDrawable);
    }

    private final TextView createActionPill(String text, final Function0<Unit> onClick) {
        TextView textView = new TextView(this.ctx);
        textView.setText(text);
        textView.setClickable(true);
        textView.setFocusable(true);
        textView.setGravity(17);
        textView.setTextColor(-1);
        textView.setTextSize(2, 11.5f);
        textView.setTypeface(textView.getTypeface(), 1);
        textView.setPadding(dp(11), dp(5), dp(11), dp(5));
        textView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda23
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                GunesVisionStudioOverlay.createActionPill$lambda$0$0(this.f$0, view, z);
            }
        });
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                onClick.invoke();
            }
        });
        styleTogglePill(textView, false);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createActionPill$lambda$0$0(GunesVisionStudioOverlay gunesVisionStudioOverlay, View view, boolean z) {
        if (z && view != gunesVisionStudioOverlay.floatingExitCompareBtn) {
            gunesVisionStudioOverlay.lastFocusedDrawerView = view;
            if (view != gunesVisionStudioOverlay.btnCloseDrawer) {
                gunesVisionStudioOverlay.lastFocusedActionView = view;
                HorizontalScrollView horizontalScrollView = gunesVisionStudioOverlay.actionsScroll;
                Intrinsics.checkNotNull(view);
                gunesVisionStudioOverlay.scrollChildIntoHorizontalCenter(horizontalScrollView, view);
            }
        }
        Intrinsics.checkNotNull(view);
        gunesVisionStudioOverlay.applyTvFocusElevationAndScale(view, z);
        gunesVisionStudioOverlay.syncAllUiStates();
        if (view == gunesVisionStudioOverlay.btnCloseDrawer) {
            gunesVisionStudioOverlay.styleTogglePill((TextView) view, false);
        }
    }

    private final TextView createBoosterPill(String text, final String prefKey, final String toastOn) {
        TextView textView = new TextView(this.ctx);
        textView.setText(text);
        textView.setClickable(true);
        textView.setFocusable(true);
        textView.setGravity(17);
        textView.setTextColor(-1);
        textView.setTextSize(2, 11.5f);
        textView.setTypeface(textView.getTypeface(), 1);
        textView.setPadding(dp(11), dp(5), dp(11), dp(5));
        textView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda18
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                GunesVisionStudioOverlay.createBoosterPill$lambda$0$0(this.f$0, prefKey, view, z);
            }
        });
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GunesVisionStudioOverlay.createBoosterPill$lambda$0$1(this.f$0, prefKey, toastOn, view);
            }
        });
        styleBoosterPill(textView, false);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createBoosterPill$lambda$0$0(GunesVisionStudioOverlay gunesVisionStudioOverlay, String str, View view, boolean z) {
        if (z) {
            gunesVisionStudioOverlay.lastFocusedBoosterView = view;
            gunesVisionStudioOverlay.lastFocusedDrawerView = view;
            HorizontalScrollView horizontalScrollView = gunesVisionStudioOverlay.boostersScroll;
            Intrinsics.checkNotNull(view);
            gunesVisionStudioOverlay.scrollChildIntoHorizontalCenter(horizontalScrollView, view);
        }
        Intrinsics.checkNotNull(view);
        gunesVisionStudioOverlay.applyTvFocusElevationAndScale(view, z);
        gunesVisionStudioOverlay.styleBoosterPill((TextView) view, PlayerSettingsManager.INSTANCE.isVisionBoosterEnabled(gunesVisionStudioOverlay.ctx, str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createBoosterPill$lambda$0$1(GunesVisionStudioOverlay gunesVisionStudioOverlay, String str, String str2, View view) {
        boolean zIsVisionBoosterEnabled = PlayerSettingsManager.INSTANCE.isVisionBoosterEnabled(gunesVisionStudioOverlay.ctx, str);
        PlayerSettingsManager.INSTANCE.setVisionBoosterEnabled(gunesVisionStudioOverlay.ctx, str, !zIsVisionBoosterEnabled);
        gunesVisionStudioOverlay.applyCurrentContextToEngine();
        if (!zIsVisionBoosterEnabled) {
            Toast.makeText(gunesVisionStudioOverlay.ctx, str2, 0).show();
        }
        gunesVisionStudioOverlay.syncAllUiStates();
        gunesVisionStudioOverlay.onStateChanged.invoke();
    }

    private final void styleBoosterPill(TextView view, boolean isActive) {
        int color;
        int color2;
        boolean zHasFocus = view.hasFocus();
        view.setTextColor(Color.parseColor(isActive ? "#D1FAE5" : "#E2E8F0"));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(9));
        if (isActive && zHasFocus) {
            color = Color.parseColor("#66059669");
        } else if (isActive) {
            color = Color.parseColor("#4D059669");
        } else if (zHasFocus) {
            color = Color.parseColor("#334155");
        } else {
            color = Color.parseColor("#172033");
        }
        gradientDrawable.setColor(color);
        int iDp = dp(zHasFocus ? 3 : 1);
        if (zHasFocus) {
            color2 = -1;
        } else if (isActive) {
            color2 = Color.parseColor("#10B981");
        } else {
            color2 = Color.parseColor("#334155");
        }
        gradientDrawable.setStroke(iDp, color2);
        view.setBackground(gradientDrawable);
    }

    private final void styleTogglePill(TextView view, boolean isActive) {
        int color;
        boolean zHasFocus = view.hasFocus();
        int color2 = -1;
        view.setTextColor(isActive ? Color.parseColor("#FEF3C7") : -1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(9));
        if (isActive && zHasFocus) {
            color = Color.parseColor("#66D97706");
        } else if (isActive) {
            color = Color.parseColor("#44D97706");
        } else if (zHasFocus) {
            color = Color.parseColor("#334155");
        } else {
            color = Color.parseColor("#1E293B");
        }
        gradientDrawable.setColor(color);
        int iDp = dp(zHasFocus ? 3 : 1);
        if (!zHasFocus) {
            if (isActive) {
                color2 = Color.parseColor("#F59E0B");
            } else {
                color2 = Color.parseColor("#475569");
            }
        }
        gradientDrawable.setStroke(iDp, color2);
        view.setBackground(gradientDrawable);
    }

    static /* synthetic */ Triple createSliderRow$default(GunesVisionStudioOverlay gunesVisionStudioOverlay, String str, int i, int i2, int i3, Function1 function1, int i4, Object obj) {
        if ((i4 & 4) != 0) {
            i2 = 0;
        }
        int i5 = i2;
        if ((i4 & 8) != 0) {
            i3 = 100;
        }
        return gunesVisionStudioOverlay.createSliderRow(str, i, i5, i3, function1);
    }

    private final Triple<LinearLayout, SeekBar, TextView> createSliderRow(String label, int initialProgress, final int minPct, final int maxPct, final Function1<? super Integer, Unit> onProgress) {
        final LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(6), dp(3), dp(6), dp(3));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(8));
        gradientDrawable.setColor(0);
        linearLayout.setBackground(gradientDrawable);
        final TextView textView = new TextView(this.ctx);
        textView.setText(label);
        textView.setTextColor(Color.parseColor("#CBD5E1"));
        textView.setTextSize(2, 11.0f);
        textView.setMaxLines(1);
        textView.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(textView, new LinearLayout.LayoutParams(dp(98), -2));
        final TextView textView2 = new TextView(this.ctx);
        textView2.setText("%" + initialProgress);
        textView2.setTextColor(Color.parseColor("#FBBF24"));
        textView2.setTextSize(2, 11.0f);
        textView2.setTypeface(textView2.getTypeface(), 1);
        textView2.setGravity(GravityCompat.END);
        SeekBar seekBar = new SeekBar(this.ctx);
        seekBar.setMax(100);
        seekBar.setKeyProgressIncrement(5);
        seekBar.setProgress(RangesKt.coerceIn(initialProgress, minPct, maxPct));
        seekBar.setFocusable(true);
        seekBar.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda28
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                GunesVisionStudioOverlay.createSliderRow$lambda$3$0(this.f$0, textView, linearLayout, view, z);
            }
        });
        seekBar.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.GunesVisionStudioOverlay$$ExternalSyntheticLambda29
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return GunesVisionStudioOverlay.createSliderRow$lambda$3$1(this.f$0, minPct, maxPct, textView2, onProgress, view, i, keyEvent);
            }
        });
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.gunes.tv.GunesVisionStudioOverlay$createSliderRow$seek$1$3
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int progress, boolean fromUser) {
                int iCoerceIn = RangesKt.coerceIn(progress, minPct, maxPct);
                textView2.setText("%" + iCoerceIn);
                if (fromUser) {
                    onProgress.invoke(Integer.valueOf(iCoerceIn));
                }
            }
        });
        linearLayout.addView(seekBar, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(textView2, new LinearLayout.LayoutParams(dp(36), -2));
        return new Triple<>(linearLayout, seekBar, textView2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createSliderRow$lambda$3$0(GunesVisionStudioOverlay gunesVisionStudioOverlay, TextView textView, LinearLayout linearLayout, View view, boolean z) {
        if (z) {
            gunesVisionStudioOverlay.lastFocusedDrawerView = view;
        }
        textView.setTextColor(z ? -1 : Color.parseColor("#CBD5E1"));
        textView.setTypeface(null, z ? 1 : 0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(gunesVisionStudioOverlay.dp(8));
        gradientDrawable.setColor(z ? Color.parseColor("#33F59E0B") : 0);
        if (z) {
            gradientDrawable.setStroke(gunesVisionStudioOverlay.dp(2), -1);
        }
        linearLayout.setBackground(gradientDrawable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:45:0x00e9  */
    public static final boolean createSliderRow$lambda$3$1(GunesVisionStudioOverlay gunesVisionStudioOverlay, int i, int i2, TextView textView, Function1 function1, View view, int i3, KeyEvent keyEvent) {
        TextView textView2;
        Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.SeekBar");
        SeekBar seekBar = (SeekBar) view;
        if (i3 == 111) {
            if (keyEvent.getAction() == 0) {
                hideStudioDrawer$default(gunesVisionStudioOverlay, false, 1, null);
            }
            return true;
        }
        switch (i3) {
            case 19:
                if (keyEvent.getAction() == 0) {
                    List listCreateListBuilder = CollectionsKt.createListBuilder();
                    if (gunesVisionStudioOverlay.wipeSliderRow.getVisibility() == 0) {
                        listCreateListBuilder.add(gunesVisionStudioOverlay.seekWipePos);
                    }
                    listCreateListBuilder.add(gunesVisionStudioOverlay.seekTurf);
                    listCreateListBuilder.add(gunesVisionStudioOverlay.seekSharp);
                    listCreateListBuilder.add(gunesVisionStudioOverlay.seekClean);
                    listCreateListBuilder.add(gunesVisionStudioOverlay.seekHdr);
                    List listBuild = CollectionsKt.build(listCreateListBuilder);
                    int iIndexOf = listBuild.indexOf(seekBar);
                    if (iIndexOf > 0) {
                        ((SeekBar) listBuild.get(iIndexOf - 1)).requestFocus();
                    } else {
                        View view2 = gunesVisionStudioOverlay.lastFocusedActionView;
                        if (view2 == null) {
                            textView2 = gunesVisionStudioOverlay.btnSlidersToggle;
                        } else {
                            textView2 = view2.getVisibility() == 0 ? view2 : null;
                            if (textView2 == null) {
                                textView2 = gunesVisionStudioOverlay.btnSlidersToggle;
                            }
                        }
                        textView2.requestFocus();
                    }
                }
                return true;
            case 20:
                if (keyEvent.getAction() == 0) {
                    List listCreateListBuilder2 = CollectionsKt.createListBuilder();
                    if (gunesVisionStudioOverlay.wipeSliderRow.getVisibility() == 0) {
                        listCreateListBuilder2.add(gunesVisionStudioOverlay.seekWipePos);
                    }
                    listCreateListBuilder2.add(gunesVisionStudioOverlay.seekTurf);
                    listCreateListBuilder2.add(gunesVisionStudioOverlay.seekSharp);
                    listCreateListBuilder2.add(gunesVisionStudioOverlay.seekClean);
                    listCreateListBuilder2.add(gunesVisionStudioOverlay.seekHdr);
                    List listBuild2 = CollectionsKt.build(listCreateListBuilder2);
                    int iIndexOf2 = listBuild2.indexOf(seekBar);
                    if (iIndexOf2 >= 0 && iIndexOf2 < CollectionsKt.getLastIndex(listBuild2)) {
                        ((SeekBar) listBuild2.get(iIndexOf2 + 1)).requestFocus();
                    }
                }
                return true;
            case 21:
            case 22:
                if (keyEvent.getAction() == 0) {
                    int iCoerceIn = RangesKt.coerceIn(seekBar.getProgress() + (i3 == 22 ? 5 : -5), i, i2);
                    if (iCoerceIn != seekBar.getProgress()) {
                        seekBar.setProgress(iCoerceIn);
                        textView.setText("%" + iCoerceIn);
                        function1.invoke(Integer.valueOf(iCoerceIn));
                    }
                }
                return true;
            default:
                return false;
        }
    }

    static /* synthetic */ LinearLayout.LayoutParams actionLayoutParams$default(GunesVisionStudioOverlay gunesVisionStudioOverlay, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 6;
        }
        return gunesVisionStudioOverlay.actionLayoutParams(i);
    }

    private final LinearLayout.LayoutParams actionLayoutParams(int marginEndDp) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(32));
        layoutParams.setMarginEnd(dp(marginEndDp));
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int dp(int value) {
        return (int) TypedValue.applyDimension(1, value, this.ctx.getResources().getDisplayMetrics());
    }

    /* JADX INFO: compiled from: GunesVisionStudioOverlay.kt */
    @Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0082\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\b\u0010\u0015\u001a\u00020\u000fH\u0002J\u0010\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H\u0014J0\u0010\u001a\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001c2\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u0014H\u0002J\u0010\u0010!\u001a\u00020\u00142\u0006\u0010\"\u001a\u00020#H\u0017J\u0018\u0010$\u001a\u00020\u00172\u0006\u0010%\u001a\u00020\u001c2\u0006\u0010&\u001a\u00020\u000fH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006'"}, d2 = {"Lcom/gunes/tv/GunesVisionStudioOverlay$WipeCurtainHudView;", "Landroid/view/View;", "context", "Landroid/content/Context;", "<init>", "(Lcom/gunes/tv/GunesVisionStudioOverlay;Landroid/content/Context;)V", "lineShadowPaint", "Landroid/graphics/Paint;", "lineCorePaint", "pillPaint", "borderPaint", "knobPaint", "textPaint", "goldTextPaint", "rectBuf", "Landroid/graphics/RectF;", "tmpLocSelf", "", "tmpLocVideo", "isDraggingWipe", "", "computeVideoBoundsInSelf", "onDraw", "", "canvas", "Landroid/graphics/Canvas;", "drawLabelBadge", "cx", "", TranslateLanguage.WELSH, "text", "", "isGold", "onTouchEvent", NotificationCompat.CATEGORY_EVENT, "Landroid/view/MotionEvent;", "updateWipeFromTouch", "touchX", "vBounds", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private final class WipeCurtainHudView extends View {
        private final Paint borderPaint;
        private final Paint goldTextPaint;
        private boolean isDraggingWipe;
        private final Paint knobPaint;
        private final Paint lineCorePaint;
        private final Paint lineShadowPaint;
        private final Paint pillPaint;
        private final RectF rectBuf;
        private final Paint textPaint;
        final /* synthetic */ GunesVisionStudioOverlay this$0;
        private final int[] tmpLocSelf;
        private final int[] tmpLocVideo;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public WipeCurtainHudView(GunesVisionStudioOverlay gunesVisionStudioOverlay, Context context) {
            super(context);
            Intrinsics.checkNotNullParameter(context, "context");
            this.this$0 = gunesVisionStudioOverlay;
            Paint paint = new Paint(1);
            paint.setColor(Color.parseColor("#99000000"));
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(RangesKt.coerceAtLeast(gunesVisionStudioOverlay.dp(4), 5));
            this.lineShadowPaint = paint;
            Paint paint2 = new Paint(1);
            paint2.setColor(Color.parseColor("#FBBF24"));
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeWidth(RangesKt.coerceAtLeast(gunesVisionStudioOverlay.dp(2), 3));
            this.lineCorePaint = paint2;
            Paint paint3 = new Paint(1);
            paint3.setColor(Color.parseColor("#DD0F172A"));
            paint3.setStyle(Paint.Style.FILL);
            this.pillPaint = paint3;
            Paint paint4 = new Paint(1);
            paint4.setColor(Color.parseColor("#F59E0B"));
            paint4.setStyle(Paint.Style.STROKE);
            paint4.setStrokeWidth(RangesKt.coerceAtLeast(gunesVisionStudioOverlay.dp(1), 2));
            this.borderPaint = paint4;
            Paint paint5 = new Paint(1);
            paint5.setColor(Color.parseColor("#F59E0B"));
            paint5.setStyle(Paint.Style.FILL);
            this.knobPaint = paint5;
            Paint paint6 = new Paint(1);
            paint6.setColor(-1);
            paint6.setTextSize(TypedValue.applyDimension(2, 11.0f, getResources().getDisplayMetrics()));
            paint6.setTypeface(Typeface.create(Typeface.DEFAULT, 1));
            paint6.setTextAlign(Paint.Align.CENTER);
            this.textPaint = paint6;
            Paint paint7 = new Paint(1);
            paint7.setColor(Color.parseColor("#FDE68A"));
            paint7.setTextSize(TypedValue.applyDimension(2, 11.0f, getResources().getDisplayMetrics()));
            paint7.setTypeface(Typeface.create(Typeface.DEFAULT, 1));
            paint7.setTextAlign(Paint.Align.CENTER);
            this.goldTextPaint = paint7;
            this.rectBuf = new RectF();
            this.tmpLocSelf = new int[2];
            this.tmpLocVideo = new int[2];
        }

        private final RectF computeVideoBoundsInSelf() {
            View videoSurfaceView = this.this$0.playerView.getVideoSurfaceView();
            if (videoSurfaceView != null && videoSurfaceView.getWidth() > 8 && videoSurfaceView.getHeight() > 8) {
                getLocationOnScreen(this.tmpLocSelf);
                videoSurfaceView.getLocationOnScreen(this.tmpLocVideo);
                int[] iArr = this.tmpLocVideo;
                int i = iArr[0];
                int[] iArr2 = this.tmpLocSelf;
                float f = i - iArr2[0];
                float f2 = iArr[1] - iArr2[1];
                return new RectF(f, f2, videoSurfaceView.getWidth() + f, videoSurfaceView.getHeight() + f2);
            }
            return new RectF(0.0f, 0.0f, getWidth(), getHeight());
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            Intrinsics.checkNotNullParameter(canvas, "canvas");
            super.onDraw(canvas);
            RectF rectFComputeVideoBoundsInSelf = computeVideoBoundsInSelf();
            if (rectFComputeVideoBoundsInSelf.width() <= 10.0f || rectFComputeVideoBoundsInSelf.height() <= 10.0f) {
                return;
            }
            if (GunesVisionProEngine.INSTANCE.getZoomLoupeEnabled()) {
                float fCoerceAtLeast = RangesKt.coerceAtLeast((rectFComputeVideoBoundsInSelf.top + (rectFComputeVideoBoundsInSelf.height() * 0.21f)) - this.this$0.dp(12), this.this$0.dp(24));
                drawLabelBadge(canvas, rectFComputeVideoBoundsInSelf.centerX() - this.this$0.dp(78), fCoerceAtLeast, "🔍 2.5× ORİJİNAL", false);
                drawLabelBadge(canvas, this.this$0.dp(78) + rectFComputeVideoBoundsInSelf.centerX(), fCoerceAtLeast, "✨ 2.5× VISION PRO", true);
                return;
            }
            if (GunesVisionProEngine.INSTANCE.getInteractiveWipeEnabled()) {
                float fWidth = rectFComputeVideoBoundsInSelf.left + (rectFComputeVideoBoundsInSelf.width() * RangesKt.coerceIn(GunesVisionProEngine.INSTANCE.getInteractiveWipePosition(), 0.03f, 0.97f));
                float fCoerceAtLeast2 = RangesKt.coerceAtLeast(rectFComputeVideoBoundsInSelf.top + (rectFComputeVideoBoundsInSelf.height() * 0.12f), this.this$0.dp(30));
                float fHeight = rectFComputeVideoBoundsInSelf.top + (rectFComputeVideoBoundsInSelf.height() * 0.44f);
                canvas.drawLine(fWidth, rectFComputeVideoBoundsInSelf.top, fWidth, rectFComputeVideoBoundsInSelf.bottom, this.lineShadowPaint);
                canvas.drawLine(fWidth, rectFComputeVideoBoundsInSelf.top, fWidth, rectFComputeVideoBoundsInSelf.bottom, this.lineCorePaint);
                float fCoerceAtLeast3 = RangesKt.coerceAtLeast(fWidth - this.this$0.dp(66), rectFComputeVideoBoundsInSelf.left + this.this$0.dp(56));
                float fCoerceAtMost = RangesKt.coerceAtMost(fWidth + this.this$0.dp(72), rectFComputeVideoBoundsInSelf.right - this.this$0.dp(60));
                if (fWidth - rectFComputeVideoBoundsInSelf.left > this.this$0.dp(75)) {
                    f = fCoerceAtLeast2;
                    drawLabelBadge(canvas, fCoerceAtLeast3, f, "◀ ORİJİNAL", false);
                } else {
                    f = fCoerceAtLeast2;
                }
                if (rectFComputeVideoBoundsInSelf.right - fWidth > this.this$0.dp(85)) {
                    drawLabelBadge(canvas, fCoerceAtMost, f, "✨ VISION PRO ▶", true);
                }
                float fDp = this.this$0.dp(18);
                canvas.drawCircle(fWidth, fHeight, fDp, this.pillPaint);
                canvas.drawCircle(fWidth, fHeight, fDp, this.borderPaint);
                canvas.drawText("◀│▶", fWidth, fHeight - ((this.goldTextPaint.descent() + this.goldTextPaint.ascent()) / 2.0f), this.goldTextPaint);
            }
        }

        private final void drawLabelBadge(Canvas canvas, float cx, float cy, String text, boolean isGold) {
            Paint paint = isGold ? this.goldTextPaint : this.textPaint;
            float fDp = this.this$0.dp(10);
            float fDp2 = this.this$0.dp(6);
            float fMeasureText = paint.measureText(text) / 2.0f;
            this.rectBuf.set((cx - fMeasureText) - fDp, cy - (fDp2 * 2.0f), fMeasureText + cx + fDp, cy + fDp2);
            canvas.drawRoundRect(this.rectBuf, this.this$0.dp(8), this.this$0.dp(8), this.pillPaint);
            if (isGold) {
                canvas.drawRoundRect(this.rectBuf, this.this$0.dp(8), this.this$0.dp(8), this.borderPaint);
            }
            canvas.drawText(text, cx, this.rectBuf.centerY() - ((paint.descent() + paint.ascent()) / 2.0f), paint);
        }

        /* JADX WARN: Code duplicated, block: B:27:0x0079  */
        /* JADX WARN: Code duplicated, block: B:29:0x007d  */
        /* JADX WARN: Code duplicated, block: B:31:0x0085  */
        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent event) {
            ViewParent parent;
            Intrinsics.checkNotNullParameter(event, "event");
            if (!GunesVisionProEngine.INSTANCE.getInteractiveWipeEnabled()) {
                return false;
            }
            RectF rectFComputeVideoBoundsInSelf = computeVideoBoundsInSelf();
            if (rectFComputeVideoBoundsInSelf.width() <= 10.0f) {
                return false;
            }
            float fWidth = rectFComputeVideoBoundsInSelf.left + (rectFComputeVideoBoundsInSelf.width() * GunesVisionProEngine.INSTANCE.getInteractiveWipePosition());
            float fDp = this.this$0.dp(48);
            if (this.this$0.isDrawerOpen && event.getY() >= this.this$0.drawerContainer.getTop() && this.this$0.drawerContainer.getVisibility() == 0) {
                return false;
            }
            int actionMasked = event.getActionMasked();
            if (actionMasked == 0) {
                if (Math.abs(event.getX() - fWidth) > fDp && !rectFComputeVideoBoundsInSelf.contains(event.getX(), event.getY())) {
                    return false;
                }
                this.isDraggingWipe = true;
                updateWipeFromTouch(event.getX(), rectFComputeVideoBoundsInSelf);
                ViewParent parent2 = getParent();
                if (parent2 != null) {
                    parent2.requestDisallowInterceptTouchEvent(true);
                }
                return true;
            }
            if (actionMasked == 1) {
                if (this.isDraggingWipe) {
                    this.isDraggingWipe = false;
                    parent = getParent();
                    if (parent != null) {
                        parent.requestDisallowInterceptTouchEvent(false);
                    }
                    return true;
                }
            } else if (actionMasked != 2) {
                if (actionMasked == 3) {
                    if (this.isDraggingWipe) {
                        this.isDraggingWipe = false;
                        parent = getParent();
                        if (parent != null) {
                            parent.requestDisallowInterceptTouchEvent(false);
                        }
                        return true;
                    }
                }
            } else if (this.isDraggingWipe) {
                updateWipeFromTouch(event.getX(), rectFComputeVideoBoundsInSelf);
                return true;
            }
            return false;
        }

        private final void updateWipeFromTouch(float touchX, RectF vBounds) {
            float fCoerceIn = RangesKt.coerceIn((touchX - vBounds.left) / vBounds.width(), 0.04f, 0.96f);
            GunesVisionProEngine.INSTANCE.setInteractiveWipePosition(fCoerceIn);
            int iCoerceIn = RangesKt.coerceIn(MathKt.roundToInt(fCoerceIn * 100.0f), 4, 96);
            if (this.this$0.wipeSliderRow.getVisibility() == 0) {
                this.this$0.seekWipePos.setProgress(iCoerceIn);
                this.this$0.tvWipePct.setText("%" + iCoerceIn);
            }
            invalidate();
        }
    }
}
