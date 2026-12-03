package com.gunes.tv;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.DisplayCutout;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.Window;
import android.view.WindowInsets;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatDelegate;
import androidx.compose.material3.internal.CalendarModelKt;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.ColorUtils;
import androidx.core.graphics.Insets;
import androidx.core.view.DisplayCutoutCompat;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.cast.CastPlayer;
import androidx.media3.common.C;
import androidx.media3.common.Format;
import androidx.media3.common.PlaybackParameters;
import androidx.media3.common.Player;
import androidx.media3.common.Tracks;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.extractor.metadata.dvbsi.AppInfoTableDecoder;
import androidx.media3.ui.DefaultTimeBar;
import androidx.media3.ui.DefaultTrackNameProvider;
import androidx.media3.ui.PlayerControlView;
import androidx.media3.ui.PlayerView;
import androidx.media3.ui.TimeBar;
import androidx.media3.ui.TrackNameProvider;
import androidx.media3.ui.TrackSelectionDialogBuilder;
import androidx.mediarouter.app.MediaRouteButton;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.window.core.layout.WindowSizeClass;
import com.bumptech.glide.Glide;
import com.bumptech.glide.load.engine.DiskCacheStrategy;
import com.google.android.gms.cast.framework.CastContext;
import com.google.android.gms.cast.framework.CastSession;
import com.google.android.gms.cast.framework.SessionManager;
import com.google.common.collect.ImmutableList;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collection;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.ListIterator;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Triple;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.sequences.Sequence;
import kotlin.sequences.SequencesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;

/* JADX INFO: compiled from: PlayerFragmentUI.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0094\u0001\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u001c\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0019\n\u0002\u0010\u0007\n\u0002\b\u0018\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0012\u001a\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0000\u001a\u0014\u0010\u0006\u001a\u00020\u0007*\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0000\u001a\u0014\u0010\u000b\u001a\u00020\u0007*\u00020\b2\u0006\u0010\t\u001a\u00020\fH\u0000\u001a\f\u0010\r\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u0016\u0010\u000e\u001a\u00020\u0007*\u00020\b2\b\b\u0002\u0010\u000f\u001a\u00020\u0003H\u0000\u001a\f\u0010\u0010\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010\u0011\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010\u0012\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010\u0013\u001a\u00020\u0007*\u00020\bH\u0002\u001a\f\u0010\u0014\u001a\u00020\u0007*\u00020\bH\u0002\u001a\f\u0010\u0015\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u001c\u0010\u0016\u001a\u00020\u0007*\u00020\b2\u0006\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u0005H\u0000\u001a\f\u0010\u0019\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010\u001a\u001a\u00020\u0003*\u00020\bH\u0000\u001a\f\u0010\u001b\u001a\u00020\u0003*\u00020\bH\u0000\u001a\f\u0010\u001c\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010\u001d\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u0014\u0010\u001e\u001a\u00020\u0007*\u00020\b2\u0006\u0010\u001f\u001a\u00020\u0003H\u0000\u001a\f\u0010 \u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010!\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010\"\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010#\u001a\u00020\u0003*\u00020\bH\u0002\u001a\f\u0010$\u001a\u00020\u0003*\u00020\bH\u0002\u001a\f\u0010%\u001a\u00020\u0003*\u00020\bH\u0002\u001a\f\u0010&\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u0014\u0010'\u001a\u00020\u0007*\u00020\b2\u0006\u0010(\u001a\u00020)H\u0000\u001a \u0010*\u001a\u00020\u0007*\u00020\b2\b\u0010+\u001a\u0004\u0018\u00010,2\b\b\u0002\u0010-\u001a\u00020\u0003H\u0000\u001a\f\u0010.\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010/\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u00100\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u00101\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u00102\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u00103\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u00104\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u00105\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u00106\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u00107\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u00108\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u0014\u00109\u001a\u00020\u0007*\u00020\b2\u0006\u0010:\u001a\u00020;H\u0000\u001a\u001e\u0010<\u001a\u00020\u0007*\u00020\b2\u0006\u0010:\u001a\u00020;2\b\b\u0002\u0010=\u001a\u00020\u0003H\u0000\u001a\u0014\u0010>\u001a\u00020\u0007*\u00020\b2\u0006\u0010:\u001a\u00020;H\u0002\u001a\u0014\u0010?\u001a\u00020\u0005*\u00020\b2\u0006\u0010@\u001a\u00020\u0005H\u0002\u001a\f\u0010A\u001a\u00020\u0003*\u00020\bH\u0000\u001a\u0016\u0010B\u001a\u00020\u0007*\u00020\b2\b\u0010+\u001a\u0004\u0018\u00010,H\u0000\u001a\u0014\u0010C\u001a\u00020\u0007*\u00020\b2\u0006\u0010D\u001a\u00020\u0003H\u0002\u001a\u0010\u0010E\u001a\u00020)2\u0006\u0010F\u001a\u00020\u0001H\u0002\u001a<\u0010G\u001a\u00020\u0007*\u00020\b2\f\u0010H\u001a\b\u0012\u0004\u0012\u00020J0I2\u0006\u0010K\u001a\u00020\u00012\b\u0010L\u001a\u0004\u0018\u00010J2\u0006\u0010M\u001a\u00020N2\u0006\u0010O\u001a\u00020NH\u0002\u001a\u001e\u0010P\u001a\u0004\u0018\u00010)*\u00020\b2\b\u0010Q\u001a\u0004\u0018\u00010RH\u0082@¢\u0006\u0002\u0010S\u001a\"\u0010T\u001a\u00020\u0007*\u00020\b2\n\b\u0002\u0010U\u001a\u0004\u0018\u00010,2\b\b\u0002\u0010V\u001a\u00020\u0003H\u0000\u001a\f\u0010W\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u0014\u0010X\u001a\u00020\u0007*\u00020\b2\u0006\u0010Y\u001a\u00020ZH\u0000\u001a\f\u0010[\u001a\u00020Z*\u00020\bH\u0000\u001a\f\u0010\\\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u0014\u0010]\u001a\u00020\u0007*\u00020\b2\u0006\u0010Y\u001a\u00020ZH\u0000\u001a\u0012\u0010^\u001a\b\u0012\u0004\u0012\u00020_0I*\u00020\bH\u0002\u001a\f\u0010`\u001a\u00020a*\u00020\bH\u0002\u001a\f\u0010b\u001a\u00020\u0005*\u00020\bH\u0002\u001a\f\u0010c\u001a\u00020\u0003*\u00020\bH\u0000\u001a\f\u0010d\u001a\u00020e*\u00020\bH\u0002\u001a\u0010\u0010f\u001a\u00020)2\u0006\u0010g\u001a\u00020\u0005H\u0002\u001a\f\u0010h\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010i\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010j\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010k\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010l\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u001c\u0010m\u001a\u00020\u0007*\u00020\b2\u0006\u0010n\u001a\u00020)2\u0006\u0010o\u001a\u00020)H\u0000\u001a\f\u0010p\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010q\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u001c\u0010r\u001a\u00020\u0007*\u00020\b2\u0006\u0010s\u001a\u00020)2\u0006\u0010t\u001a\u00020)H\u0000\u001a\f\u0010u\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010v\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010w\u001a\u00020\u0007*\u00020\bH\u0000\u001a\f\u0010x\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u0014\u0010y\u001a\u00020\u0007*\u00020\b2\u0006\u0010z\u001a\u00020\nH\u0000\u001a\f\u0010{\u001a\u00020\u0003*\u00020\bH\u0000\u001a\f\u0010|\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u0010\u0010}\u001a\u00020)2\u0006\u0010~\u001a\u00020\u007fH\u0000\u001a\r\u0010\u0080\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a \u0010\u0081\u0001\u001a\u00020\u0007*\u00020\b2\u0006\u0010~\u001a\u00020\u007f2\t\b\u0002\u0010\u0082\u0001\u001a\u00020\u0003H\u0000\u001a\r\u0010\u0083\u0001\u001a\u00020\u0003*\u00020\bH\u0000\u001a\u0018\u0010\u0084\u0001\u001a\u00020\u0007*\u00020\b2\t\b\u0002\u0010\u0085\u0001\u001a\u00020\u0003H\u0000\u001a\r\u0010\u0086\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010\u0087\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010\u0088\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u0016\u0010\u0089\u0001\u001a\u00020\u0007*\u00020\b2\u0007\u0010\u0085\u0001\u001a\u00020\u0003H\u0000\u001a\r\u0010\u008a\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010\u008b\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010\u008c\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010\u008d\u0001\u001a\u00020\u0003*\u00020\bH\u0000\u001a\r\u0010\u008e\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010\u008f\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010\u0090\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010\u0091\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010\u0092\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010\u0093\u0001\u001a\u00020\u0007*\u00020\bH\u0002\u001a\r\u0010\u0094\u0001\u001a\u00020\u0003*\u00020\bH\u0000\u001a\r\u0010\u0095\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a,\u0010\u0096\u0001\u001a\u00020\u0007*\u00020\b2\b\u0010\u0097\u0001\u001a\u00030\u0098\u00012\n\u0010\u0099\u0001\u001a\u0005\u0018\u00010\u009a\u00012\u0007\u0010\u009b\u0001\u001a\u00020)H\u0000\u001a8\u0010\u009c\u0001\u001a\u00020\u0007*\u00020\b2\b\u0010\u009d\u0001\u001a\u00030\u0098\u00012\n\u0010\u0099\u0001\u001a\u0005\u0018\u00010\u009a\u00012\n\u0010\u009e\u0001\u001a\u0005\u0018\u00010\u0098\u00012\u0007\u0010\u009b\u0001\u001a\u00020)H\u0000\u001a0\u0010\u009f\u0001\u001a\u00020\u0007*\u00020\b2\u0007\u0010 \u0001\u001a\u00020\n2\u0007\u0010¡\u0001\u001a\u00020\u00012\u0007\u0010¢\u0001\u001a\u00020\u00032\u0006\u0010:\u001a\u00020;H\u0002\u001a\u0017\u0010£\u0001\u001a\u00020\u0007*\u00020\b2\b\b\u0002\u0010\u000f\u001a\u00020\u0003H\u0000\u001a\r\u0010¤\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u001e\u0010¥\u0001\u001a\u00020\u0007*\u00020\b2\u0007\u0010¦\u0001\u001a\u00020\n2\u0006\u0010:\u001a\u00020;H\u0000\u001a\r\u0010§\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010¨\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\u001e\u0010©\u0001\u001a\u00020\u0007*\u00020\b2\u0007\u0010¦\u0001\u001a\u00020\n2\u0006\u0010:\u001a\u00020;H\u0000\u001a\r\u0010ª\u0001\u001a\u00020\u0007*\u00020\bH\u0000\u001a\r\u0010«\u0001\u001a\u00020\u0007*\u00020\bH\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006¬\u0001"}, d2 = {"CHANNEL_LIST_IDLE_HIDE_DELAY_MS", "", "isPlayerChannelListInteractionKey", "", "keyCode", "", "initializeViews", "", "Lcom/gunes/tv/PlayerFragment;", "view", "Landroid/view/View;", "setupTimeBarUI", "Landroidx/media3/ui/PlayerView;", "setupUiForCurrentMode", "keepChannelListVisibleAfterInteraction", "restoreFocus", "scheduleChannelListAutoHide", "holdChannelListUntilPlaybackReady", "cancelChannelListAutoHide", "holdControllerOpenForChannelList", "restoreDefaultControllerTimeout", "restoreChannelListFocusIfNeeded", "refreshVisibleChannelSelection", "previousIndex", "newIndex", "showControls", "isAnyStudioDrawerOpen", "ensureActiveStudioDrawerFocus", "restorePlayerFocusAfterStudioClosed", "hideControls", "updateOverlayVisibility", "isVisible", "toggleBackgroundMode", "updateBackgroundModeButton", "showPlaybackOptionsDialog", "shouldShowBackgroundModeButton", "canShowCastAction", "canShowDlnaAction", "setupControllerVisibilityListener", "setChannelNameWithEffect", "channelName", "", "showZapOverlay", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "forceVisible", "hideZapOverlay", "setupClickListeners", "updateOsdBadges", "setupActionChipsFocusAnimation", "resetControllerTimeout", "showAudioTrackSelectionDialog", "toggleInPlayerChannelList", "toggleNerdStats", "setupSubtitleButtonOverride", "hideExoNativeButtons", "forceSubtitleButtonVisibility", "setupInPlayerChannelList", "ctx", "Landroid/content/Context;", "applyInPlayerChannelListLayout", "notifyAdapter", "updateControllerCenterControlsPosition", "playerDp", "value", "shouldShowEpgButton", "updateOsdProgramInfoForChannel", "updateEpgOverlayDimensions", "hasScheduleList", "epgDayKey", "millis", "renderEpgScheduleRows", "slots", "", "Lcom/gunes/tv/EpgParser$ProgramSlot;", "nowMillis", "nowSlot", "timeFormat", "Ljava/text/SimpleDateFormat;", "dayFormat", "resolveXmltvUrlForPlayer", "provider", "Lcom/gunes/tv/Provider;", "(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Provider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "refreshEpgOverlayContent", "targetChannel", "allowNetworkExpand", "toggleEpgOverlay", "saveRadioAnimationPref", "anim", "Lcom/gunes/tv/RadioAnimation;", "loadRadioAnimationPref", "showAnimationPickerDialog", "applyAnimationSelection", "supportedVideoTrackGroups", "Landroidx/media3/common/Tracks$Group;", "trackSelectionPlayer", "Landroidx/media3/common/Player;", "availableQualityTrackCount", "shouldShowQualityButton", "buildQualityTrackNameProvider", "Landroidx/media3/ui/TrackNameProvider;", "formatQualityBitrate", "bitrate", "showQualitySelectionDialog", "showPlayerSettingsDialog", "showChannelListLayoutPickerDialog", "showDecoderModePickerDialog", "showSourceSwitchModePickerDialog", "showSettingPickerDialog", "key", Constants.ScionAnalytics.PARAM_LABEL, "updateLockStateUI", "showLockCenterButtonTemporarily", "showMediaNotFoundDialog", TvContractCompat.ProgramColumns.COLUMN_TITLE, "message", "updateMediaInfoOverlay", "updateMediaStreamQuality", "startMediaInfoSpeedUpdates", "stopMediaInfoSpeedUpdates", "applyWindowCutoutInsets", "root", "focusPlayPauseButton", "postFocusPlayPause", "formatSpeedLabel", "speed", "", "updateSpeedButtonUI", "applyPlaybackSpeed", "savePreference", "isSpeedBoostEligible", "startSpeedBoost", "isToggle", "cancelPendingLiveSpeedBoostBufferingCheck", "stopSpeedBoost", "toggleSpeedBoost", "showSpeedBoostPill", "hideSpeedBoostPill", "showLiveEdgeReachedPill", "showPlaybackSpeedDialog", "shouldShowStreamSourceButton", "updateStreamSourceButtonUI", "showStreamSourceSelectionDialog", "showScaleModePickerDialog", "showVodStreamSourceSelectionDialog", "showStreamStabilityBriefly", "setupStreamSourceBannerListeners", "isStreamSourceBannerVisible", "dismissStreamSourceBannerFromUser", "showStreamSourceSuggestionBanner", "targetSource", "Lcom/gunes/tv/ChannelStreamSource;", "record", "Lcom/gunes/tv/StreamHealthRecord;", "reasonText", "showStreamSourceAutoSwitchedBanner", "newSource", "previousSource", "showStreamSourceBannerContainer", "banner", "autoHideMs", "focusPrimaryOnTv", "hideStreamSourceBanner", "toggleDnsShield", "setupVisionProStudio", "rootView", "openVisionProStudioDrawer", "updateVisionProButtonUI", "setupAudioProStudio", "openAudioProStudioDrawer", "updateAudioProButtonUI", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class PlayerFragmentUIKt {
    private static final long CHANNEL_LIST_IDLE_HIDE_DELAY_MS = 4000;

    /* JADX INFO: compiled from: PlayerFragmentUI.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;
        public static final /* synthetic */ int[] $EnumSwitchMapping$2;

        static {
            int[] iArr = new int[PlayerBackgroundMode.values().length];
            try {
                iArr[PlayerBackgroundMode.AUTO_PIP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[PlayerBackgroundMode.AUDIO_ONLY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[StreamHealthStatus.values().length];
            try {
                iArr2[StreamHealthStatus.UNKNOWN.ordinal()] = 1;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr2[StreamHealthStatus.PROBING.ordinal()] = 2;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr2[StreamHealthStatus.WEB_IFRAME.ordinal()] = 3;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[StreamHealthStatus.HEALTHY.ordinal()] = 4;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr2[StreamHealthStatus.DEGRADED.ordinal()] = 5;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr2[StreamHealthStatus.UNHEALTHY.ordinal()] = 6;
            } catch (NoSuchFieldError unused8) {
            }
            $EnumSwitchMapping$1 = iArr2;
            int[] iArr3 = new int[VpnControlAvailability.values().length];
            try {
                iArr3[VpnControlAvailability.READY.ordinal()] = 1;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                iArr3[VpnControlAvailability.APP_MISSING.ordinal()] = 2;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                iArr3[VpnControlAvailability.RECEIVER_MISSING.ordinal()] = 3;
            } catch (NoSuchFieldError unused11) {
            }
            $EnumSwitchMapping$2 = iArr3;
        }
    }

    public static final boolean isPlayerChannelListInteractionKey(int i) {
        if (i == 66 || i == 92 || i == 93) {
            return true;
        }
        switch (i) {
            case 19:
            case 20:
            case 21:
            case 22:
            case 23:
                return true;
            default:
                return false;
        }
    }

    public static final void initializeViews(final PlayerFragment playerFragment, final View view) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(view, "view");
        view.setFocusable(true);
        view.setFocusableInTouchMode(true);
        View viewFindViewById = view.findViewById(R.id.player_view);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
        playerFragment.setPlayerView$app_release((PlayerView) viewFindViewById);
        playerFragment.getPlayerView$app_release().setFocusable(true);
        playerFragment.getPlayerView$app_release().setFocusableInTouchMode(true);
        view.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda101
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.initializeViews$lambda$0(playerFragment);
            }
        });
        View viewFindViewById2 = view.findViewById(R.id.animation_player_view);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
        playerFragment.setAnimationPlayerView$app_release((PlayerView) viewFindViewById2);
        View viewFindViewById3 = view.findViewById(R.id.in_player_channel_recycler);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
        playerFragment.setInPlayerChannelRecyclerView$app_release((RecyclerView) viewFindViewById3);
        Context context = view.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        if (VpnHelperKt.isTvDevice(context)) {
            playerFragment.getInPlayerChannelRecyclerView$app_release().setFocusable(true);
            playerFragment.getInPlayerChannelRecyclerView$app_release().setFocusableInTouchMode(true);
        }
        playerFragment.setBtnBackgroundMode$app_release(view.findViewById(R.id.btn_background_mode));
        View btnBackgroundMode = playerFragment.getBtnBackgroundMode();
        if (btnBackgroundMode != null) {
            btnBackgroundMode.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda113
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.toggleBackgroundMode(playerFragment);
                }
            });
        }
        playerFragment.setBtnRotate$app_release((ImageButton) view.findViewById(R.id.btn_rotate));
        playerFragment.setBtnScale$app_release(view.findViewById(R.id.btn_scale));
        playerFragment.setIvScaleIcon$app_release((ImageView) view.findViewById(R.id.iv_scale_icon));
        PlayerSettingsManager playerSettingsManager = PlayerSettingsManager.INSTANCE;
        Context context2 = view.getContext();
        Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
        playerFragment.setCurrentScaleMode$app_release(playerSettingsManager.getResizeMode(context2));
        PlayerFragmentGestureKt.applyEffectiveScaleMode$default(playerFragment, 0, 1, null);
        playerFragment.setBtnBack$app_release((ImageButton) view.findViewById(R.id.btnback));
        playerFragment.setBtnScreenLockTop$app_release((ImageButton) view.findViewById(R.id.btn_screen_lock_top));
        ImageButton btnScreenLockTop = playerFragment.getBtnScreenLockTop();
        if (btnScreenLockTop != null) {
            btnScreenLockTop.setFocusableInTouchMode(false);
        }
        playerFragment.setBtnScreenLockCenter$app_release((ImageButton) view.findViewById(R.id.btn_screen_lock_center));
        ImageButton btnScreenLockCenter = playerFragment.getBtnScreenLockCenter();
        if (btnScreenLockCenter != null) {
            btnScreenLockCenter.setFocusableInTouchMode(false);
        }
        playerFragment.setTvLockCountdown$app_release((TextView) view.findViewById(R.id.tv_lock_countdown));
        playerFragment.setTvLockCenterText$app_release((TextView) view.findViewById(R.id.tv_lock_center_text));
        final Handler handler = new Handler(Looper.getMainLooper());
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        ImageButton btnScreenLockTop2 = playerFragment.getBtnScreenLockTop();
        if (btnScreenLockTop2 != null) {
            btnScreenLockTop2.setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda125
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view2, MotionEvent motionEvent) {
                    return PlayerFragmentUIKt.initializeViews$lambda$3(playerFragment, objectRef, handler, view2, motionEvent);
                }
            });
        }
        ImageButton btnScreenLockCenter2 = playerFragment.getBtnScreenLockCenter();
        if (btnScreenLockCenter2 != null) {
            btnScreenLockCenter2.setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda127
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view2, MotionEvent motionEvent) {
                    return PlayerFragmentUIKt.initializeViews$lambda$4(playerFragment, objectRef, handler, view2, motionEvent);
                }
            });
        }
        playerFragment.setBtnRadioAnimation$app_release(view.findViewById(R.id.btn_radio_animation));
        View btnRadioAnimation = playerFragment.getBtnRadioAnimation();
        if (btnRadioAnimation != null) {
            btnRadioAnimation.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda128
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.showAnimationPickerDialog(playerFragment);
                }
            });
        }
        playerFragment.setChannelNumberOverlay$app_release(view.findViewById(R.id.channel_number_input_overlay));
        playerFragment.setTvChannelNumberDigits$app_release((TextView) view.findViewById(R.id.tv_channel_number_digits));
        playerFragment.setTvChannelNumberPreview$app_release((TextView) view.findViewById(R.id.tv_channel_number_preview));
        playerFragment.setBtnEpg$app_release(view.findViewById(R.id.btn_epg));
        playerFragment.setBtnPlayerSettings$app_release((ImageButton) view.findViewById(R.id.btn_player_settings));
        ImageButton btnPlayerSettings = playerFragment.getBtnPlayerSettings();
        if (btnPlayerSettings != null) {
            btnPlayerSettings.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda129
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.showPlaybackOptionsDialog(playerFragment);
                }
            });
        }
        playerFragment.setBtnQuality$app_release(view.findViewById(R.id.btn_quality));
        View btnQuality = playerFragment.getBtnQuality();
        if (btnQuality != null) {
            btnQuality.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda5
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.showQualitySelectionDialog(playerFragment);
                }
            });
        }
        playerFragment.setBtnDlna$app_release((ImageButton) view.findViewById(R.id.btn_dlna));
        playerFragment.setEpgOverlay$app_release((LinearLayout) view.findViewById(R.id.epg_overlay));
        playerFragment.setEpgChannelName$app_release((TextView) view.findViewById(R.id.epg_channel_name));
        playerFragment.setEpgHeaderMeta$app_release((TextView) view.findViewById(R.id.epg_header_meta));
        playerFragment.setBtnEpgPrevChannel$app_release(view.findViewById(R.id.btn_epg_prev_channel));
        playerFragment.setBtnEpgNextChannel$app_release(view.findViewById(R.id.btn_epg_next_channel));
        playerFragment.setBtnEpgClose$app_release(view.findViewById(R.id.btn_epg_close));
        playerFragment.setEpgNowTitle$app_release((TextView) view.findViewById(R.id.epg_now_title));
        playerFragment.setEpgNowTime$app_release((TextView) view.findViewById(R.id.epg_now_time));
        playerFragment.setEpgNowRemaining$app_release((TextView) view.findViewById(R.id.epg_now_remaining));
        playerFragment.setEpgNowCategory$app_release((TextView) view.findViewById(R.id.epg_now_category));
        playerFragment.setEpgNowProgress$app_release((ProgressBar) view.findViewById(R.id.epg_now_progress));
        playerFragment.setEpgNowDesc$app_release((TextView) view.findViewById(R.id.epg_now_desc));
        playerFragment.setEpgNextTitle$app_release((TextView) view.findViewById(R.id.epg_next_title));
        playerFragment.setEpgNextTime$app_release((TextView) view.findViewById(R.id.epg_next_time));
        playerFragment.setEpgNextDesc$app_release((TextView) view.findViewById(R.id.epg_next_desc));
        playerFragment.setEpgNowRow$app_release(view.findViewById(R.id.epg_now_row));
        playerFragment.setEpgNextRow$app_release(view.findViewById(R.id.epg_next_row));
        playerFragment.setEpgScheduleHeaderRow$app_release(view.findViewById(R.id.epg_schedule_header_row));
        playerFragment.setEpgScheduleHeader$app_release((TextView) view.findViewById(R.id.epg_schedule_header));
        playerFragment.setEpgLoadingProgress$app_release((ProgressBar) view.findViewById(R.id.epg_loading_progress));
        playerFragment.setEpgTimelineContainer$app_release((ScrollView) view.findViewById(R.id.epg_timeline_container));
        playerFragment.setEpgTimelineList$app_release((LinearLayout) view.findViewById(R.id.epg_timeline_list));
        playerFragment.setEpgTimelineText$app_release((TextView) view.findViewById(R.id.epg_timeline_text));
        playerFragment.setEpgNoData$app_release((TextView) view.findViewById(R.id.epg_no_data));
        View btnEpg = playerFragment.getBtnEpg();
        if (btnEpg != null) {
            btnEpg.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.toggleEpgOverlay(playerFragment);
                }
            });
        }
        View btnEpgPrevChannel = playerFragment.getBtnEpgPrevChannel();
        if (btnEpgPrevChannel != null) {
            btnEpgPrevChannel.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda7
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentChannelsKt.playPreviousChannel$default(playerFragment, false, false, 3, null);
                }
            });
        }
        View btnEpgNextChannel = playerFragment.getBtnEpgNextChannel();
        if (btnEpgNextChannel != null) {
            btnEpgNextChannel.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentChannelsKt.playNextChannel$default(playerFragment, false, false, 3, null);
                }
            });
        }
        View btnEpgClose = playerFragment.getBtnEpgClose();
        if (btnEpgClose != null) {
            btnEpgClose.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda102
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.initializeViews$lambda$11(playerFragment, view2);
                }
            });
        }
        Function0<Unit> epgStoreListener$app_release = playerFragment.getEpgStoreListener$app_release();
        if (epgStoreListener$app_release != null) {
            EpgDataStore.INSTANCE.removeOnEpgUpdatedListener(epgStoreListener$app_release);
        }
        Function0<Unit> function0 = new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda103
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.initializeViews$lambda$13(view, playerFragment);
            }
        };
        playerFragment.setEpgStoreListener$app_release(function0);
        EpgDataStore.INSTANCE.addOnEpgUpdatedListener(function0);
        ScrollView epgTimelineContainer = playerFragment.getEpgTimelineContainer();
        if (epgTimelineContainer != null) {
            epgTimelineContainer.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda104
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return PlayerFragmentUIKt.initializeViews$lambda$14(playerFragment, view2, i, keyEvent);
                }
            });
        }
        LinearLayout epgOverlay = playerFragment.getEpgOverlay();
        if (epgOverlay != null) {
            epgOverlay.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda105
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return PlayerFragmentUIKt.initializeViews$lambda$15(playerFragment, view2, i, keyEvent);
                }
            });
        }
        View viewFindViewById4 = view.findViewById(R.id.channel_name);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
        playerFragment.setChannelNameTextView$app_release((TextView) viewFindViewById4);
        View viewFindViewById5 = view.findViewById(R.id.cast_button_container);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
        playerFragment.setCastButtonContainer$app_release((FrameLayout) viewFindViewById5);
        View viewFindViewById6 = view.findViewById(R.id.cast_button_player);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById6, "findViewById(...)");
        playerFragment.setCastButtonPlayer$app_release((MediaRouteButton) viewFindViewById6);
        playerFragment.setGestureFeedbackContainer$app_release(view.findViewById(R.id.gesture_feedback_container));
        playerFragment.setGestureIcon$app_release((ImageView) view.findViewById(R.id.gesture_icon));
        playerFragment.setGestureText$app_release((TextView) view.findViewById(R.id.gesture_text));
        playerFragment.setSpeedBoostPill$app_release(view.findViewById(R.id.speed_boost_pill));
        playerFragment.setTvSpeedBoostText$app_release((TextView) view.findViewById(R.id.tv_speed_boost_text));
        playerFragment.setStreamSourceBanner$app_release(view.findViewById(R.id.stream_source_banner));
        playerFragment.setIvSourceBannerIcon$app_release((ImageView) view.findViewById(R.id.iv_source_banner_icon));
        playerFragment.setTvSourceBannerTitle$app_release((TextView) view.findViewById(R.id.tv_source_banner_title));
        playerFragment.setTvSourceBannerSubtitle$app_release((TextView) view.findViewById(R.id.tv_source_banner_subtitle));
        playerFragment.setBtnSourceBannerPrimary$app_release((Button) view.findViewById(R.id.btn_source_banner_primary));
        playerFragment.setBtnSourceBannerDismiss$app_release((Button) view.findViewById(R.id.btn_source_banner_dismiss));
        setupStreamSourceBannerListeners(playerFragment);
        playerFragment.setNextEpisodeOverlay$app_release(view.findViewById(R.id.next_episode_overlay));
        playerFragment.setNextEpisodeTitleView$app_release((TextView) view.findViewById(R.id.next_episode_title));
        playerFragment.setNextEpisodeMetaView$app_release((TextView) view.findViewById(R.id.next_episode_meta));
        playerFragment.setNextEpisodeCountdownView$app_release((TextView) view.findViewById(R.id.next_episode_countdown));
        playerFragment.setNextEpisodePlayNowButton$app_release((Button) view.findViewById(R.id.btn_next_episode_play_now));
        playerFragment.setNextEpisodeCancelButton$app_release((Button) view.findViewById(R.id.btn_next_episode_cancel));
        Button nextEpisodePlayNowButton = playerFragment.getNextEpisodePlayNowButton();
        if (nextEpisodePlayNowButton != null) {
            nextEpisodePlayNowButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda106
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentNextEpisodeKt.playPendingNextEpisode(playerFragment);
                }
            });
        }
        Button nextEpisodeCancelButton = playerFragment.getNextEpisodeCancelButton();
        if (nextEpisodeCancelButton != null) {
            nextEpisodeCancelButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda107
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentNextEpisodeKt.cancelNextEpisodeCountdown(playerFragment);
                }
            });
        }
        Button nextEpisodePlayNowButton2 = playerFragment.getNextEpisodePlayNowButton();
        if (nextEpisodePlayNowButton2 != null) {
            nextEpisodePlayNowButton2.setNextFocusRightId(R.id.btn_next_episode_cancel);
        }
        Button nextEpisodePlayNowButton3 = playerFragment.getNextEpisodePlayNowButton();
        if (nextEpisodePlayNowButton3 != null) {
            nextEpisodePlayNowButton3.setNextFocusLeftId(R.id.btn_next_episode_play_now);
        }
        Button nextEpisodeCancelButton2 = playerFragment.getNextEpisodeCancelButton();
        if (nextEpisodeCancelButton2 != null) {
            nextEpisodeCancelButton2.setNextFocusLeftId(R.id.btn_next_episode_play_now);
        }
        Button nextEpisodeCancelButton3 = playerFragment.getNextEpisodeCancelButton();
        if (nextEpisodeCancelButton3 != null) {
            nextEpisodeCancelButton3.setNextFocusRightId(R.id.btn_next_episode_cancel);
        }
        playerFragment.setLoadingProgressBar$app_release((ProgressBar) view.findViewById(R.id.loading_progress_bar));
        playerFragment.setTvIframeLoadingMessage$app_release((TextView) view.findViewById(R.id.tv_iframe_loading_message));
        playerFragment.setZapOverlay$app_release(view.findViewById(R.id.zap_overlay));
        playerFragment.setZapChannelLogoView$app_release((ImageView) view.findViewById(R.id.zap_channel_logo));
        playerFragment.setZapChannelNameView$app_release((TextView) view.findViewById(R.id.zap_channel_name));
        playerFragment.setMediaInfoContainer$app_release(view.findViewById(R.id.media_info_container));
        playerFragment.setMediaVideoRow$app_release(view.findViewById(R.id.row_media_video));
        playerFragment.setMediaAudioRow$app_release(view.findViewById(R.id.row_media_audio));
        playerFragment.setMediaNetworkRow$app_release(view.findViewById(R.id.row_media_network));
        playerFragment.setTvMediaVideoInfo$app_release((TextView) view.findViewById(R.id.tv_media_video_info));
        playerFragment.setTvMediaAudioInfo$app_release((TextView) view.findViewById(R.id.tv_media_audio_info));
        playerFragment.setTvMediaNetworkInfo$app_release((TextView) view.findViewById(R.id.tv_media_network_info));
        playerFragment.setOsdTopContainer$app_release(view.findViewById(R.id.osd_top_container));
        playerFragment.setOsdBottomActionBar$app_release(view.findViewById(R.id.osd_bottom_action_bar));
        View osdBottomActionBar = playerFragment.getOsdBottomActionBar();
        HorizontalScrollView horizontalScrollView = osdBottomActionBar instanceof HorizontalScrollView ? (HorizontalScrollView) osdBottomActionBar : null;
        if (horizontalScrollView != null) {
            horizontalScrollView.setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda109
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view2, MotionEvent motionEvent) {
                    return PlayerFragmentUIKt.initializeViews$lambda$18(playerFragment, view2, motionEvent);
                }
            });
        }
        if (horizontalScrollView != null) {
            horizontalScrollView.setOnScrollChangeListener(new View.OnScrollChangeListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda110
                @Override // android.view.View.OnScrollChangeListener
                public final void onScrollChange(View view2, int i, int i2, int i3, int i4) {
                    PlayerFragmentUIKt.initializeViews$lambda$19(playerFragment, view2, i, i2, i3, i4);
                }
            });
        }
        View viewFindViewById7 = view.findViewById(R.id.osd_bottom_container);
        if (viewFindViewById7 != null) {
            viewFindViewById7.setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda111
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view2, MotionEvent motionEvent) {
                    return PlayerFragmentUIKt.initializeViews$lambda$20(playerFragment, view2, motionEvent);
                }
            });
        }
        playerFragment.setTvOsdClock$app_release((TextView) view.findViewById(R.id.tv_player_clock));
        playerFragment.setBadgeStreamMode$app_release((TextView) view.findViewById(R.id.tv_stream_badge_mode));
        playerFragment.setBadgeResolution$app_release((TextView) view.findViewById(R.id.tv_stream_badge_quality));
        playerFragment.setBadgeFps$app_release(null);
        playerFragment.setBadgeCodec$app_release(null);
        playerFragment.setBadgeAudio$app_release((TextView) view.findViewById(R.id.tv_stream_badge_audio));
        playerFragment.setBadgeStreamSource$app_release((TextView) view.findViewById(R.id.tv_stream_badge_source));
        TextView badgeStreamSource = playerFragment.getBadgeStreamSource();
        if (badgeStreamSource != null) {
            badgeStreamSource.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda112
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.showStreamSourceSelectionDialog(playerFragment);
                }
            });
        }
        playerFragment.setBadgeNetwork$app_release((TextView) view.findViewById(R.id.tv_stream_badge_dns));
        TextView badgeNetwork = playerFragment.getBadgeNetwork();
        if (badgeNetwork != null) {
            badgeNetwork.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda114
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.toggleDnsShield(playerFragment);
                }
            });
        }
        playerFragment.setBtnChannelList$app_release(view.findViewById(R.id.btn_channel_list));
        View btnChannelList = playerFragment.getBtnChannelList();
        if (btnChannelList != null) {
            btnChannelList.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda115
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.toggleInPlayerChannelList(playerFragment);
                }
            });
        }
        View viewFindViewById8 = view.findViewById(R.id.btn_channel_list_layout_toggle);
        final TextView textView = (TextView) view.findViewById(R.id.tv_channel_list_layout_toggle);
        initializeViews$updateToggleLabel(playerFragment, textView);
        if (viewFindViewById8 != null) {
            viewFindViewById8.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda116
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.initializeViews$lambda$24(playerFragment, view, textView, view2);
                }
            });
        }
        playerFragment.setBtnVisionPro$app_release(view.findViewById(R.id.btn_vision_pro));
        playerFragment.setTvVisionProText$app_release((TextView) view.findViewById(R.id.tv_vision_pro_text));
        View btnVisionPro = playerFragment.getBtnVisionPro();
        if (btnVisionPro != null) {
            btnVisionPro.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda117
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.openVisionProStudioDrawer(playerFragment);
                }
            });
        }
        updateVisionProButtonUI(playerFragment);
        playerFragment.setBtnAudio$app_release(view.findViewById(R.id.btn_audio));
        playerFragment.setTvAudioProText$app_release((TextView) view.findViewById(R.id.tv_audio_pro_text));
        View btnAudio = playerFragment.getBtnAudio();
        if (btnAudio != null) {
            btnAudio.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda118
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.openAudioProStudioDrawer(playerFragment);
                }
            });
        }
        updateAudioProButtonUI(playerFragment);
        playerFragment.setBtnSubtitle$app_release(view.findViewById(R.id.btn_subtitle));
        View btnSubtitle = playerFragment.getBtnSubtitle();
        if (btnSubtitle != null) {
            btnSubtitle.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda120
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) throws IOException {
                    PlayerFragmentUIKt.initializeViews$lambda$27(playerFragment, view2);
                }
            });
        }
        playerFragment.setBtnSpeed$app_release(view.findViewById(R.id.btn_speed));
        playerFragment.setTvSpeedText$app_release((TextView) view.findViewById(R.id.tv_speed_text));
        playerFragment.setIvSpeedIcon$app_release((ImageView) view.findViewById(R.id.iv_speed_icon));
        View btnSpeed = playerFragment.getBtnSpeed();
        if (btnSpeed != null) {
            btnSpeed.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda121
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.showPlaybackSpeedDialog(playerFragment);
                }
            });
        }
        updateSpeedButtonUI(playerFragment);
        playerFragment.setBtnStreamSource$app_release(view.findViewById(R.id.btn_stream_source));
        playerFragment.setTvStreamSourceText$app_release((TextView) view.findViewById(R.id.tv_stream_source_text));
        playerFragment.setIvStreamSourceIcon$app_release((ImageView) view.findViewById(R.id.iv_stream_source_icon));
        View btnStreamSource = playerFragment.getBtnStreamSource();
        if (btnStreamSource != null) {
            btnStreamSource.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda122
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.showStreamSourceSelectionDialog(playerFragment);
                }
            });
        }
        updateStreamSourceButtonUI(playerFragment);
        playerFragment.setBtnNerdStats$app_release(view.findViewById(R.id.btn_nerd_stats));
        View btnNerdStats = playerFragment.getBtnNerdStats();
        if (btnNerdStats != null) {
            btnNerdStats.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda123
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.toggleNerdStats(playerFragment);
                }
            });
        }
        View viewFindViewById9 = view.findViewById(R.id.btn_player_play_pause);
        if (viewFindViewById9 != null) {
            viewFindViewById9.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda124
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.initializeViews$lambda$31(playerFragment, view, view2);
                }
            });
        }
        View viewFindViewById10 = view.findViewById(R.id.btn_pip_action);
        if (viewFindViewById10 != null) {
            viewFindViewById10.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda126
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PlayerFragmentUIKt.toggleBackgroundMode(playerFragment);
                }
            });
        }
        playerFragment.setIvScaleIcon$app_release((ImageView) view.findViewById(R.id.iv_scale_icon));
        playerFragment.setZapChannelEpgView$app_release((TextView) view.findViewById(R.id.zap_channel_epg));
        playerFragment.setZapBadgeLive$app_release((TextView) view.findViewById(R.id.zap_badge_live));
        setupActionChipsFocusAnimation(playerFragment);
        setupTimeBarUI(playerFragment, playerFragment.getPlayerView$app_release());
        setupTimeBarUI(playerFragment, playerFragment.getAnimationPlayerView$app_release());
        updateLockStateUI(playerFragment);
        Context context3 = view.getContext();
        Intrinsics.checkNotNullExpressionValue(context3, "getContext(...)");
        if (VpnHelperKt.isTvDevice(context3)) {
            playerFragment.getPlayerView$app_release().setControllerShowTimeoutMs(6000);
            playerFragment.getAnimationPlayerView$app_release().setControllerShowTimeoutMs(6000);
            playerFragment.getPlayerView$app_release().setControllerHideOnTouch(false);
            playerFragment.getAnimationPlayerView$app_release().setControllerHideOnTouch(false);
            playerFragment.getPlayerView$app_release().setControllerAutoShow(false);
            playerFragment.getAnimationPlayerView$app_release().setControllerAutoShow(false);
        } else {
            playerFragment.getPlayerView$app_release().setControllerShowTimeoutMs(5000);
            playerFragment.getAnimationPlayerView$app_release().setControllerShowTimeoutMs(5000);
            playerFragment.getPlayerView$app_release().setControllerHideOnTouch(true);
            playerFragment.getPlayerView$app_release().setControllerAutoShow(false);
            playerFragment.getAnimationPlayerView$app_release().setControllerAutoShow(false);
        }
        playerFragment.getPlayerView$app_release().hideController();
        playerFragment.getAnimationPlayerView$app_release().hideController();
        hideControls(playerFragment);
        updateBackgroundModeButton(playerFragment);
        Context context4 = view.getContext();
        Intrinsics.checkNotNullExpressionValue(context4, "getContext(...)");
        updateControllerCenterControlsPosition(playerFragment, context4);
        updateOverlayVisibility(playerFragment, false);
        applyWindowCutoutInsets(playerFragment, view);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initializeViews$lambda$0(PlayerFragment playerFragment) {
        playerFragment.getPlayerView$app_release().requestFocus();
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [T, com.gunes.tv.PlayerFragmentUIKt$initializeViews$startCountdown$1] */
    private static final void initializeViews$startCountdown(final PlayerFragment playerFragment, Ref.ObjectRef<Runnable> objectRef, final Handler handler, final boolean z, final View view) {
        final Ref.IntRef intRef = new Ref.IntRef();
        intRef.element = 3;
        TextView tvLockCountdown = playerFragment.getTvLockCountdown();
        if (tvLockCountdown != null) {
            tvLockCountdown.setText(String.valueOf(intRef.element));
        }
        TextView tvLockCountdown2 = playerFragment.getTvLockCountdown();
        if (tvLockCountdown2 != null) {
            tvLockCountdown2.setVisibility(0);
        }
        objectRef.element = new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$initializeViews$startCountdown$1
            @Override // java.lang.Runnable
            public void run() {
                PlayerFragment playerFragment2;
                int i;
                intRef.element--;
                if (intRef.element > 0) {
                    TextView tvLockCountdown3 = playerFragment.getTvLockCountdown();
                    if (tvLockCountdown3 != null) {
                        tvLockCountdown3.setText(String.valueOf(intRef.element));
                    }
                    handler.postDelayed(this, 1000L);
                    return;
                }
                TextView tvLockCountdown4 = playerFragment.getTvLockCountdown();
                if (tvLockCountdown4 != null) {
                    tvLockCountdown4.setVisibility(8);
                }
                view.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(200L).start();
                playerFragment.setScreenLocked$app_release(z);
                PlayerFragmentUIKt.updateLockStateUI(playerFragment);
                if (z) {
                    playerFragment2 = playerFragment;
                    i = R.string.player_screen_locked_toast;
                } else {
                    playerFragment2 = playerFragment;
                    i = R.string.player_screen_unlocked_toast;
                }
                String string = playerFragment2.getString(i);
                Intrinsics.checkNotNull(string);
                Toast.makeText(playerFragment.requireContext(), string, 0).show();
            }
        };
        Runnable runnable = objectRef.element;
        Intrinsics.checkNotNull(runnable);
        handler.postDelayed(runnable, 1000L);
    }

    private static final void initializeViews$stopCountdown(Ref.ObjectRef<Runnable> objectRef, PlayerFragment playerFragment, Handler handler, View view) {
        Runnable runnable = objectRef.element;
        if (runnable != null) {
            handler.removeCallbacks(runnable);
        }
        TextView tvLockCountdown = playerFragment.getTvLockCountdown();
        if (tvLockCountdown != null) {
            tvLockCountdown.setVisibility(8);
        }
        view.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(200L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean initializeViews$lambda$3(PlayerFragment playerFragment, Ref.ObjectRef objectRef, Handler handler, View view, MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action == 0) {
            view.animate().scaleX(0.7f).scaleY(0.7f).alpha(0.5f).setDuration(200L).start();
            Intrinsics.checkNotNull(view);
            initializeViews$startCountdown(playerFragment, objectRef, handler, true, view);
            return true;
        }
        if (action != 1 && action != 3) {
            return false;
        }
        Intrinsics.checkNotNull(view);
        initializeViews$stopCountdown(objectRef, playerFragment, handler, view);
        view.performClick();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean initializeViews$lambda$4(PlayerFragment playerFragment, Ref.ObjectRef objectRef, Handler handler, View view, MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action == 0) {
            view.animate().scaleX(0.8f).scaleY(0.8f).alpha(0.7f).setDuration(200L).start();
            Intrinsics.checkNotNull(view);
            initializeViews$startCountdown(playerFragment, objectRef, handler, false, view);
            return true;
        }
        if (action != 1 && action != 3) {
            return false;
        }
        Intrinsics.checkNotNull(view);
        initializeViews$stopCountdown(objectRef, playerFragment, handler, view);
        view.performClick();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initializeViews$lambda$11(PlayerFragment playerFragment, View view) {
        if (playerFragment.getIsEpgOverlayOpen()) {
            toggleEpgOverlay(playerFragment);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit initializeViews$lambda$13(View view, final PlayerFragment playerFragment) {
        view.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.initializeViews$lambda$13$0(playerFragment);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initializeViews$lambda$13$0(PlayerFragment playerFragment) {
        View btnEpg;
        if (!playerFragment.isAdded() || playerFragment.getView() == null) {
            return;
        }
        updateOsdProgramInfoForChannel(playerFragment, playerFragment.getCurrentChannel());
        if ((playerFragment.getIsControllerVisible() || playerFragment.getIsEpgOverlayOpen()) && (btnEpg = playerFragment.getBtnEpg()) != null) {
            btnEpg.setVisibility(shouldShowEpgButton(playerFragment) ? 0 : 8);
        }
        if (playerFragment.getIsEpgOverlayOpen()) {
            refreshEpgOverlayContent(playerFragment, playerFragment.getCurrentChannel(), false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean initializeViews$lambda$14(PlayerFragment playerFragment, View view, int i, KeyEvent keyEvent) {
        if (!playerFragment.getIsEpgOverlayOpen() || keyEvent.getAction() != 0) {
            return false;
        }
        int iCoerceAtLeast = RangesKt.coerceAtLeast((int) (view.getHeight() * 0.72f), 72);
        if (i != 4 && i != 111) {
            if (i != 92) {
                if (i != 93) {
                    if (i != 166) {
                        if (i != 167) {
                            switch (i) {
                                case 19:
                                    break;
                                case 20:
                                    break;
                                case 21:
                                    break;
                                case 22:
                                    break;
                                default:
                                    return false;
                            }
                        }
                        PlayerFragmentChannelsKt.playPreviousChannel$default(playerFragment, false, false, 3, null);
                        return true;
                    }
                    PlayerFragmentChannelsKt.playNextChannel$default(playerFragment, false, false, 3, null);
                    return true;
                }
                view.scrollBy(0, iCoerceAtLeast);
                return true;
            }
            view.scrollBy(0, -iCoerceAtLeast);
            return true;
        }
        toggleEpgOverlay(playerFragment);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean initializeViews$lambda$15(PlayerFragment playerFragment, View view, int i, KeyEvent keyEvent) {
        if (!playerFragment.getIsEpgOverlayOpen() || keyEvent.getAction() != 0) {
            return false;
        }
        if (i == 4 || i == 111) {
            toggleEpgOverlay(playerFragment);
            return true;
        }
        if (i != 166) {
            if (i != 167) {
                switch (i) {
                    case 19:
                    case 20:
                        ScrollView epgTimelineContainer = playerFragment.getEpgTimelineContainer();
                        if (epgTimelineContainer != null && epgTimelineContainer.getVisibility() == 0) {
                            epgTimelineContainer.requestFocus();
                            int iCoerceAtLeast = RangesKt.coerceAtLeast((int) (epgTimelineContainer.getHeight() * 0.72f), 72);
                            if (i != 20) {
                                iCoerceAtLeast = -iCoerceAtLeast;
                            }
                            epgTimelineContainer.scrollBy(0, iCoerceAtLeast);
                        }
                        return true;
                    case 21:
                        break;
                    case 22:
                        break;
                    default:
                        return false;
                }
            }
            PlayerFragmentChannelsKt.playPreviousChannel$default(playerFragment, false, false, 3, null);
            return true;
        }
        PlayerFragmentChannelsKt.playNextChannel$default(playerFragment, false, false, 3, null);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean initializeViews$lambda$18(PlayerFragment playerFragment, View view, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked != 2) {
                    if (actionMasked != 3) {
                        return false;
                    }
                }
            }
            resetControllerTimeout(playerFragment);
            if (!playerFragment.getIsChannelListUserActive()) {
                return false;
            }
            scheduleChannelListAutoHide(playerFragment);
            return false;
        }
        holdControllerOpenForChannelList(playerFragment);
        Runnable channelListAutoHideRunnable = playerFragment.getChannelListAutoHideRunnable();
        if (channelListAutoHideRunnable == null) {
            return false;
        }
        playerFragment.getPlaybackUpdateHandler().removeCallbacks(channelListAutoHideRunnable);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initializeViews$lambda$19(final PlayerFragment playerFragment, View view, int i, int i2, int i3, int i4) {
        holdControllerOpenForChannelList(playerFragment);
        Runnable channelListAutoHideRunnable = playerFragment.getChannelListAutoHideRunnable();
        if (channelListAutoHideRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(channelListAutoHideRunnable);
        }
        playerFragment.getPlaybackUpdateHandler().postDelayed(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda55
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.initializeViews$lambda$19$1(playerFragment);
            }
        }, 300L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initializeViews$lambda$19$1(PlayerFragment playerFragment) {
        resetControllerTimeout(playerFragment);
        if (playerFragment.getIsChannelListUserActive()) {
            scheduleChannelListAutoHide(playerFragment);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean initializeViews$lambda$20(PlayerFragment playerFragment, View view, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked != 2) {
                    if (actionMasked != 3) {
                        return false;
                    }
                }
            }
            resetControllerTimeout(playerFragment);
            if (!playerFragment.getIsChannelListUserActive()) {
                return false;
            }
            scheduleChannelListAutoHide(playerFragment);
            return false;
        }
        holdControllerOpenForChannelList(playerFragment);
        Runnable channelListAutoHideRunnable = playerFragment.getChannelListAutoHideRunnable();
        if (channelListAutoHideRunnable == null) {
            return false;
        }
        playerFragment.getPlaybackUpdateHandler().removeCallbacks(channelListAutoHideRunnable);
        return false;
    }

    private static final void initializeViews$updateToggleLabel(PlayerFragment playerFragment, TextView textView) {
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        boolean zIsChannelListVertical = PlayerSettingsManager.INSTANCE.isChannelListVertical(context);
        if (textView != null) {
            textView.setText(zIsChannelListVertical ? "⇋ Dikey Liste" : "⇋ Yatay Liste");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initializeViews$lambda$24(PlayerFragment playerFragment, View view, TextView textView, View view2) {
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        String str = PlayerSettingsManager.INSTANCE.isChannelListVertical(context) ? "horizontal" : PlayerSettingsManager.CHANNEL_LIST_LAYOUT_VERTICAL;
        PlayerSettingsManager.INSTANCE.setChannelListLayout(context, str);
        applyInPlayerChannelListLayout(playerFragment, context, true);
        initializeViews$updateToggleLabel(playerFragment, textView);
        boolean zAreEqual = Intrinsics.areEqual(str, PlayerSettingsManager.CHANNEL_LIST_LAYOUT_VERTICAL);
        View viewFindViewById = view.findViewById(R.id.osd_program_info_row);
        if (viewFindViewById != null) {
            viewFindViewById.setVisibility((playerFragment.getInPlayerChannelRecyclerView$app_release().getVisibility() != 0 || zAreEqual) ? 0 : 8);
        }
        Toast.makeText(context, "Kanal Listesi: ".concat(Intrinsics.areEqual(str, PlayerSettingsManager.CHANNEL_LIST_LAYOUT_VERTICAL) ? "Dikey Çekmece" : "Yatay Şerit"), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initializeViews$lambda$27(final PlayerFragment playerFragment, View view) throws IOException {
        playerFragment.getSubtitleManager$app_release().showCustomSubtitleDialog(playerFragment.getCurrentChannelName(), playerFragment.resolveMediaSubtitleMetadata$app_release(), new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.initializeViews$lambda$27$0(playerFragment);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit initializeViews$lambda$27$0(PlayerFragment playerFragment) {
        playerFragment.getSelectSubtitleLauncher$app_release().launch("application/*");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initializeViews$lambda$31(PlayerFragment playerFragment, View view, View view2) {
        Player player = playerFragment.getPlayerView$app_release().getPlayer();
        if (player == null) {
            return;
        }
        if (player.isPlaying()) {
            player.pause();
            TextView textView = (TextView) view.findViewById(R.id.tv_player_play_pause_text);
            if (textView != null) {
                textView.setText("▶ Oynat");
                return;
            }
            return;
        }
        player.play();
        TextView textView2 = (TextView) view.findViewById(R.id.tv_player_play_pause_text);
        if (textView2 != null) {
            textView2.setText("⏸ Duraklat");
        }
    }

    public static final void setupTimeBarUI(final PlayerFragment playerFragment, PlayerView view) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(view, "view");
        final DefaultTimeBar defaultTimeBar = (DefaultTimeBar) view.findViewById(androidx.media3.ui.R.id.exo_progress);
        if (defaultTimeBar == null) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = defaultTimeBar.getLayoutParams();
        ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
        if (marginLayoutParams != null) {
            marginLayoutParams.bottomMargin = playerDp(playerFragment, 22);
            defaultTimeBar.setLayoutParams(marginLayoutParams);
        }
        Context context = view.getContext();
        AppColors appColors = AppColors.INSTANCE;
        Intrinsics.checkNotNull(context);
        int iAccent = appColors.accent(context);
        if (iAccent == 0) {
            iAccent = Color.parseColor("#FF9800");
        }
        final int i = iAccent;
        final int iArgb = Color.argb(230, 255, 175, 50);
        String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
        int iArgb2 = (activeResolvedPlaybackUrl == null || !(StringsKt.startsWith(activeResolvedPlaybackUrl, "file://", true) || StringsKt.startsWith(activeResolvedPlaybackUrl, "content://", true))) ? Color.argb(70, 255, 255, 255) : iArgb;
        final int color = Color.parseColor("#FFFFFF");
        final int color2 = Color.parseColor("#FFB300");
        defaultTimeBar.setPlayedColor(i);
        defaultTimeBar.setBufferedColor(iArgb);
        defaultTimeBar.setUnplayedColor(iArgb2);
        defaultTimeBar.setScrubberColor(color);
        defaultTimeBar.addListener(new TimeBar.OnScrubListener() { // from class: com.gunes.tv.PlayerFragmentUIKt.setupTimeBarUI.1
            @Override // androidx.media3.ui.TimeBar.OnScrubListener
            public void onScrubStart(TimeBar timeBar, long position) {
                View viewFindViewById;
                ViewPropertyAnimator viewPropertyAnimatorAnimate;
                ViewPropertyAnimator viewPropertyAnimatorAlpha;
                ViewPropertyAnimator duration;
                Intrinsics.checkNotNullParameter(timeBar, "timeBar");
                if (playerFragment.getIsRadioMode()) {
                    return;
                }
                View view2 = playerFragment.getView();
                if (view2 != null && (viewFindViewById = view2.findViewById(R.id.osd_bottom_container)) != null && (viewPropertyAnimatorAnimate = viewFindViewById.animate()) != null && (viewPropertyAnimatorAlpha = viewPropertyAnimatorAnimate.alpha(0.0f)) != null && (duration = viewPropertyAnimatorAlpha.setDuration(120L)) != null) {
                    duration.start();
                }
                SmartSeekManager smartSeekManager = playerFragment.getSmartSeekManager();
                if (smartSeekManager != null) {
                    smartSeekManager.onTimeBarScrubStart(position);
                }
            }

            @Override // androidx.media3.ui.TimeBar.OnScrubListener
            public void onScrubMove(TimeBar timeBar, long position) {
                SmartSeekManager smartSeekManager;
                Intrinsics.checkNotNullParameter(timeBar, "timeBar");
                if (playerFragment.getIsRadioMode() || (smartSeekManager = playerFragment.getSmartSeekManager()) == null) {
                    return;
                }
                smartSeekManager.onTimeBarScrubMove(position);
            }

            @Override // androidx.media3.ui.TimeBar.OnScrubListener
            public void onScrubStop(TimeBar timeBar, long position, boolean canceled) {
                View viewFindViewById;
                ViewPropertyAnimator viewPropertyAnimatorAnimate;
                ViewPropertyAnimator viewPropertyAnimatorAlpha;
                ViewPropertyAnimator duration;
                Intrinsics.checkNotNullParameter(timeBar, "timeBar");
                if (playerFragment.getIsControllerVisible()) {
                    View view2 = playerFragment.getView();
                    if (view2 != null && (viewFindViewById = view2.findViewById(R.id.osd_bottom_container)) != null && (viewPropertyAnimatorAnimate = viewFindViewById.animate()) != null && (viewPropertyAnimatorAlpha = viewPropertyAnimatorAnimate.alpha(1.0f)) != null && (duration = viewPropertyAnimatorAlpha.setDuration(180L)) != null) {
                        duration.start();
                    }
                    PlayerFragmentUIKt.resetControllerTimeout(playerFragment);
                }
                SmartSeekManager smartSeekManager = playerFragment.getSmartSeekManager();
                if (smartSeekManager != null) {
                    smartSeekManager.onTimeBarScrubStop();
                }
            }
        });
        defaultTimeBar.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda60
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view2, boolean z) {
                PlayerFragmentUIKt.setupTimeBarUI$lambda$1(playerFragment, defaultTimeBar, color2, i, iArgb, color, view2, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTimeBarUI$lambda$1(PlayerFragment playerFragment, DefaultTimeBar defaultTimeBar, int i, int i2, int i3, int i4, View view, boolean z) {
        String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
        boolean z2 = false;
        if (activeResolvedPlaybackUrl != null && (StringsKt.startsWith(activeResolvedPlaybackUrl, "file://", true) || StringsKt.startsWith(activeResolvedPlaybackUrl, "content://", true))) {
            z2 = true;
        }
        if (z) {
            defaultTimeBar.setPlayedColor(i);
            defaultTimeBar.setBufferedColor(Color.argb(210, 255, 204, 128));
            defaultTimeBar.setUnplayedColor(z2 ? Color.argb(210, 255, 204, 128) : Color.argb(100, 255, 255, 255));
            defaultTimeBar.setScrubberColor(Color.parseColor("#FFFFFF"));
            view.animate().scaleY(1.2f).scaleX(1.02f).setDuration(150L).start();
            return;
        }
        defaultTimeBar.setPlayedColor(i2);
        defaultTimeBar.setBufferedColor(i3);
        if (!z2) {
            i3 = Color.argb(70, 255, 255, 255);
        }
        defaultTimeBar.setUnplayedColor(i3);
        defaultTimeBar.setScrubberColor(i4);
        view.animate().scaleY(1.0f).scaleX(1.0f).setDuration(150L).start();
    }

    public static final void setupUiForCurrentMode(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getIsRadioMode()) {
            playerFragment.getPlayerView$app_release().setVisibility(8);
            playerFragment.getAnimationPlayerView$app_release().setVisibility(0);
            playerFragment.getChannelNameTextView$app_release().setVisibility(0);
            View btnRadioAnimation = playerFragment.getBtnRadioAnimation();
            if (btnRadioAnimation != null) {
                btnRadioAnimation.setVisibility(0);
            }
            playerFragment.setActiveAnimationFiles$app_release(loadRadioAnimationPref(playerFragment).getResourceIds());
            playerFragment.setCurrentMp4Index$app_release(0);
            PlayerFragmentSetupKt.setupAnimationPlayer(playerFragment);
        } else {
            playerFragment.getPlayerView$app_release().setVisibility(0);
            playerFragment.getAnimationPlayerView$app_release().setVisibility(8);
            playerFragment.getChannelNameTextView$app_release().setVisibility(8);
            View btnRadioAnimation2 = playerFragment.getBtnRadioAnimation();
            if (btnRadioAnimation2 != null) {
                btnRadioAnimation2.setVisibility(8);
            }
            if (playerFragment.isAnimationPlayerInitialized$app_release()) {
                playerFragment.getAnimationPlayer$app_release().stop();
                playerFragment.getAnimationPlayer$app_release().clearMediaItems();
            }
        }
        updateBackgroundModeButton(playerFragment);
    }

    public static /* synthetic */ void keepChannelListVisibleAfterInteraction$default(PlayerFragment playerFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        keepChannelListVisibleAfterInteraction(playerFragment, z);
    }

    public static final void keepChannelListVisibleAfterInteraction(PlayerFragment playerFragment, boolean z) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(playerFragment.getInPlayerChannelRecyclerView$app_release());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        RecyclerView recyclerView = (RecyclerView) objM11376constructorimpl;
        if (recyclerView != null && Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.getIsControllerVisible()) {
            boolean z2 = z && VpnHelperKt.isTvDevice(context);
            playerFragment.setChannelListUserActive$app_release(true);
            recyclerView.setVisibility(0);
            holdControllerOpenForChannelList(playerFragment);
            if (!playerFragment.getIsControllerVisible()) {
                playerFragment.setControllerVisible$app_release(true);
                updateOverlayVisibility(playerFragment, true);
            }
            if (z2) {
                restoreChannelListFocusIfNeeded(playerFragment);
            }
            scheduleChannelListAutoHide(playerFragment);
        }
    }

    public static final void scheduleChannelListAutoHide(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        Runnable channelListAutoHideRunnable = playerFragment.getChannelListAutoHideRunnable();
        if (channelListAutoHideRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(channelListAutoHideRunnable);
        }
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda59
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.scheduleChannelListAutoHide$lambda$1(playerFragment);
            }
        };
        playerFragment.setChannelListAutoHideRunnable$app_release(runnable);
        playerFragment.getPlaybackUpdateHandler().postDelayed(runnable, VpnHelperKt.isTvDevice(context) ? 6000L : 5000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void scheduleChannelListAutoHide$lambda$1(PlayerFragment playerFragment) {
        playerFragment.setChannelListAutoHideRunnable$app_release(null);
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.isAdded() && playerFragment.getView() != null) {
            hideControls(playerFragment);
        }
    }

    public static final void holdChannelListUntilPlaybackReady(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getIsChannelListUserActive()) {
            Runnable channelListAutoHideRunnable = playerFragment.getChannelListAutoHideRunnable();
            if (channelListAutoHideRunnable != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(channelListAutoHideRunnable);
            }
            playerFragment.setChannelListAutoHideRunnable$app_release(null);
            holdControllerOpenForChannelList(playerFragment);
            Context context = playerFragment.getContext();
            if (context == null || !VpnHelperKt.isTvDevice(context)) {
                return;
            }
            restoreChannelListFocusIfNeeded(playerFragment);
        }
    }

    public static final void cancelChannelListAutoHide(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable channelListAutoHideRunnable = playerFragment.getChannelListAutoHideRunnable();
        if (channelListAutoHideRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(channelListAutoHideRunnable);
        }
        playerFragment.setChannelListAutoHideRunnable$app_release(null);
        playerFragment.setChannelListUserActive$app_release(false);
        restoreDefaultControllerTimeout(playerFragment);
    }

    private static final void holdControllerOpenForChannelList(PlayerFragment playerFragment) {
        if (playerFragment.getIsEpgOverlayOpen()) {
            return;
        }
        playerFragment.getPlayerView$app_release().setControllerShowTimeoutMs(0);
        playerFragment.getAnimationPlayerView$app_release().setControllerShowTimeoutMs(0);
        playerFragment.getPlayerView$app_release().showController();
        playerFragment.getAnimationPlayerView$app_release().showController();
    }

    private static final void restoreDefaultControllerTimeout(PlayerFragment playerFragment) {
        Context context = playerFragment.getContext();
        if (context == null || playerFragment.getIsEpgOverlayOpen()) {
            return;
        }
        int i = VpnHelperKt.isTvDevice(context) ? 6000 : 5000;
        playerFragment.getPlayerView$app_release().setControllerShowTimeoutMs(i);
        playerFragment.getAnimationPlayerView$app_release().setControllerShowTimeoutMs(i);
    }

    public static final void restoreChannelListFocusIfNeeded(final PlayerFragment playerFragment) {
        Object objM11376constructorimpl;
        final int currentChannelIndex;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(playerFragment.getInPlayerChannelRecyclerView$app_release());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        final RecyclerView recyclerView = (RecyclerView) objM11376constructorimpl;
        if (recyclerView != null && playerFragment.getIsChannelListUserActive() && recyclerView.getVisibility() == 0) {
            View viewFindFocus = recyclerView.findFocus();
            if (viewFindFocus == null || recyclerView.findContainingViewHolder(viewFindFocus) == null) {
                int size = playerFragment.getChannelList$app_release().size();
                int channelListFocusedIndex = playerFragment.getChannelListFocusedIndex();
                if (channelListFocusedIndex < 0 || channelListFocusedIndex >= size) {
                    int size2 = playerFragment.getChannelList$app_release().size();
                    int currentChannelIndex2 = playerFragment.getCurrentChannelIndex();
                    if (currentChannelIndex2 >= 0 && currentChannelIndex2 < size2) {
                        currentChannelIndex = playerFragment.getCurrentChannelIndex();
                    } else if (playerFragment.getChannelList$app_release().isEmpty()) {
                        return;
                    } else {
                        currentChannelIndex = 0;
                    }
                } else {
                    currentChannelIndex = playerFragment.getChannelListFocusedIndex();
                }
                recyclerView.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda10
                    @Override // java.lang.Runnable
                    public final void run() {
                        PlayerFragmentUIKt.restoreChannelListFocusIfNeeded$lambda$1(recyclerView, currentChannelIndex, playerFragment);
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void restoreChannelListFocusIfNeeded$lambda$1(final RecyclerView recyclerView, final int i, PlayerFragment playerFragment) {
        int iCoerceAtLeast;
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null || !view.requestFocus()) {
            RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
            LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
            if (linearLayoutManager == null) {
                return;
            }
            if (linearLayoutManager.getOrientation() == 1) {
                if (playerFragment.getResources().getConfiguration().orientation == 2) {
                    iCoerceAtLeast = playerDp(playerFragment, 8);
                } else {
                    iCoerceAtLeast = RangesKt.coerceAtLeast(recyclerView.getHeight() / 2, 0);
                }
            } else {
                iCoerceAtLeast = RangesKt.coerceAtLeast(recyclerView.getWidth() / 2, 0);
            }
            linearLayoutManager.scrollToPositionWithOffset(i, iCoerceAtLeast);
            recyclerView.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda86
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentUIKt.restoreChannelListFocusIfNeeded$lambda$1$0(recyclerView, i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void restoreChannelListFocusIfNeeded$lambda$1$0(RecyclerView recyclerView, int i) {
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    public static final void refreshVisibleChannelSelection(PlayerFragment playerFragment, int i, int i2) {
        Object objM11376constructorimpl;
        int bindingAdapterPosition;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(playerFragment.getInPlayerChannelRecyclerView$app_release());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        RecyclerView recyclerView = (RecyclerView) objM11376constructorimpl;
        if (recyclerView == null) {
            return;
        }
        int childCount = recyclerView.getChildCount();
        for (int i3 = 0; i3 < childCount; i3++) {
            View childAt = recyclerView.getChildAt(i3);
            if (childAt != null) {
                RecyclerView.ViewHolder childViewHolder = recyclerView.getChildViewHolder(childAt);
                PlayerFragment.ChannelListAdapter.ChannelViewHolder channelViewHolder = childViewHolder instanceof PlayerFragment.ChannelListAdapter.ChannelViewHolder ? (PlayerFragment.ChannelListAdapter.ChannelViewHolder) childViewHolder : null;
                if (channelViewHolder != null && (bindingAdapterPosition = channelViewHolder.getBindingAdapterPosition()) != -1) {
                    channelViewHolder.bindPlayingState(bindingAdapterPosition);
                }
            }
        }
        if (playerFragment.isChannelListAdapterInitialized()) {
            List listDistinct = CollectionsKt.distinct(CollectionsKt.listOf((Object[]) new Integer[]{Integer.valueOf(i), Integer.valueOf(i2)}));
            ArrayList arrayList = new ArrayList();
            for (Object obj : listDistinct) {
                int iIntValue = ((Number) obj).intValue();
                if (iIntValue >= 0 && iIntValue < playerFragment.getChannelList$app_release().size()) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                int iIntValue2 = ((Number) it.next()).intValue();
                if (recyclerView.findViewHolderForAdapterPosition(iIntValue2) == null) {
                    playerFragment.getChannelListAdapter$app_release().notifyItemChanged(iIntValue2, PlayerFragment.PAYLOAD_PLAYING_STATE);
                }
            }
        }
    }

    public static final void showControls(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context != null && !playerFragment.getIsChannelListUserActive() && !playerFragment.getIsEpgOverlayOpen()) {
            int i = VpnHelperKt.isTvDevice(context) ? 6000 : 5000;
            playerFragment.getPlayerView$app_release().setControllerShowTimeoutMs(i);
            playerFragment.getAnimationPlayerView$app_release().setControllerShowTimeoutMs(i);
        }
        View view = playerFragment.getView();
        ViewGroup viewGroup = view instanceof ViewGroup ? (ViewGroup) view : null;
        if (viewGroup != null) {
            viewGroup.setDescendantFocusability(262144);
        }
        playerFragment.getPlayerView$app_release().showController();
        playerFragment.getAnimationPlayerView$app_release().showController();
        playerFragment.setControllerVisible$app_release(true);
        updateOverlayVisibility(playerFragment, true);
        if (context == null || !VpnHelperKt.isTvDevice(context)) {
            return;
        }
        postFocusPlayPause(playerFragment);
    }

    public static final boolean isAnyStudioDrawerOpen(PlayerFragment playerFragment) {
        GunesAudioStudioOverlay audioStudioOverlay;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        GunesVisionStudioOverlay visionStudioOverlay = playerFragment.getVisionStudioOverlay();
        return (visionStudioOverlay != null && visionStudioOverlay.getIsDrawerOpen()) || ((audioStudioOverlay = playerFragment.getAudioStudioOverlay()) != null && audioStudioOverlay.getIsDrawerOpen());
    }

    public static final boolean ensureActiveStudioDrawerFocus(PlayerFragment playerFragment) {
        GunesAudioStudioOverlay audioStudioOverlay;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View view = playerFragment.getView();
        ViewGroup viewGroup = view instanceof ViewGroup ? (ViewGroup) view : null;
        if (viewGroup != null) {
            viewGroup.setDescendantFocusability(262144);
        }
        GunesVisionStudioOverlay visionStudioOverlay = playerFragment.getVisionStudioOverlay();
        if (visionStudioOverlay != null && visionStudioOverlay.getIsDrawerOpen()) {
            GunesVisionStudioOverlay visionStudioOverlay2 = playerFragment.getVisionStudioOverlay();
            return visionStudioOverlay2 != null && visionStudioOverlay2.ensureFocusInsideDrawer();
        }
        GunesAudioStudioOverlay audioStudioOverlay2 = playerFragment.getAudioStudioOverlay();
        return audioStudioOverlay2 != null && audioStudioOverlay2.getIsDrawerOpen() && (audioStudioOverlay = playerFragment.getAudioStudioOverlay()) != null && audioStudioOverlay.ensureFocusInsideDrawer();
    }

    public static final void restorePlayerFocusAfterStudioClosed(PlayerFragment playerFragment) {
        ViewGroup viewGroup;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View view = playerFragment.getView();
        if (view == null) {
            return;
        }
        if (isAnyStudioDrawerOpen(playerFragment)) {
            viewGroup = view instanceof ViewGroup ? (ViewGroup) view : null;
            if (viewGroup != null) {
                viewGroup.setDescendantFocusability(262144);
            }
            ensureActiveStudioDrawerFocus(playerFragment);
            return;
        }
        if (playerFragment.getIsControllerVisible() || playerFragment.getIsEpgOverlayOpen()) {
            viewGroup = view instanceof ViewGroup ? (ViewGroup) view : null;
            if (viewGroup != null) {
                viewGroup.setDescendantFocusability(262144);
                return;
            }
            return;
        }
        if (view instanceof ViewGroup) {
            ((ViewGroup) view).setDescendantFocusability(393216);
        }
        view.setFocusable(true);
        view.setFocusableInTouchMode(true);
        View viewFindFocus = view.findFocus();
        if (viewFindFocus != null) {
            viewFindFocus.clearFocus();
        }
        view.requestFocus();
    }

    public static final void hideControls(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getIsEpgOverlayOpen()) {
            showControls(playerFragment);
            return;
        }
        playerFragment.setControllerVisible$app_release(false);
        cancelChannelListAutoHide(playerFragment);
        restoreDefaultControllerTimeout(playerFragment);
        playerFragment.getPlayerView$app_release().hideController();
        playerFragment.getAnimationPlayerView$app_release().hideController();
        updateOverlayVisibility(playerFragment, false);
        if (isAnyStudioDrawerOpen(playerFragment)) {
            View view = playerFragment.getView();
            ViewGroup viewGroup = view instanceof ViewGroup ? (ViewGroup) view : null;
            if (viewGroup != null) {
                viewGroup.setDescendantFocusability(262144);
            }
            ensureActiveStudioDrawerFocus(playerFragment);
            return;
        }
        View view2 = playerFragment.getView();
        if (view2 != null) {
            if (view2 instanceof ViewGroup) {
                ((ViewGroup) view2).setDescendantFocusability(393216);
            }
            view2.setFocusable(true);
            view2.setFocusableInTouchMode(true);
            View viewFindFocus = view2.findFocus();
            if (viewFindFocus != null) {
                viewFindFocus.clearFocus();
            }
            view2.requestFocus();
        }
    }

    public static final void updateOverlayVisibility(PlayerFragment playerFragment, boolean z) {
        View viewFindViewById;
        View mediaInfoContainer;
        final View viewFindViewById2;
        View view;
        TextView textView;
        View viewFindViewById3;
        View viewFindViewById4;
        final View viewFindViewById5;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        if (playerFragment.getIsInPictureInPictureModeCompat()) {
            View osdTopContainer = playerFragment.getOsdTopContainer();
            if (osdTopContainer != null) {
                osdTopContainer.setVisibility(8);
            }
            View osdBottomActionBar = playerFragment.getOsdBottomActionBar();
            if (osdBottomActionBar != null) {
                osdBottomActionBar.setVisibility(8);
            }
            View view2 = playerFragment.getView();
            if (view2 != null && (viewFindViewById5 = view2.findViewById(R.id.osd_bottom_container)) != null && viewFindViewById5.getVisibility() == 0) {
                viewFindViewById5.animate().alpha(0.0f).setDuration(200L).withEndAction(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda74
                    @Override // java.lang.Runnable
                    public final void run() {
                        viewFindViewById5.setVisibility(8);
                    }
                }).start();
            }
            View btnBackgroundMode = playerFragment.getBtnBackgroundMode();
            if (btnBackgroundMode != null) {
                btnBackgroundMode.setVisibility(8);
            }
            playerFragment.getInPlayerChannelRecyclerView$app_release().setVisibility(8);
            playerFragment.getChannelNameTextView$app_release().setVisibility(8);
            ImageButton btnRotate = playerFragment.getBtnRotate();
            if (btnRotate != null) {
                btnRotate.setVisibility(8);
            }
            View btnScale = playerFragment.getBtnScale();
            if (btnScale != null) {
                btnScale.setVisibility(8);
            }
            ImageButton btnBack = playerFragment.getBtnBack();
            if (btnBack != null) {
                btnBack.setVisibility(8);
            }
            ImageButton btnPlayerSettings = playerFragment.getBtnPlayerSettings();
            if (btnPlayerSettings != null) {
                btnPlayerSettings.setVisibility(8);
            }
            View btnQuality = playerFragment.getBtnQuality();
            if (btnQuality != null) {
                btnQuality.setVisibility(8);
            }
            ImageButton btnDlna = playerFragment.getBtnDlna();
            if (btnDlna != null) {
                btnDlna.setVisibility(8);
            }
            View btnEpg = playerFragment.getBtnEpg();
            if (btnEpg != null) {
                btnEpg.setVisibility(8);
            }
            View btnRadioAnimation = playerFragment.getBtnRadioAnimation();
            if (btnRadioAnimation != null) {
                btnRadioAnimation.setVisibility(8);
            }
            View btnSubtitle = playerFragment.getBtnSubtitle();
            if (btnSubtitle != null) {
                btnSubtitle.setVisibility(8);
            }
            View btnSpeed = playerFragment.getBtnSpeed();
            if (btnSpeed != null) {
                btnSpeed.setVisibility(8);
            }
            View btnStreamSource = playerFragment.getBtnStreamSource();
            if (btnStreamSource != null) {
                btnStreamSource.setVisibility(8);
            }
            playerFragment.getCastButtonContainer$app_release().setVisibility(4);
            LinearLayout epgOverlay = playerFragment.getEpgOverlay();
            if (epgOverlay != null) {
                epgOverlay.setVisibility(8);
            }
            View mediaInfoContainer2 = playerFragment.getMediaInfoContainer();
            if (mediaInfoContainer2 != null) {
                mediaInfoContainer2.setVisibility(8);
                return;
            }
            return;
        }
        boolean z2 = z || playerFragment.getIsEpgOverlayOpen();
        boolean z3 = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.getIsChannelListUserActive();
        int i = z2 ? 0 : 8;
        int i2 = ((z2 || z3) && !(playerFragment.getIsEpgOverlayOpen() && !VpnHelperKt.isTvDevice(context) && !PlayerSettingsManager.INSTANCE.isChannelListVertical(context) && playerFragment.getResources().getConfiguration().orientation == 2 && playerFragment.getResources().getDisplayMetrics().heightPixels < playerDp(playerFragment, 520))) ? 0 : 8;
        int i3 = (z2 && shouldShowQualityButton(playerFragment)) ? 0 : 8;
        boolean z4 = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.getInPlayerChannelRecyclerView$app_release().getVisibility() == 0;
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            playerFragment.getInPlayerChannelRecyclerView$app_release().setVisibility(i2);
            if (i2 == 0 && !z4) {
                PlayerFragmentChannelsKt.centerCurrentChannelInList(playerFragment, playerFragment.getCurrentChannelIndex());
            }
            View btnChannelList = playerFragment.getBtnChannelList();
            if (btnChannelList != null) {
                btnChannelList.setVisibility(i);
            }
            View view3 = playerFragment.getView();
            if (view3 != null && (viewFindViewById4 = view3.findViewById(R.id.btn_channel_list_layout_toggle)) != null) {
                viewFindViewById4.setVisibility(i);
            }
            View btnEpg2 = playerFragment.getBtnEpg();
            if (btnEpg2 != null) {
                btnEpg2.setVisibility((z2 && shouldShowEpgButton(playerFragment)) ? 0 : 8);
            }
        } else {
            playerFragment.getInPlayerChannelRecyclerView$app_release().setVisibility(8);
            View btnChannelList2 = playerFragment.getBtnChannelList();
            if (btnChannelList2 != null) {
                btnChannelList2.setVisibility(8);
            }
            View view4 = playerFragment.getView();
            if (view4 != null && (viewFindViewById = view4.findViewById(R.id.btn_channel_list_layout_toggle)) != null) {
                viewFindViewById.setVisibility(8);
            }
            View btnEpg3 = playerFragment.getBtnEpg();
            if (btnEpg3 != null) {
                btnEpg3.setVisibility(8);
            }
        }
        if (playerFragment.getIsRadioMode()) {
            View btnRadioAnimation2 = playerFragment.getBtnRadioAnimation();
            if (btnRadioAnimation2 != null) {
                btnRadioAnimation2.setVisibility(i);
            }
        } else {
            View btnRadioAnimation3 = playerFragment.getBtnRadioAnimation();
            if (btnRadioAnimation3 != null) {
                btnRadioAnimation3.setVisibility(8);
            }
        }
        if (z2) {
            updateOsdBadges(playerFragment);
            startMediaInfoSpeedUpdates(playerFragment);
            View osdTopContainer2 = playerFragment.getOsdTopContainer();
            if (osdTopContainer2 != null && osdTopContainer2.getVisibility() != 0) {
                osdTopContainer2.setAlpha(0.0f);
                osdTopContainer2.setVisibility(0);
                osdTopContainer2.animate().alpha(1.0f).setDuration(200L).start();
            }
            View osdBottomActionBar2 = playerFragment.getOsdBottomActionBar();
            if (osdBottomActionBar2 != null) {
                osdBottomActionBar2.setVisibility(0);
            }
            View view5 = playerFragment.getView();
            View viewFindViewById6 = view5 != null ? view5.findViewById(R.id.osd_bottom_container) : null;
            if (viewFindViewById6 != null && viewFindViewById6.getVisibility() != 0) {
                viewFindViewById6.setAlpha(0.0f);
                viewFindViewById6.setVisibility(0);
                viewFindViewById6.animate().alpha(1.0f).setDuration(200L).start();
            }
            boolean z5 = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && !PlayerSettingsManager.INSTANCE.isChannelListVertical(context) && playerFragment.getInPlayerChannelRecyclerView$app_release().getVisibility() == 0;
            View view6 = playerFragment.getView();
            if (view6 != null && (viewFindViewById3 = view6.findViewById(R.id.osd_program_info_row)) != null) {
                viewFindViewById3.setVisibility(z5 ? 8 : 0);
            }
            updateOsdProgramInfoForChannel(playerFragment, playerFragment.getCurrentChannel());
            Player player = playerFragment.getPlayerView$app_release().getPlayer();
            if (player != null && (view = playerFragment.getView()) != null && (textView = (TextView) view.findViewById(R.id.tv_player_play_pause_text)) != null) {
                textView.setText(player.isPlaying() ? "⏸ Duraklat" : "▶ Oynat");
            }
        } else {
            stopMediaInfoSpeedUpdates(playerFragment);
            final View osdTopContainer3 = playerFragment.getOsdTopContainer();
            if (osdTopContainer3 != null && osdTopContainer3.getVisibility() == 0) {
                osdTopContainer3.animate().alpha(0.0f).setDuration(200L).withEndAction(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda75
                    @Override // java.lang.Runnable
                    public final void run() {
                        osdTopContainer3.setVisibility(8);
                    }
                }).start();
            }
            View osdBottomActionBar3 = playerFragment.getOsdBottomActionBar();
            if (osdBottomActionBar3 != null) {
                osdBottomActionBar3.setVisibility(8);
            }
            View view7 = playerFragment.getView();
            if (view7 != null && (viewFindViewById2 = view7.findViewById(R.id.osd_bottom_container)) != null && viewFindViewById2.getVisibility() == 0) {
                viewFindViewById2.animate().alpha(0.0f).setDuration(200L).withEndAction(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda76
                    @Override // java.lang.Runnable
                    public final void run() {
                        viewFindViewById2.setVisibility(8);
                    }
                }).start();
            }
            if (!playerFragment.getIsNerdStatsVisibleManually() && (mediaInfoContainer = playerFragment.getMediaInfoContainer()) != null) {
                mediaInfoContainer.setVisibility(8);
            }
            LinearLayout epgOverlay2 = playerFragment.getEpgOverlay();
            if (epgOverlay2 != null) {
                epgOverlay2.setVisibility(8);
            }
        }
        boolean zIsTvDevice = VpnHelperKt.isTvDevice(context);
        ImageButton btnRotate2 = playerFragment.getBtnRotate();
        if (btnRotate2 != null) {
            btnRotate2.setVisibility((zIsTvDevice || !z2) ? 8 : 0);
        }
        ImageButton btnScreenLockTop = playerFragment.getBtnScreenLockTop();
        if (btnScreenLockTop != null) {
            btnScreenLockTop.setVisibility((zIsTvDevice || playerFragment.getIsScreenLocked() || !z2) ? 8 : 0);
        }
        View btnQuality2 = playerFragment.getBtnQuality();
        if (btnQuality2 != null) {
            btnQuality2.setVisibility(i3);
        }
        int i4 = (z2 && shouldShowStreamSourceButton(playerFragment)) ? 0 : 8;
        View btnStreamSource2 = playerFragment.getBtnStreamSource();
        if (btnStreamSource2 != null) {
            btnStreamSource2.setVisibility(i4);
        }
        if (i4 == 0) {
            updateStreamSourceButtonUI(playerFragment);
        }
        ImageButton btnPlayerSettings2 = playerFragment.getBtnPlayerSettings();
        if (btnPlayerSettings2 != null) {
            btnPlayerSettings2.setVisibility(i);
        }
        ImageButton btnBack2 = playerFragment.getBtnBack();
        if (btnBack2 != null) {
            btnBack2.setVisibility(i);
        }
        View btnScale2 = playerFragment.getBtnScale();
        if (btnScale2 != null) {
            btnScale2.setVisibility(i);
        }
        View btnAudio = playerFragment.getBtnAudio();
        if (btnAudio != null) {
            btnAudio.setVisibility(i);
        }
        View btnSubtitle2 = playerFragment.getBtnSubtitle();
        if (btnSubtitle2 != null) {
            btnSubtitle2.setVisibility(i);
        }
        int i5 = (!z2 || playerFragment.getIsRadioMode()) ? 8 : 0;
        View btnSpeed2 = playerFragment.getBtnSpeed();
        if (btnSpeed2 != null) {
            btnSpeed2.setVisibility(i5);
        }
        if (i5 == 0) {
            updateSpeedButtonUI(playerFragment);
        }
        View btnNerdStats = playerFragment.getBtnNerdStats();
        if (btnNerdStats != null) {
            btnNerdStats.setVisibility(i);
        }
        if (playerFragment.getIsNerdStatsVisibleManually() && z2 && !playerFragment.getIsScreenLocked()) {
            View mediaInfoContainer3 = playerFragment.getMediaInfoContainer();
            if (mediaInfoContainer3 != null) {
                mediaInfoContainer3.setVisibility(0);
            }
            updateMediaInfoOverlay(playerFragment);
            return;
        }
        View mediaInfoContainer4 = playerFragment.getMediaInfoContainer();
        if (mediaInfoContainer4 != null) {
            mediaInfoContainer4.setVisibility(8);
        }
    }

    public static final void toggleBackgroundMode(PlayerFragment playerFragment) {
        int i;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        MainActivity mainActivity$app_release = playerFragment.getMainActivity$app_release();
        if (mainActivity$app_release == null) {
            return;
        }
        PlayerBackgroundMode playerBackgroundMode = MainActivityPictureInPictureKt.togglePlayerBackgroundMode(mainActivity$app_release);
        updateBackgroundModeButton(playerFragment);
        int i2 = WhenMappings.$EnumSwitchMapping$0[playerBackgroundMode.ordinal()];
        if (i2 == 1) {
            i = R.string.toast_background_mode_auto_pip;
        } else {
            if (i2 != 2) {
                throw new NoWhenBranchMatchedException();
            }
            i = R.string.toast_background_mode_audio_only;
        }
        Toast.makeText(playerFragment.requireContext(), playerFragment.getString(i), 0).show();
    }

    public static final void updateBackgroundModeButton(PlayerFragment playerFragment) {
        View btnBackgroundMode;
        String string;
        String string2;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        MainActivity mainActivity$app_release = playerFragment.getMainActivity$app_release();
        if (mainActivity$app_release == null || (btnBackgroundMode = playerFragment.getBtnBackgroundMode()) == null) {
            return;
        }
        btnBackgroundMode.setVisibility(8);
        TextView textView = btnBackgroundMode instanceof TextView ? (TextView) btnBackgroundMode : null;
        if (textView != null) {
            int i = WhenMappings.$EnumSwitchMapping$0[mainActivity$app_release.getPlayerBackgroundMode().ordinal()];
            if (i == 1) {
                string2 = ((TextView) btnBackgroundMode).getContext().getString(R.string.player_background_button_pip);
            } else {
                if (i != 2) {
                    throw new NoWhenBranchMatchedException();
                }
                string2 = ((TextView) btnBackgroundMode).getContext().getString(R.string.player_background_button_audio);
            }
            textView.setText(string2);
        }
        int i2 = WhenMappings.$EnumSwitchMapping$0[mainActivity$app_release.getPlayerBackgroundMode().ordinal()];
        if (i2 == 1) {
            string = btnBackgroundMode.getContext().getString(R.string.player_background_mode_auto_pip);
        } else {
            if (i2 != 2) {
                throw new NoWhenBranchMatchedException();
            }
            string = btnBackgroundMode.getContext().getString(R.string.player_background_mode_audio_only);
        }
        btnBackgroundMode.setContentDescription(string);
        btnBackgroundMode.setTooltipText(btnBackgroundMode.getContentDescription());
        btnBackgroundMode.setAlpha(mainActivity$app_release.getPlayerBackgroundMode() == PlayerBackgroundMode.AUDIO_ONLY ? 1.0f : 0.82f);
    }

    public static final void showPlaybackOptionsDialog(final PlayerFragment playerFragment) {
        String string;
        String string2;
        String string3;
        String string4;
        int size;
        List<ChannelStreamSource> listAllStreamSources;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final ArrayList arrayList = new ArrayList();
        final Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        MainActivity mainActivity$app_release = playerFragment.getMainActivity$app_release();
        if (shouldShowStreamSourceButton(playerFragment)) {
            if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
                Channel currentChannel = playerFragment.getCurrentChannel();
                size = (currentChannel == null || (listAllStreamSources = MainActivityKt.allStreamSources(currentChannel)) == null) ? 0 : listAllStreamSources.size();
            } else {
                size = playerFragment.getVodAvailableSources$app_release().size();
            }
            arrayList.add(TuplesKt.to("📡 Yayın Kaynağı Seç (" + size + " Kaynak)", new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda15
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$0(playerFragment);
                }
            }));
        }
        if (canShowCastAction(playerFragment)) {
            String string5 = playerFragment.getString(R.string.ui_cast);
            Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
            arrayList.add(TuplesKt.to(string5, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda39
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$1(playerFragment);
                }
            }));
        }
        if (canShowDlnaAction(playerFragment)) {
            String string6 = playerFragment.getString(R.string.ui_dlna);
            Intrinsics.checkNotNullExpressionValue(string6, "getString(...)");
            arrayList.add(TuplesKt.to(string6, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda40
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$2(playerFragment);
                }
            }));
        }
        if (!VpnHelperKt.isTvDevice(context) && shouldShowBackgroundModeButton(playerFragment)) {
            PlayerBackgroundMode playerBackgroundMode = mainActivity$app_release != null ? mainActivity$app_release.getPlayerBackgroundMode() : null;
            if ((playerBackgroundMode == null ? -1 : WhenMappings.$EnumSwitchMapping$0[playerBackgroundMode.ordinal()]) == 2) {
                string4 = playerFragment.getString(R.string.player_background_mode_audio_only);
            } else {
                string4 = playerFragment.getString(R.string.player_background_mode_auto_pip);
            }
            Intrinsics.checkNotNull(string4);
            arrayList.add(TuplesKt.to(string4, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda41
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$3(playerFragment);
                }
            }));
        }
        if (!playerFragment.getIsRadioMode()) {
            arrayList.add(TuplesKt.to("✨ Güneş Vision Pro Stüdyosu (Çim / Sinema HDR / Canlı Perde)", new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda42
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$4(playerFragment);
                }
            }));
        }
        ArrayList arrayList2 = arrayList;
        String string7 = playerFragment.getString(R.string.player_playback_menu_settings);
        Intrinsics.checkNotNullExpressionValue(string7, "getString(...)");
        arrayList2.add(TuplesKt.to(string7, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda43
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$5(playerFragment);
            }
        }));
        int currentScaleMode = playerFragment.getCurrentScaleMode();
        if (currentScaleMode == -1) {
            string = playerFragment.getString(R.string.player_scale_mode_label_auto);
        } else if (currentScaleMode == 3) {
            string = playerFragment.getString(R.string.player_scale_mode_label_fill);
        } else if (currentScaleMode == 4) {
            string = playerFragment.getString(R.string.player_scale_mode_label_zoom);
        } else {
            string = playerFragment.getString(R.string.player_scale_mode_label_fit);
        }
        Intrinsics.checkNotNull(string);
        arrayList2.add(TuplesKt.to(playerFragment.getString(R.string.player_setting_scale_mode) + ": " + string, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda44
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$6(playerFragment);
            }
        }));
        if (!playerFragment.getIsRadioMode()) {
            String string8 = playerFragment.getString(R.string.player_playback_speed_option, formatSpeedLabel(playerFragment.getCurrentPlaybackSpeed()));
            Intrinsics.checkNotNullExpressionValue(string8, "getString(...)");
            arrayList2.add(TuplesKt.to(string8, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda45
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$7(playerFragment);
                }
            }));
        }
        final boolean zIsGesturesEnabled = PlayerSettingsManager.INSTANCE.isGesturesEnabled(context);
        if (zIsGesturesEnabled) {
            string2 = playerFragment.getString(R.string.player_setting_gestures_disable);
        } else {
            string2 = playerFragment.getString(R.string.player_setting_gestures_enable);
        }
        Intrinsics.checkNotNull(string2);
        arrayList2.add(TuplesKt.to(string2, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda46
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$8(context, zIsGesturesEnabled, playerFragment);
            }
        }));
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            String string9 = playerFragment.getString(R.string.player_setting_channel_list_layout);
            Intrinsics.checkNotNullExpressionValue(string9, "getString(...)");
            arrayList2.add(TuplesKt.to(string9, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda47
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$9(playerFragment);
                }
            }));
        }
        final boolean zIsMediaInfoEnabled = PlayerSettingsManager.INSTANCE.isMediaInfoEnabled(context);
        if (zIsMediaInfoEnabled) {
            string3 = playerFragment.getString(R.string.player_media_info_card_on);
        } else {
            string3 = playerFragment.getString(R.string.player_media_info_card_off);
        }
        Intrinsics.checkNotNull(string3);
        arrayList2.add(TuplesKt.to(string3, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda26
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$10(zIsMediaInfoEnabled, context, playerFragment);
            }
        }));
        AlertDialog.Builder title = new AlertDialog.Builder(playerFragment.requireContext()).setTitle(R.string.player_playback_menu_title);
        ArrayList arrayList3 = arrayList;
        ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList3, 10));
        Iterator it = arrayList3.iterator();
        while (it.hasNext()) {
            arrayList4.add((String) ((Pair) it.next()).getFirst());
        }
        title.setItems((CharSequence[]) arrayList4.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda37
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                PlayerFragmentUIKt.showPlaybackOptionsDialog$lambda$12(arrayList, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$0(PlayerFragment playerFragment) {
        showStreamSourceSelectionDialog(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$1(PlayerFragment playerFragment) {
        if (!playerFragment.getCastButtonPlayer$app_release().performClick()) {
            String string = playerFragment.getString(R.string.toast_cast_menu_unavailable);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            PlayerFragmentPlaybackStateKt.showErrorToast(playerFragment, string);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$2(PlayerFragment playerFragment) {
        PlayerFragmentDlnaKt.showDlnaDeviceDialog(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$3(PlayerFragment playerFragment) {
        toggleBackgroundMode(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$4(PlayerFragment playerFragment) {
        openVisionProStudioDrawer(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$5(PlayerFragment playerFragment) {
        showPlayerSettingsDialog(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$6(PlayerFragment playerFragment) {
        showScaleModePickerDialog(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$7(PlayerFragment playerFragment) {
        showPlaybackSpeedDialog(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$8(Context context, boolean z, PlayerFragment playerFragment) {
        PlayerSettingsManager.INSTANCE.setBoolean(context, PlayerSettingsManager.KEY_GESTURES_ENABLED, !z);
        Toast.makeText(context, playerFragment.getString(!z ? R.string.toast_gestures_enabled : R.string.toast_gestures_disabled), 0).show();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$9(PlayerFragment playerFragment) {
        showChannelListLayoutPickerDialog(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlaybackOptionsDialog$lambda$10(boolean z, Context context, PlayerFragment playerFragment) {
        PlayerSettingsManager.INSTANCE.setBoolean(context, PlayerSettingsManager.KEY_SHOW_MEDIA_INFO, !z);
        updateOverlayVisibility(playerFragment, playerFragment.getIsControllerVisible());
        String string = playerFragment.getString(!z ? R.string.player_media_info_card_enabled : R.string.player_media_info_card_disabled);
        Intrinsics.checkNotNull(string);
        Toast.makeText(context, string, 0).show();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPlaybackOptionsDialog$lambda$12(List list, DialogInterface dialogInterface, int i) {
        Function0 function0;
        dialogInterface.dismiss();
        Pair pair = (Pair) CollectionsKt.getOrNull(list, i);
        if (pair == null || (function0 = (Function0) pair.getSecond()) == null) {
            return;
        }
        function0.invoke();
    }

    private static final boolean shouldShowBackgroundModeButton(PlayerFragment playerFragment) {
        Context context;
        MainActivity mainActivity$app_release = playerFragment.getMainActivity$app_release();
        return (mainActivity$app_release == null || (context = playerFragment.getContext()) == null || playerFragment.getIsInPictureInPictureModeCompat() || playerFragment.getIsRadioMode() || Intrinsics.areEqual(playerFragment.getPlaybackMode(), "iframe") || VpnHelperKt.isTvDevice(context) || !MainActivityPictureInPictureKt.supportsPictureInPictureMode(mainActivity$app_release)) ? false : true;
    }

    private static final boolean canShowCastAction(PlayerFragment playerFragment) {
        Context context = playerFragment.getContext();
        return (context == null || VpnHelperKt.isTvDevice(context) || playerFragment.getCastContext() == null || playerFragment.getCastButtonContainer$app_release().getVisibility() == 8) ? false : true;
    }

    private static final boolean canShowDlnaAction(PlayerFragment playerFragment) {
        Context context = playerFragment.getContext();
        return (context == null || VpnHelperKt.isTvDevice(context) || playerFragment.getDlnaController() == null) ? false : true;
    }

    public static final void setupControllerVisibilityListener(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        PlayerControlView.VisibilityListener visibilityListener = new PlayerControlView.VisibilityListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda67
            @Override // androidx.media3.ui.PlayerControlView.VisibilityListener
            public final void onVisibilityChange(int i) {
                PlayerFragmentUIKt.setupControllerVisibilityListener$lambda$0(playerFragment, i);
            }
        };
        playerFragment.getPlayerView$app_release().setControllerVisibilityListener(visibilityListener);
        playerFragment.getAnimationPlayerView$app_release().setControllerVisibilityListener(visibilityListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupControllerVisibilityListener$lambda$0(final PlayerFragment playerFragment, int i) {
        ViewGroup viewGroup;
        playerFragment.setControllerVisible$app_release(i == 0);
        if (!playerFragment.getIsControllerVisible() && playerFragment.getIsChannelListUserActive()) {
            View view = playerFragment.getView();
            if (view != null) {
                view.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda38
                    @Override // java.lang.Runnable
                    public final void run() {
                        PlayerFragmentUIKt.setupControllerVisibilityListener$lambda$0$0(playerFragment);
                    }
                });
                return;
            }
            return;
        }
        updateOverlayVisibility(playerFragment, playerFragment.getIsControllerVisible());
        if (playerFragment.getIsEpgOverlayOpen() && !playerFragment.getIsControllerVisible()) {
            playerFragment.getPlayerView$app_release().showController();
            playerFragment.getAnimationPlayerView$app_release().showController();
            updateOverlayVisibility(playerFragment, true);
        }
        if (playerFragment.getIsControllerVisible()) {
            View view2 = playerFragment.getView();
            viewGroup = view2 instanceof ViewGroup ? (ViewGroup) view2 : null;
            if (viewGroup != null) {
                viewGroup.setDescendantFocusability(262144);
            }
            hideExoNativeButtons(playerFragment);
            PlayerFragmentNextEpisodeKt.startNextEpisodePreviewMonitor(playerFragment);
            postFocusPlayPause(playerFragment);
            return;
        }
        if (isAnyStudioDrawerOpen(playerFragment)) {
            View view3 = playerFragment.getView();
            viewGroup = view3 instanceof ViewGroup ? (ViewGroup) view3 : null;
            if (viewGroup != null) {
                viewGroup.setDescendantFocusability(262144);
            }
            ensureActiveStudioDrawerFocus(playerFragment);
        } else {
            View view4 = playerFragment.getView();
            if (view4 != null) {
                if (view4 instanceof ViewGroup) {
                    ((ViewGroup) view4).setDescendantFocusability(393216);
                }
                View viewFindFocus = view4.findFocus();
                if (viewFindFocus != null) {
                    viewFindFocus.clearFocus();
                }
                view4.requestFocus();
            }
        }
        PlayerFragmentNextEpisodeKt.stopNextEpisodePreviewMonitor(playerFragment);
        PlayerFragmentNextEpisodeKt.hideNextEpisodePreviewOverlay(playerFragment);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupControllerVisibilityListener$lambda$0$0(PlayerFragment playerFragment) {
        if (playerFragment.getIsChannelListUserActive() && playerFragment.isAdded() && playerFragment.getView() != null) {
            holdControllerOpenForChannelList(playerFragment);
            playerFragment.setControllerVisible$app_release(true);
            updateOverlayVisibility(playerFragment, true);
            Context context = playerFragment.getContext();
            if (context == null || !VpnHelperKt.isTvDevice(context)) {
                return;
            }
            restoreChannelListFocusIfNeeded(playerFragment);
        }
    }

    public static final void setChannelNameWithEffect(PlayerFragment playerFragment, String channelName) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(channelName, "channelName");
        playerFragment.getChannelNameTextView$app_release().setText(channelName);
        TextView channelNameTextView$app_release = playerFragment.getChannelNameTextView$app_release();
        AppColors appColors = AppColors.INSTANCE;
        Context context = playerFragment.getChannelNameTextView$app_release().getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        channelNameTextView$app_release.setTextColor(appColors.text(context));
    }

    public static /* synthetic */ void showZapOverlay$default(PlayerFragment playerFragment, Channel channel, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        showZapOverlay(playerFragment, channel, z);
    }

    public static final void showZapOverlay(final PlayerFragment playerFragment, Channel channel, boolean z) {
        String currentEpg;
        Sequence<String> sequenceLineSequence;
        String str;
        String currentChannelName;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context != null && playerFragment.isAdded()) {
            if (VpnHelperKt.isTvDevice(context) || z) {
                if (channel == null) {
                    channel = playerFragment.getCurrentChannel();
                }
                TextView zapChannelNameView = playerFragment.getZapChannelNameView();
                if (zapChannelNameView != null) {
                    if ((channel == null || (currentChannelName = channel.getName()) == null) && (currentChannelName = playerFragment.getCurrentChannelName()) == null) {
                        currentChannelName = "";
                    }
                    zapChannelNameView.setText(currentChannelName);
                }
                String string = (channel == null || (currentEpg = channel.getCurrentEpg()) == null || (sequenceLineSequence = StringsKt.lineSequence(currentEpg)) == null || (str = (String) SequencesKt.firstOrNull(sequenceLineSequence)) == null) ? null : StringsKt.trim((CharSequence) str).toString();
                if (string != null && !StringsKt.isBlank(string)) {
                    TextView zapChannelEpgView = playerFragment.getZapChannelEpgView();
                    if (zapChannelEpgView != null) {
                        zapChannelEpgView.setText(string);
                    }
                    TextView zapChannelEpgView2 = playerFragment.getZapChannelEpgView();
                    if (zapChannelEpgView2 != null) {
                        zapChannelEpgView2.setVisibility(0);
                    }
                } else {
                    TextView zapChannelEpgView3 = playerFragment.getZapChannelEpgView();
                    if (zapChannelEpgView3 != null) {
                        zapChannelEpgView3.setVisibility(8);
                    }
                }
                ImageView zapChannelLogoView = playerFragment.getZapChannelLogoView();
                if (zapChannelLogoView != null) {
                    Glide.with(playerFragment).load(channel != null ? channel.getLogo() : null).override(160, 160).diskCacheStrategy(DiskCacheStrategy.ALL).placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo).into(zapChannelLogoView);
                }
                Runnable zapBannerAutoHideRunnable = playerFragment.getZapBannerAutoHideRunnable();
                if (zapBannerAutoHideRunnable != null) {
                    playerFragment.getPlaybackUpdateHandler().removeCallbacks(zapBannerAutoHideRunnable);
                }
                View zapOverlay = playerFragment.getZapOverlay();
                if (zapOverlay != null && (zapOverlay.getVisibility() != 0 || zapOverlay.getAlpha() < 0.9f)) {
                    zapOverlay.setAlpha(0.0f);
                    zapOverlay.setVisibility(0);
                    zapOverlay.animate().alpha(1.0f).translationY(0.0f).setDuration(150L).start();
                }
                Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda36
                    @Override // java.lang.Runnable
                    public final void run() {
                        PlayerFragmentUIKt.showZapOverlay$lambda$2(playerFragment);
                    }
                };
                playerFragment.setZapBannerAutoHideRunnable$app_release(runnable);
                playerFragment.getPlaybackUpdateHandler().postDelayed(runnable, 2800L);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showZapOverlay$lambda$2(final PlayerFragment playerFragment) {
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        ViewPropertyAnimator viewPropertyAnimatorAlpha;
        ViewPropertyAnimator duration;
        ViewPropertyAnimator viewPropertyAnimatorWithEndAction;
        View zapOverlay = playerFragment.getZapOverlay();
        if (zapOverlay == null || (viewPropertyAnimatorAnimate = zapOverlay.animate()) == null || (viewPropertyAnimatorAlpha = viewPropertyAnimatorAnimate.alpha(0.0f)) == null || (duration = viewPropertyAnimatorAlpha.setDuration(250L)) == null || (viewPropertyAnimatorWithEndAction = duration.withEndAction(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda77
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.showZapOverlay$lambda$2$0(playerFragment);
            }
        })) == null) {
            return;
        }
        viewPropertyAnimatorWithEndAction.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showZapOverlay$lambda$2$0(PlayerFragment playerFragment) {
        View zapOverlay = playerFragment.getZapOverlay();
        if (zapOverlay != null) {
            zapOverlay.setVisibility(8);
        }
    }

    public static final void hideZapOverlay(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable zapBannerAutoHideRunnable = playerFragment.getZapBannerAutoHideRunnable();
        if (zapBannerAutoHideRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(zapBannerAutoHideRunnable);
        }
        playerFragment.setZapBannerAutoHideRunnable$app_release(null);
        View zapOverlay = playerFragment.getZapOverlay();
        if (zapOverlay != null) {
            zapOverlay.setVisibility(8);
        }
    }

    public static final void setupClickListeners(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        ImageButton btnRotate = playerFragment.getBtnRotate();
        if (btnRotate != null) {
            btnRotate.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda78
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PlayerFragmentGestureKt.toggleScreenOrientation(playerFragment);
                }
            });
        }
        View btnScale = playerFragment.getBtnScale();
        if (btnScale != null) {
            btnScale.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda79
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PlayerFragmentGestureKt.changeScaleMode(playerFragment);
                }
            });
        }
        ImageButton btnBack = playerFragment.getBtnBack();
        if (btnBack != null) {
            btnBack.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda80
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PlayerFragmentUIKt.setupClickListeners$lambda$2(playerFragment, playerFragment, view);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupClickListeners$lambda$2(PlayerFragment playerFragment, PlayerFragment playerFragment2, View view) {
        PlayerFragmentNextEpisodeKt.cancelNextEpisodeCountdown(playerFragment);
        if (playerFragment.getVodStreamId() != null || playerFragment.getWebItemId() != null) {
            PlayerFragmentPlaybackStateKt.saveCurrentPlaybackState(playerFragment);
        }
        if (playerFragment.getParentFragmentManager().getBackStackEntryCount() > 0) {
            playerFragment.getParentFragmentManager().popBackStack();
        } else {
            playerFragment.getParentFragmentManager().beginTransaction().remove(playerFragment2).commitAllowingStateLoss();
        }
    }

    /* JADX WARN: Code duplicated, block: B:147:0x023b  */
    public static final void updateOsdBadges(PlayerFragment playerFragment) {
        String string;
        Context context;
        String string2;
        String str;
        String quality;
        String string3;
        String name;
        String str2;
        String label;
        String string4;
        StringBuilder sb;
        String str3;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        String str4 = null;
        ExoPlayer player$app_release = playerFragment.isPlayerInitialized$app_release() ? playerFragment.getPlayer$app_release() : null;
        Format videoFormat = player$app_release != null ? player$app_release.getVideoFormat() : null;
        int i = videoFormat != null ? videoFormat.width : 0;
        int i2 = videoFormat != null ? videoFormat.height : 0;
        boolean z = GunesVisionProEngine.INSTANCE.getResolvedEffectivePreset() != GunesVisionProEngine.Preset.OFF;
        if (i >= 3800 || i2 >= 2100) {
            string = z ? "4K UHD ✨" : "4K UHD";
        } else if (i >= 1900 || i2 >= 1000) {
            string = z ? "1080p Pro ✨" : "1080p FHD";
        } else if (i >= 1200 || i2 >= 700) {
            string = z ? "720p Pro ✨" : "720p HD";
        } else if (i2 > 0) {
            if (z) {
                sb = new StringBuilder();
                sb.append(i2);
                str3 = "p Pro ✨";
            } else {
                sb = new StringBuilder();
                sb.append(i2);
                str3 = "p";
            }
            sb.append(str3);
            string = sb.toString();
        } else {
            string = "1080p HEVC";
        }
        TextView badgeResolution = playerFragment.getBadgeResolution();
        if (badgeResolution != null) {
            badgeResolution.setText(string);
            badgeResolution.setVisibility(0);
        }
        TextView badgeAudio = playerFragment.getBadgeAudio();
        if (badgeAudio != null) {
            Format audioFormat = player$app_release != null ? player$app_release.getAudioFormat() : null;
            badgeAudio.setText("TR AAC ".concat((audioFormat != null ? audioFormat.channelCount : 2) >= 6 ? "5.1" : "2.0"));
            badgeAudio.setVisibility(0);
        }
        TextView badgeStreamMode = playerFragment.getBadgeStreamMode();
        if (badgeStreamMode != null) {
            badgeStreamMode.setText(Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") ? playerFragment.getString(R.string.player_badge_live) : "VOD");
            badgeStreamMode.setVisibility(0);
        }
        TextView badgeStreamSource = playerFragment.getBadgeStreamSource();
        if (badgeStreamSource != null) {
            Channel currentChannel = playerFragment.getCurrentChannel();
            List<ChannelStreamSource> listAllStreamSources = currentChannel != null ? MainActivityKt.allStreamSources(currentChannel) : null;
            if (listAllStreamSources == null) {
                listAllStreamSources = CollectionsKt.emptyList();
            }
            String str5 = "";
            if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && listAllStreamSources.size() > 1) {
                String playUrl = playerFragment.getPlayUrl();
                String string5 = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
                str5 = string5 != null ? string5 : "";
                Iterator<ChannelStreamSource> it = listAllStreamSources.iterator();
                int i3 = 0;
                while (true) {
                    if (!it.hasNext()) {
                        i3 = -1;
                        break;
                    } else if (Intrinsics.areEqual(StringsKt.trim((CharSequence) it.next().getUrl()).toString(), str5)) {
                        break;
                    } else {
                        i3++;
                    }
                }
                Integer numValueOf = Integer.valueOf(i3);
                if (!(numValueOf.intValue() >= 0)) {
                    numValueOf = null;
                }
                int iIntValue = numValueOf != null ? numValueOf.intValue() : 0;
                int size = listAllStreamSources.size();
                ChannelStreamSource channelStreamSource = (ChannelStreamSource) CollectionsKt.getOrNull(listAllStreamSources, iIntValue);
                if (channelStreamSource != null && (label = channelStreamSource.getLabel()) != null && (string4 = StringsKt.trim((CharSequence) label).toString()) != null) {
                    if (string4.length() > 0) {
                        str4 = string4;
                    }
                }
                if (str4 != null && !StringsKt.equals(str4, "Ana Yayın", true) && !StringsKt.startsWith(str4, "Yedek", true)) {
                    str2 = "📡 K" + (iIntValue + 1) + ": " + str4;
                } else {
                    str2 = "📡 Kaynak " + (iIntValue + 1) + "/" + size;
                }
                badgeStreamSource.setText(str2);
                badgeStreamSource.setVisibility(0);
            } else if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.getVodAvailableSources$app_release().size() > 1) {
                int size2 = playerFragment.getVodAvailableSources$app_release().size();
                int iCoerceIn = RangesKt.coerceIn(playerFragment.getCurrentVodSourceIndex(), 0, RangesKt.coerceAtLeast(size2 - 1, 0));
                MHubEngine.MHubSourceItem mHubSourceItem = (MHubEngine.MHubSourceItem) CollectionsKt.getOrNull(playerFragment.getVodAvailableSources$app_release(), iCoerceIn);
                if (mHubSourceItem == null || (name = mHubSourceItem.getName()) == null || (string2 = StringsKt.trim((CharSequence) name).toString()) == null) {
                    string2 = null;
                } else {
                    if (!(string2.length() > 0)) {
                        string2 = null;
                    }
                }
                if (mHubSourceItem != null && (quality = mHubSourceItem.getQuality()) != null && (string3 = StringsKt.trim((CharSequence) quality).toString()) != null) {
                    str4 = string3.length() > 0 ? string3 : null;
                    if (str4 != null) {
                        String str6 = " " + str4;
                        if (str6 != null) {
                            str5 = str6;
                        }
                    }
                }
                if (string2 != null) {
                    str = "📡 K" + (iCoerceIn + 1) + ": " + string2 + str5;
                } else {
                    str = "📡 Kaynak " + (iCoerceIn + 1) + "/" + size2;
                }
                badgeStreamSource.setText(str);
                badgeStreamSource.setVisibility(0);
            } else {
                badgeStreamSource.setVisibility(8);
            }
        }
        TextView badgeNetwork = playerFragment.getBadgeNetwork();
        if (badgeNetwork != null && (context = playerFragment.getContext()) != null) {
            if (VpnHelperKt.isVpnActivatedInPrefs(context) && VpnHelperKt.getVpnControlAvailability(context) == VpnControlAvailability.READY) {
                badgeNetwork.setText("🛡️ DNS Açık");
                badgeNetwork.setTextColor(Color.parseColor("#4ADE80"));
            } else {
                badgeNetwork.setText("🛡️ DNS Kapalı");
                badgeNetwork.setTextColor(Color.parseColor("#9CA3AF"));
            }
            badgeNetwork.setVisibility(0);
        }
        TextView tvOsdClock = playerFragment.getTvOsdClock();
        if (tvOsdClock != null) {
            tvOsdClock.setText(new SimpleDateFormat("HH:mm", Locale.getDefault()).format(new Date()));
            tvOsdClock.setVisibility(0);
        }
    }

    public static final void setupActionChipsFocusAnimation(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View[] viewArr = new View[21];
        View view = playerFragment.getView();
        viewArr[0] = view != null ? view.findViewById(R.id.btn_player_play_pause) : null;
        viewArr[1] = playerFragment.getBtnEpg();
        viewArr[2] = playerFragment.getBtnQuality();
        viewArr[3] = playerFragment.getBtnSubtitle();
        viewArr[4] = playerFragment.getBtnVisionPro();
        viewArr[5] = playerFragment.getBtnAudio();
        viewArr[6] = playerFragment.getBtnSpeed();
        viewArr[7] = playerFragment.getBtnScale();
        View view2 = playerFragment.getView();
        viewArr[8] = view2 != null ? view2.findViewById(R.id.btn_pip_action) : null;
        viewArr[9] = playerFragment.getBtnBackgroundMode();
        viewArr[10] = playerFragment.getBtnChannelList();
        View view3 = playerFragment.getView();
        viewArr[11] = view3 != null ? view3.findViewById(R.id.btn_channel_list_layout_toggle) : null;
        viewArr[12] = playerFragment.getBtnStreamSource();
        viewArr[13] = playerFragment.getBtnNerdStats();
        viewArr[14] = playerFragment.getBtnRadioAnimation();
        viewArr[15] = playerFragment.getBtnBack();
        viewArr[16] = playerFragment.getBtnPlayerSettings();
        viewArr[17] = playerFragment.getBtnRotate();
        viewArr[18] = playerFragment.getBtnDlna();
        viewArr[19] = playerFragment.getBtnScreenLockTop();
        viewArr[20] = playerFragment.getCastButtonContainer$app_release();
        for (View view4 : CollectionsKt.listOfNotNull((Object[]) viewArr)) {
            view4.setFocusable(true);
            view4.setFocusableInTouchMode(false);
            view4.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda95
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view5, boolean z) {
                    PlayerFragmentUIKt.setupActionChipsFocusAnimation$lambda$0$0(playerFragment, view5, z);
                }
            });
        }
        for (View view5 : CollectionsKt.listOfNotNull((Object[]) new View[]{playerFragment.getPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_play_pause), playerFragment.getPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_play), playerFragment.getPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_pause), playerFragment.getPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_prev), playerFragment.getPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_next), playerFragment.getPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_rew), playerFragment.getPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_ffwd), playerFragment.getPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_progress), playerFragment.getAnimationPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_play_pause), playerFragment.getAnimationPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_play), playerFragment.getAnimationPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_pause), playerFragment.getAnimationPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_progress)})) {
            final View.OnFocusChangeListener onFocusChangeListener = view5.getOnFocusChangeListener();
            view5.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda96
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view6, boolean z) {
                    PlayerFragmentUIKt.setupActionChipsFocusAnimation$lambda$1$0(onFocusChangeListener, playerFragment, view6, z);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupActionChipsFocusAnimation$lambda$0$0(PlayerFragment playerFragment, View view, boolean z) {
        if (z) {
            view.animate().scaleX(1.08f).scaleY(1.08f).setDuration(150L).start();
            if (playerFragment.getIsControllerVisible()) {
                resetControllerTimeout(playerFragment);
                return;
            }
            return;
        }
        view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupActionChipsFocusAnimation$lambda$1$0(View.OnFocusChangeListener onFocusChangeListener, PlayerFragment playerFragment, View view, boolean z) {
        if (onFocusChangeListener != null) {
            onFocusChangeListener.onFocusChange(view, z);
        }
        if (z && playerFragment.getIsControllerVisible()) {
            resetControllerTimeout(playerFragment);
        }
    }

    public static final void resetControllerTimeout(PlayerFragment playerFragment) {
        Context context;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getIsControllerVisible() && (context = playerFragment.getContext()) != null) {
            int i = VpnHelperKt.isTvDevice(context) ? 6000 : 5000;
            if (playerFragment.getIsChannelListUserActive()) {
                playerFragment.getPlayerView$app_release().setControllerShowTimeoutMs(0);
                playerFragment.getAnimationPlayerView$app_release().setControllerShowTimeoutMs(0);
                scheduleChannelListAutoHide(playerFragment);
                return;
            }
            Runnable channelListAutoHideRunnable = playerFragment.getChannelListAutoHideRunnable();
            if (channelListAutoHideRunnable != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(channelListAutoHideRunnable);
            }
            playerFragment.setChannelListAutoHideRunnable$app_release(null);
            playerFragment.getPlayerView$app_release().setControllerShowTimeoutMs(i);
            playerFragment.getAnimationPlayerView$app_release().setControllerShowTimeoutMs(i);
            if (playerFragment.getIsRadioMode()) {
                playerFragment.getAnimationPlayerView$app_release().showController();
            } else {
                playerFragment.getPlayerView$app_release().showController();
            }
        }
    }

    public static final void showAudioTrackSelectionDialog(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context != null && playerFragment.isPlayerInitialized$app_release()) {
            TrackSelectionDialogBuilder trackSelectionDialogBuilder = new TrackSelectionDialogBuilder(context, playerFragment.getString(R.string.player_dialog_audio_track_title), trackSelectionPlayer(playerFragment), 1);
            trackSelectionDialogBuilder.setShowDisableOption(false);
            trackSelectionDialogBuilder.setAllowAdaptiveSelections(false);
            trackSelectionDialogBuilder.setAllowMultipleOverrides(false);
            trackSelectionDialogBuilder.build().show();
        }
    }

    public static final void toggleInPlayerChannelList(PlayerFragment playerFragment) {
        View viewFindViewById;
        View viewFindViewById2;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        RecyclerView inPlayerChannelRecyclerView$app_release = playerFragment.getInPlayerChannelRecyclerView$app_release();
        if (inPlayerChannelRecyclerView$app_release.getVisibility() == 0) {
            inPlayerChannelRecyclerView$app_release.setVisibility(8);
            playerFragment.setChannelListUserActive$app_release(false);
            View view = playerFragment.getView();
            if (view != null && (viewFindViewById2 = view.findViewById(R.id.osd_program_info_row)) != null) {
                viewFindViewById2.setVisibility(0);
            }
            restoreDefaultControllerTimeout(playerFragment);
            return;
        }
        if (playerFragment.getChannelList$app_release().isEmpty() || (playerFragment.isChannelListAdapterInitialized() && playerFragment.getChannelListAdapter$app_release().getItemCount() == 0)) {
            FragmentActivity activity = playerFragment.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
            List<Channel> channelList = playerViewModel != null ? playerViewModel.getChannelList() : null;
            if (channelList == null) {
                channelList = CollectionsKt.emptyList();
            }
            List<Channel> allChannels = mainActivity != null ? mainActivity.getAllChannels() : null;
            if (allChannels == null) {
                allChannels = CollectionsKt.emptyList();
            }
            if (channelList.isEmpty()) {
                channelList = allChannels;
            }
            if (!channelList.isEmpty()) {
                playerFragment.setChannelList$app_release(channelList);
                Iterator<Channel> it = playerFragment.getChannelList$app_release().iterator();
                int i = 0;
                while (true) {
                    if (!it.hasNext()) {
                        i = -1;
                        break;
                    }
                    String id = it.next().getId();
                    Channel currentChannel = playerFragment.getCurrentChannel();
                    if (Intrinsics.areEqual(id, currentChannel != null ? currentChannel.getId() : null)) {
                        break;
                    } else {
                        i++;
                    }
                }
                playerFragment.setCurrentChannelIndex$app_release(RangesKt.coerceAtLeast(i, 0));
            }
        }
        Context contextRequireContext = playerFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        applyInPlayerChannelListLayout(playerFragment, contextRequireContext, true);
        if (playerFragment.isChannelListAdapterInitialized()) {
            playerFragment.getChannelListAdapter$app_release().updateChannels(playerFragment.getChannelList$app_release(), PlayerSettingsManager.INSTANCE.getChannelListLayout(contextRequireContext));
        }
        inPlayerChannelRecyclerView$app_release.setVisibility(0);
        playerFragment.setChannelListUserActive$app_release(true);
        boolean zIsChannelListVertical = PlayerSettingsManager.INSTANCE.isChannelListVertical(contextRequireContext);
        View view2 = playerFragment.getView();
        if (view2 != null && (viewFindViewById = view2.findViewById(R.id.osd_program_info_row)) != null) {
            viewFindViewById.setVisibility(zIsChannelListVertical ? 0 : 8);
        }
        PlayerFragmentChannelsKt.centerCurrentChannelInList(playerFragment, playerFragment.getCurrentChannelIndex());
        Context context = playerFragment.getContext();
        if (context != null && VpnHelperKt.isTvDevice(context)) {
            restoreChannelListFocusIfNeeded(playerFragment);
        }
        scheduleChannelListAutoHide(playerFragment);
    }

    public static final void toggleNerdStats(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        playerFragment.setNerdStatsVisibleManually$app_release(!playerFragment.getIsNerdStatsVisibleManually());
        if (playerFragment.getIsNerdStatsVisibleManually()) {
            View mediaInfoContainer = playerFragment.getMediaInfoContainer();
            if (mediaInfoContainer != null) {
                mediaInfoContainer.setVisibility(0);
            }
            updateMediaInfoOverlay(playerFragment);
            startMediaInfoSpeedUpdates(playerFragment);
            return;
        }
        View mediaInfoContainer2 = playerFragment.getMediaInfoContainer();
        if (mediaInfoContainer2 != null) {
            mediaInfoContainer2.setVisibility(8);
        }
        stopMediaInfoSpeedUpdates(playerFragment);
    }

    public static final void setupSubtitleButtonOverride(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        hideExoNativeButtons(playerFragment);
    }

    public static final void hideExoNativeButtons(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        try {
            Iterator it = CollectionsKt.listOf((Object[]) new Integer[]{Integer.valueOf(androidx.media3.ui.R.id.exo_center_controls), Integer.valueOf(androidx.media3.ui.R.id.exo_play_pause), Integer.valueOf(androidx.media3.ui.R.id.exo_prev), Integer.valueOf(androidx.media3.ui.R.id.exo_next), Integer.valueOf(androidx.media3.ui.R.id.exo_subtitle), Integer.valueOf(androidx.media3.ui.R.id.exo_settings), Integer.valueOf(androidx.media3.ui.R.id.exo_overflow_show), Integer.valueOf(androidx.media3.ui.R.id.exo_extra_controls_scroll_view), Integer.valueOf(androidx.media3.ui.R.id.exo_basic_controls)}).iterator();
            while (it.hasNext()) {
                int iIntValue = ((Number) it.next()).intValue();
                View viewFindViewById = playerFragment.getPlayerView$app_release().findViewById(iIntValue);
                if (viewFindViewById != null) {
                    viewFindViewById.setVisibility(8);
                }
                View viewFindViewById2 = playerFragment.getAnimationPlayerView$app_release().findViewById(iIntValue);
                if (viewFindViewById2 != null) {
                    viewFindViewById2.setVisibility(8);
                }
            }
        } catch (Exception unused) {
        }
    }

    public static final void forceSubtitleButtonVisibility(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        hideExoNativeButtons(playerFragment);
    }

    public static final void setupInPlayerChannelList(final PlayerFragment playerFragment, Context ctx) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String channelListLayout = PlayerSettingsManager.INSTANCE.getChannelListLayout(ctx);
        playerFragment.setChannelListFocusedIndex$app_release(playerFragment.getCurrentChannelIndex());
        playerFragment.setChannelListAdapter$app_release(new PlayerFragment.ChannelListAdapter(playerFragment, playerFragment.getChannelList$app_release(), channelListLayout, new Function2() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda28
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return PlayerFragmentUIKt.setupInPlayerChannelList$lambda$0(playerFragment, (Channel) obj, ((Integer) obj2).intValue());
            }
        }));
        playerFragment.getInPlayerChannelRecyclerView$app_release().setAdapter(playerFragment.getChannelListAdapter$app_release());
        playerFragment.getInPlayerChannelRecyclerView$app_release().setItemAnimator(null);
        playerFragment.getInPlayerChannelRecyclerView$app_release().setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda29
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                PlayerFragmentUIKt.setupInPlayerChannelList$lambda$1(playerFragment, view, z);
            }
        });
        playerFragment.getInPlayerChannelRecyclerView$app_release().setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda30
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return PlayerFragmentUIKt.setupInPlayerChannelList$lambda$2(playerFragment, view, i, keyEvent);
            }
        });
        playerFragment.getInPlayerChannelRecyclerView$app_release().setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda31
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return PlayerFragmentUIKt.setupInPlayerChannelList$lambda$3(playerFragment, view, motionEvent);
            }
        });
        playerFragment.getInPlayerChannelRecyclerView$app_release().addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.gunes.tv.PlayerFragmentUIKt.setupInPlayerChannelList.5
            @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int newState) {
                Intrinsics.checkNotNullParameter(recyclerView, "recyclerView");
                if (newState != 0) {
                    PlayerFragmentUIKt.keepChannelListVisibleAfterInteraction(playerFragment, false);
                }
            }
        });
        applyInPlayerChannelListLayout(playerFragment, ctx, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupInPlayerChannelList$lambda$0(PlayerFragment playerFragment, Channel channel, int i) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        PlayerFragmentChannelsKt.switchChannel$default(playerFragment, i, false, 2, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupInPlayerChannelList$lambda$1(PlayerFragment playerFragment, View view, boolean z) {
        if (z) {
            keepChannelListVisibleAfterInteraction$default(playerFragment, false, 1, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupInPlayerChannelList$lambda$2(PlayerFragment playerFragment, View view, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() == 0 && isPlayerChannelListInteractionKey(i)) {
            keepChannelListVisibleAfterInteraction$default(playerFragment, false, 1, null);
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupInPlayerChannelList$lambda$3(PlayerFragment playerFragment, View view, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0 || actionMasked == 2 || actionMasked == 5) {
            keepChannelListVisibleAfterInteraction(playerFragment, false);
        }
        return false;
    }

    public static /* synthetic */ void applyInPlayerChannelListLayout$default(PlayerFragment playerFragment, Context context, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        applyInPlayerChannelListLayout(playerFragment, context, z);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v17 */
    /* JADX WARN: Type inference failed for: r4v18, types: [androidx.recyclerview.widget.LinearLayoutManager] */
    /* JADX WARN: Type inference failed for: r4v41 */
    public static final void applyInPlayerChannelListLayout(PlayerFragment playerFragment, Context ctx, boolean z) {
        Object obj;
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String channelListLayout = PlayerSettingsManager.INSTANCE.getChannelListLayout(ctx);
        boolean zAreEqual = Intrinsics.areEqual(channelListLayout, PlayerSettingsManager.CHANNEL_LIST_LAYOUT_VERTICAL);
        boolean z2 = playerFragment.getResources().getConfiguration().orientation == 2;
        ViewGroup.LayoutParams layoutParams = playerFragment.getInPlayerChannelRecyclerView$app_release().getLayoutParams();
        RelativeLayout.LayoutParams layoutParams2 = layoutParams instanceof RelativeLayout.LayoutParams ? (RelativeLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 == null) {
            layoutParams2 = new RelativeLayout.LayoutParams(-1, playerDp(playerFragment, 100));
        }
        View view = playerFragment.getView();
        View viewFindViewById = view != null ? view.findViewById(R.id.osd_bottom_container) : null;
        ViewGroup.LayoutParams layoutParams3 = viewFindViewById != null ? viewFindViewById.getLayoutParams() : null;
        RelativeLayout.LayoutParams layoutParams4 = layoutParams3 instanceof RelativeLayout.LayoutParams ? (RelativeLayout.LayoutParams) layoutParams3 : null;
        if (zAreEqual) {
            int i = playerFragment.getResources().getDisplayMetrics().widthPixels;
            if (z2) {
                int iCoerceAtLeast = RangesKt.coerceAtLeast(Math.min(playerDp(playerFragment, 300), (int) (i * 0.32f)), playerDp(playerFragment, 220));
                layoutParams2.width = iCoerceAtLeast;
                layoutParams2.height = -1;
                layoutParams2.setMargins(0, playerDp(playerFragment, 4), playerDp(playerFragment, 6), playerDp(playerFragment, 6));
                layoutParams2.removeRule(20);
                layoutParams2.removeRule(15);
                layoutParams2.removeRule(10);
                layoutParams2.removeRule(2);
                layoutParams2.addRule(21);
                layoutParams2.addRule(3, R.id.osd_top_container);
                layoutParams2.addRule(12);
                playerFragment.getInPlayerChannelRecyclerView$app_release().setBackground(null);
                playerFragment.getInPlayerChannelRecyclerView$app_release().setPadding(0, playerDp(playerFragment, 2), 0, playerDp(playerFragment, 2));
                if (layoutParams4 != null) {
                    layoutParams4.rightMargin = iCoerceAtLeast + playerDp(playerFragment, 6);
                    viewFindViewById.setLayoutParams(layoutParams4);
                }
            } else {
                layoutParams2.width = RangesKt.coerceAtLeast(Math.min(playerDp(playerFragment, 320), (int) (i * 0.35f)), playerDp(playerFragment, 240));
                layoutParams2.height = -1;
                layoutParams2.setMargins(0, playerDp(playerFragment, 8), playerDp(playerFragment, 8), playerDp(playerFragment, 8));
                layoutParams2.removeRule(20);
                layoutParams2.removeRule(15);
                layoutParams2.removeRule(10);
                layoutParams2.removeRule(12);
                layoutParams2.addRule(21);
                layoutParams2.addRule(3, R.id.osd_top_container);
                layoutParams2.addRule(2, R.id.osd_bottom_container);
                playerFragment.getInPlayerChannelRecyclerView$app_release().setBackground(null);
                playerFragment.getInPlayerChannelRecyclerView$app_release().setPadding(0, playerDp(playerFragment, 4), 0, playerDp(playerFragment, 4));
                if (layoutParams4 != null && layoutParams4.rightMargin != 0) {
                    layoutParams4.rightMargin = 0;
                    viewFindViewById.setLayoutParams(layoutParams4);
                }
            }
            obj = null;
        } else {
            layoutParams2.width = -1;
            layoutParams2.height = playerDp(playerFragment, 96);
            layoutParams2.setMargins(playerDp(playerFragment, 8), 0, playerDp(playerFragment, 8), playerDp(playerFragment, 104));
            layoutParams2.removeRule(20);
            layoutParams2.removeRule(10);
            layoutParams2.removeRule(21);
            layoutParams2.removeRule(15);
            layoutParams2.removeRule(3);
            layoutParams2.removeRule(2);
            layoutParams2.addRule(12);
            obj = null;
            playerFragment.getInPlayerChannelRecyclerView$app_release().setBackground(null);
            playerFragment.getInPlayerChannelRecyclerView$app_release().setPadding(playerDp(playerFragment, 8), 0, playerDp(playerFragment, 8), 0);
            if (layoutParams4 != null && layoutParams4.rightMargin != 0) {
                layoutParams4.rightMargin = 0;
                viewFindViewById.setLayoutParams(layoutParams4);
            }
        }
        playerFragment.getInPlayerChannelRecyclerView$app_release().setLayoutParams(layoutParams2);
        playerFragment.getInPlayerChannelRecyclerView$app_release().setClipToPadding(false);
        RecyclerView.LayoutManager layoutManager = playerFragment.getInPlayerChannelRecyclerView$app_release().getLayoutManager();
        ?? r4 = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : obj;
        if (r4 == 0 || r4.getOrientation() != zAreEqual) {
            playerFragment.getInPlayerChannelRecyclerView$app_release().setLayoutManager(new LinearLayoutManager(ctx, zAreEqual ? 1 : 0, false));
        }
        if (z) {
            playerFragment.getInPlayerChannelRecyclerView$app_release().getRecycledViewPool().clear();
            try {
                Result.Companion companion = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(playerFragment.getChannelListAdapter$app_release());
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (!Result.m11382isFailureimpl(objM11376constructorimpl)) {
                obj = objM11376constructorimpl;
            }
            PlayerFragment.ChannelListAdapter channelListAdapter = (PlayerFragment.ChannelListAdapter) obj;
            if (channelListAdapter != null) {
                channelListAdapter.updateLayout(channelListLayout);
            }
        }
        updateControllerCenterControlsPosition(playerFragment, ctx);
        if (playerFragment.getInPlayerChannelRecyclerView$app_release().getVisibility() == 0) {
            PlayerFragmentChannelsKt.centerCurrentChannelInList(playerFragment, playerFragment.getCurrentChannelIndex());
        }
    }

    private static final void updateControllerCenterControlsPosition(PlayerFragment playerFragment, Context context) {
        for (PlayerView playerView : CollectionsKt.listOf((Object[]) new PlayerView[]{playerFragment.getPlayerView$app_release(), playerFragment.getAnimationPlayerView$app_release()})) {
            View viewFindViewById = playerView.findViewById(androidx.media3.ui.R.id.exo_center_controls);
            if (viewFindViewById != null) {
                viewFindViewById.setVisibility(8);
            }
            if (viewFindViewById != null) {
                viewFindViewById.setFocusable(false);
            }
            if (viewFindViewById != null) {
                viewFindViewById.setClickable(false);
            }
            View viewFindViewById2 = playerView.findViewById(androidx.media3.ui.R.id.exo_play_pause);
            if (viewFindViewById2 != null) {
                viewFindViewById2.setVisibility(8);
                viewFindViewById2.setFocusable(false);
                viewFindViewById2.setClickable(false);
            }
            View viewFindViewById3 = playerView.findViewById(androidx.media3.ui.R.id.exo_prev);
            if (viewFindViewById3 != null) {
                viewFindViewById3.setVisibility(8);
                viewFindViewById3.setFocusable(false);
                viewFindViewById3.setClickable(false);
            }
            View viewFindViewById4 = playerView.findViewById(androidx.media3.ui.R.id.exo_next);
            if (viewFindViewById4 != null) {
                viewFindViewById4.setVisibility(8);
                viewFindViewById4.setFocusable(false);
                viewFindViewById4.setClickable(false);
            }
            View viewFindViewById5 = playerView.findViewById(androidx.media3.ui.R.id.exo_bottom_bar);
            if (viewFindViewById5 != null) {
                ViewGroup.LayoutParams layoutParams = viewFindViewById5.getLayoutParams();
                FrameLayout.LayoutParams layoutParams2 = layoutParams instanceof FrameLayout.LayoutParams ? (FrameLayout.LayoutParams) layoutParams : null;
                if (layoutParams2 != null) {
                    layoutParams2.bottomMargin = playerDp(playerFragment, 0);
                    viewFindViewById5.setLayoutParams(layoutParams2);
                }
            }
        }
    }

    private static final int playerDp(PlayerFragment playerFragment, int i) {
        return (int) ((i * playerFragment.getResources().getDisplayMetrics().density) + 0.5f);
    }

    public static final boolean shouldShowEpgButton(PlayerFragment playerFragment) {
        Provider provider;
        String providerId;
        MainActivity mainActivity$app_release;
        List<Provider> providers;
        Object next;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && !playerFragment.getIsRadioMode()) {
            if (EpgDataStore.INSTANCE.hasAnyEpgForChannel(playerFragment.getCurrentChannel())) {
                return true;
            }
            List<Channel> channelList$app_release = playerFragment.getChannelList$app_release();
            if (!(channelList$app_release instanceof Collection) || !channelList$app_release.isEmpty()) {
                Iterator<T> it = channelList$app_release.iterator();
                while (it.hasNext()) {
                    if (EpgDataStore.INSTANCE.hasAnyEpgForChannel((Channel) it.next())) {
                        return true;
                    }
                }
            }
            PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
            if (playerViewModel == null || (providerId = playerViewModel.getProviderId()) == null || (mainActivity$app_release = playerFragment.getMainActivity$app_release()) == null || (providers = mainActivity$app_release.getProviders()) == null) {
                provider = null;
            } else {
                Iterator<T> it2 = providers.iterator();
                do {
                    if (!it2.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it2.next();
                } while (!Intrinsics.areEqual(((Provider) next).getId(), providerId));
                provider = (Provider) next;
            }
            String epgSource = provider != null ? provider.getEpgSource() : null;
            if (epgSource != null && !StringsKt.isBlank(epgSource)) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002c  */
    /* JADX WARN: Code duplicated, block: B:37:0x0089  */
    /* JADX WARN: Code duplicated, block: B:56:0x00db  */
    /* JADX WARN: Code duplicated, block: B:57:0x00de  */
    public static final void updateOsdProgramInfoForChannel(PlayerFragment playerFragment, Channel channel) {
        EpgParser.ProgramSlot programSlotPrevious;
        String string;
        String currentEpg;
        Sequence<String> sequenceLineSequence;
        String str;
        String string2;
        String strRemovePrefix;
        String strRemovePrefix2;
        String string3;
        TextView textView;
        String title;
        TextView textView2;
        String currentChannelName;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View view = playerFragment.getView();
        String str2 = null;
        if (view != null && (textView2 = (TextView) view.findViewById(R.id.tv_osd_program_title)) != null) {
            if (channel == null || (currentChannelName = channel.getName()) == null) {
                currentChannelName = playerFragment.getCurrentChannelName();
            } else {
                if (StringsKt.isBlank(currentChannelName)) {
                    currentChannelName = null;
                }
                if (currentChannelName == null) {
                    currentChannelName = playerFragment.getCurrentChannelName();
                }
            }
            textView2.setText(currentChannelName);
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        List<EpgParser.ProgramSlot> slotsForChannel = EpgDataStore.INSTANCE.getSlotsForChannel(channel);
        ListIterator<EpgParser.ProgramSlot> listIterator = slotsForChannel.listIterator(slotsForChannel.size());
        while (true) {
            if (!listIterator.hasPrevious()) {
                programSlotPrevious = null;
                break;
            }
            programSlotPrevious = listIterator.previous();
            EpgParser.ProgramSlot programSlot = programSlotPrevious;
            long startMillis = programSlot.getStartMillis();
            if (jCurrentTimeMillis < programSlot.getEndMillis() && startMillis <= jCurrentTimeMillis) {
                break;
            }
        }
        EpgParser.ProgramSlot programSlot2 = programSlotPrevious;
        if (programSlot2 == null || (title = programSlot2.getTitle()) == null || (string = StringsKt.trim((CharSequence) title).toString()) == null) {
            if (channel != null && (currentEpg = channel.getCurrentEpg()) != null && (sequenceLineSequence = StringsKt.lineSequence(currentEpg)) != null && (str = (String) SequencesKt.firstOrNull(sequenceLineSequence)) != null && (string2 = StringsKt.trim((CharSequence) str).toString()) != null && (strRemovePrefix = StringsKt.removePrefix(string2, (CharSequence) "▶")) != null && (strRemovePrefix2 = StringsKt.removePrefix(strRemovePrefix, (CharSequence) "⏭")) != null && (string3 = StringsKt.trim((CharSequence) strRemovePrefix2).toString()) != null && string3.length() > 0) {
                str2 = string3;
            }
            if (str2 == null) {
                string = "Canlı Akış Aktif";
            } else {
                string = str2;
            }
        } else {
            if (string.length() <= 0) {
                string = null;
            }
            if (string == null) {
                if (channel != null) {
                    str2 = string3;
                }
                if (str2 == null) {
                    string = "Canlı Akış Aktif";
                } else {
                    string = str2;
                }
            }
        }
        View view2 = playerFragment.getView();
        if (view2 == null || (textView = (TextView) view2.findViewById(R.id.tv_osd_program_subtitle)) == null) {
            return;
        }
        textView.setText(string);
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0071  */
    private static final void updateEpgOverlayDimensions(PlayerFragment playerFragment, boolean z) {
        Context context;
        int iPlayerDp;
        int iPlayerDp2;
        int iCoerceAtMost;
        LinearLayout epgOverlay = playerFragment.getEpgOverlay();
        if (epgOverlay == null || (context = playerFragment.getContext()) == null) {
            return;
        }
        DisplayMetrics displayMetrics = playerFragment.getResources().getDisplayMetrics();
        boolean zIsTvDevice = VpnHelperKt.isTvDevice(context);
        boolean z2 = playerFragment.getResources().getConfiguration().orientation == 2;
        boolean zIsChannelListVertical = PlayerSettingsManager.INSTANCE.isChannelListVertical(context);
        ViewGroup.LayoutParams layoutParams = epgOverlay.getLayoutParams();
        RelativeLayout.LayoutParams layoutParams2 = layoutParams instanceof RelativeLayout.LayoutParams ? (RelativeLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 == null) {
            return;
        }
        if (!z) {
            if (layoutParams2.height != -2) {
                layoutParams2.height = -2;
                epgOverlay.setLayoutParams(layoutParams2);
                return;
            }
            return;
        }
        View osdTopContainer = playerFragment.getOsdTopContainer();
        if (osdTopContainer != null) {
            Integer numValueOf = Integer.valueOf(osdTopContainer.getHeight());
            Integer num = numValueOf.intValue() > 0 ? numValueOf : null;
            if (num != null) {
                iPlayerDp = num.intValue();
            } else {
                iPlayerDp = playerDp(playerFragment, 56);
            }
        } else {
            iPlayerDp = playerDp(playerFragment, 56);
        }
        int iPlayerDp3 = iPlayerDp + playerDp(playerFragment, 10);
        if (!zIsTvDevice && !zIsChannelListVertical && z2 && displayMetrics.heightPixels < playerDp(playerFragment, 520)) {
            iPlayerDp2 = playerDp(playerFragment, AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR);
        } else if (!zIsChannelListVertical) {
            iPlayerDp2 = playerDp(playerFragment, 208);
        } else {
            iPlayerDp2 = playerDp(playerFragment, AppInfoTableDecoder.APPLICATION_INFORMATION_TABLE_ID);
        }
        int iCoerceAtLeast = RangesKt.coerceAtLeast((displayMetrics.heightPixels - iPlayerDp3) - iPlayerDp2, playerDp(playerFragment, 170));
        if (zIsTvDevice) {
            iCoerceAtMost = RangesKt.coerceAtMost(iCoerceAtLeast, playerDp(playerFragment, 420));
        } else if (z2) {
            iCoerceAtMost = RangesKt.coerceAtMost(iCoerceAtLeast, playerDp(playerFragment, 340));
        } else {
            iCoerceAtMost = RangesKt.coerceAtMost(iCoerceAtLeast, playerDp(playerFragment, 460));
        }
        if (layoutParams2.height != iCoerceAtMost) {
            layoutParams2.height = iCoerceAtMost;
            epgOverlay.setLayoutParams(layoutParams2);
        }
    }

    private static final String epgDayKey(long j) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        return calendar.get(1) + "-" + calendar.get(6);
    }

    /* JADX WARN: Code duplicated, block: B:108:0x0360  */
    /* JADX WARN: Code duplicated, block: B:109:0x03c5  */
    /* JADX WARN: Code duplicated, block: B:111:0x03c8  */
    /* JADX WARN: Code duplicated, block: B:118:0x03df  */
    /* JADX WARN: Code duplicated, block: B:120:0x03e2  */
    /* JADX WARN: Code duplicated, block: B:123:0x0410  */
    /* JADX WARN: Code duplicated, block: B:124:0x0412  */
    /* JADX WARN: Code duplicated, block: B:128:0x0427  */
    /* JADX WARN: Code duplicated, block: B:33:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:44:0x0138  */
    /* JADX WARN: Code duplicated, block: B:97:0x031f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:98:0x0321  */
    /* JADX WARN: Code duplicated, block: B:99:0x0325  */
    /* JADX WARN: Instruction removed from duplicated block: B:120:0x03e2, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    private static final void renderEpgScheduleRows(PlayerFragment playerFragment, List<EpgParser.ProgramSlot> list, long j, EpgParser.ProgramSlot programSlot, SimpleDateFormat simpleDateFormat, SimpleDateFormat simpleDateFormat2) {
        Context context;
        String str;
        int i;
        int alphaComponent;
        String str2;
        String string;
        int i2;
        final boolean z;
        String str3;
        String subTitle;
        int i3;
        int i4;
        String string2;
        String upperCase;
        SimpleDateFormat simpleDateFormat3 = simpleDateFormat;
        LinearLayout epgTimelineList = playerFragment.getEpgTimelineList();
        if (epgTimelineList == null || (context = playerFragment.getContext()) == null) {
            return;
        }
        epgTimelineList.removeAllViews();
        String strEpgDayKey = epgDayKey(j);
        String strEpgDayKey2 = epgDayKey(j + CalendarModelKt.MillisecondsIn24Hours);
        int iAccent = AppColors.INSTANCE.accent(context);
        int iSuccess = AppColors.INSTANCE.success(context);
        int iTextMuted = AppColors.INSTANCE.textMuted(context);
        Iterator<EpgParser.ProgramSlot> it = list.iterator();
        String str4 = null;
        while (it.hasNext()) {
            EpgParser.ProgramSlot next = it.next();
            String title = next.getTitle();
            String string3 = title != null ? StringsKt.trim((CharSequence) title).toString() : null;
            if (string3 == null) {
                string3 = "";
            }
            String str5 = string3;
            if (str5.length() != 0) {
                String strEpgDayKey3 = epgDayKey(next.getStartMillis());
                if (Intrinsics.areEqual(strEpgDayKey3, str4)) {
                    str = strEpgDayKey;
                    strEpgDayKey2 = strEpgDayKey2;
                } else {
                    String str6 = simpleDateFormat2.format(new Date(next.getStartMillis()));
                    if (Intrinsics.areEqual(strEpgDayKey3, strEpgDayKey)) {
                        str = strEpgDayKey;
                        upperCase = "BUGÜN • " + str6;
                    } else {
                        str = strEpgDayKey;
                        if (Intrinsics.areEqual(strEpgDayKey3, strEpgDayKey2)) {
                            upperCase = "YARIN • " + str6;
                        } else {
                            Intrinsics.checkNotNull(str6);
                            upperCase = str6.toUpperCase(new Locale("tr", "TR"));
                            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                        }
                        TextView textView = new TextView(context);
                        textView.setText(upperCase);
                        textView.setTextColor(iAccent);
                        textView.setTextSize(11.0f);
                        textView.setTypeface(null, 1);
                        textView.setLetterSpacing(0.04f);
                        textView.setPadding(playerDp(playerFragment, 2), playerDp(playerFragment, str4 != null ? 10 : 1), playerDp(playerFragment, 2), playerDp(playerFragment, 4));
                        epgTimelineList.addView(textView);
                        str4 = strEpgDayKey3;
                    }
                    TextView textView2 = new TextView(context);
                    textView2.setText(upperCase);
                    textView2.setTextColor(iAccent);
                    textView2.setTextSize(11.0f);
                    textView2.setTypeface(null, 1);
                    textView2.setLetterSpacing(0.04f);
                    textView2.setPadding(playerDp(playerFragment, 2), playerDp(playerFragment, str4 != null ? 10 : 1), playerDp(playerFragment, 2), playerDp(playerFragment, 4));
                    epgTimelineList.addView(textView2);
                    str4 = strEpgDayKey3;
                }
                if (Intrinsics.areEqual(next, programSlot)) {
                    i = 1;
                } else {
                    long startMillis = next.getStartMillis();
                    if (j >= next.getEndMillis() || startMillis > j) {
                        i = 0;
                    } else {
                        i = 1;
                    }
                }
                boolean z2 = next.getEndMillis() <= j;
                int i5 = iSuccess;
                String str7 = simpleDateFormat3.format(new Date(next.getStartMillis()));
                Iterator<EpgParser.ProgramSlot> it2 = it;
                boolean z3 = z2;
                String str8 = simpleDateFormat3.format(new Date(next.getEndMillis()));
                String description = next.getDescription();
                String str9 = (description == null || (string2 = StringsKt.trim((CharSequence) description).toString()) == null || string2.length() <= 0) ? null : string2;
                LinearLayout linearLayout = new LinearLayout(context);
                linearLayout.setOrientation(1);
                String str10 = str4;
                linearLayout.setPadding(playerDp(playerFragment, 9), playerDp(playerFragment, 7), playerDp(playerFragment, 9), playerDp(playerFragment, 7));
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                layoutParams.bottomMargin = playerDp(playerFragment, 4);
                linearLayout.setLayoutParams(layoutParams);
                GradientDrawable gradientDrawable = new GradientDrawable();
                if (i != 0) {
                    gradientDrawable.setColor(ColorUtils.setAlphaComponent(i5, 42));
                    gradientDrawable.setStroke(playerDp(playerFragment, 1), ColorUtils.setAlphaComponent(i5, 165));
                } else {
                    gradientDrawable.setColor(z3 ? 318767103 : 520093695);
                }
                gradientDrawable.setCornerRadius(playerDp(playerFragment, 8));
                linearLayout.setBackground(gradientDrawable);
                LinearLayout linearLayout2 = new LinearLayout(context);
                linearLayout2.setOrientation(0);
                linearLayout2.setGravity(16);
                linearLayout2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
                TextView textView3 = new TextView(context);
                textView3.setText(str7 + " - " + str8);
                if (i != 0) {
                    alphaComponent = i5;
                } else {
                    alphaComponent = z3 ? ColorUtils.setAlphaComponent(iTextMuted, 150) : iAccent;
                }
                textView3.setTextColor(alphaComponent);
                textView3.setTextSize(11.5f);
                textView3.setTypeface(null, 1);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
                layoutParams2.setMarginEnd(playerDp(playerFragment, 8));
                textView3.setLayoutParams(layoutParams2);
                TextView textView4 = new TextView(context);
                if (i != 0) {
                    StringBuilder sb = new StringBuilder("● ");
                    str2 = string3;
                    sb.append(str2);
                    string = sb.toString();
                } else {
                    str2 = string3;
                    string = str5;
                }
                textView4.setText(string);
                textView4.setTextColor(z3 ? ColorUtils.setAlphaComponent(-1, 165) : -1);
                textView4.setTextSize(i != 0 ? 13.5f : 12.5f);
                textView4.setTypeface(null, i);
                textView4.setMaxLines(i != 0 ? 2 : 1);
                textView4.setEllipsize(TextUtils.TruncateAt.END);
                textView4.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout2.addView(textView3);
                linearLayout2.addView(textView4);
                if (i != 0) {
                    i4 = i;
                    long jCoerceAtLeast = RangesKt.coerceAtLeast((next.getEndMillis() - j) / 60000, 1L);
                    TextView textView5 = new TextView(context);
                    textView5.setText(jCoerceAtLeast + " dk");
                    textView5.setTextColor(i5);
                    textView5.setTextSize(11.0f);
                    textView5.setTypeface(null, 1);
                    textView5.setPadding(playerDp(playerFragment, 6), 0, 0, 0);
                    linearLayout2.addView(textView5);
                } else {
                    int i6 = i;
                    String category = next.getCategory();
                    if (category != null) {
                        if (StringsKt.isBlank(category)) {
                            category = null;
                        }
                        if (category == null) {
                            if (str9 != null) {
                                category = "▾";
                            } else {
                                category = null;
                            }
                        }
                    } else if (str9 != null) {
                        category = "▾";
                    } else {
                        category = null;
                    }
                    String str11 = category;
                    i4 = i6;
                    if (str11 != null) {
                        i4 = i6;
                        if (!StringsKt.isBlank(str11)) {
                            TextView textView6 = new TextView(context);
                            textView6.setText(str11);
                            textView6.setTextColor(ColorUtils.setAlphaComponent(iTextMuted, 200));
                            textView6.setTextSize(10.5f);
                            textView6.setMaxLines(1);
                            i2 = 6;
                            textView6.setPadding(playerDp(playerFragment, 6), 0, 0, 0);
                            linearLayout2.addView(textView6);
                            z = i6;
                        }
                    }
                    linearLayout.addView(linearLayout2);
                    if (z != 0) {
                        long jCoerceAtLeast2 = RangesKt.coerceAtLeast(next.getEndMillis() - next.getStartMillis(), 1L);
                        int iCoerceIn = RangesKt.coerceIn((int) ((RangesKt.coerceIn(j - next.getStartMillis(), 0L, jCoerceAtLeast2) * 100) / jCoerceAtLeast2), 0, 100);
                        str3 = null;
                        ProgressBar progressBar = new ProgressBar(context, null, android.R.attr.progressBarStyleHorizontal);
                        progressBar.setMax(100);
                        progressBar.setProgress(iCoerceIn);
                        progressBar.setProgressTintList(ColorStateList.valueOf(i5));
                        progressBar.setProgressBackgroundTintList(ColorStateList.valueOf(DefaultTimeBar.DEFAULT_UNPLAYED_COLOR));
                        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, playerDp(playerFragment, 3));
                        layoutParams3.topMargin = playerDp(playerFragment, 5);
                        progressBar.setLayoutParams(layoutParams3);
                        linearLayout.addView(progressBar);
                    } else {
                        str3 = null;
                    }
                    if (str9 != null) {
                        subTitle = next.getSubTitle();
                        if (subTitle != null || StringsKt.isBlank(subTitle) || StringsKt.equals(subTitle, str2, true)) {
                            subTitle = str3;
                        }
                        if (subTitle != null) {
                            str9 = subTitle + " — " + str9;
                        }
                        final TextView textView7 = new TextView(context);
                        textView7.setText(str9);
                        textView7.setTextColor(ColorUtils.setAlphaComponent(iTextMuted, 230));
                        textView7.setTextSize(11.0f);
                        if (z != 0) {
                            i3 = 2;
                        } else {
                            i3 = i2;
                        }
                        textView7.setMaxLines(i3);
                        textView7.setEllipsize(TextUtils.TruncateAt.END);
                        textView7.setPadding(0, playerDp(playerFragment, 4), 0, 0);
                        textView7.setVisibility(z == 0 ? 8 : 0);
                        linearLayout.addView(textView7);
                        linearLayout.setClickable(true);
                        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda56
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                PlayerFragmentUIKt.renderEpgScheduleRows$lambda$12(textView7, z, view);
                            }
                        });
                    }
                    epgTimelineList.addView(linearLayout);
                    simpleDateFormat3 = simpleDateFormat;
                    it = it2;
                    iSuccess = i5;
                    strEpgDayKey = str;
                    strEpgDayKey2 = strEpgDayKey2;
                    iAccent = iAccent;
                    str4 = str10;
                }
                i2 = 6;
                z = i4;
                linearLayout.addView(linearLayout2);
                if (z != 0) {
                    long jCoerceAtLeast3 = RangesKt.coerceAtLeast(next.getEndMillis() - next.getStartMillis(), 1L);
                    int iCoerceIn2 = RangesKt.coerceIn((int) ((RangesKt.coerceIn(j - next.getStartMillis(), 0L, jCoerceAtLeast3) * 100) / jCoerceAtLeast3), 0, 100);
                    str3 = null;
                    ProgressBar progressBar2 = new ProgressBar(context, null, android.R.attr.progressBarStyleHorizontal);
                    progressBar2.setMax(100);
                    progressBar2.setProgress(iCoerceIn2);
                    progressBar2.setProgressTintList(ColorStateList.valueOf(i5));
                    progressBar2.setProgressBackgroundTintList(ColorStateList.valueOf(DefaultTimeBar.DEFAULT_UNPLAYED_COLOR));
                    LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, playerDp(playerFragment, 3));
                    layoutParams4.topMargin = playerDp(playerFragment, 5);
                    progressBar2.setLayoutParams(layoutParams4);
                    linearLayout.addView(progressBar2);
                } else {
                    str3 = null;
                }
                if (str9 != null) {
                    subTitle = next.getSubTitle();
                    if (subTitle != null) {
                        subTitle = str3;
                    } else {
                        subTitle = str3;
                    }
                    if (subTitle != null) {
                        str9 = subTitle + " — " + str9;
                    }
                    final TextView textView8 = new TextView(context);
                    textView8.setText(str9);
                    textView8.setTextColor(ColorUtils.setAlphaComponent(iTextMuted, 230));
                    textView8.setTextSize(11.0f);
                    if (z != 0) {
                        i3 = 2;
                    } else {
                        i3 = i2;
                    }
                    textView8.setMaxLines(i3);
                    textView8.setEllipsize(TextUtils.TruncateAt.END);
                    textView8.setPadding(0, playerDp(playerFragment, 4), 0, 0);
                    textView8.setVisibility(z == 0 ? 8 : 0);
                    linearLayout.addView(textView8);
                    linearLayout.setClickable(true);
                    linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda56
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            PlayerFragmentUIKt.renderEpgScheduleRows$lambda$12(textView8, z, view);
                        }
                    });
                }
                epgTimelineList.addView(linearLayout);
                simpleDateFormat3 = simpleDateFormat;
                it = it2;
                iSuccess = i5;
                strEpgDayKey = str;
                strEpgDayKey2 = strEpgDayKey2;
                iAccent = iAccent;
                str4 = str10;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderEpgScheduleRows$lambda$12(TextView textView, boolean z, View view) {
        if (textView.getVisibility() == 0) {
            if (z && textView.getMaxLines() == 2) {
                textView.setMaxLines(8);
                return;
            } else {
                textView.setVisibility(8);
                return;
            }
        }
        textView.setMaxLines(8);
        textView.setVisibility(0);
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentUI.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2", f = "PlayerFragmentUI.kt", i = {0, 0, 0, 0, 0, 0, 0, 0}, l = {3460}, m = "invokeSuspend", n = {"$this$withContext", "ctx", "pid", "act", "effectiveProvider", "$this$invokeSuspend_u24lambda_u246", "headers", "$i$a$-runCatching-PlayerFragmentUIKt$resolveXmltvUrlForPlayer$2$6"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "I$0"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ Provider $provider;
        final /* synthetic */ PlayerFragment $this_resolveXmltvUrlForPlayer;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(PlayerFragment playerFragment, Provider provider, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$this_resolveXmltvUrlForPlayer = playerFragment;
            this.$provider = provider;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$this_resolveXmltvUrlForPlayer, this.$provider, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objM11376constructorimpl;
            String id;
            String string;
            Object next;
            String epgSource;
            String string2;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    Context context = this.$this_resolveXmltvUrlForPlayer.getContext();
                    PlayerViewModel playerViewModel = this.$this_resolveXmltvUrlForPlayer.getPlayerViewModel();
                    if (playerViewModel == null || (id = playerViewModel.getProviderId()) == null) {
                        Provider provider = this.$provider;
                        id = provider != null ? provider.getId() : null;
                    }
                    Provider provider2 = this.$provider;
                    if (provider2 != null && (epgSource = provider2.getEpgSource()) != null && (string2 = StringsKt.trim((CharSequence) epgSource).toString()) != null) {
                        if (string2.length() <= 0) {
                            string2 = null;
                        }
                        if (string2 != null) {
                            return string2;
                        }
                    }
                    String rememberedProviderEpgUrl = EpgDataStore.INSTANCE.getRememberedProviderEpgUrl(context, id);
                    if (rememberedProviderEpgUrl != null) {
                        return rememberedProviderEpgUrl;
                    }
                    MainActivity mainActivity$app_release = this.$this_resolveXmltvUrlForPlayer.getMainActivity$app_release();
                    if (mainActivity$app_release == null) {
                        return null;
                    }
                    Provider provider3 = this.$provider;
                    if (provider3 == null) {
                        List<Provider> providers = mainActivity$app_release.getProviders();
                        if (providers != null) {
                            Iterator<T> it = providers.iterator();
                            do {
                                if (!it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                            } while (!Intrinsics.areEqual(((Provider) next).getSource(), "TV"));
                            provider3 = (Provider) next;
                        } else {
                            provider3 = null;
                        }
                        if (provider3 == null) {
                            return null;
                        }
                    }
                    String epgSource2 = provider3.getEpgSource();
                    if (epgSource2 != null && (string = StringsKt.trim((CharSequence) epgSource2).toString()) != null) {
                        if (string.length() <= 0) {
                            string = null;
                        }
                        if (string != null) {
                            return string;
                        }
                    }
                    if (provider3 instanceof Provider.Service) {
                        Result.Companion companion = Result.INSTANCE;
                        LinkedHashMap linkedHashMap = new LinkedHashMap();
                        String userAgent = ((Provider.Service) provider3).getServiceProvider().getUserAgent();
                        if (userAgent != null) {
                            linkedHashMap.put("User-Agent", userAgent);
                        }
                        String referer = ((Provider.Service) provider3).getServiceProvider().getReferer();
                        if (referer != null) {
                            linkedHashMap.put(HttpHeaders.REFERER, referer);
                        }
                        String origin = ((Provider.Service) provider3).getServiceProvider().getOrigin();
                        if (origin != null) {
                            linkedHashMap.put(HttpHeaders.ORIGIN, origin);
                        }
                        ServiceProvider serviceProvider = ((Provider.Service) provider3).getServiceProvider();
                        this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                        this.L$1 = SpillingKt.nullOutSpilledVariable(context);
                        this.L$2 = SpillingKt.nullOutSpilledVariable(id);
                        this.L$3 = SpillingKt.nullOutSpilledVariable(mainActivity$app_release);
                        this.L$4 = SpillingKt.nullOutSpilledVariable(provider3);
                        this.L$5 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                        this.L$6 = SpillingKt.nullOutSpilledVariable(linkedHashMap);
                        this.I$0 = 0;
                        this.label = 1;
                        obj = MainActivityChannelFetchKt.readServiceProviderJson(mainActivity$app_release, serviceProvider, linkedHashMap, this);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        if (!(provider3 instanceof Provider.Xtream)) {
                            return null;
                        }
                        Provider.Xtream xtream = (Provider.Xtream) provider3;
                        return StringsKt.trimEnd(xtream.getXtreamProvider().getServerUrl(), '/') + "/xmltv.php?username=" + xtream.getXtreamProvider().getUsername() + "&password=" + xtream.getXtreamProvider().getPassword();
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                }
                objM11376constructorimpl = Result.m11376constructorimpl(MainActivityChannelParsersKt.extractEpgUrlFromJsonPayload((String) obj));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object resolveXmltvUrlForPlayer(PlayerFragment playerFragment, Provider provider, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(playerFragment, provider, null), continuation);
    }

    public static /* synthetic */ void refreshEpgOverlayContent$default(PlayerFragment playerFragment, Channel channel, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            channel = playerFragment.getCurrentChannel();
        }
        if ((i & 2) != 0) {
            z = true;
        }
        refreshEpgOverlayContent(playerFragment, channel, z);
    }

    /* JADX WARN: Code duplicated, block: B:199:0x040a  */
    /* JADX WARN: Code duplicated, block: B:208:0x042e  */
    /* JADX WARN: Code duplicated, block: B:37:0x008d  */
    /* JADX WARN: Code duplicated, block: B:39:0x0093  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public static final void refreshEpgOverlayContent(final PlayerFragment playerFragment, Channel channel, boolean z) {
        int currentChannelIndex;
        List listTakeLast;
        EpgParser.ProgramSlot programSlotPrevious;
        List list;
        String string;
        String string2;
        String providerId;
        MainActivity mainActivity$app_release;
        List<Provider> providers;
        int i;
        String str;
        String currentEpgFull;
        String currentEpg;
        String currentChannelName;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!playerFragment.isAdded() || playerFragment.getView() == null) {
            return;
        }
        Channel currentChannel = channel == null ? playerFragment.getCurrentChannel() : channel;
        if (currentChannel != null) {
            Iterator<Channel> it = playerFragment.getChannelList$app_release().iterator();
            currentChannelIndex = 0;
            while (true) {
                if (!it.hasNext()) {
                    currentChannelIndex = -1;
                    break;
                } else if (Intrinsics.areEqual(it.next().getId(), currentChannel.getId())) {
                    break;
                } else {
                    currentChannelIndex++;
                }
            }
        } else {
            currentChannelIndex = playerFragment.getCurrentChannelIndex();
        }
        String str2 = (currentChannelIndex < 0 || playerFragment.getChannelList$app_release().size() <= 1) ? "" : (currentChannelIndex + 1) + ". ";
        TextView epgChannelName = playerFragment.getEpgChannelName();
        if (epgChannelName != null) {
            if (currentChannel == null || (currentChannelName = currentChannel.getName()) == null) {
                currentChannelName = playerFragment.getCurrentChannelName();
                if (currentChannelName == null) {
                    currentChannelName = "";
                }
            } else {
                if (StringsKt.isBlank(currentChannelName)) {
                    currentChannelName = null;
                }
                if (currentChannelName == null) {
                    currentChannelName = playerFragment.getCurrentChannelName();
                    if (currentChannelName == null) {
                        currentChannelName = "";
                    }
                }
            }
            epgChannelName.setText(str2 + currentChannelName);
            Unit unit = Unit.INSTANCE;
        }
        Object[] objArr = playerFragment.getChannelList$app_release().size() > 1;
        View btnEpgPrevChannel = playerFragment.getBtnEpgPrevChannel();
        if (btnEpgPrevChannel != null) {
            btnEpgPrevChannel.setVisibility(objArr != false ? 0 : 8);
            Unit unit2 = Unit.INSTANCE;
        }
        View btnEpgNextChannel = playerFragment.getBtnEpgNextChannel();
        if (btnEpgNextChannel != null) {
            btnEpgNextChannel.setVisibility(objArr != false ? 0 : 8);
            Unit unit3 = Unit.INSTANCE;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("HH:mm", new Locale("tr", "TR"));
        simpleDateFormat.setTimeZone(TimeZone.getDefault());
        SimpleDateFormat simpleDateFormat2 = new SimpleDateFormat("dd MMM EEE", new Locale("tr", "TR"));
        simpleDateFormat2.setTimeZone(TimeZone.getDefault());
        List<EpgParser.ProgramSlot> slotsForChannel = EpgDataStore.INSTANCE.getSlotsForChannel(currentChannel);
        ArrayList arrayList = new ArrayList();
        for (Object obj : slotsForChannel) {
            if (((EpgParser.ProgramSlot) obj).getEndMillis() > jCurrentTimeMillis) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.isEmpty()) {
            listTakeLast = !slotsForChannel.isEmpty() ? CollectionsKt.takeLast(slotsForChannel, 30) : CollectionsKt.emptyList();
        } else {
            listTakeLast = CollectionsKt.take(arrayList2, 80);
        }
        ListIterator<EpgParser.ProgramSlot> listIterator = slotsForChannel.listIterator(slotsForChannel.size());
        while (true) {
            if (!listIterator.hasPrevious()) {
                programSlotPrevious = null;
                break;
            }
            programSlotPrevious = listIterator.previous();
            EpgParser.ProgramSlot programSlot = programSlotPrevious;
            long startMillis = programSlot.getStartMillis();
            if (jCurrentTimeMillis < programSlot.getEndMillis() && startMillis <= jCurrentTimeMillis) {
                break;
            }
        }
        EpgParser.ProgramSlot programSlot2 = programSlotPrevious;
        String string3 = (currentChannel == null || (currentEpg = currentChannel.getCurrentEpg()) == null) ? null : StringsKt.trim((CharSequence) currentEpg).toString();
        if (string3 == null) {
            string3 = "";
        }
        String string4 = (currentChannel == null || (currentEpgFull = currentChannel.getCurrentEpgFull()) == null) ? null : StringsKt.trim((CharSequence) currentEpgFull).toString();
        if (string4 == null) {
            string4 = "";
        }
        if (!listTakeLast.isEmpty()) {
            updateEpgOverlayDimensions(playerFragment, true);
            String strEpgDayKey = epgDayKey(jCurrentTimeMillis);
            List list2 = listTakeLast;
            if ((list2 instanceof Collection) && list2.isEmpty()) {
                i = 0;
            } else {
                Iterator it2 = list2.iterator();
                int i2 = 0;
                while (it2.hasNext()) {
                    if (Intrinsics.areEqual(epgDayKey(((EpgParser.ProgramSlot) it2.next()).getStartMillis()), strEpgDayKey) && (i2 = i2 + 1) < 0) {
                        CollectionsKt.throwCountOverflow();
                    }
                }
                i = i2;
            }
            ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
            Iterator it3 = list2.iterator();
            while (it3.hasNext()) {
                arrayList3.add(epgDayKey(((EpgParser.ProgramSlot) it3.next()).getStartMillis()));
            }
            int size = CollectionsKt.distinct(arrayList3).size();
            TextView epgHeaderMeta = playerFragment.getEpgHeaderMeta();
            if (epgHeaderMeta != null) {
                if (i > 0 && size > 1) {
                    str = "Bugün " + i + " program • " + size + " gün (" + listTakeLast.size() + ")";
                } else if (i > 0) {
                    str = "Bugün kalan " + i + " program";
                } else {
                    str = size + " günlük akış • " + listTakeLast.size() + " program";
                }
                epgHeaderMeta.setText(str);
                Unit unit4 = Unit.INSTANCE;
            }
            TextView epgHeaderMeta2 = playerFragment.getEpgHeaderMeta();
            if (epgHeaderMeta2 != null) {
                epgHeaderMeta2.setVisibility(0);
                Unit unit5 = Unit.INSTANCE;
            }
            View epgNowRow = playerFragment.getEpgNowRow();
            if (epgNowRow != null) {
                epgNowRow.setVisibility(8);
                Unit unit6 = Unit.INSTANCE;
            }
            View epgNextRow = playerFragment.getEpgNextRow();
            if (epgNextRow != null) {
                epgNextRow.setVisibility(8);
                Unit unit7 = Unit.INSTANCE;
            }
            View epgScheduleHeaderRow = playerFragment.getEpgScheduleHeaderRow();
            if (epgScheduleHeaderRow != null) {
                epgScheduleHeaderRow.setVisibility(8);
                Unit unit8 = Unit.INSTANCE;
            }
            List list3 = listTakeLast;
            renderEpgScheduleRows(playerFragment, list3, jCurrentTimeMillis, programSlot2, simpleDateFormat, simpleDateFormat2);
            list = list3;
            LinearLayout epgTimelineList = playerFragment.getEpgTimelineList();
            if (epgTimelineList != null) {
                epgTimelineList.setVisibility(0);
                Unit unit9 = Unit.INSTANCE;
            }
            TextView epgTimelineText = playerFragment.getEpgTimelineText();
            if (epgTimelineText != null) {
                epgTimelineText.setVisibility(8);
                Unit unit10 = Unit.INSTANCE;
            }
            ScrollView epgTimelineContainer = playerFragment.getEpgTimelineContainer();
            if (epgTimelineContainer != null) {
                epgTimelineContainer.setVisibility(0);
                Unit unit11 = Unit.INSTANCE;
            }
            ScrollView epgTimelineContainer2 = playerFragment.getEpgTimelineContainer();
            if (epgTimelineContainer2 != null) {
                Boolean.valueOf(epgTimelineContainer2.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda20
                    @Override // java.lang.Runnable
                    public final void run() {
                        PlayerFragmentUIKt.refreshEpgOverlayContent$lambda$8(playerFragment);
                    }
                }));
            }
            TextView epgNoData = playerFragment.getEpgNoData();
            if (epgNoData != null) {
                epgNoData.setVisibility(8);
                Unit unit12 = Unit.INSTANCE;
            }
        } else {
            list = listTakeLast;
            String str3 = string4;
            if (str3.length() > 0) {
                updateEpgOverlayDimensions(playerFragment, true);
                TextView epgHeaderMeta3 = playerFragment.getEpgHeaderMeta();
                if (epgHeaderMeta3 != null) {
                    epgHeaderMeta3.setText("Yayın akışı");
                    Unit unit13 = Unit.INSTANCE;
                }
                TextView epgHeaderMeta4 = playerFragment.getEpgHeaderMeta();
                if (epgHeaderMeta4 != null) {
                    epgHeaderMeta4.setVisibility(0);
                    Unit unit14 = Unit.INSTANCE;
                }
                View epgNowRow2 = playerFragment.getEpgNowRow();
                if (epgNowRow2 != null) {
                    epgNowRow2.setVisibility(8);
                    Unit unit15 = Unit.INSTANCE;
                }
                View epgNextRow2 = playerFragment.getEpgNextRow();
                if (epgNextRow2 != null) {
                    epgNextRow2.setVisibility(8);
                    Unit unit16 = Unit.INSTANCE;
                }
                View epgScheduleHeaderRow2 = playerFragment.getEpgScheduleHeaderRow();
                if (epgScheduleHeaderRow2 != null) {
                    epgScheduleHeaderRow2.setVisibility(8);
                    Unit unit17 = Unit.INSTANCE;
                }
                LinearLayout epgTimelineList2 = playerFragment.getEpgTimelineList();
                if (epgTimelineList2 != null) {
                    epgTimelineList2.removeAllViews();
                    Unit unit18 = Unit.INSTANCE;
                }
                LinearLayout epgTimelineList3 = playerFragment.getEpgTimelineList();
                if (epgTimelineList3 != null) {
                    epgTimelineList3.setVisibility(8);
                    Unit unit19 = Unit.INSTANCE;
                }
                TextView epgTimelineText2 = playerFragment.getEpgTimelineText();
                if (epgTimelineText2 != null) {
                    epgTimelineText2.setText(str3);
                    Unit unit20 = Unit.INSTANCE;
                }
                TextView epgTimelineText3 = playerFragment.getEpgTimelineText();
                if (epgTimelineText3 != null) {
                    epgTimelineText3.setVisibility(0);
                    Unit unit21 = Unit.INSTANCE;
                }
                ScrollView epgTimelineContainer3 = playerFragment.getEpgTimelineContainer();
                if (epgTimelineContainer3 != null) {
                    epgTimelineContainer3.setVisibility(0);
                    Unit unit22 = Unit.INSTANCE;
                }
                ScrollView epgTimelineContainer4 = playerFragment.getEpgTimelineContainer();
                if (epgTimelineContainer4 != null) {
                    Boolean.valueOf(epgTimelineContainer4.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda21
                        @Override // java.lang.Runnable
                        public final void run() {
                            PlayerFragmentUIKt.refreshEpgOverlayContent$lambda$9(playerFragment);
                        }
                    }));
                }
                TextView epgNoData2 = playerFragment.getEpgNoData();
                if (epgNoData2 != null) {
                    epgNoData2.setVisibility(8);
                    Unit unit23 = Unit.INSTANCE;
                }
            } else {
                String str4 = string3;
                if (str4.length() > 0) {
                    updateEpgOverlayDimensions(playerFragment, false);
                    List list4 = SequencesKt.toList(SequencesKt.filter(SequencesKt.map(StringsKt.lineSequence(str4), new Function1() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda22
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj2) {
                            return PlayerFragmentUIKt.refreshEpgOverlayContent$lambda$10((String) obj2);
                        }
                    }), new Function1() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda23
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj2) {
                            return Boolean.valueOf(PlayerFragmentUIKt.refreshEpgOverlayContent$lambda$11((String) obj2));
                        }
                    }));
                    String str5 = (String) CollectionsKt.getOrNull(list4, 0);
                    if (str5 == null) {
                        string = null;
                    } else {
                        String str6 = (String) CollectionsKt.getOrNull(list4, 0);
                        if (str6 == null) {
                            str6 = "";
                        }
                        String strSubstringAfter = StringsKt.substringAfter(str5, " ", str6);
                        if (strSubstringAfter != null) {
                            string = StringsKt.trim((CharSequence) strSubstringAfter).toString();
                        } else {
                            string = null;
                        }
                    }
                    String str7 = (String) CollectionsKt.getOrNull(list4, 1);
                    if (str7 == null) {
                        string2 = null;
                    } else {
                        String str8 = (String) CollectionsKt.getOrNull(list4, 1);
                        if (str8 == null) {
                            str8 = "";
                        }
                        String strSubstringAfter2 = StringsKt.substringAfter(str7, " ", str8);
                        if (strSubstringAfter2 != null) {
                            string2 = StringsKt.trim((CharSequence) strSubstringAfter2).toString();
                        } else {
                            string2 = null;
                        }
                    }
                    TextView epgHeaderMeta5 = playerFragment.getEpgHeaderMeta();
                    if (epgHeaderMeta5 != null) {
                        epgHeaderMeta5.setVisibility(8);
                        Unit unit24 = Unit.INSTANCE;
                    }
                    TextView epgNowTime = playerFragment.getEpgNowTime();
                    if (epgNowTime != null) {
                        epgNowTime.setText("ŞU AN");
                        Unit unit25 = Unit.INSTANCE;
                    }
                    TextView epgNowRemaining = playerFragment.getEpgNowRemaining();
                    if (epgNowRemaining != null) {
                        epgNowRemaining.setVisibility(8);
                        Unit unit26 = Unit.INSTANCE;
                    }
                    ProgressBar epgNowProgress = playerFragment.getEpgNowProgress();
                    if (epgNowProgress != null) {
                        epgNowProgress.setVisibility(8);
                        Unit unit27 = Unit.INSTANCE;
                    }
                    TextView epgNowCategory = playerFragment.getEpgNowCategory();
                    if (epgNowCategory != null) {
                        epgNowCategory.setVisibility(8);
                        Unit unit28 = Unit.INSTANCE;
                    }
                    TextView epgNowDesc = playerFragment.getEpgNowDesc();
                    if (epgNowDesc != null) {
                        epgNowDesc.setVisibility(8);
                        Unit unit29 = Unit.INSTANCE;
                    }
                    TextView epgNowTitle = playerFragment.getEpgNowTitle();
                    if (epgNowTitle != null) {
                        epgNowTitle.setText(string != null ? string : "Bilgi yok");
                        Unit unit30 = Unit.INSTANCE;
                    }
                    View epgNowRow3 = playerFragment.getEpgNowRow();
                    if (epgNowRow3 != null) {
                        String str9 = string;
                        epgNowRow3.setVisibility((str9 == null || StringsKt.isBlank(str9)) ? 8 : 0);
                        Unit unit31 = Unit.INSTANCE;
                    }
                    TextView epgNextTime = playerFragment.getEpgNextTime();
                    if (epgNextTime != null) {
                        epgNextTime.setVisibility(8);
                        Unit unit32 = Unit.INSTANCE;
                    }
                    TextView epgNextDesc = playerFragment.getEpgNextDesc();
                    if (epgNextDesc != null) {
                        epgNextDesc.setVisibility(8);
                        Unit unit33 = Unit.INSTANCE;
                    }
                    TextView epgNextTitle = playerFragment.getEpgNextTitle();
                    if (epgNextTitle != null) {
                        epgNextTitle.setText(string2 != null ? string2 : "");
                        Unit unit34 = Unit.INSTANCE;
                    }
                    View epgNextRow3 = playerFragment.getEpgNextRow();
                    if (epgNextRow3 != null) {
                        String str10 = string2;
                        epgNextRow3.setVisibility((str10 == null || StringsKt.isBlank(str10)) ? 8 : 0);
                        Unit unit35 = Unit.INSTANCE;
                    }
                    View epgScheduleHeaderRow3 = playerFragment.getEpgScheduleHeaderRow();
                    if (epgScheduleHeaderRow3 != null) {
                        epgScheduleHeaderRow3.setVisibility(8);
                        Unit unit36 = Unit.INSTANCE;
                    }
                    LinearLayout epgTimelineList4 = playerFragment.getEpgTimelineList();
                    if (epgTimelineList4 != null) {
                        epgTimelineList4.removeAllViews();
                        Unit unit37 = Unit.INSTANCE;
                    }
                    LinearLayout epgTimelineList5 = playerFragment.getEpgTimelineList();
                    if (epgTimelineList5 != null) {
                        epgTimelineList5.setVisibility(8);
                        Unit unit38 = Unit.INSTANCE;
                    }
                    TextView epgTimelineText4 = playerFragment.getEpgTimelineText();
                    if (epgTimelineText4 != null) {
                        epgTimelineText4.setText("");
                        Unit unit39 = Unit.INSTANCE;
                    }
                    TextView epgTimelineText5 = playerFragment.getEpgTimelineText();
                    if (epgTimelineText5 != null) {
                        epgTimelineText5.setVisibility(8);
                        Unit unit40 = Unit.INSTANCE;
                    }
                    ScrollView epgTimelineContainer5 = playerFragment.getEpgTimelineContainer();
                    if (epgTimelineContainer5 != null) {
                        epgTimelineContainer5.setVisibility(8);
                        Unit unit41 = Unit.INSTANCE;
                    }
                    TextView epgNoData3 = playerFragment.getEpgNoData();
                    if (epgNoData3 != null) {
                        epgNoData3.setVisibility(8);
                        Unit unit42 = Unit.INSTANCE;
                    }
                } else {
                    updateEpgOverlayDimensions(playerFragment, false);
                    TextView epgHeaderMeta6 = playerFragment.getEpgHeaderMeta();
                    if (epgHeaderMeta6 != null) {
                        epgHeaderMeta6.setVisibility(8);
                        Unit unit43 = Unit.INSTANCE;
                    }
                    View epgNowRow4 = playerFragment.getEpgNowRow();
                    if (epgNowRow4 != null) {
                        epgNowRow4.setVisibility(8);
                        Unit unit44 = Unit.INSTANCE;
                    }
                    View epgNextRow4 = playerFragment.getEpgNextRow();
                    if (epgNextRow4 != null) {
                        epgNextRow4.setVisibility(8);
                        Unit unit45 = Unit.INSTANCE;
                    }
                    View epgScheduleHeaderRow4 = playerFragment.getEpgScheduleHeaderRow();
                    if (epgScheduleHeaderRow4 != null) {
                        epgScheduleHeaderRow4.setVisibility(8);
                        Unit unit46 = Unit.INSTANCE;
                    }
                    LinearLayout epgTimelineList6 = playerFragment.getEpgTimelineList();
                    if (epgTimelineList6 != null) {
                        epgTimelineList6.removeAllViews();
                        Unit unit47 = Unit.INSTANCE;
                    }
                    LinearLayout epgTimelineList7 = playerFragment.getEpgTimelineList();
                    if (epgTimelineList7 != null) {
                        epgTimelineList7.setVisibility(8);
                        Unit unit48 = Unit.INSTANCE;
                    }
                    TextView epgTimelineText6 = playerFragment.getEpgTimelineText();
                    if (epgTimelineText6 != null) {
                        epgTimelineText6.setText("");
                        Unit unit49 = Unit.INSTANCE;
                    }
                    TextView epgTimelineText7 = playerFragment.getEpgTimelineText();
                    if (epgTimelineText7 != null) {
                        epgTimelineText7.setVisibility(8);
                        Unit unit50 = Unit.INSTANCE;
                    }
                    ScrollView epgTimelineContainer6 = playerFragment.getEpgTimelineContainer();
                    if (epgTimelineContainer6 != null) {
                        epgTimelineContainer6.setVisibility(8);
                        Unit unit51 = Unit.INSTANCE;
                    }
                    TextView epgNoData4 = playerFragment.getEpgNoData();
                    if (epgNoData4 != null) {
                        epgNoData4.setVisibility(0);
                        Unit unit52 = Unit.INSTANCE;
                    }
                }
            }
        }
        Job epgFetchJob = playerFragment.getEpgFetchJob();
        Provider provider = null;
        Object obj2 = null;
        provider = null;
        provider = null;
        provider = null;
        if (epgFetchJob != null) {
            Job.DefaultImpls.cancel$default(epgFetchJob, (CancellationException) null, 1, (Object) null);
            Unit unit53 = Unit.INSTANCE;
        }
        playerFragment.setEpgFetchJob$app_release(null);
        ProgressBar epgLoadingProgress = playerFragment.getEpgLoadingProgress();
        if (epgLoadingProgress != null) {
            epgLoadingProgress.setVisibility(8);
            Unit unit54 = Unit.INSTANCE;
        }
        if (!z || currentChannel == null) {
            return;
        }
        PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
        if (playerViewModel != null && (providerId = playerViewModel.getProviderId()) != null && (mainActivity$app_release = playerFragment.getMainActivity$app_release()) != null && (providers = mainActivity$app_release.getProviders()) != null) {
            for (Object obj3 : providers) {
                if (Intrinsics.areEqual(((Provider) obj3).getId(), providerId)) {
                    obj2 = obj3;
                    break;
                }
            }
            provider = (Provider) obj2;
        }
        EpgDataStore.XtreamEpgTarget xtreamEpgTargetExtractXtreamTarget = EpgDataStore.INSTANCE.extractXtreamTarget(currentChannel, provider);
        boolean z2 = xtreamEpgTargetExtractXtreamTarget != null && EpgDataStore.INSTANCE.shouldFetchXtreamExtendedEpg(currentChannel, slotsForChannel, jCurrentTimeMillis);
        boolean zIsEmpty = slotsForChannel.isEmpty();
        if (z2 || zIsEmpty) {
            String id = currentChannel.getId();
            TextView epgScheduleHeader = playerFragment.getEpgScheduleHeader();
            if (epgScheduleHeader != null) {
                epgScheduleHeader.setText("GÜNÜN YAYIN AKIŞI YÜKLENİYOR...");
                Unit unit55 = Unit.INSTANCE;
            }
            View epgScheduleHeaderRow5 = playerFragment.getEpgScheduleHeaderRow();
            if (epgScheduleHeaderRow5 != null) {
                epgScheduleHeaderRow5.setVisibility(0);
                Unit unit56 = Unit.INSTANCE;
            }
            ProgressBar epgLoadingProgress2 = playerFragment.getEpgLoadingProgress();
            if (epgLoadingProgress2 != null) {
                epgLoadingProgress2.setVisibility(0);
                Unit unit57 = Unit.INSTANCE;
            }
            if (list.isEmpty()) {
                TextView epgHeaderMeta7 = playerFragment.getEpgHeaderMeta();
                if (epgHeaderMeta7 != null) {
                    epgHeaderMeta7.setText("Günün yayın akışı yükleniyor...");
                    Unit unit58 = Unit.INSTANCE;
                }
                TextView epgHeaderMeta8 = playerFragment.getEpgHeaderMeta();
                if (epgHeaderMeta8 != null) {
                    epgHeaderMeta8.setVisibility(0);
                    Unit unit59 = Unit.INSTANCE;
                }
            }
            Channel channel2 = currentChannel;
            Provider provider2 = provider;
            Map<String, String> headersForCurrentChannel = PlayerFragmentChannelsKt.getHeadersForCurrentChannel(playerFragment);
            LifecycleOwner viewLifecycleOwner = playerFragment.getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            playerFragment.setEpgFetchJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass4(z2, xtreamEpgTargetExtractXtreamTarget, channel2, headersForCurrentChannel, zIsEmpty, playerFragment, provider2, id, list, null), 3, null));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void refreshEpgOverlayContent$lambda$8(PlayerFragment playerFragment) {
        ScrollView epgTimelineContainer = playerFragment.getEpgTimelineContainer();
        if (epgTimelineContainer != null) {
            epgTimelineContainer.scrollTo(0, 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void refreshEpgOverlayContent$lambda$9(PlayerFragment playerFragment) {
        ScrollView epgTimelineContainer = playerFragment.getEpgTimelineContainer();
        if (epgTimelineContainer != null) {
            epgTimelineContainer.scrollTo(0, 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String refreshEpgOverlayContent$lambda$10(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return StringsKt.trim((CharSequence) it).toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean refreshEpgOverlayContent$lambda$11(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return !StringsKt.isBlank(it);
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentUIKt$refreshEpgOverlayContent$4, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentUI.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentUIKt$refreshEpgOverlayContent$4", f = "PlayerFragmentUI.kt", i = {0, 1, 2, 2}, l = {3617, 3634, 3637}, m = "invokeSuspend", n = {"loadedAny", "loadedAny", "xmltvUrl", "loadedAny"}, s = {"I$0", "I$0", "L$0", "I$0"}, v = 1)
    static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Channel $channel;
        final /* synthetic */ List<EpgParser.ProgramSlot> $displaySlots;
        final /* synthetic */ String $expectedChannelId;
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ Provider $provider;
        final /* synthetic */ boolean $shouldExpandXmltv;
        final /* synthetic */ boolean $shouldExpandXtream;
        final /* synthetic */ PlayerFragment $this_refreshEpgOverlayContent;
        final /* synthetic */ EpgDataStore.XtreamEpgTarget $xtreamTarget;
        int I$0;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(boolean z, EpgDataStore.XtreamEpgTarget xtreamEpgTarget, Channel channel, Map<String, String> map, boolean z2, PlayerFragment playerFragment, Provider provider, String str, List<EpgParser.ProgramSlot> list, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$shouldExpandXtream = z;
            this.$xtreamTarget = xtreamEpgTarget;
            this.$channel = channel;
            this.$headers = map;
            this.$shouldExpandXmltv = z2;
            this.$this_refreshEpgOverlayContent = playerFragment;
            this.$provider = provider;
            this.$expectedChannelId = str;
            this.$displaySlots = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass4(this.$shouldExpandXtream, this.$xtreamTarget, this.$channel, this.$headers, this.$shouldExpandXmltv, this.$this_refreshEpgOverlayContent, this.$provider, this.$expectedChannelId, this.$displaySlots, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:36:0x0099  */
        /* JADX WARN: Code duplicated, block: B:39:0x00a1  */
        /* JADX WARN: Code duplicated, block: B:57:0x00f9  */
        /* JADX WARN: Code restructure failed: missing block: B:51:0x00e6, code lost:
        
            if (r11 == r0) goto L52;
         */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r11) {
            /*
                Method dump skipped, instruction units count: 375
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentUIKt.AnonymousClass4.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public static final void toggleEpgOverlay(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final LinearLayout epgOverlay = playerFragment.getEpgOverlay();
        if (epgOverlay == null) {
            return;
        }
        if (epgOverlay.getVisibility() == 0) {
            Job epgFetchJob = playerFragment.getEpgFetchJob();
            if (epgFetchJob != null) {
                Job.DefaultImpls.cancel$default(epgFetchJob, (CancellationException) null, 1, (Object) null);
            }
            playerFragment.setEpgFetchJob$app_release(null);
            ProgressBar epgLoadingProgress = playerFragment.getEpgLoadingProgress();
            if (epgLoadingProgress != null) {
                epgLoadingProgress.setVisibility(8);
            }
            playerFragment.setEpgOverlayOpen$app_release(false);
            epgOverlay.setVisibility(8);
            Context contextRequireContext = playerFragment.requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
            if (VpnHelperKt.isTvDevice(contextRequireContext)) {
                playerFragment.getPlayerView$app_release().setControllerShowTimeoutMs(6000);
                playerFragment.getAnimationPlayerView$app_release().setControllerShowTimeoutMs(6000);
            } else {
                playerFragment.getPlayerView$app_release().setControllerShowTimeoutMs(5000);
                playerFragment.getAnimationPlayerView$app_release().setControllerShowTimeoutMs(5000);
            }
            if (!playerFragment.getWasControllerVisibleBeforeEpg()) {
                hideControls(playerFragment);
                return;
            } else {
                showControls(playerFragment);
                return;
            }
        }
        playerFragment.setWasControllerVisibleBeforeEpg$app_release(playerFragment.getIsControllerVisible());
        playerFragment.setEpgOverlayOpen$app_release(true);
        playerFragment.getPlayerView$app_release().setControllerShowTimeoutMs(0);
        playerFragment.getAnimationPlayerView$app_release().setControllerShowTimeoutMs(0);
        showControls(playerFragment);
        refreshEpgOverlayContent(playerFragment, playerFragment.getCurrentChannel(), true);
        epgOverlay.setVisibility(0);
        epgOverlay.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.toggleEpgOverlay$lambda$0(playerFragment, epgOverlay);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void toggleEpgOverlay$lambda$0(PlayerFragment playerFragment, LinearLayout linearLayout) {
        ScrollView epgTimelineContainer = playerFragment.getEpgTimelineContainer();
        if (epgTimelineContainer != null && epgTimelineContainer.getVisibility() == 0) {
            epgTimelineContainer.requestFocus();
        } else {
            linearLayout.requestFocus();
        }
    }

    public static final void saveRadioAnimationPref(PlayerFragment playerFragment, RadioAnimation anim) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(anim, "anim");
        playerFragment.requireContext().getSharedPreferences("radio_anim_prefs", 0).edit().putString("selected_animation", anim.name()).apply();
    }

    public static final RadioAnimation loadRadioAnimationPref(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        String string = playerFragment.requireContext().getSharedPreferences("radio_anim_prefs", 0).getString("selected_animation", "SHUFFLE");
        try {
            Intrinsics.checkNotNull(string);
            return RadioAnimation.valueOf(string);
        } catch (Exception unused) {
            return RadioAnimation.SHUFFLE;
        }
    }

    public static final void showAnimationPickerDialog(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final RadioAnimation[] radioAnimationArrValues = RadioAnimation.values();
        RadioAnimation radioAnimationLoadRadioAnimationPref = loadRadioAnimationPref(playerFragment);
        ArrayList arrayList = new ArrayList(radioAnimationArrValues.length);
        for (RadioAnimation radioAnimation : radioAnimationArrValues) {
            arrayList.add(playerFragment.getString(radioAnimation.getTitleRes()));
        }
        new AlertDialog.Builder(playerFragment.requireContext()).setTitle(playerFragment.getString(R.string.radio_animation_title)).setSingleChoiceItems((String[]) arrayList.toArray(new String[0]), ArraysKt.indexOf(radioAnimationArrValues, radioAnimationLoadRadioAnimationPref), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda100
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                PlayerFragmentUIKt.showAnimationPickerDialog$lambda$1(radioAnimationArrValues, playerFragment, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAnimationPickerDialog$lambda$1(RadioAnimation[] radioAnimationArr, PlayerFragment playerFragment, DialogInterface dialogInterface, int i) {
        RadioAnimation radioAnimation = radioAnimationArr[i];
        saveRadioAnimationPref(playerFragment, radioAnimation);
        applyAnimationSelection(playerFragment, radioAnimation);
        dialogInterface.dismiss();
    }

    public static final void applyAnimationSelection(PlayerFragment playerFragment, RadioAnimation anim) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(anim, "anim");
        playerFragment.setActiveAnimationFiles$app_release(anim.getResourceIds());
        playerFragment.setCurrentMp4Index$app_release(0);
        if (playerFragment.getIsRadioMode() && playerFragment.isAnimationPlayerInitialized$app_release()) {
            PlayerFragmentSetupKt.setupAnimationPlayer(playerFragment);
        }
    }

    private static final List<Tracks.Group> supportedVideoTrackGroups(PlayerFragment playerFragment) {
        if (!playerFragment.isPlayerInitialized$app_release() || playerFragment.getIsRadioMode()) {
            return CollectionsKt.emptyList();
        }
        ImmutableList<Tracks.Group> groups = trackSelectionPlayer(playerFragment).getCurrentTracks().getGroups();
        Intrinsics.checkNotNullExpressionValue(groups, "getGroups(...)");
        ArrayList arrayList = new ArrayList();
        for (Tracks.Group group : groups) {
            Tracks.Group group2 = group;
            if (group2.getType() == 2 && group2.isSupported()) {
                Iterable iterableUntil = RangesKt.until(0, group2.length);
                if (!(iterableUntil instanceof Collection) || !((Collection) iterableUntil).isEmpty()) {
                    Iterator it = iterableUntil.iterator();
                    while (it.hasNext()) {
                        if (group2.isTrackSupported(((IntIterator) it).nextInt())) {
                            arrayList.add(group);
                            break;
                        }
                    }
                }
            }
        }
        return arrayList;
    }

    private static final Player trackSelectionPlayer(PlayerFragment playerFragment) {
        SessionManager sessionManager;
        CastSession currentCastSession;
        CastContext castContext = playerFragment.getCastContext();
        if (castContext != null && (sessionManager = castContext.getSessionManager()) != null && (currentCastSession = sessionManager.getCurrentCastSession()) != null && currentCastSession.isConnected()) {
            CastPlayer castPlayer = playerFragment.getCastPlayer();
            return castPlayer != null ? castPlayer : playerFragment.getPlayer$app_release();
        }
        return playerFragment.getPlayer$app_release();
    }

    private static final int availableQualityTrackCount(PlayerFragment playerFragment) {
        return SequencesKt.count(SequencesKt.distinctBy(SequencesKt.filter(SequencesKt.flatMap(CollectionsKt.asSequence(supportedVideoTrackGroups(playerFragment)), new Function1() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda64
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return PlayerFragmentUIKt.availableQualityTrackCount$lambda$0((Tracks.Group) obj);
            }
        }), new Function1() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda65
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(PlayerFragmentUIKt.availableQualityTrackCount$lambda$1((Format) obj));
            }
        }), new Function1() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda66
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return PlayerFragmentUIKt.availableQualityTrackCount$lambda$2((Format) obj);
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Sequence availableQualityTrackCount$lambda$0(final Tracks.Group group) {
        Intrinsics.checkNotNullParameter(group, "group");
        return SequencesKt.map(SequencesKt.filter(CollectionsKt.asSequence(RangesKt.until(0, group.length)), new Function1() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda57
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(group.isTrackSupported(((Integer) obj).intValue()));
            }
        }), new Function1() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda58
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return group.getTrackFormat(((Integer) obj).intValue());
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean availableQualityTrackCount$lambda$1(Format format) {
        Intrinsics.checkNotNullParameter(format, "format");
        if (format.height > 0 || format.width > 0 || format.bitrate > 0) {
            return true;
        }
        String str = format.label;
        return (str == null || StringsKt.isBlank(str)) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List availableQualityTrackCount$lambda$2(Format format) {
        String lowerCase;
        String string;
        Intrinsics.checkNotNullParameter(format, "format");
        String str = format.label;
        if (str == null || (string = StringsKt.trim((CharSequence) str).toString()) == null) {
            lowerCase = null;
        } else {
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            lowerCase = string.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        return CollectionsKt.listOf(lowerCase, Integer.valueOf(format.height), Integer.valueOf(format.width), Integer.valueOf(format.bitrate));
    }

    public static final boolean shouldShowQualityButton(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        return availableQualityTrackCount(playerFragment) > 1;
    }

    private static final TrackNameProvider buildQualityTrackNameProvider(PlayerFragment playerFragment) {
        final DefaultTrackNameProvider defaultTrackNameProvider = new DefaultTrackNameProvider(playerFragment.getResources());
        return new TrackNameProvider() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda48
            @Override // androidx.media3.ui.TrackNameProvider
            public final String getTrackName(Format format) {
                return PlayerFragmentUIKt.buildQualityTrackNameProvider$lambda$0(defaultTrackNameProvider, format);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String buildQualityTrackNameProvider$lambda$0(DefaultTrackNameProvider defaultTrackNameProvider, Format format) {
        String str;
        String qualityBitrate;
        String string;
        Intrinsics.checkNotNullParameter(format, "format");
        ArrayList arrayList = new ArrayList();
        String str2 = format.label;
        if (str2 != null && (string = StringsKt.trim((CharSequence) str2).toString()) != null) {
            if (StringsKt.isBlank(string) || StringsKt.equals(string, "und", true)) {
                string = null;
            }
            if (string != null) {
                arrayList.add(string);
            }
        }
        if (format.height > 0) {
            str = format.height + "p";
        } else if (format.width > 0) {
            str = format.width + "w";
        } else {
            str = null;
        }
        if (str != null) {
            ArrayList arrayList2 = arrayList;
            if ((arrayList2 instanceof Collection) && arrayList2.isEmpty()) {
                arrayList.add(str);
                break;
            }
            Iterator it = arrayList2.iterator();
            do {
                if (!it.hasNext()) {
                    arrayList.add(str);
                    break;
                }
            } while (!StringsKt.contains((CharSequence) it.next(), (CharSequence) str, true));
        }
        Integer numValueOf = Integer.valueOf(format.bitrate);
        Integer num = numValueOf.intValue() > 0 ? numValueOf : null;
        if (num != null && (qualityBitrate = formatQualityBitrate(num.intValue())) != null) {
            ArrayList arrayList3 = arrayList;
            if ((arrayList3 instanceof Collection) && arrayList3.isEmpty()) {
                arrayList.add(qualityBitrate);
                break;
            }
            Iterator it2 = arrayList3.iterator();
            do {
                if (!it2.hasNext()) {
                    arrayList.add(qualityBitrate);
                    break;
                }
            } while (!StringsKt.equals((String) it2.next(), qualityBitrate, true));
        }
        if (!arrayList.isEmpty()) {
            return CollectionsKt.joinToString$default(arrayList, " • ", null, null, 0, null, null, 62, null);
        }
        return defaultTrackNameProvider.getTrackName(format);
    }

    private static final String formatQualityBitrate(int i) {
        if (i >= 1000000) {
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str = String.format(Locale.US, "%.1f Mbps", Arrays.copyOf(new Object[]{Float.valueOf(i / 1000000.0f)}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            return str;
        }
        return ((int) (i / 1000.0f)) + " Kbps";
    }

    public static final void showQualitySelectionDialog(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!shouldShowQualityButton(playerFragment)) {
            Toast.makeText(playerFragment.requireContext(), playerFragment.getString(R.string.toast_quality_options_unavailable), 0).show();
            return;
        }
        TrackSelectionDialogBuilder trackSelectionDialogBuilder = new TrackSelectionDialogBuilder(playerFragment.requireContext(), playerFragment.getString(R.string.dialog_quality_selection_title), trackSelectionPlayer(playerFragment), 2);
        trackSelectionDialogBuilder.setShowDisableOption(false);
        trackSelectionDialogBuilder.setAllowAdaptiveSelections(false);
        trackSelectionDialogBuilder.setAllowMultipleOverrides(false);
        trackSelectionDialogBuilder.setTrackNameProvider(buildQualityTrackNameProvider(playerFragment));
        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.PlayerFragmentUIKt$showQualitySelectionDialog$lambda$0$$inlined$compareByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                Integer numValueOf = Integer.valueOf(((Format) t2).height);
                if (numValueOf.intValue() <= 0) {
                    numValueOf = null;
                }
                if (numValueOf == null) {
                    numValueOf = -1;
                }
                Integer num = numValueOf;
                Integer numValueOf2 = Integer.valueOf(((Format) t).height);
                Integer num2 = numValueOf2.intValue() > 0 ? numValueOf2 : null;
                return ComparisonsKt.compareValues(num, num2 != null ? num2 : (Comparable) (-1));
            }
        };
        final Comparator comparator2 = new Comparator() { // from class: com.gunes.tv.PlayerFragmentUIKt$showQualitySelectionDialog$lambda$0$$inlined$thenByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator.compare(t, t2);
                if (iCompare != 0) {
                    return iCompare;
                }
                Integer numValueOf = Integer.valueOf(((Format) t2).width);
                if (numValueOf.intValue() <= 0) {
                    numValueOf = null;
                }
                if (numValueOf == null) {
                    numValueOf = -1;
                }
                Integer num = numValueOf;
                Integer numValueOf2 = Integer.valueOf(((Format) t).width);
                Integer num2 = numValueOf2.intValue() > 0 ? numValueOf2 : null;
                return ComparisonsKt.compareValues(num, num2 != null ? num2 : (Comparable) (-1));
            }
        };
        final Comparator comparator3 = new Comparator() { // from class: com.gunes.tv.PlayerFragmentUIKt$showQualitySelectionDialog$lambda$0$$inlined$thenByDescending$2
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator2.compare(t, t2);
                if (iCompare != 0) {
                    return iCompare;
                }
                Integer numValueOf = Integer.valueOf(((Format) t2).bitrate);
                if (numValueOf.intValue() <= 0) {
                    numValueOf = null;
                }
                if (numValueOf == null) {
                    numValueOf = -1;
                }
                Integer num = numValueOf;
                Integer numValueOf2 = Integer.valueOf(((Format) t).bitrate);
                Integer num2 = numValueOf2.intValue() > 0 ? numValueOf2 : null;
                return ComparisonsKt.compareValues(num, num2 != null ? num2 : (Comparable) (-1));
            }
        };
        trackSelectionDialogBuilder.setTrackFormatComparator(new Comparator() { // from class: com.gunes.tv.PlayerFragmentUIKt$showQualitySelectionDialog$lambda$0$$inlined$thenByDescending$3
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator3.compare(t, t2);
                if (iCompare != 0) {
                    return iCompare;
                }
                String str = ((Format) t2).label;
                if (str == null) {
                    str = "";
                }
                String str2 = str;
                String str3 = ((Format) t).label;
                return ComparisonsKt.compareValues(str2, str3 != null ? str3 : "");
            }
        });
        trackSelectionDialogBuilder.build().show();
    }

    public static final void showPlayerSettingsDialog(final PlayerFragment playerFragment) {
        String string;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final Context contextRequireContext = playerFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        final List listListOf = CollectionsKt.listOf((Object[]) new Triple[]{new Triple(PlayerSettingsManager.KEY_MIN_BUFFER, playerFragment.getString(R.string.player_setting_min_buffer), Long.valueOf(PlayerSettingsManager.INSTANCE.getMinBufferMs(contextRequireContext))), new Triple(PlayerSettingsManager.KEY_MAX_BUFFER, playerFragment.getString(R.string.player_setting_max_buffer), Long.valueOf(PlayerSettingsManager.INSTANCE.getMaxBufferMs(contextRequireContext))), new Triple(PlayerSettingsManager.KEY_PLAY_BUFFER, playerFragment.getString(R.string.player_setting_play_buffer), Long.valueOf(PlayerSettingsManager.INSTANCE.getPlayBufferMs(contextRequireContext))), new Triple(PlayerSettingsManager.KEY_BACK_BUFFER, playerFragment.getString(R.string.player_setting_back_buffer), Long.valueOf(PlayerSettingsManager.INSTANCE.getBackBufferMs(contextRequireContext))), new Triple(PlayerSettingsManager.KEY_DOUBLE_TAP, playerFragment.getString(R.string.player_setting_double_tap_seek), Long.valueOf(PlayerSettingsManager.INSTANCE.getDoubleTapMs(contextRequireContext))), new Triple(PlayerSettingsManager.KEY_LIVE_OFFSET, playerFragment.getString(R.string.player_setting_live_seek_back), Long.valueOf(PlayerSettingsManager.INSTANCE.getLiveOffsetMs(contextRequireContext)))});
        String str = playerFragment.getString(R.string.player_setting_decoder_mode) + ":  " + showPlayerSettingsDialog$decoderModeLabel(playerFragment, PlayerSettingsManager.INSTANCE.getDecoderMode(contextRequireContext));
        StringBuilder sb = new StringBuilder();
        sb.append(playerFragment.getString(R.string.player_setting_scale_mode));
        sb.append(":  ");
        int resizeMode = PlayerSettingsManager.INSTANCE.getResizeMode(contextRequireContext);
        if (resizeMode == -1) {
            string = playerFragment.getString(R.string.player_scale_mode_label_auto);
        } else if (resizeMode == 3) {
            string = playerFragment.getString(R.string.player_scale_mode_label_fill);
        } else if (resizeMode == 4) {
            string = playerFragment.getString(R.string.player_scale_mode_label_zoom);
        } else {
            string = playerFragment.getString(R.string.player_scale_mode_label_fit);
        }
        sb.append(string);
        String string2 = sb.toString();
        String str2 = playerFragment.getString(R.string.player_setting_source_switch_mode) + ":  " + showPlayerSettingsDialog$sourceSwitchModeLabel(playerFragment, PlayerSettingsManager.INSTANCE.getSourceSwitchMode(contextRequireContext));
        List listListOf2 = CollectionsKt.listOf((Object[]) new String[]{"✨ Güneş Vision Pro Görüntü Stüdyosu:  " + GunesVisionProEngine.INSTANCE.getSelectedPreset().getShortChip(), "🎧 Güneş Ses Pro Stüdyosu:  " + GunesAudioProEngine.INSTANCE.getSelectedPreset().getShortChip()});
        List<Triple> list = listListOf;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (Triple triple : list) {
            String str3 = (String) triple.component1();
            Object objComponent2 = triple.component2();
            Intrinsics.checkNotNullExpressionValue(objComponent2, "component2(...)");
            arrayList.add(((String) objComponent2) + ":  " + showPlayerSettingsDialog$fmtValue(playerFragment, str3, ((Number) triple.component3()).longValue()));
            string2 = string2;
        }
        String str4 = string2;
        List listPlus = CollectionsKt.plus((Collection) listListOf2, (Iterable) arrayList);
        String string3 = playerFragment.getString(R.string.player_setting_reset_defaults);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        String[] strArr = (String[]) CollectionsKt.plus((Collection) listPlus, (Iterable) CollectionsKt.listOf((Object[]) new String[]{str, str4, str2, string3})).toArray(new String[0]);
        int size = listListOf.size();
        final int i = size + 2;
        final int i2 = size + 3;
        final int i3 = size + 4;
        final int i4 = 5 + size;
        String[] strArr2 = strArr;
        final int i5 = 2;
        new AlertDialog.Builder(contextRequireContext).setTitle(R.string.dialog_player_settings_title).setItems(strArr2, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda99
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i6) {
                PlayerFragmentUIKt.showPlayerSettingsDialog$lambda$4(playerFragment, i5, listListOf, i, i2, i3, i4, contextRequireContext, dialogInterface, i6);
            }
        }).setNegativeButton(R.string.common_close, (DialogInterface.OnClickListener) null).show();
    }

    private static final String showPlayerSettingsDialog$fmtValue(PlayerFragment playerFragment, String str, long j) {
        if (j == 0) {
            String string = playerFragment.getString(R.string.player_setting_live_offset_default);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            return string;
        }
        if (j < 1000) {
            return j + TranslateLanguage.MALAY;
        }
        return (j / ((long) 1000)) + " sn";
    }

    private static final String showPlayerSettingsDialog$decoderModeLabel(PlayerFragment playerFragment, String str) {
        if (Intrinsics.areEqual(str, PlayerSettingsManager.DECODER_MODE_HARDWARE)) {
            String string = playerFragment.getString(R.string.player_setting_decoder_mode_hardware);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            return string;
        }
        if (Intrinsics.areEqual(str, PlayerSettingsManager.DECODER_MODE_SOFTWARE)) {
            String string2 = playerFragment.getString(R.string.player_setting_decoder_mode_software);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            return string2;
        }
        String string3 = playerFragment.getString(R.string.player_setting_decoder_mode_auto);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        return string3;
    }

    private static final String showPlayerSettingsDialog$sourceSwitchModeLabel(PlayerFragment playerFragment, String str) {
        if (Intrinsics.areEqual(str, PlayerSettingsManager.SOURCE_SWITCH_MODE_ASK)) {
            String string = playerFragment.getString(R.string.player_source_switch_mode_ask);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            return string;
        }
        if (Intrinsics.areEqual(str, PlayerSettingsManager.SOURCE_SWITCH_MODE_MANUAL)) {
            String string2 = playerFragment.getString(R.string.player_source_switch_mode_manual);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            return string2;
        }
        String string3 = playerFragment.getString(R.string.player_source_switch_mode_hybrid);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        return string3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPlayerSettingsDialog$lambda$4(PlayerFragment playerFragment, int i, List list, int i2, int i3, int i4, int i5, Context context, DialogInterface dialogInterface, int i6) {
        String currentChannelName;
        Object objM11376constructorimpl;
        String currentChannelName2;
        if (i6 == 0) {
            openVisionProStudioDrawer(playerFragment);
            return;
        }
        if (i6 == 1) {
            openAudioProStudioDrawer(playerFragment);
            return;
        }
        int i7 = i6 - i;
        if (i7 < list.size()) {
            Triple triple = (Triple) list.get(i7);
            String str = (String) triple.component1();
            Object objComponent2 = triple.component2();
            Intrinsics.checkNotNullExpressionValue(objComponent2, "component2(...)");
            showSettingPickerDialog(playerFragment, str, (String) objComponent2);
            return;
        }
        if (i6 == i2) {
            showDecoderModePickerDialog(playerFragment);
            return;
        }
        if (i6 == i3) {
            showScaleModePickerDialog(playerFragment);
            return;
        }
        if (i6 == i4) {
            showSourceSwitchModePickerDialog(playerFragment);
            return;
        }
        if (i6 == i5) {
            PlayerSettingsManager.INSTANCE.resetToDefaults(context);
            AmbilightCinemaController ambilightController = playerFragment.getAmbilightController();
            if (ambilightController != null) {
                ambilightController.setEnabled(false);
            }
            if (playerFragment.isPlayerInitialized$app_release() && !playerFragment.getIsRadioMode()) {
                GunesVisionProEngine gunesVisionProEngine = GunesVisionProEngine.INSTANCE;
                ExoPlayer player$app_release = playerFragment.getPlayer$app_release();
                boolean zAreEqual = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live");
                Channel currentChannel = playerFragment.getCurrentChannel();
                String id = currentChannel != null ? currentChannel.getId() : null;
                Channel currentChannel2 = playerFragment.getCurrentChannel();
                if (currentChannel2 == null || (currentChannelName2 = currentChannel2.getName()) == null) {
                    currentChannelName2 = playerFragment.getCurrentChannelName();
                }
                String str2 = currentChannelName2;
                Channel currentChannel3 = playerFragment.getCurrentChannel();
                gunesVisionProEngine.syncAndApply(context, player$app_release, zAreEqual, id, str2, currentChannel3 != null ? currentChannel3.getCategory() : null, playerFragment.getActivity());
                GunesVisionProEngine.applyFrameRateMatching$default(GunesVisionProEngine.INSTANCE, playerFragment.getActivity(), playerFragment.getPlayer$app_release(), false, 0.0f, 8, null);
            }
            GunesAudioProEngine gunesAudioProEngine = GunesAudioProEngine.INSTANCE;
            boolean zAreEqual2 = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live");
            boolean isRadioMode = playerFragment.getIsRadioMode();
            Channel currentChannel4 = playerFragment.getCurrentChannel();
            String id2 = currentChannel4 != null ? currentChannel4.getId() : null;
            Channel currentChannel5 = playerFragment.getCurrentChannel();
            if (currentChannel5 == null || (currentChannelName = currentChannel5.getName()) == null) {
                currentChannelName = playerFragment.getCurrentChannelName();
            }
            String str3 = currentChannelName;
            Channel currentChannel6 = playerFragment.getCurrentChannel();
            gunesAudioProEngine.syncAndApply(context, zAreEqual2, isRadioMode, id2, str3, currentChannel6 != null ? currentChannel6.getCategory() : null);
            updateVisionProButtonUI(playerFragment);
            updateAudioProButtonUI(playerFragment);
            playerFragment.setCurrentScaleMode$app_release(-1);
            PlayerFragmentGestureKt.applyEffectiveScaleMode$default(playerFragment, 0, 1, null);
            if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(playerFragment.getInPlayerChannelRecyclerView$app_release());
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11383isSuccessimpl(objM11376constructorimpl)) {
                    applyInPlayerChannelListLayout$default(playerFragment, context, false, 2, null);
                }
            }
            Toast.makeText(context, playerFragment.getString(R.string.toast_player_settings_reset), 1).show();
        }
    }

    public static final void showChannelListLayoutPickerDialog(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final Context contextRequireContext = playerFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        final List listListOf = CollectionsKt.listOf((Object[]) new String[]{"horizontal", PlayerSettingsManager.CHANNEL_LIST_LAYOUT_VERTICAL});
        new AlertDialog.Builder(contextRequireContext).setTitle(R.string.player_setting_channel_list_layout).setSingleChoiceItems(new String[]{playerFragment.getString(R.string.player_channel_list_layout_horizontal), playerFragment.getString(R.string.player_channel_list_layout_vertical)}, RangesKt.coerceAtLeast(listListOf.indexOf(PlayerSettingsManager.INSTANCE.getChannelListLayout(contextRequireContext)), 0), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda94
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                PlayerFragmentUIKt.showChannelListLayoutPickerDialog$lambda$0(contextRequireContext, listListOf, playerFragment, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showChannelListLayoutPickerDialog$lambda$0(Context context, List list, PlayerFragment playerFragment, DialogInterface dialogInterface, int i) {
        Object objM11376constructorimpl;
        PlayerSettingsManager.INSTANCE.setString(context, PlayerSettingsManager.KEY_CHANNEL_LIST_LAYOUT, (String) list.get(i));
        dialogInterface.dismiss();
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            try {
                Result.Companion companion = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(playerFragment.getInPlayerChannelRecyclerView$app_release());
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11383isSuccessimpl(objM11376constructorimpl)) {
                applyInPlayerChannelListLayout$default(playerFragment, context, false, 2, null);
            }
        }
        Toast.makeText(context, playerFragment.getString(R.string.toast_player_channel_list_layout_saved), 0).show();
    }

    public static final void showDecoderModePickerDialog(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final Context contextRequireContext = playerFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        final List listListOf = CollectionsKt.listOf((Object[]) new String[]{"auto", PlayerSettingsManager.DECODER_MODE_HARDWARE, PlayerSettingsManager.DECODER_MODE_SOFTWARE});
        new AlertDialog.Builder(contextRequireContext).setTitle(R.string.player_setting_decoder_mode).setSingleChoiceItems(new String[]{playerFragment.getString(R.string.player_setting_decoder_mode_auto), playerFragment.getString(R.string.player_setting_decoder_mode_hardware), playerFragment.getString(R.string.player_setting_decoder_mode_software)}, RangesKt.coerceAtLeast(listListOf.indexOf(PlayerSettingsManager.INSTANCE.getDecoderMode(contextRequireContext)), 0), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda12
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                PlayerFragmentUIKt.showDecoderModePickerDialog$lambda$0(contextRequireContext, listListOf, playerFragment, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showDecoderModePickerDialog$lambda$0(Context context, List list, PlayerFragment playerFragment, DialogInterface dialogInterface, int i) {
        PlayerSettingsManager.INSTANCE.setString(context, PlayerSettingsManager.KEY_DECODER_MODE, (String) list.get(i));
        dialogInterface.dismiss();
        Toast.makeText(context, playerFragment.getString(R.string.toast_player_setting_saved_restart_player), 0).show();
    }

    public static final void showSourceSwitchModePickerDialog(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final Context contextRequireContext = playerFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        final List listListOf = CollectionsKt.listOf((Object[]) new String[]{"hybrid", PlayerSettingsManager.SOURCE_SWITCH_MODE_ASK, PlayerSettingsManager.SOURCE_SWITCH_MODE_MANUAL});
        new AlertDialog.Builder(contextRequireContext).setTitle(R.string.player_setting_source_switch_mode).setSingleChoiceItems(new String[]{playerFragment.getString(R.string.player_source_switch_mode_hybrid), playerFragment.getString(R.string.player_source_switch_mode_ask), playerFragment.getString(R.string.player_source_switch_mode_manual)}, RangesKt.coerceAtLeast(listListOf.indexOf(PlayerSettingsManager.INSTANCE.getSourceSwitchMode(contextRequireContext)), 0), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda33
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                PlayerFragmentUIKt.showSourceSwitchModePickerDialog$lambda$0(contextRequireContext, listListOf, playerFragment, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSourceSwitchModePickerDialog$lambda$0(Context context, List list, PlayerFragment playerFragment, DialogInterface dialogInterface, int i) {
        PlayerSettingsManager.INSTANCE.setSourceSwitchMode(context, (String) list.get(i));
        dialogInterface.dismiss();
        Toast.makeText(context, playerFragment.getString(R.string.toast_player_setting_saved), 0).show();
    }

    /* JADX WARN: Code duplicated, block: B:32:0x01a9 A[LOOP:0: B:30:0x01a3->B:32:0x01a9, LOOP_END] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static final void showSettingPickerDialog(final PlayerFragment playerFragment, final String key, String label) {
        Pair pair;
        Pair pair2;
        ArrayList arrayList;
        Iterator it;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        Intrinsics.checkNotNullParameter(label, "label");
        final Context contextRequireContext = playerFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        switch (key.hashCode()) {
            case -1714498241:
                if (key.equals(PlayerSettingsManager.KEY_LIVE_OFFSET)) {
                    pair = new Pair(CollectionsKt.listOf((Object[]) new Long[]{0L, 10000L, 20000L, 30000L, Long.valueOf(LiveStreamQualityMonitor.REBUFFER_WINDOW_MS), 60000L}), Long.valueOf(PlayerSettingsManager.INSTANCE.getLiveOffsetMs(contextRequireContext)));
                    final List list = (List) pair.component1();
                    long jLongValue = ((Number) pair.component2()).longValue();
                    List list2 = list;
                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                    it = list2.iterator();
                    while (it.hasNext()) {
                        arrayList.add(showSettingPickerDialog$fmtValue(playerFragment, ((Number) it.next()).longValue()));
                    }
                    new AlertDialog.Builder(contextRequireContext).setTitle(label).setSingleChoiceItems((String[]) arrayList.toArray(new String[0]), RangesKt.coerceAtLeast(list.indexOf(Long.valueOf(jLongValue)), 0), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda73
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i) {
                            PlayerFragmentUIKt.showSettingPickerDialog$lambda$0(list, contextRequireContext, key, playerFragment, dialogInterface, i);
                        }
                    }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
                    break;
                }
                break;
            case -1606382952:
                if (key.equals(PlayerSettingsManager.KEY_BACK_BUFFER)) {
                    pair = new Pair(CollectionsKt.listOf((Object[]) new Long[]{0L, 5000L, 10000L, 15000L, 30000L, 60000L}), Long.valueOf(PlayerSettingsManager.INSTANCE.getBackBufferMs(contextRequireContext)));
                    final List list3 = (List) pair.component1();
                    long jLongValue2 = ((Number) pair.component2()).longValue();
                    List list4 = list3;
                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list4, 10));
                    it = list4.iterator();
                    while (it.hasNext()) {
                        arrayList.add(showSettingPickerDialog$fmtValue(playerFragment, ((Number) it.next()).longValue()));
                    }
                    new AlertDialog.Builder(contextRequireContext).setTitle(label).setSingleChoiceItems((String[]) arrayList.toArray(new String[0]), RangesKt.coerceAtLeast(list3.indexOf(Long.valueOf(jLongValue2)), 0), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda73
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i) {
                            PlayerFragmentUIKt.showSettingPickerDialog$lambda$0(list3, contextRequireContext, key, playerFragment, dialogInterface, i);
                        }
                    }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
                    break;
                }
                break;
            case -983332147:
                if (key.equals(PlayerSettingsManager.KEY_MIN_BUFFER)) {
                    pair2 = new Pair(CollectionsKt.listOf((Object[]) new Long[]{0L, 5000L, 10000L, 15000L, 30000L, 60000L, 90000L}), Long.valueOf(PlayerSettingsManager.INSTANCE.getMinBufferMs(contextRequireContext)));
                    pair = pair2;
                    final List list5 = (List) pair.component1();
                    long jLongValue3 = ((Number) pair.component2()).longValue();
                    List list6 = list5;
                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list6, 10));
                    it = list6.iterator();
                    while (it.hasNext()) {
                        arrayList.add(showSettingPickerDialog$fmtValue(playerFragment, ((Number) it.next()).longValue()));
                    }
                    new AlertDialog.Builder(contextRequireContext).setTitle(label).setSingleChoiceItems((String[]) arrayList.toArray(new String[0]), RangesKt.coerceAtLeast(list5.indexOf(Long.valueOf(jLongValue3)), 0), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda73
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i) {
                            PlayerFragmentUIKt.showSettingPickerDialog$lambda$0(list5, contextRequireContext, key, playerFragment, dialogInterface, i);
                        }
                    }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
                }
                break;
            case -911096917:
                if (key.equals(PlayerSettingsManager.KEY_PLAY_BUFFER)) {
                    pair = new Pair(CollectionsKt.listOf((Object[]) new Long[]{0L, 500L, 1000L, 2000L, Long.valueOf(C.DEFAULT_MAX_SEEK_TO_PREVIOUS_POSITION_MS), 5000L, 10000L}), Long.valueOf(PlayerSettingsManager.INSTANCE.getPlayBufferMs(contextRequireContext)));
                    final List list7 = (List) pair.component1();
                    long jLongValue4 = ((Number) pair.component2()).longValue();
                    List list8 = list7;
                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list8, 10));
                    it = list8.iterator();
                    while (it.hasNext()) {
                        arrayList.add(showSettingPickerDialog$fmtValue(playerFragment, ((Number) it.next()).longValue()));
                    }
                    new AlertDialog.Builder(contextRequireContext).setTitle(label).setSingleChoiceItems((String[]) arrayList.toArray(new String[0]), RangesKt.coerceAtLeast(list7.indexOf(Long.valueOf(jLongValue4)), 0), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda73
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i) {
                            PlayerFragmentUIKt.showSettingPickerDialog$lambda$0(list7, contextRequireContext, key, playerFragment, dialogInterface, i);
                        }
                    }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
                    break;
                }
                break;
            case 125513712:
                if (key.equals(PlayerSettingsManager.KEY_DOUBLE_TAP)) {
                    pair2 = new Pair(CollectionsKt.listOf((Object[]) new Long[]{5000L, 10000L, 15000L, 20000L, 30000L}), Long.valueOf(PlayerSettingsManager.INSTANCE.getDoubleTapMs(contextRequireContext)));
                    pair = pair2;
                    final List list9 = (List) pair.component1();
                    long jLongValue5 = ((Number) pair.component2()).longValue();
                    List list10 = list9;
                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list10, 10));
                    it = list10.iterator();
                    while (it.hasNext()) {
                        arrayList.add(showSettingPickerDialog$fmtValue(playerFragment, ((Number) it.next()).longValue()));
                    }
                    new AlertDialog.Builder(contextRequireContext).setTitle(label).setSingleChoiceItems((String[]) arrayList.toArray(new String[0]), RangesKt.coerceAtLeast(list9.indexOf(Long.valueOf(jLongValue5)), 0), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda73
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i) {
                            PlayerFragmentUIKt.showSettingPickerDialog$lambda$0(list9, contextRequireContext, key, playerFragment, dialogInterface, i);
                        }
                    }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
                    break;
                }
                break;
            case 839635835:
                if (key.equals(PlayerSettingsManager.KEY_MAX_BUFFER)) {
                    pair = new Pair(CollectionsKt.listOf((Object[]) new Long[]{0L, 15000L, 30000L, 60000L, 90000L, 120000L, Long.valueOf(LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS)}), Long.valueOf(PlayerSettingsManager.INSTANCE.getMaxBufferMs(contextRequireContext)));
                    final List list11 = (List) pair.component1();
                    long jLongValue6 = ((Number) pair.component2()).longValue();
                    List list12 = list11;
                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list12, 10));
                    it = list12.iterator();
                    while (it.hasNext()) {
                        arrayList.add(showSettingPickerDialog$fmtValue(playerFragment, ((Number) it.next()).longValue()));
                    }
                    new AlertDialog.Builder(contextRequireContext).setTitle(label).setSingleChoiceItems((String[]) arrayList.toArray(new String[0]), RangesKt.coerceAtLeast(list11.indexOf(Long.valueOf(jLongValue6)), 0), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda73
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i) {
                            PlayerFragmentUIKt.showSettingPickerDialog$lambda$0(list11, contextRequireContext, key, playerFragment, dialogInterface, i);
                        }
                    }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
                    break;
                }
                break;
        }
    }

    private static final String showSettingPickerDialog$fmtValue(PlayerFragment playerFragment, long j) {
        if (j == 0) {
            String string = playerFragment.getString(R.string.player_setting_live_offset_default);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            return string;
        }
        if (j < 1000) {
            return j + TranslateLanguage.MALAY;
        }
        return (j / ((long) 1000)) + " sn";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSettingPickerDialog$lambda$0(List list, Context context, String str, PlayerFragment playerFragment, DialogInterface dialogInterface, int i) {
        String string;
        PlayerSettingsManager.INSTANCE.setLong(context, str, ((Number) list.get(i)).longValue());
        dialogInterface.dismiss();
        if (Intrinsics.areEqual(str, PlayerSettingsManager.KEY_DOUBLE_TAP)) {
            string = playerFragment.getString(R.string.toast_player_setting_saved);
        } else {
            string = Intrinsics.areEqual(str, PlayerSettingsManager.KEY_LIVE_OFFSET) ? playerFragment.getString(R.string.toast_player_setting_saved_next_channel) : playerFragment.getString(R.string.toast_player_setting_saved_restart_player);
        }
        Intrinsics.checkNotNull(string);
        Toast.makeText(context, string, 0).show();
    }

    public static final void updateLockStateUI(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getIsScreenLocked()) {
            updateOverlayVisibility(playerFragment, false);
            playerFragment.getPlayerView$app_release().setUseController(false);
            playerFragment.getAnimationPlayerView$app_release().setUseController(false);
            ImageButton btnScreenLockCenter = playerFragment.getBtnScreenLockCenter();
            if (btnScreenLockCenter != null) {
                btnScreenLockCenter.setVisibility(8);
            }
            TextView tvLockCenterText = playerFragment.getTvLockCenterText();
            if (tvLockCenterText != null) {
                tvLockCenterText.setVisibility(8);
                return;
            }
            return;
        }
        ImageButton btnScreenLockCenter2 = playerFragment.getBtnScreenLockCenter();
        if (btnScreenLockCenter2 != null) {
            btnScreenLockCenter2.setVisibility(8);
        }
        TextView tvLockCenterText2 = playerFragment.getTvLockCenterText();
        if (tvLockCenterText2 != null) {
            tvLockCenterText2.setVisibility(8);
        }
        playerFragment.getPlayerView$app_release().setUseController(true);
        playerFragment.getAnimationPlayerView$app_release().setUseController(true);
        updateOverlayVisibility(playerFragment, playerFragment.getIsControllerVisible());
    }

    public static final void showLockCenterButtonTemporarily(final PlayerFragment playerFragment) {
        ImageButton btnScreenLockCenter;
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        ViewPropertyAnimator viewPropertyAnimatorAlpha;
        ViewPropertyAnimator duration;
        ViewPropertyAnimator viewPropertyAnimatorAnimate2;
        ViewPropertyAnimator viewPropertyAnimatorAlpha2;
        ViewPropertyAnimator duration2;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        ImageButton btnScreenLockCenter2 = playerFragment.getBtnScreenLockCenter();
        if (btnScreenLockCenter2 != null) {
            btnScreenLockCenter2.setVisibility(0);
        }
        TextView tvLockCenterText = playerFragment.getTvLockCenterText();
        if (tvLockCenterText != null) {
            tvLockCenterText.setVisibility(0);
        }
        ImageButton btnScreenLockCenter3 = playerFragment.getBtnScreenLockCenter();
        if (btnScreenLockCenter3 != null && (viewPropertyAnimatorAnimate2 = btnScreenLockCenter3.animate()) != null && (viewPropertyAnimatorAlpha2 = viewPropertyAnimatorAnimate2.alpha(1.0f)) != null && (duration2 = viewPropertyAnimatorAlpha2.setDuration(200L)) != null) {
            duration2.start();
        }
        TextView tvLockCenterText2 = playerFragment.getTvLockCenterText();
        if (tvLockCenterText2 != null && (viewPropertyAnimatorAnimate = tvLockCenterText2.animate()) != null && (viewPropertyAnimatorAlpha = viewPropertyAnimatorAnimate.alpha(1.0f)) != null && (duration = viewPropertyAnimatorAlpha.setDuration(200L)) != null) {
            duration.start();
        }
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.showLockCenterButtonTemporarily$lambda$0(playerFragment);
            }
        };
        ImageButton btnScreenLockCenter4 = playerFragment.getBtnScreenLockCenter();
        Object tag = btnScreenLockCenter4 != null ? btnScreenLockCenter4.getTag() : null;
        Runnable runnable2 = tag instanceof Runnable ? (Runnable) tag : null;
        if (runnable2 != null && (btnScreenLockCenter = playerFragment.getBtnScreenLockCenter()) != null) {
            btnScreenLockCenter.removeCallbacks(runnable2);
        }
        ImageButton btnScreenLockCenter5 = playerFragment.getBtnScreenLockCenter();
        if (btnScreenLockCenter5 != null) {
            btnScreenLockCenter5.setTag(runnable);
        }
        ImageButton btnScreenLockCenter6 = playerFragment.getBtnScreenLockCenter();
        if (btnScreenLockCenter6 != null) {
            btnScreenLockCenter6.postDelayed(runnable, C.DEFAULT_MAX_SEEK_TO_PREVIOUS_POSITION_MS);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLockCenterButtonTemporarily$lambda$0(final PlayerFragment playerFragment) {
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        ViewPropertyAnimator viewPropertyAnimatorAlpha;
        ViewPropertyAnimator duration;
        ViewPropertyAnimator viewPropertyAnimatorWithEndAction;
        ViewPropertyAnimator viewPropertyAnimatorAnimate2;
        ViewPropertyAnimator viewPropertyAnimatorAlpha2;
        ViewPropertyAnimator duration2;
        if (playerFragment.getIsScreenLocked()) {
            TextView tvLockCenterText = playerFragment.getTvLockCenterText();
            if (tvLockCenterText != null && (viewPropertyAnimatorAnimate2 = tvLockCenterText.animate()) != null && (viewPropertyAnimatorAlpha2 = viewPropertyAnimatorAnimate2.alpha(0.0f)) != null && (duration2 = viewPropertyAnimatorAlpha2.setDuration(300L)) != null) {
                duration2.start();
            }
            ImageButton btnScreenLockCenter = playerFragment.getBtnScreenLockCenter();
            if (btnScreenLockCenter == null || (viewPropertyAnimatorAnimate = btnScreenLockCenter.animate()) == null || (viewPropertyAnimatorAlpha = viewPropertyAnimatorAnimate.alpha(0.0f)) == null || (duration = viewPropertyAnimatorAlpha.setDuration(300L)) == null || (viewPropertyAnimatorWithEndAction = duration.withEndAction(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda32
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentUIKt.showLockCenterButtonTemporarily$lambda$0$0(playerFragment);
                }
            })) == null) {
                return;
            }
            viewPropertyAnimatorWithEndAction.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLockCenterButtonTemporarily$lambda$0$0(PlayerFragment playerFragment) {
        ImageButton btnScreenLockCenter = playerFragment.getBtnScreenLockCenter();
        if (btnScreenLockCenter != null) {
            btnScreenLockCenter.setVisibility(8);
        }
        TextView tvLockCenterText = playerFragment.getTvLockCenterText();
        if (tvLockCenterText != null) {
            tvLockCenterText.setVisibility(8);
        }
    }

    /* JADX WARN: Code duplicated, block: B:33:0x009a  */
    public static final void showMediaNotFoundDialog(final PlayerFragment playerFragment, String title, String message) {
        final String webPageUrl;
        int iMin;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(message, "message");
        if (!playerFragment.isAdded() || playerFragment.getContext() == null) {
            return;
        }
        Context contextRequireContext = playerFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (StringsKt.isBlank(title)) {
            title = playerFragment.getString(R.string.player_iframe_media_not_found_title);
            Intrinsics.checkNotNullExpressionValue(title, "getString(...)");
        }
        String iframeTitle = playerFragment.getIframeTitle();
        if (iframeTitle == null || StringsKt.isBlank(iframeTitle)) {
            iframeTitle = null;
        }
        StringBuilder sb = new StringBuilder();
        String str = iframeTitle;
        if (str != null && !StringsKt.isBlank(str)) {
            sb.append("🎬 ");
            sb.append(iframeTitle);
            sb.append("\n\n");
        }
        if (StringsKt.isBlank(message)) {
            message = playerFragment.getString(R.string.player_iframe_media_not_found_message);
            Intrinsics.checkNotNullExpressionValue(message, "getString(...)");
        }
        sb.append(message);
        String string = sb.toString();
        String iframeUrl = playerFragment.getIframeUrl();
        if (iframeUrl == null) {
            webPageUrl = playerFragment.getWebPageUrl();
        } else {
            webPageUrl = StringsKt.isBlank(iframeUrl) ? null : iframeUrl;
            if (webPageUrl == null) {
                webPageUrl = playerFragment.getWebPageUrl();
            }
        }
        AlertDialog.Builder onCancelListener = new AlertDialog.Builder(contextRequireContext).setTitle("🔍 " + title).setMessage(string).setPositiveButton(R.string.player_iframe_media_not_found_action_back, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda68
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                PlayerFragmentUIKt.showMediaNotFoundDialog$lambda$3(playerFragment, dialogInterface, i);
            }
        }).setCancelable(true).setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda69
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface dialogInterface) {
                PlayerFragmentUIKt.showMediaNotFoundDialog$lambda$4(playerFragment, dialogInterface);
            }
        });
        String str2 = webPageUrl;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            onCancelListener.setNeutralButton("🌐 Tarayıcıda Aç", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda70
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    PlayerFragmentUIKt.showMediaNotFoundDialog$lambda$5(playerFragment, webPageUrl, dialogInterface, i);
                }
            });
        }
        AlertDialog alertDialogCreate = onCancelListener.create();
        alertDialogCreate.show();
        DisplayMetrics displayMetrics = contextRequireContext.getResources().getDisplayMetrics();
        boolean z = contextRequireContext.getResources().getConfiguration().orientation == 2;
        if (z) {
            iMin = Math.min(displayMetrics.widthPixels - 80, (int) (WindowSizeClass.HEIGHT_DP_MEDIUM_LOWER_BOUND * displayMetrics.density));
        } else {
            iMin = Math.min(displayMetrics.widthPixels - 40, (int) (420 * displayMetrics.density));
        }
        int i = z ? (int) (displayMetrics.heightPixels * 0.9f) : -2;
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setLayout(iMin, i);
        }
        Button button = alertDialogCreate.getButton(-1);
        if (button != null) {
            button.setFocusable(true);
            button.setFocusableInTouchMode(true);
            button.requestFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showMediaNotFoundDialog$lambda$3(PlayerFragment playerFragment, DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        playerFragment.getParentFragmentManager().popBackStack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showMediaNotFoundDialog$lambda$4(PlayerFragment playerFragment, DialogInterface dialogInterface) {
        playerFragment.getParentFragmentManager().popBackStack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showMediaNotFoundDialog$lambda$5(PlayerFragment playerFragment, String str, DialogInterface dialogInterface, int i) {
        String str2;
        dialogInterface.dismiss();
        playerFragment.getParentFragmentManager().popBackStack();
        int vodSourceId = playerFragment.getVodSourceId() != -1 ? playerFragment.getVodSourceId() : -1;
        WebBrowserFragment.Companion companion = WebBrowserFragment.INSTANCE;
        String playbackOrigin = playerFragment.getPlaybackOrigin();
        String vodStreamId = playerFragment.getVodStreamId();
        String currentChannelName = playerFragment.getCurrentChannelName();
        if (currentChannelName == null) {
            VodItem currentVodItem = playerFragment.getCurrentVodItem();
            currentChannelName = currentVodItem != null ? currentVodItem.getName() : null;
            if (currentChannelName == null) {
                currentChannelName = playerFragment.getIframeTitle();
            }
        }
        String str3 = currentChannelName;
        String vodPosterUrl = playerFragment.getVodPosterUrl();
        if (vodPosterUrl != null) {
            str2 = vodPosterUrl;
        } else {
            VodItem currentVodItem2 = playerFragment.getCurrentVodItem();
            if (currentVodItem2 != null) {
                vodPosterUrl = currentVodItem2.getPosterUrl();
                str2 = vodPosterUrl;
            } else {
                str2 = null;
            }
        }
        String vodTmdbId = playerFragment.getVodTmdbId();
        if (vodTmdbId == null) {
            vodTmdbId = playerFragment.getIframeTmdbId();
        }
        String str4 = vodTmdbId;
        String vodImdbId = playerFragment.getVodImdbId();
        if (vodImdbId == null) {
            vodImdbId = playerFragment.getIframeImdbId();
        }
        String str5 = vodImdbId;
        Integer vodEpisodeNumber = playerFragment.getVodEpisodeNumber();
        if (vodEpisodeNumber == null) {
            vodEpisodeNumber = playerFragment.getIframeSeason();
        }
        Integer num = vodEpisodeNumber;
        Integer vodEpisodeNumber2 = playerFragment.getVodEpisodeNumber();
        if (vodEpisodeNumber2 == null) {
            vodEpisodeNumber2 = playerFragment.getIframeEpisode();
        }
        playerFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, WebBrowserFragment.Companion.newInstance$default(companion, false, str, playbackOrigin, vodSourceId, vodStreamId, str3, str2, str4, str5, num, vodEpisodeNumber2, 1, null)).addToBackStack(null).commit();
    }

    public static final void updateMediaInfoOverlay(PlayerFragment playerFragment) {
        View mediaAudioRow;
        View mediaNetworkRow;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getContext() != null && playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.isPlayerInitialized$app_release()) {
            updateOsdBadges(playerFragment);
            if (!playerFragment.getIsNerdStatsVisibleManually() || !playerFragment.getIsControllerVisible() || playerFragment.getIsScreenLocked()) {
                View mediaInfoContainer = playerFragment.getMediaInfoContainer();
                if (mediaInfoContainer != null) {
                    mediaInfoContainer.setVisibility(8);
                    return;
                }
                return;
            }
            MediaVideoDetails mediaVideoDetailsExtractVideoDetails = PlayerMediaInfoHelper.INSTANCE.extractVideoDetails(playerFragment.getPlayer$app_release());
            if (mediaVideoDetailsExtractVideoDetails != null && !playerFragment.getIsRadioMode()) {
                TextView tvMediaVideoInfo = playerFragment.getTvMediaVideoInfo();
                if (tvMediaVideoInfo != null) {
                    tvMediaVideoInfo.setText(mediaVideoDetailsExtractVideoDetails.toDisplayText());
                }
                View mediaVideoRow = playerFragment.getMediaVideoRow();
                if (mediaVideoRow != null) {
                    mediaVideoRow.setVisibility(0);
                }
            } else {
                View mediaVideoRow2 = playerFragment.getMediaVideoRow();
                if (mediaVideoRow2 != null) {
                    mediaVideoRow2.setVisibility(8);
                }
            }
            MediaAudioDetails mediaAudioDetailsExtractAudioDetails = PlayerMediaInfoHelper.INSTANCE.extractAudioDetails(playerFragment.getPlayer$app_release());
            if (mediaAudioDetailsExtractAudioDetails != null) {
                TextView tvMediaAudioInfo = playerFragment.getTvMediaAudioInfo();
                if (tvMediaAudioInfo != null) {
                    tvMediaAudioInfo.setText(mediaAudioDetailsExtractAudioDetails.toDisplayText());
                }
                View mediaAudioRow2 = playerFragment.getMediaAudioRow();
                if (mediaAudioRow2 != null) {
                    mediaAudioRow2.setVisibility(0);
                }
            } else {
                View mediaAudioRow3 = playerFragment.getMediaAudioRow();
                if (mediaAudioRow3 != null) {
                    mediaAudioRow3.setVisibility(8);
                }
            }
            updateMediaStreamQuality(playerFragment);
            View mediaVideoRow3 = playerFragment.getMediaVideoRow();
            if ((mediaVideoRow3 != null && mediaVideoRow3.getVisibility() == 0) || (((mediaAudioRow = playerFragment.getMediaAudioRow()) != null && mediaAudioRow.getVisibility() == 0) || ((mediaNetworkRow = playerFragment.getMediaNetworkRow()) != null && mediaNetworkRow.getVisibility() == 0))) {
                View mediaInfoContainer2 = playerFragment.getMediaInfoContainer();
                if (mediaInfoContainer2 != null) {
                    mediaInfoContainer2.setVisibility(0);
                }
                playerFragment.setHasShownInitialMediaInfo$app_release(true);
                return;
            }
            View mediaInfoContainer3 = playerFragment.getMediaInfoContainer();
            if (mediaInfoContainer3 != null) {
                mediaInfoContainer3.setVisibility(8);
            }
        }
    }

    public static final void updateMediaStreamQuality(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getContext() != null && playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.isPlayerInitialized$app_release()) {
            String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
            if (activeResolvedPlaybackUrl == null && (activeResolvedPlaybackUrl = playerFragment.getPlayUrl()) == null) {
                activeResolvedPlaybackUrl = "";
            }
            String strExtractStreamQualityText = PlayerMediaInfoHelper.INSTANCE.extractStreamQualityText(playerFragment.getPlayer$app_release(), activeResolvedPlaybackUrl, playerFragment.getPlaybackMode());
            if (strExtractStreamQualityText != null && strExtractStreamQualityText.length() != 0) {
                TextView tvMediaNetworkInfo = playerFragment.getTvMediaNetworkInfo();
                if (tvMediaNetworkInfo != null) {
                    tvMediaNetworkInfo.setText(strExtractStreamQualityText);
                }
                View mediaNetworkRow = playerFragment.getMediaNetworkRow();
                if (mediaNetworkRow != null) {
                    mediaNetworkRow.setVisibility(0);
                    return;
                }
                return;
            }
            View mediaNetworkRow2 = playerFragment.getMediaNetworkRow();
            if (mediaNetworkRow2 != null) {
                mediaNetworkRow2.setVisibility(8);
            }
        }
    }

    public static final void startMediaInfoSpeedUpdates(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        stopMediaInfoSpeedUpdates(playerFragment);
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$startMediaInfoSpeedUpdates$runnable$1
            @Override // java.lang.Runnable
            public void run() {
                if (playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.getIsControllerVisible() && playerFragment.getIsNerdStatsVisibleManually()) {
                    PlayerFragmentUIKt.updateMediaStreamQuality(playerFragment);
                    View view = playerFragment.getView();
                    if (view != null) {
                        view.postDelayed(this, 1000L);
                    }
                }
            }
        };
        playerFragment.setMediaInfoUpdateRunnable$app_release(runnable);
        View view = playerFragment.getView();
        if (view != null) {
            view.postDelayed(runnable, 1000L);
        }
    }

    public static final void stopMediaInfoSpeedUpdates(PlayerFragment playerFragment) {
        View view;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable mediaInfoUpdateRunnable = playerFragment.getMediaInfoUpdateRunnable();
        if (mediaInfoUpdateRunnable != null && (view = playerFragment.getView()) != null) {
            view.removeCallbacks(mediaInfoUpdateRunnable);
        }
        playerFragment.setMediaInfoUpdateRunnable$app_release(null);
    }

    private static final void applyWindowCutoutInsets$updatePadding(PlayerFragment playerFragment, View view, WindowInsetsCompat windowInsetsCompat) {
        int identifier;
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        Insets insets = windowInsetsCompat != null ? windowInsetsCompat.getInsets(WindowInsetsCompat.Type.displayCutout()) : null;
        Insets insets2 = windowInsetsCompat != null ? windowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars()) : null;
        DisplayCutoutCompat displayCutout = windowInsetsCompat != null ? windowInsetsCompat.getDisplayCutout() : null;
        int iMax = Math.max(insets != null ? insets.top : 0, Math.max(insets2 != null ? insets2.top : 0, displayCutout != null ? displayCutout.getSafeInsetTop() : 0));
        int iMax2 = Math.max(insets != null ? insets.left : 0, Math.max(insets2 != null ? insets2.left : 0, displayCutout != null ? displayCutout.getSafeInsetLeft() : 0));
        int iMax3 = Math.max(insets != null ? insets.right : 0, Math.max(insets2 != null ? insets2.right : 0, displayCutout != null ? displayCutout.getSafeInsetRight() : 0));
        if (iMax == 0 && context.getResources().getConfiguration().orientation == 1 && (identifier = context.getResources().getIdentifier("status_bar_height", "dimen", "android")) > 0) {
            iMax = context.getResources().getDimensionPixelSize(identifier);
        }
        if (Build.VERSION.SDK_INT >= 28) {
            WindowInsets rootWindowInsets = view.getRootWindowInsets();
            DisplayCutout displayCutout2 = rootWindowInsets != null ? rootWindowInsets.getDisplayCutout() : null;
            if (displayCutout2 != null) {
                iMax = Math.max(iMax, displayCutout2.getSafeInsetTop());
                iMax2 = Math.max(iMax2, displayCutout2.getSafeInsetLeft());
                iMax3 = Math.max(iMax3, displayCutout2.getSafeInsetRight());
            }
        }
        int iPlayerDp = playerDp(playerFragment, 12);
        int iPlayerDp2 = playerDp(playerFragment, 16);
        int iPlayerDp3 = playerDp(playerFragment, 16);
        int iPlayerDp4 = playerDp(playerFragment, 14);
        View osdTopContainer = playerFragment.getOsdTopContainer();
        if (osdTopContainer != null) {
            osdTopContainer.setPaddingRelative(iPlayerDp2 + iMax2, iPlayerDp + iMax, iPlayerDp3 + iMax3, iPlayerDp4);
        }
    }

    public static final void applyWindowCutoutInsets(final PlayerFragment playerFragment, final View root) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(root, "root");
        ViewCompat.setOnApplyWindowInsetsListener(root, new OnApplyWindowInsetsListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda97
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                return PlayerFragmentUIKt.applyWindowCutoutInsets$lambda$0(playerFragment, root, view, windowInsetsCompat);
            }
        });
        WindowInsetsCompat rootWindowInsets = ViewCompat.getRootWindowInsets(root);
        if (rootWindowInsets == null) {
            rootWindowInsets = null;
        }
        applyWindowCutoutInsets$updatePadding(playerFragment, root, rootWindowInsets);
        ViewCompat.requestApplyInsets(root);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WindowInsetsCompat applyWindowCutoutInsets$lambda$0(PlayerFragment playerFragment, View view, View view2, WindowInsetsCompat windowInsets) {
        Intrinsics.checkNotNullParameter(view2, "<unused var>");
        Intrinsics.checkNotNullParameter(windowInsets, "windowInsets");
        applyWindowCutoutInsets$updatePadding(playerFragment, view, windowInsets);
        return windowInsets;
    }

    public static final boolean focusPlayPauseButton(PlayerFragment playerFragment) {
        View viewFindViewById;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View view = playerFragment.getView();
        if (view == null || (viewFindViewById = view.findViewById(R.id.btn_player_play_pause)) == null || !viewFindViewById.isShown()) {
            return false;
        }
        viewFindViewById.setFocusable(true);
        viewFindViewById.setFocusableInTouchMode(true);
        return viewFindViewById.requestFocus();
    }

    public static final void postFocusPlayPause(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final View view = playerFragment.getView();
        if (view == null) {
            return;
        }
        view.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda98
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.postFocusPlayPause$lambda$0(playerFragment, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void postFocusPlayPause$lambda$0(final PlayerFragment playerFragment, View view) {
        if (focusPlayPauseButton(playerFragment)) {
            return;
        }
        view.postDelayed(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.focusPlayPauseButton(playerFragment);
            }
        }, 100L);
    }

    public static final String formatSpeedLabel(float f) {
        float fRound = Math.round(f * 100) / 100.0f;
        if (fRound == 1.0f) {
            return "1.0x";
        }
        if (fRound == 2.0f) {
            return "2.0x";
        }
        if (fRound == 3.0f) {
            return "3.0x";
        }
        if (fRound == 0.5f) {
            return "0.5x";
        }
        float f2 = 10 * fRound;
        if (Math.abs(f2 - Math.round(f2)) < 0.01f) {
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str = String.format(Locale.US, "%.2fx", Arrays.copyOf(new Object[]{Float.valueOf(fRound)}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            return str;
        }
        StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
        String str2 = String.format(Locale.US, "%.2fx", Arrays.copyOf(new Object[]{Float.valueOf(fRound)}, 1));
        Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
        return str2;
    }

    public static final void updateSpeedButtonUI(PlayerFragment playerFragment) {
        String str;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        float currentPlaybackSpeed = playerFragment.getCurrentPlaybackSpeed();
        boolean z = Math.abs(currentPlaybackSpeed - 1.0f) >= 0.02f;
        TextView tvSpeedText = playerFragment.getTvSpeedText();
        if (tvSpeedText != null) {
            if (z) {
                str = "⚡ " + formatSpeedLabel(currentPlaybackSpeed);
            } else {
                str = "⚡ Kare Hızlandırma";
            }
            tvSpeedText.setText(str);
        }
        View btnSpeed = playerFragment.getBtnSpeed();
        if (btnSpeed != null) {
            btnSpeed.setSelected(z);
        }
        int iAccent = AppColors.INSTANCE.accent(context);
        int color = ContextCompat.getColor(context, android.R.color.white);
        ImageView ivSpeedIcon = playerFragment.getIvSpeedIcon();
        if (ivSpeedIcon != null) {
            if (!z) {
                iAccent = color;
            }
            ivSpeedIcon.setColorFilter(iAccent);
        }
    }

    public static /* synthetic */ void applyPlaybackSpeed$default(PlayerFragment playerFragment, float f, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        applyPlaybackSpeed(playerFragment, f, z);
    }

    public static final void applyPlaybackSpeed(PlayerFragment playerFragment, float f, boolean z) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        float fCoerceIn = RangesKt.coerceIn(Math.round(f * 100) / 100.0f, 0.25f, 3.0f);
        playerFragment.setCurrentPlaybackSpeed$app_release(fCoerceIn);
        if (playerFragment.isPlayerInitialized$app_release()) {
            playerFragment.getPlayer$app_release().setPlaybackParameters(new PlaybackParameters(fCoerceIn, 1.0f));
        }
        if (playerFragment.isSubtitleManagerInitialized$app_release()) {
            playerFragment.getSubtitleManager$app_release().notifyPlaybackSpeedChanged();
        }
        updateSpeedButtonUI(playerFragment);
        Context context = playerFragment.getContext();
        if (context == null || !z || Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsRadioMode()) {
            return;
        }
        PlayerSettingsManager.INSTANCE.setPlaybackSpeed(context, fCoerceIn);
    }

    public static final boolean isSpeedBoostEligible(PlayerFragment playerFragment) {
        int playbackState;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        return (playerFragment.getContext() == null || !playerFragment.isPlayerInitialized$app_release() || playerFragment.getIsScreenLocked() || playerFragment.getIsInPictureInPictureModeCompat() || playerFragment.getIsRadioMode() || (playbackState = playerFragment.getPlayer$app_release().getPlaybackState()) == 1 || playbackState == 4 || !playerFragment.getPlayer$app_release().getPlayWhenReady()) ? false : true;
    }

    public static /* synthetic */ void startSpeedBoost$default(PlayerFragment playerFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        startSpeedBoost(playerFragment, z);
    }

    public static final void startSpeedBoost(PlayerFragment playerFragment, boolean z) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!playerFragment.getIsSpeedBoostActive() && isSpeedBoostEligible(playerFragment)) {
            playerFragment.setSpeedBoostActive$app_release(true);
            playerFragment.setSpeedBoostToggled$app_release(z);
            playerFragment.setPreBoostPlaybackSpeed$app_release(playerFragment.getCurrentPlaybackSpeed());
            applyPlaybackSpeed(playerFragment, 2.0f, false);
            try {
                View view = playerFragment.getView();
                if (view != null) {
                    view.performHapticFeedback(0);
                }
            } catch (Exception unused) {
            }
            showSpeedBoostPill(playerFragment, z);
        }
    }

    public static final void cancelPendingLiveSpeedBoostBufferingCheck(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable liveSpeedBoostBufferingRunnable = playerFragment.getLiveSpeedBoostBufferingRunnable();
        if (liveSpeedBoostBufferingRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(liveSpeedBoostBufferingRunnable);
        }
        playerFragment.setLiveSpeedBoostBufferingRunnable$app_release(null);
    }

    public static final void stopSpeedBoost(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        cancelPendingLiveSpeedBoostBufferingCheck(playerFragment);
        if (playerFragment.getIsSpeedBoostActive()) {
            playerFragment.setSpeedBoostActive$app_release(false);
            playerFragment.setSpeedBoostToggled$app_release(false);
            applyPlaybackSpeed(playerFragment, playerFragment.getPreBoostPlaybackSpeed(), false);
            hideSpeedBoostPill(playerFragment);
        }
    }

    public static final void toggleSpeedBoost(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getIsSpeedBoostActive()) {
            stopSpeedBoost(playerFragment);
        } else {
            startSpeedBoost(playerFragment, true);
        }
    }

    public static final void showSpeedBoostPill(PlayerFragment playerFragment, boolean z) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View speedBoostPill = playerFragment.getSpeedBoostPill();
        if (speedBoostPill == null) {
            return;
        }
        TextView tvSpeedBoostText = playerFragment.getTvSpeedBoostText();
        if (tvSpeedBoostText != null) {
            tvSpeedBoostText.setText(z ? "2X Hız (Kilitli)" : "2X Hız");
        }
        ViewPropertyAnimator viewPropertyAnimatorAnimate = speedBoostPill.animate();
        if (viewPropertyAnimatorAnimate != null) {
            viewPropertyAnimatorAnimate.cancel();
        }
        speedBoostPill.setAlpha(0.0f);
        speedBoostPill.setScaleX(0.85f);
        speedBoostPill.setScaleY(0.85f);
        speedBoostPill.setVisibility(0);
        speedBoostPill.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(180L).setInterpolator(new DecelerateInterpolator()).start();
    }

    public static final void hideSpeedBoostPill(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final View speedBoostPill = playerFragment.getSpeedBoostPill();
        if (speedBoostPill == null) {
            return;
        }
        ViewPropertyAnimator viewPropertyAnimatorAnimate = speedBoostPill.animate();
        if (viewPropertyAnimatorAnimate != null) {
            viewPropertyAnimatorAnimate.cancel();
        }
        speedBoostPill.animate().alpha(0.0f).scaleX(0.85f).scaleY(0.85f).setDuration(150L).setInterpolator(new AccelerateInterpolator()).withEndAction(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                speedBoostPill.setVisibility(8);
            }
        }).start();
    }

    public static final void showLiveEdgeReachedPill(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final View speedBoostPill = playerFragment.getSpeedBoostPill();
        if (speedBoostPill == null) {
            return;
        }
        TextView tvSpeedBoostText = playerFragment.getTvSpeedBoostText();
        if (tvSpeedBoostText != null) {
            tvSpeedBoostText.setText("Canlı Yayın (1X)");
        }
        ViewPropertyAnimator viewPropertyAnimatorAnimate = speedBoostPill.animate();
        if (viewPropertyAnimatorAnimate != null) {
            viewPropertyAnimatorAnimate.cancel();
        }
        speedBoostPill.setAlpha(0.0f);
        speedBoostPill.setScaleX(0.85f);
        speedBoostPill.setScaleY(0.85f);
        speedBoostPill.setVisibility(0);
        speedBoostPill.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(180L).setInterpolator(new DecelerateInterpolator()).withEndAction(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda71
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.showLiveEdgeReachedPill$lambda$0(speedBoostPill, playerFragment);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLiveEdgeReachedPill$lambda$0(View view, final PlayerFragment playerFragment) {
        view.postDelayed(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.showLiveEdgeReachedPill$lambda$0$0(playerFragment);
            }
        }, 1000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLiveEdgeReachedPill$lambda$0$0(PlayerFragment playerFragment) {
        if (!playerFragment.isAdded() || playerFragment.getView() == null) {
            return;
        }
        hideSpeedBoostPill(playerFragment);
    }

    public static final void showPlaybackSpeedDialog(final PlayerFragment playerFragment) {
        int iMin;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.dialog_playback_speed, (ViewGroup) null);
        final TextView textView = (TextView) viewInflate.findViewById(R.id.tv_hero_speed_value);
        final TextView textView2 = (TextView) viewInflate.findViewById(R.id.tv_hero_speed_badge);
        final TextView textView3 = (TextView) viewInflate.findViewById(R.id.tv_hero_speed_desc);
        final Button button = (Button) viewInflate.findViewById(R.id.btn_speed_reset);
        ImageButton imageButton = (ImageButton) viewInflate.findViewById(R.id.btn_close_speed_dialog);
        ImageButton imageButton2 = (ImageButton) viewInflate.findViewById(R.id.btn_speed_minus);
        SeekBar seekBar = (SeekBar) viewInflate.findViewById(R.id.sb_speed);
        ImageButton imageButton3 = (ImageButton) viewInflate.findViewById(R.id.btn_speed_plus);
        Map mapMapOf = MapsKt.mapOf(TuplesKt.to(viewInflate.findViewById(R.id.btn_preset_0_5), Float.valueOf(0.5f)), TuplesKt.to(viewInflate.findViewById(R.id.btn_preset_0_75), Float.valueOf(0.75f)), TuplesKt.to(viewInflate.findViewById(R.id.btn_preset_1_0), Float.valueOf(1.0f)), TuplesKt.to(viewInflate.findViewById(R.id.btn_preset_1_10), Float.valueOf(1.1f)), TuplesKt.to(viewInflate.findViewById(R.id.btn_preset_1_15), Float.valueOf(1.15f)), TuplesKt.to(viewInflate.findViewById(R.id.btn_preset_1_20), Float.valueOf(1.2f)), TuplesKt.to(viewInflate.findViewById(R.id.btn_preset_1_25), Float.valueOf(1.25f)), TuplesKt.to(viewInflate.findViewById(R.id.btn_preset_1_50), Float.valueOf(1.5f)), TuplesKt.to(viewInflate.findViewById(R.id.btn_preset_1_75), Float.valueOf(1.75f)), TuplesKt.to(viewInflate.findViewById(R.id.btn_preset_2_0), Float.valueOf(2.0f)));
        seekBar.setKeyProgressIncrement(1);
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        showPlaybackSpeedDialog$updateDialogViews(textView, textView2, playerFragment, context, textView3, button, booleanRef, seekBar, mapMapOf, playerFragment.getCurrentPlaybackSpeed());
        final Map map = mapMapOf;
        final SeekBar seekBar2 = seekBar;
        SeekBar.OnSeekBarChangeListener onSeekBarChangeListener = new SeekBar.OnSeekBarChangeListener() { // from class: com.gunes.tv.PlayerFragmentUIKt.showPlaybackSpeedDialog.1
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar3) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar3) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar3, int progress, boolean fromUser) {
                if (!fromUser || booleanRef.element) {
                    return;
                }
                float fShowPlaybackSpeedDialog$progressToSpeed = PlayerFragmentUIKt.showPlaybackSpeedDialog$progressToSpeed(progress);
                PlayerFragmentUIKt.applyPlaybackSpeed$default(playerFragment, fShowPlaybackSpeedDialog$progressToSpeed, false, 2, null);
                PlayerFragmentUIKt.showPlaybackSpeedDialog$updateDialogViews(textView, textView2, playerFragment, context, textView3, button, booleanRef, seekBar2, map, fShowPlaybackSpeedDialog$progressToSpeed);
            }
        };
        final TextView textView4 = textView;
        final TextView textView5 = textView2;
        final Context context2 = context;
        final TextView textView6 = textView3;
        final Button button2 = button;
        final Ref.BooleanRef booleanRef2 = booleanRef;
        seekBar2.setOnSeekBarChangeListener(onSeekBarChangeListener);
        imageButton2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PlayerFragmentUIKt.showPlaybackSpeedDialog$lambda$1(playerFragment, textView4, textView5, context2, textView6, button2, booleanRef2, seekBar2, map, view);
            }
        });
        imageButton3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PlayerFragmentUIKt.showPlaybackSpeedDialog$lambda$2(playerFragment, textView4, textView5, context2, textView6, button2, booleanRef2, seekBar2, map, view);
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PlayerFragmentUIKt.showPlaybackSpeedDialog$lambda$3(playerFragment, textView4, textView5, context2, textView6, button2, booleanRef2, seekBar2, map, view);
            }
        });
        for (Map.Entry entry : map.entrySet()) {
            Button button3 = (Button) entry.getKey();
            final float fFloatValue = ((Number) entry.getValue()).floatValue();
            if (button3 != null) {
                final Map map2 = map;
                final SeekBar seekBar3 = seekBar2;
                final Ref.BooleanRef booleanRef3 = booleanRef2;
                final Button button4 = button2;
                final TextView textView7 = textView6;
                final Context context3 = context2;
                final TextView textView8 = textView5;
                final TextView textView9 = textView4;
                View.OnClickListener onClickListener = new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda17
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        PlayerFragmentUIKt.showPlaybackSpeedDialog$lambda$4$0(playerFragment, fFloatValue, textView9, textView8, context3, textView7, button4, booleanRef3, seekBar3, map2, view);
                    }
                };
                textView4 = textView9;
                textView5 = textView8;
                context2 = context3;
                textView6 = textView7;
                button2 = button4;
                booleanRef2 = booleanRef3;
                seekBar2 = seekBar3;
                map = map2;
                button3.setOnClickListener(onClickListener);
            }
        }
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context2).setView(viewInflate).create();
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setDimAmount(0.6f);
        }
        alertDialogCreate.show();
        DisplayMetrics displayMetrics = context2.getResources().getDisplayMetrics();
        boolean z = context2.getResources().getConfiguration().orientation == 2;
        if (z) {
            iMin = Math.min(displayMetrics.widthPixels - 80, (int) (WindowSizeClass.HEIGHT_DP_MEDIUM_LOWER_BOUND * displayMetrics.density));
        } else {
            iMin = Math.min(displayMetrics.widthPixels - 40, (int) (420 * displayMetrics.density));
        }
        int i = z ? (int) (displayMetrics.heightPixels * 0.9f) : -2;
        Window window2 = alertDialogCreate.getWindow();
        if (window2 != null) {
            window2.setLayout(iMin, i);
        }
        viewInflate.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.showPlaybackSpeedDialog$lambda$7(map, seekBar2, playerFragment);
            }
        });
    }

    private static final int showPlaybackSpeedDialog$speedToProgress(float f) {
        return RangesKt.coerceIn(Math.round((RangesKt.coerceIn(f, 0.25f, 2.0f) - 0.25f) / 0.05f), 0, 35);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float showPlaybackSpeedDialog$progressToSpeed(int i) {
        return Math.round(((i * 0.05f) + 0.25f) * 100) / 100.0f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPlaybackSpeedDialog$updateDialogViews(TextView textView, TextView textView2, PlayerFragment playerFragment, Context context, TextView textView3, Button button, Ref.BooleanRef booleanRef, SeekBar seekBar, Map<Button, Float> map, float f) {
        float f2 = 100;
        float fRound = Math.round(f * f2) / 100.0f;
        textView.setText(formatSpeedLabel(fRound));
        if (fRound == 1.0f) {
            textView2.setText(playerFragment.getString(R.string.player_speed_normal));
            textView2.setTextColor(AppColors.INSTANCE.accent(context));
            textView3.setText(playerFragment.getString(R.string.player_setting_live_offset_default));
            button.setVisibility(8);
        } else if (fRound > 1.0f) {
            int iRound = Math.round((fRound - 1.0f) * f2);
            String string = playerFragment.getString(fRound <= 1.25f ? R.string.player_speed_fast : R.string.player_speed_very_fast);
            Intrinsics.checkNotNull(string);
            textView2.setText(string);
            textView2.setTextColor(AppColors.INSTANCE.warning(context));
            textView3.setText("+%" + iRound + " daha hızlı oynatılıyor");
            button.setVisibility(0);
        } else {
            int iRound2 = Math.round((1.0f - fRound) * f2);
            textView2.setText(playerFragment.getString(R.string.player_speed_slow));
            textView2.setTextColor(AppColors.INSTANCE.focus(context));
            textView3.setText("-%" + iRound2 + " daha yavaş oynatılıyor");
            button.setVisibility(0);
        }
        if (!booleanRef.element) {
            booleanRef.element = true;
            seekBar.setProgress(showPlaybackSpeedDialog$speedToProgress(fRound));
            booleanRef.element = false;
        }
        for (Map.Entry<Button, Float> entry : map.entrySet()) {
            Button key = entry.getKey();
            float fFloatValue = entry.getValue().floatValue();
            if (key != null) {
                key.setSelected(Math.abs(fFloatValue - fRound) < 0.02f);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPlaybackSpeedDialog$lambda$1(PlayerFragment playerFragment, TextView textView, TextView textView2, Context context, TextView textView3, Button button, Ref.BooleanRef booleanRef, SeekBar seekBar, Map map, View view) {
        float fRound = Math.round(RangesKt.coerceIn(playerFragment.getCurrentPlaybackSpeed() - 0.05f, 0.25f, 2.0f) * 100) / 100.0f;
        applyPlaybackSpeed$default(playerFragment, fRound, false, 2, null);
        showPlaybackSpeedDialog$updateDialogViews(textView, textView2, playerFragment, context, textView3, button, booleanRef, seekBar, map, fRound);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPlaybackSpeedDialog$lambda$2(PlayerFragment playerFragment, TextView textView, TextView textView2, Context context, TextView textView3, Button button, Ref.BooleanRef booleanRef, SeekBar seekBar, Map map, View view) {
        float fRound = Math.round(RangesKt.coerceIn(playerFragment.getCurrentPlaybackSpeed() + 0.05f, 0.25f, 2.0f) * 100) / 100.0f;
        applyPlaybackSpeed$default(playerFragment, fRound, false, 2, null);
        showPlaybackSpeedDialog$updateDialogViews(textView, textView2, playerFragment, context, textView3, button, booleanRef, seekBar, map, fRound);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPlaybackSpeedDialog$lambda$3(PlayerFragment playerFragment, TextView textView, TextView textView2, Context context, TextView textView3, Button button, Ref.BooleanRef booleanRef, SeekBar seekBar, Map map, View view) {
        applyPlaybackSpeed$default(playerFragment, 1.0f, false, 2, null);
        showPlaybackSpeedDialog$updateDialogViews(textView, textView2, playerFragment, context, textView3, button, booleanRef, seekBar, map, 1.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPlaybackSpeedDialog$lambda$4$0(PlayerFragment playerFragment, float f, TextView textView, TextView textView2, Context context, TextView textView3, Button button, Ref.BooleanRef booleanRef, SeekBar seekBar, Map map, View view) {
        applyPlaybackSpeed$default(playerFragment, f, false, 2, null);
        showPlaybackSpeedDialog$updateDialogViews(textView, textView2, playerFragment, context, textView3, button, booleanRef, seekBar, map, f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPlaybackSpeedDialog$lambda$7(Map map, SeekBar seekBar, PlayerFragment playerFragment) {
        Object next;
        Object next2;
        SeekBar seekBar2;
        Iterator it = map.entrySet().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (Math.abs(((Number) ((Map.Entry) next).getValue()).floatValue() - playerFragment.getCurrentPlaybackSpeed()) >= 0.02f);
        Map.Entry entry = (Map.Entry) next;
        Button button = entry != null ? (Button) entry.getKey() : null;
        if (button != null) {
            seekBar2 = button;
        } else {
            Iterator it2 = map.entrySet().iterator();
            do {
                if (!it2.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it2.next();
            } while (((Number) ((Map.Entry) next2).getValue()).floatValue() != 1.0f);
            Map.Entry entry2 = (Map.Entry) next2;
            Button button2 = entry2 != null ? (Button) entry2.getKey() : null;
            seekBar2 = button2 != null ? button2 : seekBar;
        }
        if (seekBar2 != null) {
            seekBar2.requestFocus();
        }
    }

    public static final boolean shouldShowStreamSourceButton(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            return playerFragment.getVodAvailableSources$app_release().size() > 1;
        }
        Channel currentChannel = playerFragment.getCurrentChannel();
        return currentChannel != null && MainActivityKt.allStreamSources(currentChannel).size() > 1;
    }

    /* JADX WARN: Code duplicated, block: B:52:0x00bd A[PHI: r4 r7
      0x00bd: PHI (r4v12 int) = (r4v5 int), (r4v20 int) binds: [B:55:0x00de, B:51:0x00bb] A[DONT_GENERATE, DONT_INLINE]
      0x00bd: PHI (r7v9 int) = (r7v6 int), (r7v14 int) binds: [B:55:0x00de, B:51:0x00bb] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:53:0x00bf A[PHI: r4 r7
      0x00bf: PHI (r4v6 int) = (r4v5 int), (r4v20 int) binds: [B:55:0x00de, B:51:0x00bb] A[DONT_GENERATE, DONT_INLINE]
      0x00bf: PHI (r7v7 int) = (r7v6 int), (r7v14 int) binds: [B:55:0x00de, B:51:0x00bb] A[DONT_GENERATE, DONT_INLINE]] */
    public static final void updateStreamSourceButtonUI(PlayerFragment playerFragment) {
        int iCoerceIn;
        int size;
        boolean z;
        String str;
        String name;
        String string;
        View btnStreamSource;
        String label;
        String string2;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        Channel currentChannel = playerFragment.getCurrentChannel();
        String str2 = null;
        List<ChannelStreamSource> listAllStreamSources = currentChannel != null ? MainActivityKt.allStreamSources(currentChannel) : null;
        if (listAllStreamSources == null) {
            listAllStreamSources = CollectionsKt.emptyList();
        }
        boolean z2 = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && listAllStreamSources.size() > 1;
        boolean z3 = !Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.getVodAvailableSources$app_release().size() > 1;
        if (!z2 && !z3) {
            View btnStreamSource2 = playerFragment.getBtnStreamSource();
            if (btnStreamSource2 != null) {
                btnStreamSource2.setVisibility(8);
            }
        } else {
            if (z2) {
                String playUrl = playerFragment.getPlayUrl();
                String string3 = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
                if (string3 == null) {
                    string3 = "";
                }
                Iterator<ChannelStreamSource> it = listAllStreamSources.iterator();
                int i = 0;
                while (true) {
                    if (!it.hasNext()) {
                        i = -1;
                        break;
                    } else if (Intrinsics.areEqual(StringsKt.trim((CharSequence) it.next().getUrl()).toString(), string3)) {
                        break;
                    } else {
                        i++;
                    }
                }
                Integer numValueOf = Integer.valueOf(i);
                if (numValueOf.intValue() < 0) {
                    numValueOf = null;
                }
                iCoerceIn = numValueOf != null ? numValueOf.intValue() : 0;
                size = listAllStreamSources.size();
                if (iCoerceIn > 0) {
                    z = true;
                } else {
                    z = false;
                }
            } else {
                iCoerceIn = RangesKt.coerceIn(playerFragment.getCurrentVodSourceIndex(), 0, RangesKt.coerceAtLeast(playerFragment.getVodAvailableSources$app_release().size() - 1, 0));
                size = playerFragment.getVodAvailableSources$app_release().size();
                if (iCoerceIn > 0) {
                    z = true;
                } else {
                    z = false;
                }
            }
            if (z2) {
                ChannelStreamSource channelStreamSource = (ChannelStreamSource) CollectionsKt.getOrNull(listAllStreamSources, iCoerceIn);
                if (channelStreamSource != null && (label = channelStreamSource.getLabel()) != null && (string2 = StringsKt.trim((CharSequence) label).toString()) != null && string2.length() > 0) {
                    str2 = string2;
                }
                if (str2 != null && !StringsKt.equals(str2, "Ana Yayın", true) && !StringsKt.startsWith(str2, "Yedek", true)) {
                    str = "📡 K" + (iCoerceIn + 1) + ": " + str2;
                } else {
                    str = "📡 Kaynak " + (iCoerceIn + 1) + "/" + size;
                }
            } else {
                MHubEngine.MHubSourceItem mHubSourceItem = (MHubEngine.MHubSourceItem) CollectionsKt.getOrNull(playerFragment.getVodAvailableSources$app_release(), iCoerceIn);
                if (mHubSourceItem != null && (name = mHubSourceItem.getName()) != null && (string = StringsKt.trim((CharSequence) name).toString()) != null && string.length() > 0) {
                    str2 = string;
                }
                if (str2 != null) {
                    str = "📡 K" + (iCoerceIn + 1) + ": " + str2;
                } else {
                    str = "📡 Kaynak " + (iCoerceIn + 1) + "/" + size;
                }
            }
            TextView tvStreamSourceText = playerFragment.getTvStreamSourceText();
            if (tvStreamSourceText != null) {
                tvStreamSourceText.setText(str);
            }
            View btnStreamSource3 = playerFragment.getBtnStreamSource();
            if (btnStreamSource3 != null) {
                btnStreamSource3.setSelected(z);
            }
            int iAccent = AppColors.INSTANCE.accent(context);
            int color = ContextCompat.getColor(context, android.R.color.white);
            ImageView ivStreamSourceIcon = playerFragment.getIvStreamSourceIcon();
            if (ivStreamSourceIcon != null) {
                if (!z) {
                    iAccent = color;
                }
                ivStreamSourceIcon.setColorFilter(iAccent);
            }
            if (playerFragment.getIsControllerVisible() && !playerFragment.getIsInPictureInPictureModeCompat() && (btnStreamSource = playerFragment.getBtnStreamSource()) != null) {
                btnStreamSource.setVisibility(0);
            }
        }
        updateOsdBadges(playerFragment);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x020c  */
    /* JADX WARN: Code duplicated, block: B:103:0x020f  */
    /* JADX WARN: Code duplicated, block: B:104:0x0228  */
    /* JADX WARN: Code duplicated, block: B:108:0x023c  */
    /* JADX WARN: Code duplicated, block: B:110:0x023f  */
    /* JADX WARN: Code duplicated, block: B:111:0x0280  */
    /* JADX WARN: Code duplicated, block: B:114:0x02b1  */
    /* JADX WARN: Code duplicated, block: B:115:0x02c1  */
    /* JADX WARN: Code duplicated, block: B:117:0x02d3  */
    /* JADX WARN: Code duplicated, block: B:119:0x02dd  */
    /* JADX WARN: Code duplicated, block: B:124:0x02ef  */
    /* JADX WARN: Code duplicated, block: B:126:0x02f2  */
    /* JADX WARN: Code duplicated, block: B:128:0x0307  */
    /* JADX WARN: Code duplicated, block: B:129:0x030e  */
    /* JADX WARN: Code duplicated, block: B:131:0x0316  */
    /* JADX WARN: Code duplicated, block: B:132:0x0319  */
    /* JADX WARN: Code duplicated, block: B:139:0x0167 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:63:0x0114  */
    /* JADX WARN: Code duplicated, block: B:64:0x0132  */
    /* JADX WARN: Code duplicated, block: B:67:0x0152  */
    /* JADX WARN: Code duplicated, block: B:68:0x0157  */
    /* JADX WARN: Code duplicated, block: B:70:0x015a  */
    /* JADX WARN: Code duplicated, block: B:71:0x015c  */
    /* JADX WARN: Code duplicated, block: B:75:0x016d  */
    /* JADX WARN: Code duplicated, block: B:77:0x0173  */
    /* JADX WARN: Code duplicated, block: B:78:0x0187  */
    /* JADX WARN: Code duplicated, block: B:84:0x01aa  */
    /* JADX WARN: Code duplicated, block: B:86:0x01bc  */
    /* JADX WARN: Code duplicated, block: B:88:0x01c2  */
    /* JADX WARN: Code duplicated, block: B:91:0x01cc  */
    /* JADX WARN: Code duplicated, block: B:93:0x01cf  */
    /* JADX WARN: Code duplicated, block: B:95:0x01e0  */
    /* JADX WARN: Code duplicated, block: B:98:0x01f6  */
    /* JADX WARN: Instruction removed from duplicated block: B:103:0x020f, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:110:0x023f, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:114:0x02b1, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:63:0x0114, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:64:0x0132, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:77:0x0173, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:93:0x01cf, please report this as an issue */
    public static final void showStreamSourceSelectionDialog(final PlayerFragment playerFragment) {
        String str;
        String str2;
        String string;
        String str3;
        StreamHealthRecord healthRecord;
        StreamHealthStatus status;
        int i;
        boolean z;
        String str4;
        String errorDetail;
        Long lValueOf;
        String str5;
        Integer numValueOf;
        String str6;
        String strJoinToString$default;
        String str7;
        String errorDetail2;
        String str8;
        String str9;
        String errorDetail3;
        String str10;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            showVodStreamSourceSelectionDialog(playerFragment);
            return;
        }
        final Channel currentChannel = playerFragment.getCurrentChannel();
        if (currentChannel == null) {
            return;
        }
        final List<ChannelStreamSource> listAllStreamSources = MainActivityKt.allStreamSources(currentChannel);
        if (listAllStreamSources.size() <= 1) {
            Toast.makeText(context, "Bu kanal için alternatif yayın kaynağı bulunmuyor.", 0).show();
            return;
        }
        String playUrl = playerFragment.getPlayUrl();
        final String string2 = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
        String str11 = "";
        if (string2 == null) {
            string2 = "";
        }
        Iterator<ChannelStreamSource> it = listAllStreamSources.iterator();
        int i2 = 0;
        while (true) {
            if (!it.hasNext()) {
                i2 = -1;
                break;
            } else if (Intrinsics.areEqual(StringsKt.trim((CharSequence) it.next().getUrl()).toString(), string2)) {
                break;
            } else {
                i2++;
            }
        }
        Integer numValueOf2 = Integer.valueOf(i2);
        if (numValueOf2.intValue() < 0) {
            numValueOf2 = null;
        }
        int iIntValue = numValueOf2 != null ? numValueOf2.intValue() : 0;
        List<ChannelStreamSource> list = listAllStreamSources;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator it2 = list.iterator();
        int i3 = 0;
        while (it2.hasNext()) {
            Object next = it2.next();
            int i4 = i3 + 1;
            if (i3 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            ChannelStreamSource channelStreamSource = (ChannelStreamSource) next;
            if (i3 == 0) {
                str = "Ana Yayın";
            } else {
                str = "Yedek " + i3;
            }
            String label = channelStreamSource.getLabel();
            if (label != null && (string = StringsKt.trim((CharSequence) label).toString()) != null && string.length() > 0) {
                str2 = str11;
                if (!StringsKt.equals(string, "Ana Yayın", true)) {
                    if (StringsKt.equals(string, "Yedek " + i3, true)) {
                    }
                }
                if (string != null) {
                    str3 = i4 + ". " + str + " (" + string + ")";
                } else {
                    str3 = i4 + ". " + str;
                }
                healthRecord = ChannelStreamHealthManager.INSTANCE.getHealthRecord(channelStreamSource.getUrl());
                if (healthRecord != null) {
                    status = healthRecord.getStatus();
                } else {
                    status = null;
                }
                if (status == null) {
                    i = -1;
                } else {
                    i = WhenMappings.$EnumSwitchMapping$1[status.ordinal()];
                }
                switch (i) {
                    case -1:
                    case 1:
                        i4 = i4;
                        z = true;
                        str4 = "⚪ Test Edilmedi";
                        if (i3 == iIntValue) {
                            str9 = "  •  ✓ Aktif";
                        } else {
                            str9 = str2;
                        }
                        arrayList.add(str3 + "   [" + str4 + "]" + str9);
                        str11 = str2;
                        it2 = it2;
                        i3 = i4;
                        break;
                    case 0:
                    default:
                        throw new NoWhenBranchMatchedException();
                    case 2:
                        i4 = i4;
                        z = true;
                        str4 = "⏳ Test Ediliyor...";
                        if (i3 == iIntValue) {
                            str9 = "  •  ✓ Aktif";
                        } else {
                            str9 = str2;
                        }
                        arrayList.add(str3 + "   [" + str4 + "]" + str9);
                        str11 = str2;
                        it2 = it2;
                        i3 = i4;
                        break;
                    case 3:
                        i4 = i4;
                        z = true;
                        errorDetail = healthRecord.getErrorDetail();
                        if (errorDetail == null) {
                            errorDetail = "Oynatınca çözülür";
                        } else {
                            if (StringsKt.isBlank(errorDetail) || Intrinsics.areEqual(errorDetail, "Web/Iframe")) {
                                errorDetail = null;
                            }
                            if (errorDetail == null) {
                                errorDetail = "Oynatınca çözülür";
                            }
                        }
                        str4 = "🌐 Web/Iframe (" + errorDetail + ")";
                        if (i3 == iIntValue) {
                            str9 = "  •  ✓ Aktif";
                        } else {
                            str9 = str2;
                        }
                        arrayList.add(str3 + "   [" + str4 + "]" + str9);
                        str11 = str2;
                        it2 = it2;
                        i3 = i4;
                        break;
                    case 4:
                        lValueOf = Long.valueOf(healthRecord.getLatencyMs());
                        if (lValueOf.longValue() <= 0) {
                            lValueOf = null;
                        }
                        if (lValueOf != null) {
                            str5 = lValueOf.longValue() + TranslateLanguage.MALAY;
                        } else {
                            str5 = null;
                        }
                        numValueOf = Integer.valueOf(healthRecord.getEstimatedKbps());
                        if (numValueOf.intValue() <= 0) {
                            numValueOf = null;
                        }
                        if (numValueOf != null) {
                            int iIntValue2 = numValueOf.intValue();
                            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                            z = true;
                            String str12 = String.format(Locale.US, "%.1f", Arrays.copyOf(new Object[]{Double.valueOf(((double) iIntValue2) / 1000.0d)}, 1));
                            Intrinsics.checkNotNullExpressionValue(str12, "format(...)");
                            str6 = "~" + str12 + " Mbps";
                        } else {
                            z = true;
                            str6 = null;
                        }
                        strJoinToString$default = CollectionsKt.joinToString$default(CollectionsKt.listOfNotNull((Object[]) new String[]{str5, str6}), " • ", null, null, 0, null, null, 62, null);
                        if (strJoinToString$default.length() > 0) {
                            str7 = " (" + strJoinToString$default + ")";
                        } else {
                            str7 = str2;
                        }
                        str4 = "🟢 Akıcı" + str7;
                        if (i3 == iIntValue) {
                            str9 = "  •  ✓ Aktif";
                        } else {
                            str9 = str2;
                        }
                        arrayList.add(str3 + "   [" + str4 + "]" + str9);
                        str11 = str2;
                        it2 = it2;
                        i3 = i4;
                        break;
                    case 5:
                        errorDetail2 = healthRecord.getErrorDetail();
                        if (errorDetail2 == null) {
                            str8 = str2;
                        } else {
                            if (StringsKt.isBlank(errorDetail2)) {
                                errorDetail2 = null;
                            }
                            if (errorDetail2 != null) {
                                str8 = " (" + errorDetail2 + ")";
                                if (str8 == null) {
                                    str8 = str2;
                                }
                            } else {
                                str8 = str2;
                            }
                        }
                        str4 = "🟡 Yavaş / Donuyor" + str8;
                        i4 = i4;
                        z = true;
                        if (i3 == iIntValue) {
                            str9 = "  •  ✓ Aktif";
                        } else {
                            str9 = str2;
                        }
                        arrayList.add(str3 + "   [" + str4 + "]" + str9);
                        str11 = str2;
                        it2 = it2;
                        i3 = i4;
                        break;
                    case 6:
                        if (healthRecord.getHttpCode() > 0) {
                            str10 = " (" + healthRecord.getHttpCode() + ")";
                        } else {
                            errorDetail3 = healthRecord.getErrorDetail();
                            if (errorDetail3 != null || StringsKt.isBlank(errorDetail3)) {
                                str10 = str2;
                            } else {
                                str10 = " (" + healthRecord.getErrorDetail() + ")";
                            }
                        }
                        str4 = "🔴 Yanıt Yok" + str10;
                        i4 = i4;
                        z = true;
                        if (i3 == iIntValue) {
                            str9 = "  •  ✓ Aktif";
                        } else {
                            str9 = str2;
                        }
                        arrayList.add(str3 + "   [" + str4 + "]" + str9);
                        str11 = str2;
                        it2 = it2;
                        i3 = i4;
                        break;
                }
            } else {
                str2 = str11;
            }
            string = null;
            if (string != null) {
                str3 = i4 + ". " + str + " (" + string + ")";
            } else {
                str3 = i4 + ". " + str;
            }
            healthRecord = ChannelStreamHealthManager.INSTANCE.getHealthRecord(channelStreamSource.getUrl());
            if (healthRecord != null) {
                status = healthRecord.getStatus();
            } else {
                status = null;
            }
            if (status == null) {
                i = -1;
            } else {
                i = WhenMappings.$EnumSwitchMapping$1[status.ordinal()];
            }
            switch (i) {
                case -1:
                case 1:
                    i4 = i4;
                    z = true;
                    str4 = "⚪ Test Edilmedi";
                    if (i3 == iIntValue) {
                        str9 = "  •  ✓ Aktif";
                    } else {
                        str9 = str2;
                    }
                    arrayList.add(str3 + "   [" + str4 + "]" + str9);
                    str11 = str2;
                    it2 = it2;
                    i3 = i4;
                    break;
                case 0:
                default:
                    throw new NoWhenBranchMatchedException();
                case 2:
                    i4 = i4;
                    z = true;
                    str4 = "⏳ Test Ediliyor...";
                    if (i3 == iIntValue) {
                        str9 = "  •  ✓ Aktif";
                    } else {
                        str9 = str2;
                    }
                    arrayList.add(str3 + "   [" + str4 + "]" + str9);
                    str11 = str2;
                    it2 = it2;
                    i3 = i4;
                    break;
                case 3:
                    i4 = i4;
                    z = true;
                    errorDetail = healthRecord.getErrorDetail();
                    if (errorDetail == null) {
                        errorDetail = "Oynatınca çözülür";
                    } else {
                        if (StringsKt.isBlank(errorDetail)) {
                            errorDetail = null;
                        } else {
                            errorDetail = null;
                        }
                        if (errorDetail == null) {
                            errorDetail = "Oynatınca çözülür";
                        }
                    }
                    str4 = "🌐 Web/Iframe (" + errorDetail + ")";
                    if (i3 == iIntValue) {
                        str9 = "  •  ✓ Aktif";
                    } else {
                        str9 = str2;
                    }
                    arrayList.add(str3 + "   [" + str4 + "]" + str9);
                    str11 = str2;
                    it2 = it2;
                    i3 = i4;
                    break;
                case 4:
                    lValueOf = Long.valueOf(healthRecord.getLatencyMs());
                    if (lValueOf.longValue() <= 0) {
                        lValueOf = null;
                    }
                    if (lValueOf != null) {
                        str5 = lValueOf.longValue() + TranslateLanguage.MALAY;
                    } else {
                        str5 = null;
                    }
                    numValueOf = Integer.valueOf(healthRecord.getEstimatedKbps());
                    if (numValueOf.intValue() <= 0) {
                        numValueOf = null;
                    }
                    if (numValueOf != null) {
                        int iIntValue3 = numValueOf.intValue();
                        StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
                        z = true;
                        String str13 = String.format(Locale.US, "%.1f", Arrays.copyOf(new Object[]{Double.valueOf(((double) iIntValue3) / 1000.0d)}, 1));
                        Intrinsics.checkNotNullExpressionValue(str13, "format(...)");
                        str6 = "~" + str13 + " Mbps";
                    } else {
                        z = true;
                        str6 = null;
                    }
                    strJoinToString$default = CollectionsKt.joinToString$default(CollectionsKt.listOfNotNull((Object[]) new String[]{str5, str6}), " • ", null, null, 0, null, null, 62, null);
                    if (strJoinToString$default.length() > 0) {
                        str7 = " (" + strJoinToString$default + ")";
                    } else {
                        str7 = str2;
                    }
                    str4 = "🟢 Akıcı" + str7;
                    if (i3 == iIntValue) {
                        str9 = "  •  ✓ Aktif";
                    } else {
                        str9 = str2;
                    }
                    arrayList.add(str3 + "   [" + str4 + "]" + str9);
                    str11 = str2;
                    it2 = it2;
                    i3 = i4;
                    break;
                case 5:
                    errorDetail2 = healthRecord.getErrorDetail();
                    if (errorDetail2 == null) {
                        str8 = str2;
                    } else {
                        if (StringsKt.isBlank(errorDetail2)) {
                            errorDetail2 = null;
                        }
                        if (errorDetail2 != null) {
                            str8 = " (" + errorDetail2 + ")";
                            if (str8 == null) {
                                str8 = str2;
                            }
                        } else {
                            str8 = str2;
                        }
                    }
                    str4 = "🟡 Yavaş / Donuyor" + str8;
                    i4 = i4;
                    z = true;
                    if (i3 == iIntValue) {
                        str9 = "  •  ✓ Aktif";
                    } else {
                        str9 = str2;
                    }
                    arrayList.add(str3 + "   [" + str4 + "]" + str9);
                    str11 = str2;
                    it2 = it2;
                    i3 = i4;
                    break;
                case 6:
                    if (healthRecord.getHttpCode() > 0) {
                        str10 = " (" + healthRecord.getHttpCode() + ")";
                    } else {
                        errorDetail3 = healthRecord.getErrorDetail();
                        if (errorDetail3 != null) {
                            str10 = str2;
                        } else {
                            str10 = str2;
                        }
                    }
                    str4 = "🔴 Yanıt Yok" + str10;
                    i4 = i4;
                    z = true;
                    if (i3 == iIntValue) {
                        str9 = "  •  ✓ Aktif";
                    } else {
                        str9 = str2;
                    }
                    arrayList.add(str3 + "   [" + str4 + "]" + str9);
                    str11 = str2;
                    it2 = it2;
                    i3 = i4;
                    break;
            }
        }
        new AlertDialog.Builder(context).setTitle("📡 " + currentChannel.getName() + " - Yayın Kaynağı Seç").setSingleChoiceItems((String[]) arrayList.toArray(new String[0]), iIntValue, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda108
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i5) {
                PlayerFragmentUIKt.showStreamSourceSelectionDialog$lambda$3(listAllStreamSources, string2, playerFragment, context, dialogInterface, i5);
            }
        }).setNeutralButton("🔄 Kaynakları Test Et", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda119
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i5) {
                PlayerFragmentUIKt.showStreamSourceSelectionDialog$lambda$4(context, playerFragment, currentChannel, dialogInterface, i5);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStreamSourceSelectionDialog$lambda$3(List list, String str, PlayerFragment playerFragment, Context context, DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        ChannelStreamSource channelStreamSource = (ChannelStreamSource) CollectionsKt.getOrNull(list, i);
        if (channelStreamSource == null) {
            return;
        }
        if (Intrinsics.areEqual(StringsKt.trim((CharSequence) channelStreamSource.getUrl()).toString(), str) && playerFragment.isPlayerInitialized$app_release() && playerFragment.getPlayer$app_release().getPlaybackState() == 3) {
            Toast.makeText(context, "Seçilen kaynak zaten oynatılıyor.", 0).show();
        } else {
            PlayerFragmentChannelsKt.switchToChannelStreamSource$default(playerFragment, channelStreamSource, false, "manual_user_select", null, 8, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStreamSourceSelectionDialog$lambda$4(Context context, final PlayerFragment playerFragment, Channel channel, DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        Toast.makeText(context, "Yayın kaynakları arka planda test ediliyor...", 0).show();
        ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
        PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
        channelStreamHealthManager.probeAllSourcesForChannelAsync(context, playerViewModel != null ? playerViewModel.getProviderId() : null, channel, playerFragment.getProviderLevelHeaders$app_release(), true, new Function1() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda92
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return PlayerFragmentUIKt.showStreamSourceSelectionDialog$lambda$4$0(playerFragment, (List) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showStreamSourceSelectionDialog$lambda$4$0(final PlayerFragment playerFragment, List it) {
        View view;
        Intrinsics.checkNotNullParameter(it, "it");
        if (playerFragment.isAdded() && playerFragment.getView() != null && (view = playerFragment.getView()) != null) {
            view.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda54
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentUIKt.showStreamSourceSelectionDialog$lambda$4$0$0(playerFragment);
                }
            });
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStreamSourceSelectionDialog$lambda$4$0$0(PlayerFragment playerFragment) {
        updateStreamSourceButtonUI(playerFragment);
        showStreamSourceSelectionDialog(playerFragment);
    }

    public static final void showScaleModePickerDialog(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        int i = -1;
        final List listListOf = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to(-1, playerFragment.getString(R.string.player_scale_mode_auto)), TuplesKt.to(0, playerFragment.getString(R.string.player_scale_mode_fit)), TuplesKt.to(3, playerFragment.getString(R.string.player_scale_mode_fill)), TuplesKt.to(4, playerFragment.getString(R.string.player_scale_mode_zoom))});
        int currentScaleMode = playerFragment.getCurrentScaleMode();
        Iterator it = listListOf.iterator();
        int i2 = 0;
        while (it.hasNext()) {
            if (((Number) ((Pair) it.next()).getFirst()).intValue() == currentScaleMode) {
                i = i2;
                break;
            }
            i2++;
        }
        if (i < 0) {
            i = 0;
        }
        AlertDialog.Builder title = new AlertDialog.Builder(context).setTitle(R.string.player_setting_scale_mode);
        List list = listListOf;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator it2 = list.iterator();
        while (it2.hasNext()) {
            arrayList.add((String) ((Pair) it2.next()).getSecond());
        }
        title.setSingleChoiceItems((CharSequence[]) arrayList.toArray(new String[0]), i, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda93
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                PlayerFragmentUIKt.showScaleModePickerDialog$lambda$3(listListOf, playerFragment, context, dialogInterface, i3);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showScaleModePickerDialog$lambda$3(List list, PlayerFragment playerFragment, Context context, DialogInterface dialogInterface, int i) {
        String string;
        int iIntValue = ((Number) ((Pair) list.get(i)).getFirst()).intValue();
        playerFragment.setCurrentScaleMode$app_release(iIntValue);
        PlayerSettingsManager.INSTANCE.setResizeMode(context, iIntValue);
        PlayerFragmentGestureKt.applyEffectiveScaleMode$default(playerFragment, 0, 1, null);
        dialogInterface.dismiss();
        if (iIntValue != -1) {
            if (iIntValue == 3) {
                string = playerFragment.getString(R.string.player_scale_toast_fill);
            } else if (iIntValue == 4) {
                string = playerFragment.getString(R.string.player_scale_toast_zoom);
            } else {
                string = playerFragment.getString(R.string.player_scale_toast_fit);
            }
        } else if (MainActivity.INSTANCE.isTvDevice(context)) {
            string = playerFragment.getString(R.string.player_scale_toast_auto_tv);
        } else if (playerFragment.getResources().getConfiguration().orientation == 1) {
            string = playerFragment.getString(R.string.player_scale_toast_auto_portrait);
        } else {
            string = playerFragment.getString(R.string.player_scale_toast_auto_landscape);
        }
        Intrinsics.checkNotNull(string);
        Toast.makeText(context, string, 0).show();
    }

    public static final void showVodStreamSourceSelectionDialog(final PlayerFragment playerFragment) {
        String str;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        List<MHubEngine.MHubSourceItem> vodAvailableSources$app_release = playerFragment.getVodAvailableSources$app_release();
        if (vodAvailableSources$app_release.size() <= 1) {
            Toast.makeText(context, "Bu içerik için alternatif yayın kaynağı bulunmuyor.", 0).show();
            return;
        }
        final int iCoerceIn = RangesKt.coerceIn(playerFragment.getCurrentVodSourceIndex(), 0, CollectionsKt.getLastIndex(vodAvailableSources$app_release));
        List<MHubEngine.MHubSourceItem> list = vodAvailableSources$app_release;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        int i = 0;
        for (Object obj : list) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            MHubEngine.MHubSourceItem mHubSourceItem = (MHubEngine.MHubSourceItem) obj;
            String name = mHubSourceItem.getName();
            if (StringsKt.isBlank(name)) {
                name = "Sunucu " + i2;
            }
            String str2 = name;
            String quality = mHubSourceItem.getQuality();
            String str3 = "";
            String str4 = (quality == null || StringsKt.isBlank(quality)) ? "" : " (" + mHubSourceItem.getQuality() + ")";
            if (mHubSourceItem.getLanguages().isEmpty()) {
                str = "";
            } else {
                String upperCase = CollectionsKt.joinToString$default(mHubSourceItem.getLanguages(), ", ", null, null, 0, null, null, 62, null).toUpperCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                str = " [" + upperCase + "]";
            }
            if (i == iCoerceIn) {
                str3 = "  •  ✓ Aktif";
            }
            arrayList.add(i2 + ". " + str2 + str4 + str + str3);
            i = i2;
        }
        new AlertDialog.Builder(context).setTitle("Yayın Kaynağı / Sunucu Seç (" + vodAvailableSources$app_release.size() + " Kaynak)").setSingleChoiceItems((String[]) arrayList.toArray(new String[0]), iCoerceIn, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda130
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                PlayerFragmentUIKt.showVodStreamSourceSelectionDialog$lambda$1(iCoerceIn, context, playerFragment, dialogInterface, i3);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showVodStreamSourceSelectionDialog$lambda$1(int i, Context context, PlayerFragment playerFragment, DialogInterface dialogInterface, int i2) {
        dialogInterface.dismiss();
        if (i2 == i) {
            Toast.makeText(context, "Seçilen kaynak zaten oynatılıyor.", 0).show();
        } else {
            PlayerFragmentVodPlaybackKt.switchVodStreamSource(playerFragment, i2);
        }
    }

    public static final void showStreamStabilityBriefly(PlayerFragment playerFragment) {
        View view;
        final View viewFindViewById;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (isStreamSourceBannerVisible(playerFragment) || (view = playerFragment.getView()) == null || (viewFindViewById = view.findViewById(R.id.pill_stream_stability)) == null) {
            return;
        }
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            viewFindViewById.setVisibility(8);
            return;
        }
        viewFindViewById.removeCallbacks(null);
        viewFindViewById.setAlpha(1.0f);
        viewFindViewById.setVisibility(0);
        viewFindViewById.postDelayed(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda61
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.showStreamStabilityBriefly$lambda$0(viewFindViewById);
            }
        }, IframeVideoExtractorConstantsKt.FOLLOW_UP_NAV_DELAY_MS);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStreamStabilityBriefly$lambda$0(final View view) {
        view.animate().alpha(0.0f).setDuration(400L).withEndAction(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda72
            @Override // java.lang.Runnable
            public final void run() {
                view.setVisibility(8);
            }
        }).start();
    }

    private static final void setupStreamSourceBannerListeners(final PlayerFragment playerFragment) {
        Button btnSourceBannerPrimary = playerFragment.getBtnSourceBannerPrimary();
        Button btnSourceBannerDismiss = playerFragment.getBtnSourceBannerDismiss();
        if (btnSourceBannerPrimary != null) {
            btnSourceBannerPrimary.setNextFocusRightId(R.id.btn_source_banner_dismiss);
        }
        if (btnSourceBannerPrimary != null) {
            btnSourceBannerPrimary.setNextFocusLeftId(R.id.btn_source_banner_primary);
        }
        if (btnSourceBannerDismiss != null) {
            btnSourceBannerDismiss.setNextFocusLeftId(R.id.btn_source_banner_primary);
        }
        if (btnSourceBannerDismiss != null) {
            btnSourceBannerDismiss.setNextFocusRightId(R.id.btn_source_banner_dismiss);
        }
        if (btnSourceBannerPrimary != null) {
            btnSourceBannerPrimary.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda89
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PlayerFragmentUIKt.setupStreamSourceBannerListeners$lambda$0(playerFragment, view);
                }
            });
        }
        if (btnSourceBannerDismiss != null) {
            btnSourceBannerDismiss.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda90
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PlayerFragmentUIKt.setupStreamSourceBannerListeners$lambda$1(playerFragment, view);
                }
            });
        }
        View.OnKeyListener onKeyListener = new View.OnKeyListener() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda91
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return PlayerFragmentUIKt.setupStreamSourceBannerListeners$lambda$2(playerFragment, view, i, keyEvent);
            }
        };
        if (btnSourceBannerPrimary != null) {
            btnSourceBannerPrimary.setOnKeyListener(onKeyListener);
        }
        if (btnSourceBannerDismiss != null) {
            btnSourceBannerDismiss.setOnKeyListener(onKeyListener);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupStreamSourceBannerListeners$lambda$0(PlayerFragment playerFragment, View view) {
        if (playerFragment.getIsSourceBannerUndoMode()) {
            ChannelStreamSource pendingUndoSource = playerFragment.getPendingUndoSource();
            hideStreamSourceBanner(playerFragment, true);
            if (pendingUndoSource != null) {
                PlayerFragmentChannelsKt.switchToChannelStreamSource$default(playerFragment, pendingUndoSource, false, "user_undo_auto_switch", null, 8, null);
                return;
            }
            return;
        }
        ChannelStreamSource pendingSuggestedSource = playerFragment.getPendingSuggestedSource();
        hideStreamSourceBanner(playerFragment, true);
        if (pendingSuggestedSource != null) {
            PlayerFragmentChannelsKt.switchToSuggestedSourceWithPreWarm(playerFragment, pendingSuggestedSource);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupStreamSourceBannerListeners$lambda$1(PlayerFragment playerFragment, View view) {
        if (!playerFragment.getIsSourceBannerUndoMode()) {
            LiveStreamQualityMonitor liveStreamQualityMonitor = playerFragment.getLiveStreamQualityMonitor();
            String playUrl = playerFragment.getPlayUrl();
            if (playUrl == null) {
                playUrl = "";
            }
            LiveStreamQualityMonitor.suppressSuggestionsFor$default(liveStreamQualityMonitor, playUrl, 0L, 0L, 6, null);
        }
        hideStreamSourceBanner(playerFragment, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupStreamSourceBannerListeners$lambda$2(PlayerFragment playerFragment, View view, int i, KeyEvent keyEvent) {
        if (!isStreamSourceBannerVisible(playerFragment) || keyEvent.getAction() != 0) {
            return false;
        }
        if (i == 4 || i == 111) {
            dismissStreamSourceBannerFromUser(playerFragment);
            return true;
        }
        if (i == 19) {
            hideStreamSourceBanner(playerFragment, false);
            PlayerFragmentChannelsKt.playNextChannel$default(playerFragment, false, false, 3, null);
            return true;
        }
        if (i != 20) {
            return false;
        }
        hideStreamSourceBanner(playerFragment, false);
        PlayerFragmentChannelsKt.playPreviousChannel$default(playerFragment, false, false, 3, null);
        return true;
    }

    public static final boolean isStreamSourceBannerVisible(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View streamSourceBanner = playerFragment.getStreamSourceBanner();
        return streamSourceBanner != null && streamSourceBanner.getVisibility() == 0;
    }

    public static final void dismissStreamSourceBannerFromUser(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!playerFragment.getIsSourceBannerUndoMode()) {
            LiveStreamQualityMonitor liveStreamQualityMonitor = playerFragment.getLiveStreamQualityMonitor();
            String playUrl = playerFragment.getPlayUrl();
            if (playUrl == null) {
                playUrl = "";
            }
            LiveStreamQualityMonitor.suppressSuggestionsFor$default(liveStreamQualityMonitor, playUrl, 0L, 0L, 6, null);
        }
        hideStreamSourceBanner(playerFragment, true);
    }

    public static final void showStreamSourceSuggestionBanner(PlayerFragment playerFragment, ChannelStreamSource targetSource, StreamHealthRecord streamHealthRecord, String reasonText) {
        Channel currentChannel;
        View streamSourceBanner;
        CharSequence charSequence;
        View viewFindViewById;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(targetSource, "targetSource");
        Intrinsics.checkNotNullParameter(reasonText, "reasonText");
        Context context = playerFragment.getContext();
        if (context == null || (currentChannel = playerFragment.getCurrentChannel()) == null || (streamSourceBanner = playerFragment.getStreamSourceBanner()) == null || !playerFragment.isAdded() || playerFragment.getView() == null || !Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsRadioMode() || playerFragment.getIsInPictureInPictureModeCompat() || PlayerFragmentNextEpisodeKt.isNextEpisodeOverlayVisible(playerFragment)) {
            return;
        }
        String sourceDisplayLabel = ChannelStreamHealthManager.INSTANCE.getSourceDisplayLabel(currentChannel, targetSource, ChannelStreamHealthManager.INSTANCE.getOriginalSourceIndex(currentChannel, targetSource.getUrl()));
        List listCreateListBuilder = CollectionsKt.createListBuilder();
        if (streamHealthRecord != null) {
            Long lValueOf = Long.valueOf(streamHealthRecord.getLatencyMs());
            if (lValueOf.longValue() <= 0) {
                lValueOf = null;
            }
            if (lValueOf != null) {
                listCreateListBuilder.add(lValueOf.longValue() + TranslateLanguage.MALAY);
            }
        }
        if (streamHealthRecord != null) {
            Integer numValueOf = Integer.valueOf(streamHealthRecord.getEstimatedKbps());
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                int iIntValue = numValueOf.intValue();
                StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                String str = String.format(Locale.US, "%.1f", Arrays.copyOf(new Object[]{Double.valueOf(((double) iIntValue) / 1000.0d)}, 1));
                Intrinsics.checkNotNullExpressionValue(str, "format(...)");
                listCreateListBuilder.add("~" + str + " Mbps");
            }
        }
        String strJoinToString$default = CollectionsKt.joinToString$default(CollectionsKt.build(listCreateListBuilder), " • ", null, null, 0, null, null, 62, null);
        playerFragment.setSourceBannerUndoMode$app_release(false);
        playerFragment.setPendingSuggestedSource$app_release(targetSource);
        playerFragment.setPendingUndoSource$app_release(null);
        View view = playerFragment.getView();
        if (view != null && (viewFindViewById = view.findViewById(R.id.pill_stream_stability)) != null) {
            viewFindViewById.setVisibility(8);
        }
        ImageView ivSourceBannerIcon = playerFragment.getIvSourceBannerIcon();
        if (ivSourceBannerIcon != null) {
            ivSourceBannerIcon.setImageResource(R.drawable.ic_status_dot_green);
        }
        TextView tvSourceBannerTitle = playerFragment.getTvSourceBannerTitle();
        if (tvSourceBannerTitle != null) {
            tvSourceBannerTitle.setText(reasonText + " — " + sourceDisplayLabel);
        }
        TextView tvSourceBannerSubtitle = playerFragment.getTvSourceBannerSubtitle();
        if (tvSourceBannerSubtitle != null) {
            if ((streamHealthRecord != null ? streamHealthRecord.getStatus() : null) != StreamHealthStatus.WEB_IFRAME) {
                if (strJoinToString$default.length() > 0) {
                    charSequence = strJoinToString$default + " • Geçilsin mi?";
                }
            }
            tvSourceBannerSubtitle.setText(charSequence);
        }
        TextView tvSourceBannerSubtitle2 = playerFragment.getTvSourceBannerSubtitle();
        if (tvSourceBannerSubtitle2 != null) {
            tvSourceBannerSubtitle2.setVisibility(0);
        }
        Button btnSourceBannerPrimary = playerFragment.getBtnSourceBannerPrimary();
        if (btnSourceBannerPrimary != null) {
            btnSourceBannerPrimary.setVisibility(0);
        }
        Button btnSourceBannerDismiss = playerFragment.getBtnSourceBannerDismiss();
        if (btnSourceBannerDismiss != null) {
            btnSourceBannerDismiss.setVisibility(0);
        }
        Button btnSourceBannerPrimary2 = playerFragment.getBtnSourceBannerPrimary();
        if (btnSourceBannerPrimary2 != null) {
            btnSourceBannerPrimary2.setText(playerFragment.getString(R.string.player_source_banner_switch));
        }
        Button btnSourceBannerDismiss2 = playerFragment.getBtnSourceBannerDismiss();
        if (btnSourceBannerDismiss2 != null) {
            btnSourceBannerDismiss2.setText(playerFragment.getString(R.string.player_source_banner_stay));
        }
        showStreamSourceBannerContainer(playerFragment, streamSourceBanner, LiveStreamQualityMonitor.SEVERE_CONTINUOUS_BUFFERING_MS, true, context);
    }

    public static final void showStreamSourceAutoSwitchedBanner(PlayerFragment playerFragment, ChannelStreamSource newSource, StreamHealthRecord streamHealthRecord, ChannelStreamSource channelStreamSource, String reasonText) {
        Channel currentChannel;
        View streamSourceBanner;
        String str;
        View viewFindViewById;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(newSource, "newSource");
        Intrinsics.checkNotNullParameter(reasonText, "reasonText");
        Context context = playerFragment.getContext();
        if (context == null || (currentChannel = playerFragment.getCurrentChannel()) == null || (streamSourceBanner = playerFragment.getStreamSourceBanner()) == null || !playerFragment.isAdded() || playerFragment.getView() == null || !Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsRadioMode() || playerFragment.getIsInPictureInPictureModeCompat() || PlayerFragmentNextEpisodeKt.isNextEpisodeOverlayVisible(playerFragment)) {
            return;
        }
        String sourceDisplayLabel = ChannelStreamHealthManager.INSTANCE.getSourceDisplayLabel(currentChannel, newSource, ChannelStreamHealthManager.INSTANCE.getOriginalSourceIndex(currentChannel, newSource.getUrl()));
        List listCreateListBuilder = CollectionsKt.createListBuilder();
        if (streamHealthRecord != null) {
            Long lValueOf = Long.valueOf(streamHealthRecord.getLatencyMs());
            if (lValueOf.longValue() <= 0) {
                lValueOf = null;
            }
            if (lValueOf != null) {
                listCreateListBuilder.add(lValueOf.longValue() + TranslateLanguage.MALAY);
            }
        }
        if (streamHealthRecord != null) {
            Integer numValueOf = Integer.valueOf(streamHealthRecord.getEstimatedKbps());
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                int iIntValue = numValueOf.intValue();
                StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                String str2 = String.format(Locale.US, "%.1f", Arrays.copyOf(new Object[]{Double.valueOf(((double) iIntValue) / 1000.0d)}, 1));
                Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
                listCreateListBuilder.add("~" + str2 + " Mbps");
            }
        }
        String strJoinToString$default = CollectionsKt.joinToString$default(CollectionsKt.build(listCreateListBuilder), " • ", null, null, 0, null, null, 62, null);
        playerFragment.setSourceBannerUndoMode$app_release(true);
        playerFragment.setPendingSuggestedSource$app_release(null);
        playerFragment.setPendingUndoSource$app_release(channelStreamSource);
        View view = playerFragment.getView();
        if (view != null && (viewFindViewById = view.findViewById(R.id.pill_stream_stability)) != null) {
            viewFindViewById.setVisibility(8);
        }
        ImageView ivSourceBannerIcon = playerFragment.getIvSourceBannerIcon();
        if (ivSourceBannerIcon != null) {
            ivSourceBannerIcon.setImageResource(R.drawable.ic_status_dot_green);
        }
        TextView tvSourceBannerTitle = playerFragment.getTvSourceBannerTitle();
        if (tvSourceBannerTitle != null) {
            tvSourceBannerTitle.setText("⚡ " + sourceDisplayLabel + " kaynağına geçildi");
        }
        TextView tvSourceBannerSubtitle = playerFragment.getTvSourceBannerSubtitle();
        if (tvSourceBannerSubtitle != null) {
            if (strJoinToString$default.length() > 0) {
                str = "Donma algılandı • " + strJoinToString$default;
            } else {
                str = "Donma algılandı (" + reasonText + ")";
            }
            tvSourceBannerSubtitle.setText(str);
        }
        TextView tvSourceBannerSubtitle2 = playerFragment.getTvSourceBannerSubtitle();
        if (tvSourceBannerSubtitle2 != null) {
            tvSourceBannerSubtitle2.setVisibility(0);
        }
        boolean z = channelStreamSource != null && StringsKt.trim((CharSequence) channelStreamSource.getUrl()).toString().length() > 0;
        Button btnSourceBannerPrimary = playerFragment.getBtnSourceBannerPrimary();
        if (btnSourceBannerPrimary != null) {
            btnSourceBannerPrimary.setVisibility(z ? 0 : 8);
        }
        Button btnSourceBannerDismiss = playerFragment.getBtnSourceBannerDismiss();
        if (btnSourceBannerDismiss != null) {
            btnSourceBannerDismiss.setVisibility(0);
        }
        Button btnSourceBannerPrimary2 = playerFragment.getBtnSourceBannerPrimary();
        if (btnSourceBannerPrimary2 != null) {
            btnSourceBannerPrimary2.setText(playerFragment.getString(R.string.player_source_banner_undo));
        }
        Button btnSourceBannerDismiss2 = playerFragment.getBtnSourceBannerDismiss();
        if (btnSourceBannerDismiss2 != null) {
            btnSourceBannerDismiss2.setText(playerFragment.getString(R.string.player_source_banner_close));
        }
        showStreamSourceBannerContainer(playerFragment, streamSourceBanner, 6000L, false, context);
    }

    private static final void showStreamSourceBannerContainer(final PlayerFragment playerFragment, View view, long j, boolean z, Context context) {
        final Button btnSourceBannerDismiss;
        Runnable sourceBannerAutoHideRunnable = playerFragment.getSourceBannerAutoHideRunnable();
        if (sourceBannerAutoHideRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(sourceBannerAutoHideRunnable);
        }
        playerFragment.setSourceBannerAutoHideRunnable$app_release(null);
        ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
        if (viewPropertyAnimatorAnimate != null) {
            viewPropertyAnimatorAnimate.cancel();
        }
        view.setAlpha(0.0f);
        view.setVisibility(0);
        view.bringToFront();
        view.animate().alpha(1.0f).setDuration(200L).start();
        if (z && VpnHelperKt.isTvDevice(context) && !playerFragment.getIsControllerVisible() && !playerFragment.getIsChannelListUserActive() && !playerFragment.getIsEpgOverlayOpen()) {
            Button btnSourceBannerPrimary = playerFragment.getBtnSourceBannerPrimary();
            if (btnSourceBannerPrimary != null && btnSourceBannerPrimary.getVisibility() == 0) {
                btnSourceBannerDismiss = playerFragment.getBtnSourceBannerPrimary();
            } else {
                btnSourceBannerDismiss = playerFragment.getBtnSourceBannerDismiss();
            }
            if (btnSourceBannerDismiss != null) {
                btnSourceBannerDismiss.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda62
                    @Override // java.lang.Runnable
                    public final void run() {
                        PlayerFragmentUIKt.showStreamSourceBannerContainer$lambda$1(playerFragment, btnSourceBannerDismiss);
                    }
                });
            }
        }
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda63
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentUIKt.showStreamSourceBannerContainer$lambda$2(playerFragment);
            }
        };
        playerFragment.setSourceBannerAutoHideRunnable$app_release(runnable);
        playerFragment.getPlaybackUpdateHandler().postDelayed(runnable, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStreamSourceBannerContainer$lambda$1(PlayerFragment playerFragment, Button button) {
        if (playerFragment.isAdded() && playerFragment.getView() != null && isStreamSourceBannerVisible(playerFragment)) {
            button.requestFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showStreamSourceBannerContainer$lambda$2(PlayerFragment playerFragment) {
        playerFragment.setSourceBannerAutoHideRunnable$app_release(null);
        hideStreamSourceBanner(playerFragment, false);
    }

    public static /* synthetic */ void hideStreamSourceBanner$default(PlayerFragment playerFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        hideStreamSourceBanner(playerFragment, z);
    }

    public static final void hideStreamSourceBanner(final PlayerFragment playerFragment, boolean z) {
        Button btnSourceBannerDismiss;
        Context context;
        View view;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable sourceBannerAutoHideRunnable = playerFragment.getSourceBannerAutoHideRunnable();
        if (sourceBannerAutoHideRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(sourceBannerAutoHideRunnable);
        }
        playerFragment.setSourceBannerAutoHideRunnable$app_release(null);
        View streamSourceBanner = playerFragment.getStreamSourceBanner();
        if (streamSourceBanner == null) {
            return;
        }
        Button btnSourceBannerPrimary = playerFragment.getBtnSourceBannerPrimary();
        boolean z2 = true;
        if ((btnSourceBannerPrimary == null || !btnSourceBannerPrimary.hasFocus()) && ((btnSourceBannerDismiss = playerFragment.getBtnSourceBannerDismiss()) == null || !btnSourceBannerDismiss.hasFocus())) {
            z2 = false;
        }
        playerFragment.setPendingSuggestedSource$app_release(null);
        playerFragment.setPendingUndoSource$app_release(null);
        playerFragment.setSourceBannerUndoMode$app_release(false);
        if (streamSourceBanner.getVisibility() == 0) {
            ViewPropertyAnimator viewPropertyAnimatorAnimate = streamSourceBanner.animate();
            if (viewPropertyAnimatorAnimate != null) {
                viewPropertyAnimatorAnimate.cancel();
            }
            streamSourceBanner.setVisibility(8);
        }
        if (z && z2 && (context = playerFragment.getContext()) != null && VpnHelperKt.isTvDevice(context) && (view = playerFragment.getView()) != null) {
            view.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda88
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentUIKt.hideStreamSourceBanner$lambda$1$0(playerFragment);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void hideStreamSourceBanner$lambda$1$0(PlayerFragment playerFragment) {
        if (!playerFragment.isAdded() || playerFragment.getView() == null || isStreamSourceBannerVisible(playerFragment)) {
            return;
        }
        if (playerFragment.getIsControllerVisible()) {
            postFocusPlayPause(playerFragment);
            return;
        }
        View view = playerFragment.getView();
        if (view != null) {
            view.requestFocus();
        }
    }

    public static final void toggleDnsShield(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        if (VpnHelperKt.isVpnActivatedInPrefs(context) && VpnHelperKt.getVpnControlAvailability(context) == VpnControlAvailability.READY) {
            VpnHelperKt.setVpnActivatedInPrefs(context, false);
            VpnConnectionManager.INSTANCE.unbindVpn(context, true);
            Toast.makeText(context, "Güneş DNS Koruma Devre Dışı", 0).show();
        } else {
            int i = WhenMappings.$EnumSwitchMapping$2[VpnHelperKt.getVpnControlAvailability(context).ordinal()];
            if (i == 1) {
                VpnHelperKt.setVpnActivatedInPrefs(context, true);
                if (VpnConnectionManager.INSTANCE.bindVpn(context, true)) {
                    Toast.makeText(context, "Güneş DNS Koruma Aktif 🛡️", 0).show();
                } else {
                    VpnHelperKt.setVpnActivatedInPrefs(context, false);
                }
            } else if (i == 2) {
                Toast.makeText(context, "Güneş DNS uygulaması bulunamadı. Ayarlar ekranından kurabilirsiniz.", 1).show();
            } else {
                if (i != 3) {
                    throw new NoWhenBranchMatchedException();
                }
                Toast.makeText(context, "Güneş DNS servisi bu cihazda desteklenmiyor.", 0).show();
            }
        }
        updateOsdBadges(playerFragment);
    }

    public static final void setupVisionProStudio(final PlayerFragment playerFragment, View rootView, Context ctx) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(rootView, "rootView");
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        ViewGroup viewGroup = rootView instanceof ViewGroup ? (ViewGroup) rootView : null;
        if (viewGroup == null) {
            return;
        }
        if (playerFragment.getIsRadioMode()) {
            View btnVisionPro = playerFragment.getBtnVisionPro();
            if (btnVisionPro != null) {
                btnVisionPro.setVisibility(8);
                return;
            }
            return;
        }
        AmbilightCinemaController ambilightCinemaController = new AmbilightCinemaController(viewGroup, playerFragment.getPlayerView$app_release());
        ambilightCinemaController.setEnabled(PlayerSettingsManager.INSTANCE.isVisionAmbilightEnabled(ctx));
        playerFragment.setAmbilightController$app_release(ambilightCinemaController);
        playerFragment.setVisionStudioOverlay$app_release(new GunesVisionStudioOverlay(viewGroup, playerFragment.getPlayerView$app_release(), new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda81
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupVisionProStudio$lambda$1(playerFragment);
            }
        }, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda82
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupVisionProStudio$lambda$2(playerFragment);
            }
        }, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda83
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupVisionProStudio$lambda$3(playerFragment);
            }
        }, ambilightCinemaController, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda84
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupVisionProStudio$lambda$4(playerFragment);
            }
        }, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda85
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupVisionProStudio$lambda$5(playerFragment);
            }
        }, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda87
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupVisionProStudio$lambda$6(playerFragment);
            }
        }));
        updateVisionProButtonUI(playerFragment);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final ExoPlayer setupVisionProStudio$lambda$1(PlayerFragment playerFragment) {
        if (playerFragment.isPlayerInitialized$app_release()) {
            return playerFragment.getPlayer$app_release();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Activity setupVisionProStudio$lambda$2(PlayerFragment playerFragment) {
        return playerFragment.getActivity();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final GunesVisionStudioOverlay.PlaybackContextSnapshot setupVisionProStudio$lambda$3(PlayerFragment playerFragment) {
        String iframeTitle;
        String category;
        boolean zAreEqual = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live");
        Channel currentChannel = playerFragment.getCurrentChannel();
        String category2 = null;
        String id = currentChannel != null ? currentChannel.getId() : null;
        Channel currentChannel2 = playerFragment.getCurrentChannel();
        if (currentChannel2 == null || (iframeTitle = currentChannel2.getName()) == null) {
            VodItem currentVodItem = playerFragment.getCurrentVodItem();
            if (currentVodItem != null) {
                iframeTitle = currentVodItem.getName();
            } else {
                iframeTitle = playerFragment.getIframeTitle();
                if (iframeTitle == null) {
                    iframeTitle = playerFragment.getCurrentChannelName();
                }
            }
        }
        Channel currentChannel3 = playerFragment.getCurrentChannel();
        if (currentChannel3 == null || (category = currentChannel3.getCategory()) == null) {
            VodItem currentVodItem2 = playerFragment.getCurrentVodItem();
            if (currentVodItem2 != null) {
                category2 = currentVodItem2.getCategory();
            }
        } else {
            category2 = category;
        }
        return new GunesVisionStudioOverlay.PlaybackContextSnapshot(zAreEqual, id, iframeTitle, category2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupVisionProStudio$lambda$4(PlayerFragment playerFragment) {
        hideControls(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupVisionProStudio$lambda$5(PlayerFragment playerFragment) {
        restorePlayerFocusAfterStudioClosed(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupVisionProStudio$lambda$6(PlayerFragment playerFragment) {
        updateVisionProButtonUI(playerFragment);
        updateOsdBadges(playerFragment);
        return Unit.INSTANCE;
    }

    public static final void openVisionProStudioDrawer(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getIsRadioMode()) {
            return;
        }
        GunesAudioStudioOverlay audioStudioOverlay = playerFragment.getAudioStudioOverlay();
        if (audioStudioOverlay != null) {
            audioStudioOverlay.hideStudioDrawer(false);
        }
        GunesVisionStudioOverlay visionStudioOverlay = playerFragment.getVisionStudioOverlay();
        if (visionStudioOverlay != null) {
            visionStudioOverlay.showStudioDrawer();
        }
    }

    public static final void updateVisionProButtonUI(PlayerFragment playerFragment) {
        String str;
        String str2;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View btnVisionPro = playerFragment.getBtnVisionPro();
        if (btnVisionPro == null) {
            return;
        }
        if (playerFragment.getIsRadioMode()) {
            btnVisionPro.setVisibility(8);
            return;
        }
        btnVisionPro.setVisibility(0);
        GunesVisionProEngine.Preset selectedPreset = GunesVisionProEngine.INSTANCE.getSelectedPreset();
        GunesVisionProEngine.Preset resolvedEffectivePreset = GunesVisionProEngine.INSTANCE.getResolvedEffectivePreset();
        int activeCount = GunesVisionProEngine.INSTANCE.getActiveBoosters().getActiveCount();
        boolean zIsProcessingActive = GunesVisionProEngine.INSTANCE.isProcessingActive();
        String str3 = "";
        if (GunesVisionProEngine.INSTANCE.getZoomLoupeEnabled() && zIsProcessingActive) {
            str = " • 🔍2.5×";
        } else {
            str = (GunesVisionProEngine.INSTANCE.getInteractiveWipeEnabled() && zIsProcessingActive) ? " • 🌓" : "";
        }
        if (activeCount > 0) {
            str3 = " +" + activeCount + "⚡";
        }
        if (selectedPreset == GunesVisionProEngine.Preset.OFF && activeCount > 0) {
            str2 = "✨ Pro +" + activeCount + "⚡" + str;
        } else if (selectedPreset == GunesVisionProEngine.Preset.OFF) {
            str2 = "✨ Görüntü Pro";
        } else if (selectedPreset == GunesVisionProEngine.Preset.AUTO_AI) {
            str2 = "🤖 AI: " + StringsKt.substringAfter$default(resolvedEffectivePreset.getShortChip(), ' ', (String) null, 2, (Object) null) + str3 + str;
        } else {
            str2 = selectedPreset.getShortChip() + str3 + str;
        }
        TextView tvVisionProText = playerFragment.getTvVisionProText();
        if (tvVisionProText != null) {
            tvVisionProText.setText(str2);
        }
        TextView tvVisionProText2 = playerFragment.getTvVisionProText();
        if (tvVisionProText2 != null) {
            tvVisionProText2.setTextColor(zIsProcessingActive ? Color.parseColor("#FBBF24") : -1);
        }
    }

    public static final void setupAudioProStudio(final PlayerFragment playerFragment, View rootView, Context ctx) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(rootView, "rootView");
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        ViewGroup viewGroup = rootView instanceof ViewGroup ? (ViewGroup) rootView : null;
        if (viewGroup == null) {
            return;
        }
        playerFragment.setAudioStudioOverlay$app_release(new GunesAudioStudioOverlay(viewGroup, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda49
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupAudioProStudio$lambda$0(playerFragment);
            }
        }, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda50
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupAudioProStudio$lambda$1(playerFragment);
            }
        }, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda51
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupAudioProStudio$lambda$2(playerFragment);
            }
        }, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda52
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupAudioProStudio$lambda$3(playerFragment);
            }
        }, new Function0() { // from class: com.gunes.tv.PlayerFragmentUIKt$$ExternalSyntheticLambda53
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PlayerFragmentUIKt.setupAudioProStudio$lambda$4(playerFragment);
            }
        }));
        updateAudioProButtonUI(playerFragment);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final GunesAudioStudioOverlay.AudioContextSnapshot setupAudioProStudio$lambda$0(PlayerFragment playerFragment) {
        String iframeTitle;
        String category;
        String str;
        String category2;
        boolean zAreEqual = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live");
        boolean isRadioMode = playerFragment.getIsRadioMode();
        Channel currentChannel = playerFragment.getCurrentChannel();
        String id = currentChannel != null ? currentChannel.getId() : null;
        Channel currentChannel2 = playerFragment.getCurrentChannel();
        if (currentChannel2 == null || (iframeTitle = currentChannel2.getName()) == null) {
            VodItem currentVodItem = playerFragment.getCurrentVodItem();
            if (currentVodItem != null) {
                iframeTitle = currentVodItem.getName();
            } else {
                iframeTitle = playerFragment.getIframeTitle();
                if (iframeTitle == null) {
                    iframeTitle = playerFragment.getCurrentChannelName();
                }
            }
        }
        Channel currentChannel3 = playerFragment.getCurrentChannel();
        if (currentChannel3 == null || (category2 = currentChannel3.getCategory()) == null) {
            VodItem currentVodItem2 = playerFragment.getCurrentVodItem();
            String str2 = iframeTitle;
            category = currentVodItem2 != null ? currentVodItem2.getCategory() : null;
            str = str2;
        } else {
            str = iframeTitle;
            category = category2;
        }
        return new GunesAudioStudioOverlay.AudioContextSnapshot(zAreEqual, isRadioMode, id, str, category);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupAudioProStudio$lambda$1(PlayerFragment playerFragment) {
        showAudioTrackSelectionDialog(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupAudioProStudio$lambda$2(PlayerFragment playerFragment) {
        GunesVisionStudioOverlay visionStudioOverlay = playerFragment.getVisionStudioOverlay();
        if (visionStudioOverlay != null) {
            visionStudioOverlay.hideStudioDrawer(false);
        }
        hideControls(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupAudioProStudio$lambda$3(PlayerFragment playerFragment) {
        restorePlayerFocusAfterStudioClosed(playerFragment);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupAudioProStudio$lambda$4(PlayerFragment playerFragment) {
        updateAudioProButtonUI(playerFragment);
        updateOsdBadges(playerFragment);
        return Unit.INSTANCE;
    }

    public static final void openAudioProStudioDrawer(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        GunesVisionStudioOverlay visionStudioOverlay = playerFragment.getVisionStudioOverlay();
        if (visionStudioOverlay != null) {
            visionStudioOverlay.hideStudioDrawer(false);
        }
        GunesAudioStudioOverlay audioStudioOverlay = playerFragment.getAudioStudioOverlay();
        if (audioStudioOverlay != null) {
            audioStudioOverlay.showStudioDrawer();
        }
    }

    public static final void updateAudioProButtonUI(PlayerFragment playerFragment) {
        String str;
        String str2;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        GunesAudioProEngine.Preset selectedPreset = GunesAudioProEngine.INSTANCE.getSelectedPreset();
        GunesAudioProEngine.Preset resolvedEffectivePreset = GunesAudioProEngine.INSTANCE.getResolvedEffectivePreset();
        int activeCount = GunesAudioProEngine.INSTANCE.getActiveBoosters().getActiveCount();
        boolean zIsProcessingActive = GunesAudioProEngine.INSTANCE.isProcessingActive();
        if (activeCount > 0) {
            str = " +" + activeCount + "⚡";
        } else {
            str = "";
        }
        if (selectedPreset == GunesAudioProEngine.Preset.OFF && activeCount > 0) {
            str2 = "🎧 Ses +" + activeCount + "⚡";
        } else if (selectedPreset == GunesAudioProEngine.Preset.OFF) {
            str2 = "🔊 Ses Pro";
        } else if (selectedPreset == GunesAudioProEngine.Preset.AUTO_AI) {
            str2 = "🤖 Ses: " + StringsKt.substringAfter$default(resolvedEffectivePreset.getShortChip(), ' ', (String) null, 2, (Object) null) + str;
        } else {
            str2 = selectedPreset.getShortChip() + str;
        }
        TextView tvAudioProText = playerFragment.getTvAudioProText();
        if (tvAudioProText != null) {
            tvAudioProText.setText(str2);
        }
        TextView tvAudioProText2 = playerFragment.getTvAudioProText();
        if (tvAudioProText2 != null) {
            tvAudioProText2.setTextColor(zIsProcessingActive ? Color.parseColor("#38BDF8") : -1);
        }
    }
}
