package com.gunes.tv;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.view.GravityCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.messaging.Constants;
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

/* JADX INFO: compiled from: GunesAudioStudioOverlay.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0095\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\b\u0010\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0017\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005*\u0001?\b\u0007\u0018\u00002\u00020\u0001:\u0001tBW\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0005\u0012\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\b0\u0005\u0012\u000e\b\u0002\u0010\n\u001a\b\u0012\u0004\u0012\u00020\b0\u0005\u0012\f\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\b0\u0005¢\u0006\u0004\b\f\u0010\rJ\u0006\u0010A\u001a\u00020;J\u0006\u0010B\u001a\u00020;J\u0006\u0010C\u001a\u00020;J\u0006\u0010D\u001a\u00020\bJ\u0010\u0010E\u001a\u00020\b2\b\b\u0002\u0010F\u001a\u00020;J\u0006\u0010G\u001a\u00020;J\u0006\u0010H\u001a\u00020\bJ\b\u0010I\u001a\u00020\bH\u0002J\u0010\u0010J\u001a\u00020\b2\u0006\u0010K\u001a\u000203H\u0002J\b\u0010L\u001a\u00020\bH\u0002J\u0018\u0010M\u001a\u00020\b2\u0006\u0010N\u001a\u00020O2\u0006\u0010P\u001a\u00020QH\u0002J\b\u0010R\u001a\u00020\bH\u0002J\u0006\u0010S\u001a\u00020\bJ\b\u0010T\u001a\u00020\bH\u0002J\b\u0010U\u001a\u00020\bH\u0002J\u0018\u0010V\u001a\u00020\b2\u0006\u0010W\u001a\u00020\u00192\u0006\u0010X\u001a\u000206H\u0002J\u0018\u0010Y\u001a\u00020\b2\u0006\u0010Z\u001a\u0002062\u0006\u0010[\u001a\u00020;H\u0002J\u0010\u0010\\\u001a\u00020\u00132\u0006\u0010K\u001a\u000203H\u0002J \u0010]\u001a\u00020\b2\u0006\u0010^\u001a\u00020\u00132\u0006\u0010_\u001a\u00020;2\u0006\u0010[\u001a\u00020;H\u0002J \u0010`\u001a\u00020\u00152\u0006\u0010a\u001a\u00020O2\u0006\u0010N\u001a\u00020O2\u0006\u0010b\u001a\u00020OH\u0002J\u0018\u0010c\u001a\u00020\b2\u0006\u0010Z\u001a\u00020\u00152\u0006\u0010d\u001a\u00020;H\u0002J\u001e\u0010e\u001a\u00020\u00152\u0006\u0010a\u001a\u00020O2\f\u0010f\u001a\b\u0012\u0004\u0012\u00020\b0\u0005H\u0002J\u0018\u0010g\u001a\u00020\b2\u0006\u0010Z\u001a\u00020\u00152\u0006\u0010d\u001a\u00020;H\u0002JH\u0010h\u001a\u0014\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020'\u0012\u0004\u0012\u00020\u00150i2\u0006\u0010j\u001a\u00020O2\u0006\u0010k\u001a\u00020Q2\b\b\u0002\u0010l\u001a\u00020Q2\u0012\u0010m\u001a\u000e\u0012\u0004\u0012\u00020Q\u0012\u0004\u0012\u00020\b0nH\u0002J\u0012\u0010o\u001a\u00020p2\b\b\u0002\u0010q\u001a\u00020QH\u0002J\u0010\u0010r\u001a\u00020Q2\u0006\u0010s\u001a\u00020QH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\b0\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\b\u0012\u0004\u0012\u00020\b0\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\b0\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020'X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020'X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020'X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020'X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020'X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R*\u00101\u001a\u001e\u0012\u0004\u0012\u000203\u0012\u0004\u0012\u00020\u001302j\u000e\u0012\u0004\u0012\u000203\u0012\u0004\u0012\u00020\u0013`4X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u000106X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00107\u001a\u0004\u0018\u000106X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00108\u001a\u0004\u0018\u000106X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00109\u001a\u0004\u0018\u000106X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020;X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020;X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020;X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010>\u001a\u00020?X\u0082\u0004¢\u0006\u0004\n\u0002\u0010@¨\u0006u"}, d2 = {"Lcom/gunes/tv/GunesAudioStudioOverlay;", "", "rootLayout", "Landroid/view/ViewGroup;", "contextStateProvider", "Lkotlin/Function0;", "Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;", "onOpenAudioTrackPickerRequested", "", "onHideOtherOverlaysRequested", "onDrawerClosed", "onStateChanged", "<init>", "(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V", "ctx", "Landroid/content/Context;", "mainHandler", "Landroid/os/Handler;", "drawerContainer", "Landroid/widget/LinearLayout;", "tvTelemetryPill", "Landroid/widget/TextView;", "tvPresetSubtitle", "btnCloseDrawer", "presetScroll", "Landroid/widget/HorizontalScrollView;", "boostersScroll", "actionsScroll", "presetCardsRow", "btnBoostDialogue", "btnBoostNightGuard", "btnBoostSurround3d", "btnBoostDeepBass", "btnAbCompareToggle", "btnTrackLanguagePicker", "btnPinChannelToggle", "btnSlidersToggle", "slidersSection", "seekBass", "Landroid/widget/SeekBar;", "tvBassVal", "seekTreble", "tvTrebleVal", "seekVocal", "tvVocalVal", "seekSurround", "tvSurroundVal", "seekNight", "tvNightVal", "presetCardViews", "Ljava/util/LinkedHashMap;", "Lcom/gunes/tv/GunesAudioProEngine$Preset;", "Lkotlin/collections/LinkedHashMap;", "lastFocusedPresetView", "Landroid/view/View;", "lastFocusedBoosterView", "lastFocusedActionView", "lastFocusedDrawerView", "isDrawerOpen", "", "isSlidersExpanded", "suppressSliderCallbacks", "telemetryTicker", "com/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1", "Lcom/gunes/tv/GunesAudioStudioOverlay$telemetryTicker$1;", "isStudioOpen", "hasFocusInsideDrawer", "ensureFocusInsideDrawer", "showStudioDrawer", "hideStudioDrawer", "notifyClosed", "handleBackPress", "release", "ensureActivePresetBeforeCompare", "selectPresetFromUser", "preset", "seedSlidersFromCurrentParamsIfNotCustom", "onUserAdjustedCustomSlider", "prefKey", "", "pct", "", "applyCurrentContextToEngine", "syncAllUiStates", "refreshTelemetryAndBadges", "setupTvRemoteNavigation", "scrollChildIntoHorizontalCenter", "scrollView", "child", "applyTvFocusElevationAndScale", "view", "hasFocus", "createPresetCard", "stylePresetCard", "card", "isSelected", "createBoosterPill", "text", "toastOn", "styleBoosterPill", "isActive", "createActionPill", "onClick", "styleTogglePill", "createSliderRow", "Lkotlin/Triple;", Constants.ScionAnalytics.PARAM_LABEL, "initialProgress", "labelWidthDp", "onProgress", "Lkotlin/Function1;", "actionLayoutParams", "Landroid/widget/LinearLayout$LayoutParams;", "marginEndDp", "dp", "value", "AudioContextSnapshot", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class GunesAudioStudioOverlay {
    public static final int $stable = 8;
    private final HorizontalScrollView actionsScroll;
    private final HorizontalScrollView boostersScroll;
    private final TextView btnAbCompareToggle;
    private final TextView btnBoostDeepBass;
    private final TextView btnBoostDialogue;
    private final TextView btnBoostNightGuard;
    private final TextView btnBoostSurround3d;
    private final TextView btnCloseDrawer;
    private final TextView btnPinChannelToggle;
    private final TextView btnSlidersToggle;
    private final TextView btnTrackLanguagePicker;
    private final Function0<AudioContextSnapshot> contextStateProvider;
    private final Context ctx;
    private final LinearLayout drawerContainer;
    private boolean isDrawerOpen;
    private boolean isSlidersExpanded;
    private View lastFocusedActionView;
    private View lastFocusedBoosterView;
    private View lastFocusedDrawerView;
    private View lastFocusedPresetView;
    private final Handler mainHandler;
    private final Function0<Unit> onDrawerClosed;
    private final Function0<Unit> onHideOtherOverlaysRequested;
    private final Function0<Unit> onOpenAudioTrackPickerRequested;
    private final Function0<Unit> onStateChanged;
    private final LinkedHashMap<GunesAudioProEngine.Preset, LinearLayout> presetCardViews;
    private final LinearLayout presetCardsRow;
    private final HorizontalScrollView presetScroll;
    private final ViewGroup rootLayout;
    private final SeekBar seekBass;
    private final SeekBar seekNight;
    private final SeekBar seekSurround;
    private final SeekBar seekTreble;
    private final SeekBar seekVocal;
    private final LinearLayout slidersSection;
    private boolean suppressSliderCallbacks;
    private final GunesAudioStudioOverlay$telemetryTicker$1 telemetryTicker;
    private final TextView tvBassVal;
    private final TextView tvNightVal;
    private final TextView tvPresetSubtitle;
    private final TextView tvSurroundVal;
    private final TextView tvTelemetryPill;
    private final TextView tvTrebleVal;
    private final TextView tvVocalVal;

    /* JADX WARN: Type inference failed for: r2v4, types: [com.gunes.tv.GunesAudioStudioOverlay$telemetryTicker$1] */
    public GunesAudioStudioOverlay(ViewGroup rootLayout, Function0<AudioContextSnapshot> contextStateProvider, Function0<Unit> onOpenAudioTrackPickerRequested, Function0<Unit> onHideOtherOverlaysRequested, Function0<Unit> onDrawerClosed, Function0<Unit> onStateChanged) {
        Intrinsics.checkNotNullParameter(rootLayout, "rootLayout");
        Intrinsics.checkNotNullParameter(contextStateProvider, "contextStateProvider");
        Intrinsics.checkNotNullParameter(onOpenAudioTrackPickerRequested, "onOpenAudioTrackPickerRequested");
        Intrinsics.checkNotNullParameter(onHideOtherOverlaysRequested, "onHideOtherOverlaysRequested");
        Intrinsics.checkNotNullParameter(onDrawerClosed, "onDrawerClosed");
        Intrinsics.checkNotNullParameter(onStateChanged, "onStateChanged");
        this.rootLayout = rootLayout;
        this.contextStateProvider = contextStateProvider;
        this.onOpenAudioTrackPickerRequested = onOpenAudioTrackPickerRequested;
        this.onHideOtherOverlaysRequested = onHideOtherOverlaysRequested;
        this.onDrawerClosed = onDrawerClosed;
        this.onStateChanged = onStateChanged;
        Context context = rootLayout.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        this.ctx = context;
        this.mainHandler = new Handler(Looper.getMainLooper());
        this.presetCardViews = new LinkedHashMap<>();
        this.telemetryTicker = new Runnable() { // from class: com.gunes.tv.GunesAudioStudioOverlay$telemetryTicker$1
            @Override // java.lang.Runnable
            public void run() {
                if (this.this$0.isDrawerOpen) {
                    this.this$0.refreshTelemetryAndBadges();
                    this.this$0.mainHandler.postDelayed(this, 450L);
                }
            }
        };
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setVisibility(8);
        linearLayout.setClickable(true);
        linearLayout.setFocusable(false);
        linearLayout.setDescendantFocusability(262144);
        linearLayout.setClipChildren(false);
        linearLayout.setClipToPadding(false);
        linearLayout.setPadding(dp(16), dp(12), dp(16), dp(14));
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{Color.parseColor("#F2060B16"), Color.parseColor("#DC0C1629")});
        gradientDrawable.setCornerRadii(new float[]{dp(20), dp(20), dp(20), dp(20), 0.0f, 0.0f, 0.0f, 0.0f});
        gradientDrawable.setStroke(dp(1), Color.parseColor("#6638BDF8"));
        linearLayout.setBackground(gradientDrawable);
        this.drawerContainer = linearLayout;
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setClipChildren(false);
        linearLayout2.setClipToPadding(false);
        TextView textView = new TextView(context);
        textView.setText("🎧 Güneş Ses Pro");
        textView.setTextColor(-1);
        textView.setTextSize(2, 15.0f);
        textView.setTypeface(textView.getTypeface(), 1);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMarginEnd(dp(10));
        Unit unit = Unit.INSTANCE;
        linearLayout2.addView(textView, layoutParams);
        TextView textView2 = new TextView(context);
        textView2.setText("Stüdyo DSP Hazır");
        textView2.setTextColor(Color.parseColor("#7DD3FC"));
        textView2.setTextSize(2, 11.0f);
        textView2.setTypeface(textView2.getTypeface(), 1);
        textView2.setMaxLines(1);
        textView2.setEllipsize(TextUtils.TruncateAt.END);
        textView2.setPadding(dp(9), dp(3), dp(9), dp(3));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setCornerRadius(dp(10));
        gradientDrawable2.setColor(Color.parseColor("#330284C7"));
        gradientDrawable2.setStroke(dp(1), Color.parseColor("#6638BDF8"));
        textView2.setBackground(gradientDrawable2);
        this.tvTelemetryPill = textView2;
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.setMarginEnd(dp(10));
        Unit unit2 = Unit.INSTANCE;
        linearLayout2.addView(textView2, layoutParams2);
        TextView textViewCreateActionPill = createActionPill("✕ Gizle", new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda21
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesAudioStudioOverlay._init_$lambda$7(this.f$0);
            }
        });
        this.btnCloseDrawer = textViewCreateActionPill;
        linearLayout2.addView(textViewCreateActionPill, new LinearLayout.LayoutParams(-2, dp(30)));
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
        for (GunesAudioProEngine.Preset preset : CollectionsKt.listOf((Object[]) new GunesAudioProEngine.Preset[]{GunesAudioProEngine.Preset.AUTO_AI, GunesAudioProEngine.Preset.DIALOGUE_CRYSTAL, GunesAudioProEngine.Preset.NIGHT_CINEMA, GunesAudioProEngine.Preset.CINEMA_3D_FX, GunesAudioProEngine.Preset.MUSIC_INSTRUMENT_HIFI, GunesAudioProEngine.Preset.VOCAL_STAGE, GunesAudioProEngine.Preset.STADIUM_ARENA, GunesAudioProEngine.Preset.CUSTOM_MIXER, GunesAudioProEngine.Preset.OFF})) {
            LinearLayout linearLayoutCreatePresetCard = createPresetCard(preset);
            this.presetCardViews.put(preset, linearLayoutCreatePresetCard);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, dp(40));
            layoutParams3.setMarginEnd(dp(7));
            Unit unit3 = Unit.INSTANCE;
            this.presetCardsRow.addView(linearLayoutCreatePresetCard, layoutParams3);
        }
        this.presetScroll.addView(this.presetCardsRow);
        LinearLayout linearLayout4 = this.drawerContainer;
        HorizontalScrollView horizontalScrollView2 = this.presetScroll;
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.bottomMargin = dp(6);
        Unit unit4 = Unit.INSTANCE;
        linearLayout4.addView(horizontalScrollView2, layoutParams4);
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
        TextView textViewCreateBoosterPill = createBoosterPill("🗣️ Net Diyalog+", PlayerSettingsManager.KEY_AUDIO_BOOST_DIALOGUE, "🗣️ Net Diyalog+ Açık: Konuşma ve vokal frekansları öne çıkarıldı");
        this.btnBoostDialogue = textViewCreateBoosterPill;
        linearLayout5.addView(textViewCreateBoosterPill, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateBoosterPill2 = createBoosterPill("🌙 Patlama Koruma", PlayerSettingsManager.KEY_AUDIO_BOOST_NIGHT_GUARD, "🌙 Gece Patlama Koruması Açık: Ani gürültüler bastırılıyor, fısıltılar dengeleniyor");
        this.btnBoostNightGuard = textViewCreateBoosterPill2;
        linearLayout5.addView(textViewCreateBoosterPill2, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateBoosterPill3 = createBoosterPill("🔊 3B Surround Efekt", PlayerSettingsManager.KEY_AUDIO_BOOST_SURROUND_3D, "🔊 3B Surround Efekt Açık: Geniş çevresel sahne ve oda ambiyansı aktif");
        this.btnBoostSurround3d = textViewCreateBoosterPill3;
        linearLayout5.addView(textViewCreateBoosterPill3, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateBoosterPill4 = createBoosterPill("🎸 Derin Bas+", PlayerSettingsManager.KEY_AUDIO_BOOST_DEEP_BASS, "🎸 Derin Sub-Bass Açık: Tok alt frekanslar güçlendirildi");
        this.btnBoostDeepBass = textViewCreateBoosterPill4;
        linearLayout5.addView(textViewCreateBoosterPill4, actionLayoutParams(0));
        horizontalScrollView3.addView(linearLayout5);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.bottomMargin = dp(6);
        Unit unit5 = Unit.INSTANCE;
        this.drawerContainer.addView(horizontalScrollView3, layoutParams5);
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
        TextView textViewCreateActionPill2 = createActionPill("🌐 Ses Dili / Parçası Seç", new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda22
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesAudioStudioOverlay._init_$lambda$19(this.f$0);
            }
        });
        this.btnTrackLanguagePicker = textViewCreateActionPill2;
        linearLayout6.addView(textViewCreateActionPill2, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateActionPill3 = createActionPill("🎚️ Ekolayzır & Ambians", new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda23
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesAudioStudioOverlay._init_$lambda$20(this.f$0);
            }
        });
        this.btnSlidersToggle = textViewCreateActionPill3;
        linearLayout6.addView(textViewCreateActionPill3, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateActionPill4 = createActionPill("👂 Orijinal ile Test Et", new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda24
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesAudioStudioOverlay._init_$lambda$21(this.f$0);
            }
        });
        this.btnAbCompareToggle = textViewCreateActionPill4;
        linearLayout6.addView(textViewCreateActionPill4, actionLayoutParams$default(this, 0, 1, null));
        TextView textViewCreateActionPill5 = createActionPill("📌 Kanala Sabitle", new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda25
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesAudioStudioOverlay._init_$lambda$22(this.f$0);
            }
        });
        this.btnPinChannelToggle = textViewCreateActionPill5;
        linearLayout6.addView(textViewCreateActionPill5, actionLayoutParams(0));
        horizontalScrollView4.addView(linearLayout6);
        this.drawerContainer.addView(horizontalScrollView4, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout7 = new LinearLayout(this.ctx);
        linearLayout7.setOrientation(1);
        linearLayout7.setVisibility(8);
        linearLayout7.setPadding(0, dp(8), 0, 0);
        this.slidersSection = linearLayout7;
        LinearLayout linearLayout8 = new LinearLayout(this.ctx);
        linearLayout8.setOrientation(0);
        LinearLayout linearLayout9 = new LinearLayout(this.ctx);
        linearLayout9.setOrientation(0);
        Triple tripleCreateSliderRow$default = createSliderRow$default(this, "🎸 Bas (Sub)", PlayerSettingsManager.INSTANCE.getAudioCustomSlider(this.ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_BASS, 55), 0, new Function1() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda26
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesAudioStudioOverlay._init_$lambda$26(this.f$0, ((Integer) obj).intValue());
            }
        }, 4, null);
        this.seekBass = (SeekBar) tripleCreateSliderRow$default.getSecond();
        this.tvBassVal = (TextView) tripleCreateSliderRow$default.getThird();
        Triple tripleCreateSliderRow$default2 = createSliderRow$default(this, "✨ Tiz & Enstr.", PlayerSettingsManager.INSTANCE.getAudioCustomSlider(this.ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_TREBLE, 55), 0, new Function1() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda27
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesAudioStudioOverlay._init_$lambda$27(this.f$0, ((Integer) obj).intValue());
            }
        }, 4, null);
        this.seekTreble = (SeekBar) tripleCreateSliderRow$default2.getSecond();
        this.tvTrebleVal = (TextView) tripleCreateSliderRow$default2.getThird();
        Triple tripleCreateSliderRow$default3 = createSliderRow$default(this, "🎤 Vokal/Konuşma", PlayerSettingsManager.INSTANCE.getAudioCustomSlider(this.ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_VOCAL, 60), 0, new Function1() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda28
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesAudioStudioOverlay._init_$lambda$28(this.f$0, ((Integer) obj).intValue());
            }
        }, 4, null);
        this.seekVocal = (SeekBar) tripleCreateSliderRow$default3.getSecond();
        this.tvVocalVal = (TextView) tripleCreateSliderRow$default3.getThird();
        Triple tripleCreateSliderRow$default4 = createSliderRow$default(this, "🌌 3B Efekt/Oda", PlayerSettingsManager.INSTANCE.getAudioCustomSlider(this.ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_SURROUND, 50), 0, new Function1() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesAudioStudioOverlay._init_$lambda$29(this.f$0, ((Integer) obj).intValue());
            }
        }, 4, null);
        this.seekSurround = (SeekBar) tripleCreateSliderRow$default4.getSecond();
        this.tvSurroundVal = (TextView) tripleCreateSliderRow$default4.getThird();
        Triple<LinearLayout, SeekBar, TextView> tripleCreateSliderRow = createSliderRow("🌙 Gece Patlama Dengesi", PlayerSettingsManager.INSTANCE.getAudioCustomSlider(this.ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_NIGHT, 0), 148, new Function1() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesAudioStudioOverlay._init_$lambda$30(this.f$0, ((Integer) obj).intValue());
            }
        });
        this.seekNight = tripleCreateSliderRow.getSecond();
        this.tvNightVal = tripleCreateSliderRow.getThird();
        View view = (View) tripleCreateSliderRow$default.getFirst();
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams6.setMarginEnd(dp(8));
        Unit unit6 = Unit.INSTANCE;
        linearLayout8.addView(view, layoutParams6);
        linearLayout8.addView((View) tripleCreateSliderRow$default2.getFirst(), new LinearLayout.LayoutParams(0, -2, 1.0f));
        View view2 = (View) tripleCreateSliderRow$default3.getFirst();
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams7.setMarginEnd(dp(8));
        Unit unit7 = Unit.INSTANCE;
        linearLayout9.addView(view2, layoutParams7);
        linearLayout9.addView((View) tripleCreateSliderRow$default4.getFirst(), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout7.addView(linearLayout8, new LinearLayout.LayoutParams(-1, -2));
        linearLayout7.addView(linearLayout9, new LinearLayout.LayoutParams(-1, -2));
        linearLayout7.addView(tripleCreateSliderRow.getFirst(), new LinearLayout.LayoutParams(-1, -2));
        this.drawerContainer.addView(linearLayout7, new LinearLayout.LayoutParams(-1, -2));
        setupTvRemoteNavigation();
        ViewGroup viewGroup = this.rootLayout;
        LinearLayout linearLayout10 = this.drawerContainer;
        RelativeLayout.LayoutParams layoutParams8 = new RelativeLayout.LayoutParams(-1, -2);
        layoutParams8.addRule(12);
        Unit unit8 = Unit.INSTANCE;
        viewGroup.addView(linearLayout10, layoutParams8);
    }

    public /* synthetic */ GunesAudioStudioOverlay(ViewGroup viewGroup, Function0 function0, Function0 function1, Function0 function2, Function0 function3, Function0 function4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(viewGroup, function0, function1, function2, (i & 16) != 0 ? new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda17
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Unit.INSTANCE;
            }
        } : function3, function4);
    }

    /* JADX INFO: compiled from: GunesAudioStudioOverlay.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0012\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0006¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0006HÆ\u0003JA\u0010\u0015\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0006HÆ\u0001J\u0013\u0010\u0016\u001a\u00020\u00032\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0002\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0004\u0010\u000bR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\r¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/GunesAudioStudioOverlay$AudioContextSnapshot;", "", "isLive", "", "isRadio", "channelId", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "category", "<init>", "(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "()Z", "getChannelId", "()Ljava/lang/String;", "getTitle", "getCategory", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class AudioContextSnapshot {
        public static final int $stable = 0;
        private final String category;
        private final String channelId;
        private final boolean isLive;
        private final boolean isRadio;
        private final String title;

        public static /* synthetic */ AudioContextSnapshot copy$default(AudioContextSnapshot audioContextSnapshot, boolean z, boolean z2, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                z = audioContextSnapshot.isLive;
            }
            if ((i & 2) != 0) {
                z2 = audioContextSnapshot.isRadio;
            }
            if ((i & 4) != 0) {
                str = audioContextSnapshot.channelId;
            }
            if ((i & 8) != 0) {
                str2 = audioContextSnapshot.title;
            }
            if ((i & 16) != 0) {
                str3 = audioContextSnapshot.category;
            }
            String str4 = str3;
            String str5 = str;
            return audioContextSnapshot.copy(z, z2, str5, str2, str4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final boolean getIsLive() {
            return this.isLive;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final boolean getIsRadio() {
            return this.isRadio;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getChannelId() {
            return this.channelId;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getCategory() {
            return this.category;
        }

        public final AudioContextSnapshot copy(boolean isLive, boolean isRadio, String channelId, String title, String category) {
            return new AudioContextSnapshot(isLive, isRadio, channelId, title, category);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof AudioContextSnapshot)) {
                return false;
            }
            AudioContextSnapshot audioContextSnapshot = (AudioContextSnapshot) other;
            return this.isLive == audioContextSnapshot.isLive && this.isRadio == audioContextSnapshot.isRadio && Intrinsics.areEqual(this.channelId, audioContextSnapshot.channelId) && Intrinsics.areEqual(this.title, audioContextSnapshot.title) && Intrinsics.areEqual(this.category, audioContextSnapshot.category);
        }

        public int hashCode() {
            int iHashCode = ((Boolean.hashCode(this.isLive) * 31) + Boolean.hashCode(this.isRadio)) * 31;
            String str = this.channelId;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.title;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.category;
            return iHashCode3 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "AudioContextSnapshot(isLive=" + this.isLive + ", isRadio=" + this.isRadio + ", channelId=" + this.channelId + ", title=" + this.title + ", category=" + this.category + ")";
        }

        public AudioContextSnapshot(boolean z, boolean z2, String str, String str2, String str3) {
            this.isLive = z;
            this.isRadio = z2;
            this.channelId = str;
            this.title = str2;
            this.category = str3;
        }

        public final boolean isLive() {
            return this.isLive;
        }

        public final boolean isRadio() {
            return this.isRadio;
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
    public static final Unit _init_$lambda$7(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        hideStudioDrawer$default(gunesAudioStudioOverlay, false, 1, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$19(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        hideStudioDrawer$default(gunesAudioStudioOverlay, false, 1, null);
        gunesAudioStudioOverlay.onOpenAudioTrackPickerRequested.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$20(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        gunesAudioStudioOverlay.isSlidersExpanded = !gunesAudioStudioOverlay.isSlidersExpanded;
        gunesAudioStudioOverlay.syncAllUiStates();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$21(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        String str;
        gunesAudioStudioOverlay.ensureActivePresetBeforeCompare();
        boolean compareRawBypassActive = GunesAudioProEngine.INSTANCE.getCompareRawBypassActive();
        GunesAudioProEngine.INSTANCE.setCompareRawBypassActive(!compareRawBypassActive);
        Context context = gunesAudioStudioOverlay.ctx;
        if (!compareRawBypassActive) {
            str = "👂 Şu an HAM ORİJİNAL sesi duyuyorsunuz (Tekrar dokununca Ses Pro devreye girer)";
        } else {
            str = "🎧 Güneş Ses Pro tekrar devrede!";
        }
        Toast.makeText(context, str, 0).show();
        gunesAudioStudioOverlay.syncAllUiStates();
        gunesAudioStudioOverlay.onStateChanged.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$22(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        String channelId;
        AudioContextSnapshot audioContextSnapshotInvoke = gunesAudioStudioOverlay.contextStateProvider.invoke();
        if (!audioContextSnapshotInvoke.isLive() || (channelId = audioContextSnapshotInvoke.getChannelId()) == null || StringsKt.isBlank(channelId)) {
            return Unit.INSTANCE;
        }
        if (GunesAudioProEngine.INSTANCE.getChannelPinnedPreset(gunesAudioStudioOverlay.ctx, audioContextSnapshotInvoke.getChannelId()) != null) {
            GunesAudioProEngine.INSTANCE.setChannelPinnedPreset(gunesAudioStudioOverlay.ctx, audioContextSnapshotInvoke.getChannelId(), null);
            Toast.makeText(gunesAudioStudioOverlay.ctx, "Kanal özel ses hafızası kaldırıldı", 0).show();
        } else {
            GunesAudioProEngine.Preset selectedPreset = GunesAudioProEngine.INSTANCE.getSelectedPreset();
            GunesAudioProEngine.Preset preset = selectedPreset != GunesAudioProEngine.Preset.OFF ? selectedPreset : null;
            if (preset == null) {
                preset = GunesAudioProEngine.Preset.DIALOGUE_CRYSTAL;
            }
            GunesAudioProEngine.INSTANCE.setChannelPinnedPreset(gunesAudioStudioOverlay.ctx, audioContextSnapshotInvoke.getChannelId(), preset);
            Toast.makeText(gunesAudioStudioOverlay.ctx, "📌 Bu kanal için '" + preset.getShortChip() + "' ses modu sabitlendi", 0).show();
        }
        gunesAudioStudioOverlay.applyCurrentContextToEngine();
        gunesAudioStudioOverlay.syncAllUiStates();
        gunesAudioStudioOverlay.onStateChanged.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$26(GunesAudioStudioOverlay gunesAudioStudioOverlay, int i) {
        gunesAudioStudioOverlay.onUserAdjustedCustomSlider(PlayerSettingsManager.KEY_AUDIO_CUSTOM_BASS, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$27(GunesAudioStudioOverlay gunesAudioStudioOverlay, int i) {
        gunesAudioStudioOverlay.onUserAdjustedCustomSlider(PlayerSettingsManager.KEY_AUDIO_CUSTOM_TREBLE, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$28(GunesAudioStudioOverlay gunesAudioStudioOverlay, int i) {
        gunesAudioStudioOverlay.onUserAdjustedCustomSlider(PlayerSettingsManager.KEY_AUDIO_CUSTOM_VOCAL, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$29(GunesAudioStudioOverlay gunesAudioStudioOverlay, int i) {
        gunesAudioStudioOverlay.onUserAdjustedCustomSlider(PlayerSettingsManager.KEY_AUDIO_CUSTOM_SURROUND, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$30(GunesAudioStudioOverlay gunesAudioStudioOverlay, int i) {
        gunesAudioStudioOverlay.onUserAdjustedCustomSlider(PlayerSettingsManager.KEY_AUDIO_CUSTOM_NIGHT, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: isStudioOpen, reason: from getter */
    public final boolean getIsDrawerOpen() {
        return this.isDrawerOpen;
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
            linearLayout = this.presetCardViews.get(GunesAudioProEngine.INSTANCE.getSelectedPreset());
            if (linearLayout == null || (linearLayout = this.presetCardViews.get(GunesAudioProEngine.Preset.AUTO_AI)) != null) {
                textView = linearLayout;
            } else {
                textView = this.btnCloseDrawer;
            }
        } else {
            if (!textView.isShown() || !textView.isFocusable()) {
                textView = null;
            }
            if (textView == null) {
                linearLayout = this.presetCardViews.get(GunesAudioProEngine.INSTANCE.getSelectedPreset());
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
        this.onHideOtherOverlaysRequested.invoke();
        GunesAudioProEngine.INSTANCE.setCompareRawBypassActive(false);
        this.drawerContainer.setVisibility(0);
        this.drawerContainer.bringToFront();
        applyCurrentContextToEngine();
        seedSlidersFromCurrentParamsIfNotCustom();
        syncAllUiStates();
        this.mainHandler.removeCallbacks(this.telemetryTicker);
        this.mainHandler.post(this.telemetryTicker);
        LinearLayout linearLayout = this.presetCardViews.get(GunesAudioProEngine.INSTANCE.getSelectedPreset());
        TextView textView = (linearLayout == null && (linearLayout = this.presetCardViews.get(GunesAudioProEngine.Preset.AUTO_AI)) == null) ? this.btnCloseDrawer : linearLayout;
        this.lastFocusedPresetView = textView;
        this.lastFocusedDrawerView = textView;
        textView.requestFocus();
        this.drawerContainer.post(new Runnable() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                GunesAudioStudioOverlay.showStudioDrawer$lambda$0(this.f$0);
            }
        });
        this.mainHandler.postDelayed(new Runnable() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                GunesAudioStudioOverlay.showStudioDrawer$lambda$1(this.f$0);
            }
        }, 90L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStudioDrawer$lambda$0(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        if (gunesAudioStudioOverlay.isDrawerOpen) {
            gunesAudioStudioOverlay.ensureFocusInsideDrawer();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStudioDrawer$lambda$1(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        if (gunesAudioStudioOverlay.isDrawerOpen) {
            gunesAudioStudioOverlay.ensureFocusInsideDrawer();
        }
    }

    public static /* synthetic */ void hideStudioDrawer$default(GunesAudioStudioOverlay gunesAudioStudioOverlay, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        gunesAudioStudioOverlay.hideStudioDrawer(z);
    }

    public final void hideStudioDrawer(boolean notifyClosed) {
        if (this.isDrawerOpen) {
            this.isDrawerOpen = false;
            GunesAudioProEngine.INSTANCE.setCompareRawBypassActive(false);
            this.drawerContainer.setVisibility(8);
            this.mainHandler.removeCallbacks(this.telemetryTicker);
            this.onStateChanged.invoke();
            if (notifyClosed) {
                this.onDrawerClosed.invoke();
            }
        }
    }

    public final boolean handleBackPress() {
        if (!this.isDrawerOpen) {
            return false;
        }
        hideStudioDrawer$default(this, false, 1, null);
        return true;
    }

    public final void release() {
        this.mainHandler.removeCallbacks(this.telemetryTicker);
        GunesAudioProEngine.INSTANCE.setCompareRawBypassActive(false);
        this.isDrawerOpen = false;
    }

    private final void ensureActivePresetBeforeCompare() {
        GunesAudioProEngine.Preset preset;
        if (GunesAudioProEngine.INSTANCE.isProcessingActive()) {
            return;
        }
        AudioContextSnapshot audioContextSnapshotInvoke = this.contextStateProvider.invoke();
        if (audioContextSnapshotInvoke.isRadio()) {
            preset = GunesAudioProEngine.Preset.MUSIC_INSTRUMENT_HIFI;
        } else {
            preset = audioContextSnapshotInvoke.isLive() ? GunesAudioProEngine.Preset.AUTO_AI : GunesAudioProEngine.Preset.CINEMA_3D_FX;
        }
        selectPresetFromUser(preset);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void selectPresetFromUser(GunesAudioProEngine.Preset preset) {
        String channelId;
        AudioContextSnapshot audioContextSnapshotInvoke = this.contextStateProvider.invoke();
        GunesAudioProEngine.INSTANCE.setCompareRawBypassActive(false);
        PlayerSettingsManager.INSTANCE.setAudioProMode(this.ctx, preset.getId());
        if (audioContextSnapshotInvoke.isLive() && (channelId = audioContextSnapshotInvoke.getChannelId()) != null && !StringsKt.isBlank(channelId) && GunesAudioProEngine.INSTANCE.getChannelPinnedPreset(this.ctx, audioContextSnapshotInvoke.getChannelId()) != null) {
            if (preset == GunesAudioProEngine.Preset.OFF) {
                GunesAudioProEngine.INSTANCE.setChannelPinnedPreset(this.ctx, audioContextSnapshotInvoke.getChannelId(), null);
            } else {
                GunesAudioProEngine.INSTANCE.setChannelPinnedPreset(this.ctx, audioContextSnapshotInvoke.getChannelId(), preset);
            }
        }
        applyCurrentContextToEngine();
        if (preset != GunesAudioProEngine.Preset.CUSTOM_MIXER && preset != GunesAudioProEngine.Preset.OFF) {
            seedSlidersFromCurrentParamsIfNotCustom();
        }
        syncAllUiStates();
        this.onStateChanged.invoke();
    }

    private final void seedSlidersFromCurrentParamsIfNotCustom() {
        if (GunesAudioProEngine.INSTANCE.getSelectedPreset() == GunesAudioProEngine.Preset.CUSTOM_MIXER) {
            return;
        }
        GunesAudioProEngine.AudioDspParams activeParams = GunesAudioProEngine.INSTANCE.getActiveParams();
        this.suppressSliderCallbacks = true;
        try {
            int iCoerceIn = RangesKt.coerceIn(MathKt.roundToInt(((activeParams.getBassDb() / 7.5f) * 50.0f) + 50.0f), 0, 100);
            int iCoerceIn2 = RangesKt.coerceIn(MathKt.roundToInt(((activeParams.getTrebleAirDb() / 6.8f) * 50.0f) + 50.0f), 0, 100);
            int iCoerceIn3 = RangesKt.coerceIn(MathKt.roundToInt(((activeParams.getVocalPresenceDb() / 7.0f) * 50.0f) + 50.0f), 0, 100);
            int iCoerceIn4 = RangesKt.coerceIn(MathKt.roundToInt((activeParams.getSurroundWidth() / 0.85f) * 100.0f), 0, 100);
            int iCoerceIn5 = RangesKt.coerceIn(MathKt.roundToInt(activeParams.getNightLeveler() * 100.0f), 0, 100);
            this.seekBass.setProgress(iCoerceIn);
            this.tvBassVal.setText("%" + iCoerceIn);
            this.seekTreble.setProgress(iCoerceIn2);
            this.tvTrebleVal.setText("%" + iCoerceIn2);
            this.seekVocal.setProgress(iCoerceIn3);
            this.tvVocalVal.setText("%" + iCoerceIn3);
            this.seekSurround.setProgress(iCoerceIn4);
            this.tvSurroundVal.setText("%" + iCoerceIn4);
            this.seekNight.setProgress(iCoerceIn5);
            this.tvNightVal.setText("%" + iCoerceIn5);
        } finally {
            this.suppressSliderCallbacks = false;
        }
    }

    private final void onUserAdjustedCustomSlider(String prefKey, int pct) {
        String channelId;
        if (this.suppressSliderCallbacks) {
            return;
        }
        GunesAudioProEngine.INSTANCE.setCompareRawBypassActive(false);
        if (GunesAudioProEngine.INSTANCE.getSelectedPreset() != GunesAudioProEngine.Preset.CUSTOM_MIXER) {
            PlayerSettingsManager.INSTANCE.setAudioCustomSlider(this.ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_BASS, this.seekBass.getProgress());
            PlayerSettingsManager.INSTANCE.setAudioCustomSlider(this.ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_TREBLE, this.seekTreble.getProgress());
            PlayerSettingsManager.INSTANCE.setAudioCustomSlider(this.ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_VOCAL, this.seekVocal.getProgress());
            PlayerSettingsManager.INSTANCE.setAudioCustomSlider(this.ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_SURROUND, this.seekSurround.getProgress());
            PlayerSettingsManager.INSTANCE.setAudioCustomSlider(this.ctx, PlayerSettingsManager.KEY_AUDIO_CUSTOM_NIGHT, this.seekNight.getProgress());
            PlayerSettingsManager.INSTANCE.setAudioProMode(this.ctx, GunesAudioProEngine.Preset.CUSTOM_MIXER.getId());
            AudioContextSnapshot audioContextSnapshotInvoke = this.contextStateProvider.invoke();
            if (audioContextSnapshotInvoke.isLive() && (channelId = audioContextSnapshotInvoke.getChannelId()) != null && !StringsKt.isBlank(channelId) && GunesAudioProEngine.INSTANCE.getChannelPinnedPreset(this.ctx, audioContextSnapshotInvoke.getChannelId()) != null) {
                GunesAudioProEngine.INSTANCE.setChannelPinnedPreset(this.ctx, audioContextSnapshotInvoke.getChannelId(), GunesAudioProEngine.Preset.CUSTOM_MIXER);
            }
        }
        PlayerSettingsManager.INSTANCE.setAudioCustomSlider(this.ctx, prefKey, pct);
        applyCurrentContextToEngine();
        syncAllUiStates();
        this.onStateChanged.invoke();
    }

    private final void applyCurrentContextToEngine() {
        AudioContextSnapshot audioContextSnapshotInvoke = this.contextStateProvider.invoke();
        GunesAudioProEngine.INSTANCE.syncAndApply(this.ctx, audioContextSnapshotInvoke.isLive(), audioContextSnapshotInvoke.isRadio(), audioContextSnapshotInvoke.getChannelId(), audioContextSnapshotInvoke.getTitle(), audioContextSnapshotInvoke.getCategory());
    }

    public final void syncAllUiStates() {
        String channelId;
        GunesAudioProEngine.Preset selectedPreset = GunesAudioProEngine.INSTANCE.getSelectedPreset();
        AudioContextSnapshot audioContextSnapshotInvoke = this.contextStateProvider.invoke();
        GunesAudioProEngine.Preset channelPinnedPreset = audioContextSnapshotInvoke.isLive() ? GunesAudioProEngine.INSTANCE.getChannelPinnedPreset(this.ctx, audioContextSnapshotInvoke.getChannelId()) : null;
        Iterator<Map.Entry<GunesAudioProEngine.Preset, LinearLayout>> it = this.presetCardViews.entrySet().iterator();
        while (true) {
            boolean z = true;
            if (!it.hasNext()) {
                break;
            }
            Map.Entry<GunesAudioProEngine.Preset, LinearLayout> next = it.next();
            GunesAudioProEngine.Preset key = next.getKey();
            LinearLayout value = next.getValue();
            if (key != selectedPreset) {
                z = false;
            }
            stylePresetCard(value, z, value.hasFocus());
        }
        styleBoosterPill(this.btnBoostDialogue, PlayerSettingsManager.INSTANCE.isAudioBoosterEnabled(this.ctx, PlayerSettingsManager.KEY_AUDIO_BOOST_DIALOGUE));
        styleBoosterPill(this.btnBoostNightGuard, PlayerSettingsManager.INSTANCE.isAudioBoosterEnabled(this.ctx, PlayerSettingsManager.KEY_AUDIO_BOOST_NIGHT_GUARD));
        styleBoosterPill(this.btnBoostSurround3d, PlayerSettingsManager.INSTANCE.isAudioBoosterEnabled(this.ctx, PlayerSettingsManager.KEY_AUDIO_BOOST_SURROUND_3D));
        styleBoosterPill(this.btnBoostDeepBass, PlayerSettingsManager.INSTANCE.isAudioBoosterEnabled(this.ctx, PlayerSettingsManager.KEY_AUDIO_BOOST_DEEP_BASS));
        boolean z2 = GunesAudioProEngine.INSTANCE.getCompareRawBypassActive() && GunesAudioProEngine.INSTANCE.isProcessingActive();
        this.btnAbCompareToggle.setText(z2 ? "👂 Şu An: Orijinal (Kapat)" : "👂 Orijinal ile Test Et");
        styleTogglePill(this.btnAbCompareToggle, z2);
        styleTogglePill(this.btnSlidersToggle, this.isSlidersExpanded);
        styleTogglePill(this.btnTrackLanguagePicker, false);
        this.btnTrackLanguagePicker.setVisibility(audioContextSnapshotInvoke.isRadio() ? 8 : 0);
        this.btnPinChannelToggle.setVisibility((!audioContextSnapshotInvoke.isLive() || (channelId = audioContextSnapshotInvoke.getChannelId()) == null || StringsKt.isBlank(channelId)) ? 8 : 0);
        this.btnPinChannelToggle.setText(channelPinnedPreset != null ? "📌 Kanal Hafızasında ✓" : "📌 Kanala Sabitle");
        styleTogglePill(this.btnPinChannelToggle, channelPinnedPreset != null);
        this.slidersSection.setVisibility(this.isSlidersExpanded ? 0 : 8);
        refreshTelemetryAndBadges();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void refreshTelemetryAndBadges() {
        String subtitle;
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        GunesAudioProEngine.AudioTelemetry audioTelemetrySnapshotTelemetry = GunesAudioProEngine.INSTANCE.snapshotTelemetry(this.ctx);
        GunesAudioProEngine.Preset resolvedPreset = audioTelemetrySnapshotTelemetry.getResolvedPreset();
        TextView textView = this.tvPresetSubtitle;
        if (!audioTelemetrySnapshotTelemetry.getAbCompareRawHold()) {
            if (audioTelemetrySnapshotTelemetry.getSelectedPreset() == GunesAudioProEngine.Preset.AUTO_AI) {
                subtitle = "🤖 AI Ses Algıladı: " + resolvedPreset.getTitle() + " — " + resolvedPreset.getSubtitle();
            } else {
                subtitle = resolvedPreset.getSubtitle();
            }
        }
        textView.setText(subtitle);
        int channelCount = audioTelemetrySnapshotTelemetry.getChannelCount();
        if (channelCount == 1) {
            str = "Mono";
        } else if (channelCount == 2) {
            str = "Stereo";
        } else if (channelCount == 6) {
            str = "5.1 Surround";
        } else if (channelCount == 8) {
            str = "7.1 Surround";
        } else {
            str = "PCM";
        }
        if (audioTelemetrySnapshotTelemetry.getSampleRateHz() > 0) {
            str2 = (audioTelemetrySnapshotTelemetry.getSampleRateHz() / 1000) + "kHz " + str;
        } else {
            str2 = "DSP Hazır";
        }
        int activeCount = audioTelemetrySnapshotTelemetry.getBoosters().getActiveCount();
        String str6 = "";
        if (activeCount > 0) {
            str3 = " +" + activeCount + "⚡";
        } else {
            str3 = "";
        }
        if (audioTelemetrySnapshotTelemetry.getAbCompareRawHold()) {
            str4 = "HAM ORİJİNAL";
        } else if (resolvedPreset == GunesAudioProEngine.Preset.OFF && activeCount > 0) {
            str4 = "Ekstra (" + activeCount + "⚡)";
        } else if (resolvedPreset == GunesAudioProEngine.Preset.OFF) {
            str4 = "Kapalı";
        } else {
            str4 = resolvedPreset.getShortChip() + str3;
        }
        if (audioTelemetrySnapshotTelemetry.getLiveGainReductionDb() < 0.8f || audioTelemetrySnapshotTelemetry.getAbCompareRawHold()) {
            str5 = "";
        } else {
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            str5 = String.format(Locale.US, " • 🛡️ -%.1fdB Patlama Bastırıldı", Arrays.copyOf(new Object[]{Float.valueOf(audioTelemetrySnapshotTelemetry.getLiveGainReductionDb())}, 1));
            Intrinsics.checkNotNullExpressionValue(str5, "format(...)");
        }
        if (GunesAudioProEngine.INSTANCE.isProcessingActive() && !audioTelemetrySnapshotTelemetry.getAbCompareRawHold() && audioTelemetrySnapshotTelemetry.getSampleRateHz() > 0) {
            str6 = "🟢 ";
        }
        String str7 = str6 + str4 + " • " + str2 + str5;
        if (Intrinsics.areEqual(this.tvTelemetryPill.getText().toString(), str7)) {
            return;
        }
        this.tvTelemetryPill.setText(str7);
    }

    private final void setupTvRemoteNavigation() {
        Function0 function0 = new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesAudioStudioOverlay.setupTvRemoteNavigation$lambda$0(this.f$0);
            }
        };
        final Function0 function1 = new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesAudioStudioOverlay.setupTvRemoteNavigation$lambda$1(this.f$0);
            }
        };
        final Function0 function2 = new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesAudioStudioOverlay.setupTvRemoteNavigation$lambda$2(this.f$0);
            }
        };
        final Function0 function3 = new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesAudioStudioOverlay.setupTvRemoteNavigation$lambda$3(this.f$0);
            }
        };
        final Function0 function4 = new Function0() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda7
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GunesAudioStudioOverlay.setupTvRemoteNavigation$lambda$4(this.f$0);
            }
        };
        Function2 function5 = new Function2() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda8
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return GunesAudioStudioOverlay.setupTvRemoteNavigation$lambda$8(this.f$0, function4, function1, function2, function3, ((Integer) obj).intValue(), (Function0) obj2);
            }
        };
        this.btnCloseDrawer.setOnKeyListener((View.OnKeyListener) function5.invoke(0, function0));
        Collection<LinearLayout> collectionValues = this.presetCardViews.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        Iterator<T> it = collectionValues.iterator();
        while (it.hasNext()) {
            ((LinearLayout) it.next()).setOnKeyListener((View.OnKeyListener) function5.invoke(1, function1));
        }
        Iterator it2 = CollectionsKt.listOf((Object[]) new TextView[]{this.btnBoostDialogue, this.btnBoostNightGuard, this.btnBoostSurround3d, this.btnBoostDeepBass}).iterator();
        while (it2.hasNext()) {
            ((TextView) it2.next()).setOnKeyListener((View.OnKeyListener) function5.invoke(2, function2));
        }
        Iterator it3 = CollectionsKt.listOf((Object[]) new TextView[]{this.btnTrackLanguagePicker, this.btnSlidersToggle, this.btnAbCompareToggle, this.btnPinChannelToggle}).iterator();
        while (it3.hasNext()) {
            ((TextView) it3.next()).setOnKeyListener((View.OnKeyListener) function5.invoke(3, function3));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List setupTvRemoteNavigation$lambda$0(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        List listListOf = CollectionsKt.listOf(gunesAudioStudioOverlay.btnCloseDrawer);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listListOf) {
            if (((TextView) obj).getVisibility() == 0) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List setupTvRemoteNavigation$lambda$1(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        Collection<LinearLayout> collectionValues = gunesAudioStudioOverlay.presetCardViews.values();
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
    public static final List setupTvRemoteNavigation$lambda$2(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        List listListOf = CollectionsKt.listOf((Object[]) new TextView[]{gunesAudioStudioOverlay.btnBoostDialogue, gunesAudioStudioOverlay.btnBoostNightGuard, gunesAudioStudioOverlay.btnBoostSurround3d, gunesAudioStudioOverlay.btnBoostDeepBass});
        ArrayList arrayList = new ArrayList();
        for (Object obj : listListOf) {
            if (((TextView) obj).getVisibility() == 0) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List setupTvRemoteNavigation$lambda$3(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        List listListOf = CollectionsKt.listOf((Object[]) new TextView[]{gunesAudioStudioOverlay.btnTrackLanguagePicker, gunesAudioStudioOverlay.btnSlidersToggle, gunesAudioStudioOverlay.btnAbCompareToggle, gunesAudioStudioOverlay.btnPinChannelToggle});
        ArrayList arrayList = new ArrayList();
        for (Object obj : listListOf) {
            if (((TextView) obj).getVisibility() == 0) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List setupTvRemoteNavigation$lambda$4(GunesAudioStudioOverlay gunesAudioStudioOverlay) {
        if (gunesAudioStudioOverlay.slidersSection.getVisibility() != 0) {
            return CollectionsKt.emptyList();
        }
        return CollectionsKt.listOf((Object[]) new SeekBar[]{gunesAudioStudioOverlay.seekBass, gunesAudioStudioOverlay.seekTreble, gunesAudioStudioOverlay.seekVocal, gunesAudioStudioOverlay.seekSurround, gunesAudioStudioOverlay.seekNight});
    }

    private static final View setupTvRemoteNavigation$preferredPreset(GunesAudioStudioOverlay gunesAudioStudioOverlay, Function0<? extends List<? extends LinearLayout>> function0) {
        View view = gunesAudioStudioOverlay.lastFocusedPresetView;
        if (view != null) {
            if (view.getVisibility() != 0) {
                view = null;
            }
            if (view != null) {
                return view;
            }
        }
        LinearLayout linearLayout = gunesAudioStudioOverlay.presetCardViews.get(GunesAudioProEngine.INSTANCE.getSelectedPreset());
        if (linearLayout != null) {
            return linearLayout;
        }
        return (View) CollectionsKt.firstOrNull((List) function0.invoke());
    }

    private static final View setupTvRemoteNavigation$preferredBooster(GunesAudioStudioOverlay gunesAudioStudioOverlay, Function0<? extends List<? extends TextView>> function0) {
        View view = gunesAudioStudioOverlay.lastFocusedBoosterView;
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

    private static final View setupTvRemoteNavigation$preferredAction(GunesAudioStudioOverlay gunesAudioStudioOverlay, Function0<? extends List<? extends TextView>> function0) {
        View view = gunesAudioStudioOverlay.lastFocusedActionView;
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
    public static final View.OnKeyListener setupTvRemoteNavigation$lambda$8(final GunesAudioStudioOverlay gunesAudioStudioOverlay, final Function0 function0, final Function0 function1, final Function0 function2, final Function0 function3, final int i, final Function0 itemsProvider) {
        Intrinsics.checkNotNullParameter(itemsProvider, "itemsProvider");
        return new View.OnKeyListener() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda20
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i2, KeyEvent keyEvent) {
                return GunesAudioStudioOverlay.setupTvRemoteNavigation$lambda$8$0(this.f$0, itemsProvider, i, function0, function1, function2, function3, view, i2, keyEvent);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupTvRemoteNavigation$lambda$8$0(GunesAudioStudioOverlay gunesAudioStudioOverlay, Function0 function0, int i, Function0 function1, Function0 function2, Function0 function3, Function0 function4, View view, int i2, KeyEvent keyEvent) {
        View view2;
        SeekBar seekBar;
        List list;
        int iIndexOf;
        List list2;
        int iIndexOf2;
        if (i2 == 111) {
            if (keyEvent.getAction() == 0) {
                hideStudioDrawer$default(gunesAudioStudioOverlay, false, 1, null);
            }
            return true;
        }
        switch (i2) {
            case 19:
                if (keyEvent.getAction() == 0) {
                    if (i == 1) {
                        gunesAudioStudioOverlay.btnCloseDrawer.requestFocus();
                    } else if (i == 2) {
                        View view3 = setupTvRemoteNavigation$preferredPreset(gunesAudioStudioOverlay, function2);
                        if (view3 != null) {
                            view3.requestFocus();
                        }
                    } else if (i == 3 && (view2 = setupTvRemoteNavigation$preferredBooster(gunesAudioStudioOverlay, function3)) != null) {
                        view2.requestFocus();
                    }
                }
                return true;
            case 20:
                if (keyEvent.getAction() == 0) {
                    if (i == 0) {
                        View view4 = setupTvRemoteNavigation$preferredPreset(gunesAudioStudioOverlay, function2);
                        if (view4 != null) {
                            view4.requestFocus();
                        }
                    } else if (i == 1) {
                        View view5 = setupTvRemoteNavigation$preferredBooster(gunesAudioStudioOverlay, function3);
                        if (view5 != null) {
                            view5.requestFocus();
                        }
                    } else if (i == 2) {
                        View view6 = setupTvRemoteNavigation$preferredAction(gunesAudioStudioOverlay, function4);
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
        scrollView.post(new Runnable() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                GunesAudioStudioOverlay.scrollChildIntoHorizontalCenter$lambda$0(scrollView, child);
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

    private final LinearLayout createPresetCard(final GunesAudioProEngine.Preset preset) {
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
        linearLayout.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda9
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                GunesAudioStudioOverlay.createPresetCard$lambda$2(this.f$0, linearLayout, preset, view, z);
            }
        });
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.selectPresetFromUser(preset);
            }
        });
        stylePresetCard(linearLayout, false, false);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createPresetCard$lambda$2(GunesAudioStudioOverlay gunesAudioStudioOverlay, LinearLayout linearLayout, GunesAudioProEngine.Preset preset, View view, boolean z) {
        if (z) {
            LinearLayout linearLayout2 = linearLayout;
            gunesAudioStudioOverlay.lastFocusedPresetView = linearLayout2;
            gunesAudioStudioOverlay.lastFocusedDrawerView = linearLayout2;
            gunesAudioStudioOverlay.scrollChildIntoHorizontalCenter(gunesAudioStudioOverlay.presetScroll, linearLayout2);
        }
        gunesAudioStudioOverlay.applyTvFocusElevationAndScale(linearLayout, z);
        gunesAudioStudioOverlay.stylePresetCard(linearLayout, preset == GunesAudioProEngine.INSTANCE.getSelectedPreset(), z);
    }

    private final void stylePresetCard(LinearLayout card, boolean isSelected, boolean hasFocus) {
        int color;
        int color2;
        View childAt = card.getChildAt(0);
        TextView textView = childAt instanceof TextView ? (TextView) childAt : null;
        int color3 = -1;
        if (textView != null) {
            if (isSelected) {
                color2 = Color.parseColor("#082F49");
            } else {
                color2 = hasFocus ? Color.parseColor("#E0F2FE") : -1;
            }
            textView.setTextColor(color2);
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(11));
        if (isSelected) {
            color = Color.parseColor("#38BDF8");
        } else if (hasFocus) {
            color = Color.parseColor("#334155");
        } else {
            color = Color.parseColor("#1E293B");
        }
        gradientDrawable.setColor(color);
        int iDp = dp(hasFocus ? 3 : 1);
        if (!hasFocus) {
            if (isSelected) {
                color3 = Color.parseColor("#7DD3FC");
            } else {
                color3 = Color.parseColor("#334155");
            }
        }
        gradientDrawable.setStroke(iDp, color3);
        card.setBackground(gradientDrawable);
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
        textView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda14
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                GunesAudioStudioOverlay.createBoosterPill$lambda$0$0(this.f$0, prefKey, view, z);
            }
        });
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GunesAudioStudioOverlay.createBoosterPill$lambda$0$1(this.f$0, prefKey, toastOn, view);
            }
        });
        styleBoosterPill(textView, false);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createBoosterPill$lambda$0$0(GunesAudioStudioOverlay gunesAudioStudioOverlay, String str, View view, boolean z) {
        if (z) {
            gunesAudioStudioOverlay.lastFocusedBoosterView = view;
            gunesAudioStudioOverlay.lastFocusedDrawerView = view;
            HorizontalScrollView horizontalScrollView = gunesAudioStudioOverlay.boostersScroll;
            Intrinsics.checkNotNull(view);
            gunesAudioStudioOverlay.scrollChildIntoHorizontalCenter(horizontalScrollView, view);
        }
        Intrinsics.checkNotNull(view);
        gunesAudioStudioOverlay.applyTvFocusElevationAndScale(view, z);
        gunesAudioStudioOverlay.styleBoosterPill((TextView) view, PlayerSettingsManager.INSTANCE.isAudioBoosterEnabled(gunesAudioStudioOverlay.ctx, str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createBoosterPill$lambda$0$1(GunesAudioStudioOverlay gunesAudioStudioOverlay, String str, String str2, View view) {
        GunesAudioProEngine.INSTANCE.setCompareRawBypassActive(false);
        boolean zIsAudioBoosterEnabled = PlayerSettingsManager.INSTANCE.isAudioBoosterEnabled(gunesAudioStudioOverlay.ctx, str);
        PlayerSettingsManager.INSTANCE.setAudioBoosterEnabled(gunesAudioStudioOverlay.ctx, str, !zIsAudioBoosterEnabled);
        gunesAudioStudioOverlay.applyCurrentContextToEngine();
        if (!zIsAudioBoosterEnabled) {
            Toast.makeText(gunesAudioStudioOverlay.ctx, str2, 0).show();
        }
        gunesAudioStudioOverlay.syncAllUiStates();
        gunesAudioStudioOverlay.onStateChanged.invoke();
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
        textView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda0
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                GunesAudioStudioOverlay.createActionPill$lambda$0$0(this.f$0, view, z);
            }
        });
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                onClick.invoke();
            }
        });
        styleTogglePill(textView, false);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createActionPill$lambda$0$0(GunesAudioStudioOverlay gunesAudioStudioOverlay, View view, boolean z) {
        if (z) {
            gunesAudioStudioOverlay.lastFocusedDrawerView = view;
            if (view != gunesAudioStudioOverlay.btnCloseDrawer) {
                gunesAudioStudioOverlay.lastFocusedActionView = view;
                HorizontalScrollView horizontalScrollView = gunesAudioStudioOverlay.actionsScroll;
                Intrinsics.checkNotNull(view);
                gunesAudioStudioOverlay.scrollChildIntoHorizontalCenter(horizontalScrollView, view);
            }
        }
        Intrinsics.checkNotNull(view);
        gunesAudioStudioOverlay.applyTvFocusElevationAndScale(view, z);
        gunesAudioStudioOverlay.syncAllUiStates();
        if (view == gunesAudioStudioOverlay.btnCloseDrawer) {
            gunesAudioStudioOverlay.styleTogglePill((TextView) view, false);
        }
    }

    private final void styleTogglePill(TextView view, boolean isActive) {
        int color;
        boolean zHasFocus = view.hasFocus();
        int color2 = -1;
        view.setTextColor(isActive ? Color.parseColor("#E0F2FE") : -1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(9));
        if (isActive && zHasFocus) {
            color = Color.parseColor("#660284C7");
        } else if (isActive) {
            color = Color.parseColor("#440284C7");
        } else if (zHasFocus) {
            color = Color.parseColor("#334155");
        } else {
            color = Color.parseColor("#1E293B");
        }
        gradientDrawable.setColor(color);
        int iDp = dp(zHasFocus ? 3 : 1);
        if (!zHasFocus) {
            if (isActive) {
                color2 = Color.parseColor("#38BDF8");
            } else {
                color2 = Color.parseColor("#475569");
            }
        }
        gradientDrawable.setStroke(iDp, color2);
        view.setBackground(gradientDrawable);
    }

    static /* synthetic */ Triple createSliderRow$default(GunesAudioStudioOverlay gunesAudioStudioOverlay, String str, int i, int i2, Function1 function1, int i3, Object obj) {
        if ((i3 & 4) != 0) {
            i2 = 104;
        }
        return gunesAudioStudioOverlay.createSliderRow(str, i, i2, function1);
    }

    private final Triple<LinearLayout, SeekBar, TextView> createSliderRow(String label, int initialProgress, int labelWidthDp, final Function1<? super Integer, Unit> onProgress) {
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
        linearLayout.addView(textView, new LinearLayout.LayoutParams(dp(labelWidthDp), -2));
        final TextView textView2 = new TextView(this.ctx);
        textView2.setText("%" + initialProgress);
        textView2.setTextColor(Color.parseColor("#7DD3FC"));
        textView2.setTextSize(2, 11.0f);
        textView2.setTypeface(textView2.getTypeface(), 1);
        textView2.setGravity(GravityCompat.END);
        SeekBar seekBar = new SeekBar(this.ctx);
        seekBar.setMax(100);
        seekBar.setKeyProgressIncrement(5);
        seekBar.setProgress(RangesKt.coerceIn(initialProgress, 0, 100));
        seekBar.setFocusable(true);
        seekBar.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda18
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                GunesAudioStudioOverlay.createSliderRow$lambda$3$0(this.f$0, textView, linearLayout, view, z);
            }
        });
        seekBar.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.GunesAudioStudioOverlay$$ExternalSyntheticLambda19
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return GunesAudioStudioOverlay.createSliderRow$lambda$3$1(this.f$0, textView2, onProgress, view, i, keyEvent);
            }
        });
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.gunes.tv.GunesAudioStudioOverlay$createSliderRow$seek$1$3
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int progress, boolean fromUser) {
                textView2.setText("%" + progress);
                if (fromUser) {
                    onProgress.invoke(Integer.valueOf(progress));
                }
            }
        });
        linearLayout.addView(seekBar, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(textView2, new LinearLayout.LayoutParams(dp(36), -2));
        return new Triple<>(linearLayout, seekBar, textView2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createSliderRow$lambda$3$0(GunesAudioStudioOverlay gunesAudioStudioOverlay, TextView textView, LinearLayout linearLayout, View view, boolean z) {
        if (z) {
            gunesAudioStudioOverlay.lastFocusedDrawerView = view;
        }
        textView.setTextColor(z ? -1 : Color.parseColor("#CBD5E1"));
        textView.setTypeface(null, z ? 1 : 0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(gunesAudioStudioOverlay.dp(8));
        gradientDrawable.setColor(z ? Color.parseColor("#330284C7") : 0);
        if (z) {
            gradientDrawable.setStroke(gunesAudioStudioOverlay.dp(2), -1);
        }
        linearLayout.setBackground(gradientDrawable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:39:0x00bd  */
    public static final boolean createSliderRow$lambda$3$1(GunesAudioStudioOverlay gunesAudioStudioOverlay, TextView textView, Function1 function1, View view, int i, KeyEvent keyEvent) {
        TextView textView2;
        List listListOf;
        int iIndexOf;
        Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.SeekBar");
        SeekBar seekBar = (SeekBar) view;
        if (i == 111) {
            if (keyEvent.getAction() == 0) {
                hideStudioDrawer$default(gunesAudioStudioOverlay, false, 1, null);
            }
            return true;
        }
        switch (i) {
            case 19:
                if (keyEvent.getAction() == 0) {
                    List listListOf2 = CollectionsKt.listOf((Object[]) new SeekBar[]{gunesAudioStudioOverlay.seekBass, gunesAudioStudioOverlay.seekTreble, gunesAudioStudioOverlay.seekVocal, gunesAudioStudioOverlay.seekSurround, gunesAudioStudioOverlay.seekNight});
                    int iIndexOf2 = listListOf2.indexOf(seekBar);
                    if (iIndexOf2 > 0) {
                        ((SeekBar) listListOf2.get(iIndexOf2 - 1)).requestFocus();
                    } else {
                        View view2 = gunesAudioStudioOverlay.lastFocusedActionView;
                        if (view2 == null) {
                            textView2 = gunesAudioStudioOverlay.btnSlidersToggle;
                        } else {
                            textView2 = view2.getVisibility() == 0 ? view2 : null;
                            if (textView2 == null) {
                                textView2 = gunesAudioStudioOverlay.btnSlidersToggle;
                            }
                        }
                        textView2.requestFocus();
                    }
                }
                return true;
            case 20:
                if (keyEvent.getAction() == 0 && (iIndexOf = (listListOf = CollectionsKt.listOf((Object[]) new SeekBar[]{gunesAudioStudioOverlay.seekBass, gunesAudioStudioOverlay.seekTreble, gunesAudioStudioOverlay.seekVocal, gunesAudioStudioOverlay.seekSurround, gunesAudioStudioOverlay.seekNight})).indexOf(seekBar)) >= 0 && iIndexOf < CollectionsKt.getLastIndex(listListOf)) {
                    ((SeekBar) listListOf.get(iIndexOf + 1)).requestFocus();
                }
                return true;
            case 21:
            case 22:
                if (keyEvent.getAction() == 0) {
                    int iCoerceIn = RangesKt.coerceIn(seekBar.getProgress() + (i == 22 ? 5 : -5), 0, 100);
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

    static /* synthetic */ LinearLayout.LayoutParams actionLayoutParams$default(GunesAudioStudioOverlay gunesAudioStudioOverlay, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 6;
        }
        return gunesAudioStudioOverlay.actionLayoutParams(i);
    }

    private final LinearLayout.LayoutParams actionLayoutParams(int marginEndDp) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(32));
        layoutParams.setMarginEnd(dp(marginEndDp));
        return layoutParams;
    }

    private final int dp(int value) {
        return (int) TypedValue.applyDimension(1, value, this.ctx.getResources().getDisplayMetrics());
    }
}
