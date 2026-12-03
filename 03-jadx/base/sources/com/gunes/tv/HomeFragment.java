package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.method.LinkMovementMethod;
import android.text.util.Linkify;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.OnBackPressedCallback;
import androidx.activity.OnBackPressedDispatcher;
import androidx.appcompat.app.AlertDialog;
import androidx.core.graphics.Insets;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.widget.NestedScrollView;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.bumptech.glide.Glide;
import com.google.android.gms.cast.CastStatusCodes;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.card.MaterialCardView;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.CancellationException;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: HomeFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000Ô\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0011\b\u0007\u0018\u0000 \u0092\u00012\u00020\u0001:\u0002\u0092\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J&\u0010)\u001a\u0004\u0018\u00010*2\u0006\u0010+\u001a\u00020,2\b\u0010-\u001a\u0004\u0018\u00010.2\b\u0010/\u001a\u0004\u0018\u000100H\u0016J\u001a\u00101\u001a\u0002022\u0006\u00103\u001a\u00020*2\b\u0010/\u001a\u0004\u0018\u000100H\u0016J\b\u00104\u001a\u000202H\u0016J\u0010\u00105\u001a\u0002022\u0006\u00106\u001a\u000207H\u0016J\u0006\u00108\u001a\u000202J\u0010\u00109\u001a\u0002072\u0006\u0010:\u001a\u00020\u0007H\u0002J\u0010\u0010;\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010<\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010=\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010>\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010?\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010@\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010A\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010B\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\b\u0010C\u001a\u000202H\u0002J\u0010\u0010D\u001a\u0002022\u0006\u0010E\u001a\u00020FH\u0002J\u0010\u0010G\u001a\u0002022\u0006\u0010E\u001a\u00020FH\u0002J\u0010\u0010H\u001a\u0002022\u0006\u0010I\u001a\u00020JH\u0002J\u0010\u0010K\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0003J\b\u0010L\u001a\u000202H\u0003J\b\u0010M\u001a\u000202H\u0003J\u001c\u0010N\u001a\b\u0012\u0004\u0012\u00020P0O2\u0006\u0010Q\u001a\u00020RH\u0083@¢\u0006\u0002\u0010SJ\u0010\u0010T\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\b\u0010U\u001a\u000202H\u0016J\u0010\u0010V\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010W\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010X\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\"\u0010Y\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020[\u0012\u0004\u0012\u00020\\0Z0O2\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010]\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010^\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010_\u001a\u0002022\u0006\u0010`\u001a\u00020[H\u0002J\u0010\u0010a\u001a\u00020\n2\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010b\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J&\u0010c\u001a\u0002022\u0006\u0010d\u001a\u00020\u00072\f\u0010e\u001a\b\u0012\u0004\u0012\u00020J0O2\u0006\u0010f\u001a\u000207H\u0002J\u001e\u0010g\u001a\u0002022\u0006\u0010d\u001a\u00020\u00072\f\u0010h\u001a\b\u0012\u0004\u0012\u00020P0OH\u0003J\u001e\u0010i\u001a\u0002022\u0006\u0010d\u001a\u00020\u00072\f\u0010h\u001a\b\u0012\u0004\u0012\u00020j0OH\u0003J\u001e\u0010k\u001a\u0002022\u0006\u0010d\u001a\u00020\u00072\f\u0010h\u001a\b\u0012\u0004\u0012\u00020F0OH\u0002J\b\u0010l\u001a\u000202H\u0002J\u0010\u0010m\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010n\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010o\u001a\u0002022\u0006\u00103\u001a\u00020*H\u0002J\u0010\u0010p\u001a\u0002022\u0006\u0010q\u001a\u00020\u0007H\u0002J\u0018\u0010r\u001a\u0002022\u0006\u0010I\u001a\u00020J2\u0006\u0010f\u001a\u000207H\u0002J\u0010\u0010s\u001a\u0002022\u0006\u0010t\u001a\u00020PH\u0003J.\u0010u\u001a\u00020[2\u0006\u0010v\u001a\u00020R2\u0006\u0010q\u001a\u00020\u00072\u0006\u0010w\u001a\u00020\n2\f\u0010x\u001a\b\u0012\u0004\u0012\u0002020yH\u0002J\u0010\u0010z\u001a\u0002022\u0006\u0010t\u001a\u00020PH\u0003J\u001a\u0010{\u001a\u0002022\u0006\u0010|\u001a\u00020j2\b\b\u0002\u0010}\u001a\u000207H\u0003J\u0010\u0010~\u001a\u0002022\u0006\u0010|\u001a\u00020jH\u0003J\u0010\u0010\u007f\u001a\u0002022\u0006\u0010|\u001a\u00020jH\u0003J\u0013\u0010\u0080\u0001\u001a\u0002022\b\u0010\u0081\u0001\u001a\u00030\u0082\u0001H\u0002J\u0019\u0010\u0083\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020J2\u0006\u0010f\u001a\u000207H\u0002J\u0011\u0010\u0084\u0001\u001a\u0002022\u0006\u0010t\u001a\u00020PH\u0003J\u0012\u0010\u0085\u0001\u001a\u0002022\u0007\u0010\u0086\u0001\u001a\u00020\u0007H\u0003J\t\u0010\u0087\u0001\u001a\u000202H\u0002J\t\u0010\u0088\u0001\u001a\u000202H\u0002J\u000f\u0010\u0089\u0001\u001a\b\u0012\u0004\u0012\u00020J0OH\u0002J\u000f\u0010\u008a\u0001\u001a\b\u0012\u0004\u0012\u00020J0OH\u0002J\u0011\u0010\u008b\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020JH\u0002J\u0011\u0010\u008c\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020JH\u0002J\u0011\u0010\u008d\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020JH\u0002J\u0011\u0010\u008e\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020JH\u0002J\u0017\u0010\u008f\u0001\u001a\b\u0012\u0004\u0012\u00020J0O2\u0006\u0010f\u001a\u000207H\u0002J\"\u0010\u0090\u0001\u001a\u0002022\u0006\u0010I\u001a\u00020J2\u0007\u0010\u0091\u0001\u001a\u0002072\u0006\u0010f\u001a\u000207H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082D¢\u0006\u0002\n\u0000R\u001b\u0010\u000b\u001a\u00020\f8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000f\u0010\u0010\u001a\u0004\b\r\u0010\u000eR\u001d\u0010\u0011\u001a\u0004\u0018\u00010\u00128BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0015\u0010\u0010\u001a\u0004\b\u0013\u0010\u0014R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0017X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010\u001fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\"X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010&X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010'\u001a\u0004\u0018\u00010&X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010&X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0093\u0001"}, d2 = {"Lcom/gunes/tv/HomeFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "gson", "Lcom/google/gson/Gson;", "RECENTLY_WATCHED_TV_KEY", "", "RECENTLY_WATCHED_RADIO_KEY", "MAX_RECENT_ITEMS", "", "playerViewModel", "Lcom/gunes/tv/PlayerViewModel;", "getPlayerViewModel", "()Lcom/gunes/tv/PlayerViewModel;", "playerViewModel$delegate", "Lkotlin/Lazy;", "vodDao", "Lcom/gunes/tv/VodDao;", "getVodDao", "()Lcom/gunes/tv/VodDao;", "vodDao$delegate", "recentlyWatchedMoviesAdapter", "Lcom/gunes/tv/VodItemAdapter;", "recentlyWatchedSeriesAdapter", "webWatchedAdapter", "Lcom/gunes/tv/WebWatchAdapter;", "webGridAdapter", "favoriteChannelsAdapter", "Lcom/gunes/tv/ChannelAdapter;", "watchlistAdapter", "Lcom/gunes/tv/HomeWatchlistAdapter;", "watchlistGridAdapter", "gridBackCallback", "Landroidx/activity/OnBackPressedCallback;", "homeScrollLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "loadVodJob", "Lkotlinx/coroutines/Job;", "loadWebJob", "loadWatchlistJob", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "", "view", "onResume", "onHiddenChanged", "hidden", "", "refreshSections", "isSectionEnabled", "sectionId", "setupTopBarAndFilterChips", "setupWindowInsetsAndNotch", "setupHeroBanner", "setupRecentlyWatchedTv", "setupFavoriteChannels", "setupRecentlyWatchedRadio", "setupRecentlyWatchedVod", "setupWatchlist", "loadAndDisplayWatchlistItems", "handleWatchlistItemClick", "item", "Lcom/gunes/tv/WatchlistItem;", "showRemoveWatchlistDialog", "showRemoveFavoriteChannelDialog", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "setupRecentlyWatchedWeb", "loadAndDisplayRecentlyWatchedWebItems", "loadAndDisplayRecentlyWatchedVodItems", "loadRecentlyWatchedVodItems", "", "Lcom/gunes/tv/VodItemWithProgress;", "appContext", "Landroid/content/Context;", "(Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "setupKeyListeners", "onDestroyView", "setupBottomNavigationFocus", "setupInitialFocus", "applyHomeSectionsOrderAndVisibility", "getVisibleSections", "Lkotlin/Pair;", "Landroid/widget/TextView;", "Landroidx/recyclerview/widget/RecyclerView;", "setupSectionNavigation", "setupTitleFocusAnimations", "applyCategoryFocusAnimation", "textView", "resolveThemeTextColor", "setupGridOverlay", "showChannelGrid", TvContractCompat.ProgramColumns.COLUMN_TITLE, "channels", "isRadio", "showVodGrid", FirebaseAnalytics.Param.ITEMS, "showWebGrid", "Lcom/gunes/tv/WebWatchItem;", "showWatchlistGrid", "hideGrid", "applyAnnouncementColors", "setupAnnouncementFocus", "fetchAnnouncement", "showAnnouncementDialog", "text", "handleChannelClick", "handleVodItemClick", "vodItemWithProgress", "createOptionTextView", "context", "color", "onClick", "Lkotlin/Function0;", "showRemoveVodItemDialog", "playWebItem", "webItem", "forceFromStart", "handleWebWatchItemClick", "showRemoveWebWatchItemDialog", "addVodToWatchlist", "vodItem", "Lcom/gunes/tv/VodItem;", "showRemoveDialog", "removeRecentlyWatchedVodItem", "clearAllVodHistory", "type", "clearAllTvHistory", "clearAllRadioHistory", "loadRecentlyWatchedTvChannels", "loadRecentlyWatchedRadioChannels", "saveRecentlyWatchedTvChannel", "saveRecentlyWatchedRadioChannel", "removeRecentlyWatchedTvChannel", "removeRecentlyWatchedRadioChannel", "loadFavoriteChannels", "toggleFavoriteChannel", "isFavorite", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class HomeFragment extends Fragment {
    private ChannelAdapter favoriteChannelsAdapter;
    private OnBackPressedCallback gridBackCallback;
    private RemoteLongPressHandler homeScrollLongPressHandler;
    private Job loadVodJob;
    private Job loadWatchlistJob;
    private Job loadWebJob;
    private VodItemAdapter recentlyWatchedMoviesAdapter;
    private VodItemAdapter recentlyWatchedSeriesAdapter;
    private HomeWatchlistAdapter watchlistAdapter;
    private HomeWatchlistAdapter watchlistGridAdapter;
    private WebWatchAdapter webGridAdapter;
    private WebWatchAdapter webWatchedAdapter;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static volatile List<VodItemWithProgress> cachedMovies = CollectionsKt.emptyList();
    private static volatile List<VodItemWithProgress> cachedSeries = CollectionsKt.emptyList();
    private static volatile List<WebWatchItem> cachedWebItems = CollectionsKt.emptyList();
    private static volatile List<Channel> cachedFavoriteChannels = CollectionsKt.emptyList();
    private static volatile List<WatchlistItem> cachedWatchlistItems = CollectionsKt.emptyList();
    private final Gson gson = new Gson();
    private final String RECENTLY_WATCHED_TV_KEY = "recently_watched_channels";
    private final String RECENTLY_WATCHED_RADIO_KEY = "recently_watched_radios";
    private final int MAX_RECENT_ITEMS = 20;

    /* JADX INFO: renamed from: playerViewModel$delegate, reason: from kotlin metadata */
    private final Lazy playerViewModel = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda80
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return HomeFragment.playerViewModel_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: vodDao$delegate, reason: from kotlin metadata */
    private final Lazy vodDao = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda81
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return HomeFragment.vodDao_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[VpnControlAvailability.values().length];
            try {
                iArr[VpnControlAvailability.READY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[VpnControlAvailability.APP_MISSING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[VpnControlAvailability.RECEIVER_MISSING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$loadRecentlyWatchedVodItems$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HomeFragment", f = "HomeFragment.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {1006, 1018}, m = "loadRecentlyWatchedVodItems", n = {"appContext", "dao", "appContext", "dao", "playbackStates", "prefManager", "movies", "series", "seenPlaybackIds", RemoteConfigConstants.ResponseFieldKey.STATE, "playbackStreamId"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$8", "L$9"}, v = 1)
    static final class C05841 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;

        C05841(Continuation<? super C05841> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return HomeFragment.this.loadRecentlyWatchedVodItems(null, this);
        }
    }

    public static final /* synthetic */ void access$showAnnouncementDialog(HomeFragment homeFragment, String str) {
        homeFragment.showAnnouncementDialog(str);
    }

    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\b\u0012\u0004\u0012\u00020\t0\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u000b0\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"Lcom/gunes/tv/HomeFragment$Companion;", "", "<init>", "()V", "cachedMovies", "", "Lcom/gunes/tv/VodItemWithProgress;", "cachedSeries", "cachedWebItems", "Lcom/gunes/tv/WebWatchItem;", "cachedFavoriteChannels", "Lcom/gunes/tv/Channel;", "cachedWatchlistItems", "Lcom/gunes/tv/WatchlistItem;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }
    }

    private final PlayerViewModel getPlayerViewModel() {
        return (PlayerViewModel) this.playerViewModel.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PlayerViewModel playerViewModel_delegate$lambda$0(HomeFragment homeFragment) {
        FragmentActivity activity = homeFragment.getActivity();
        Intrinsics.checkNotNull(activity, "null cannot be cast to non-null type com.gunes.tv.MainActivity");
        return ((MainActivity) activity).getPlayerViewModel$app_release();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final VodDao getVodDao() {
        return (VodDao) this.vodDao.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodDao vodDao_delegate$lambda$0(HomeFragment homeFragment) {
        VodDatabase vodDatabase$app_release;
        FragmentActivity activity = homeFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null || (vodDatabase$app_release = mainActivity.getVodDatabase$app_release()) == null) {
            return null;
        }
        return vodDatabase$app_release.vodDao();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        return inflater.inflate(R.layout.fragment_home, container, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        setupWindowInsetsAndNotch(view);
        setupTopBarAndFilterChips(view);
        setupHeroBanner(view);
        applyAnnouncementColors(view);
        fetchAnnouncement(view);
        setupRecentlyWatchedTv(view);
        setupFavoriteChannels(view);
        setupRecentlyWatchedRadio(view);
        setupRecentlyWatchedVod(view);
        setupWatchlist(view);
        setupRecentlyWatchedWeb(view);
        applyHomeSectionsOrderAndVisibility(view);
        setupTitleFocusAnimations(view);
        setupSectionNavigation(view);
        setupKeyListeners(view);
        setupBottomNavigationFocus(view);
        setupInitialFocus(view);
        setupGridOverlay(view);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        View view = getView();
        if (view != null) {
            setupTopBarAndFilterChips(view);
            setupHeroBanner(view);
            setupRecentlyWatchedTv(view);
            setupFavoriteChannels(view);
            setupRecentlyWatchedRadio(view);
            loadAndDisplayRecentlyWatchedVodItems();
            loadAndDisplayWatchlistItems();
            loadAndDisplayRecentlyWatchedWebItems();
            applyHomeSectionsOrderAndVisibility(view);
            setupSectionNavigation(view);
        }
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            MainActivityTvHomeKt.refreshWatchNext(mainActivity);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onHiddenChanged(boolean hidden) {
        super.onHiddenChanged(hidden);
        if (hidden) {
            return;
        }
        View view = getView();
        if (view != null) {
            setupHeroBanner(view);
            setupRecentlyWatchedTv(view);
            setupFavoriteChannels(view);
            setupRecentlyWatchedRadio(view);
            loadAndDisplayRecentlyWatchedVodItems();
            loadAndDisplayWatchlistItems();
            loadAndDisplayRecentlyWatchedWebItems();
            applyHomeSectionsOrderAndVisibility(view);
            setupSectionNavigation(view);
        }
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            MainActivityTvHomeKt.refreshWatchNext(mainActivity);
        }
    }

    public final void refreshSections() {
        View view = getView();
        if (view != null) {
            setupRecentlyWatchedTv(view);
            setupFavoriteChannels(view);
            setupRecentlyWatchedRadio(view);
            loadAndDisplayRecentlyWatchedVodItems();
            loadAndDisplayWatchlistItems();
            loadAndDisplayRecentlyWatchedWebItems();
            applyHomeSectionsOrderAndVisibility(view);
            setupSectionNavigation(view);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isSectionEnabled(String sectionId) {
        Object next;
        Context context = getContext();
        if (context == null) {
            return true;
        }
        Iterator<T> it = HomeSectionsPreferenceManager.INSTANCE.getInstance(context).getSections().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((HomeSectionConfig) next).getId(), sectionId));
        HomeSectionConfig homeSectionConfig = (HomeSectionConfig) next;
        if (homeSectionConfig != null) {
            return homeSectionConfig.isEnabled();
        }
        return true;
    }

    private final void setupTopBarAndFilterChips(final View view) {
        final TextView textView = (TextView) view.findViewById(R.id.btn_home_dns_shield);
        final View viewFindViewById = view.findViewById(R.id.btn_home_search);
        final View viewFindViewById2 = view.findViewById(R.id.btn_home_settings);
        setupTopBarAndFilterChips$refreshDnsState(this, textView);
        if (textView != null) {
            final float f = textView.getResources().getDisplayMetrics().density;
            final GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(0);
            gradientDrawable.setColor(0);
            gradientDrawable.setCornerRadius(8.0f * f);
            gradientDrawable.setStroke((int) (f * 2.5f), Color.parseColor("#FFD54F"));
            textView.setFocusable(true);
            textView.setFocusableInTouchMode(false);
            textView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda82
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view2, boolean z) {
                    HomeFragment.setupTopBarAndFilterChips$lambda$0$1(f, gradientDrawable, view2, z);
                }
            });
            textView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda83
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return HomeFragment.setupTopBarAndFilterChips$lambda$0$2(view, viewFindViewById, textView, view2, i, keyEvent);
                }
            });
        }
        if (textView != null) {
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda84
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    HomeFragment.setupTopBarAndFilterChips$lambda$1(this.f$0, textView, view2);
                }
            });
        }
        if (viewFindViewById != null) {
            final float f2 = viewFindViewById.getResources().getDisplayMetrics().density;
            final GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setShape(1);
            gradientDrawable2.setColor(0);
            gradientDrawable2.setStroke((int) (f2 * 2.5f), Color.parseColor("#FFD54F"));
            viewFindViewById.setFocusable(true);
            viewFindViewById.setFocusableInTouchMode(false);
            viewFindViewById.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda85
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view2, boolean z) {
                    HomeFragment.setupTopBarAndFilterChips$lambda$2$1(f2, gradientDrawable2, view2, z);
                }
            });
            viewFindViewById.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda86
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return HomeFragment.setupTopBarAndFilterChips$lambda$2$2(view, textView, viewFindViewById2, viewFindViewById, view2, i, keyEvent);
                }
            });
        }
        if (viewFindViewById != null) {
            viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda87
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    HomeFragment.setupTopBarAndFilterChips$lambda$3(this.f$0, view2);
                }
            });
        }
        if (viewFindViewById2 != null) {
            final float f3 = viewFindViewById2.getResources().getDisplayMetrics().density;
            final GradientDrawable gradientDrawable3 = new GradientDrawable();
            gradientDrawable3.setShape(1);
            gradientDrawable3.setColor(0);
            gradientDrawable3.setStroke((int) (2.5f * f3), Color.parseColor("#FFD54F"));
            viewFindViewById2.setFocusable(true);
            viewFindViewById2.setFocusableInTouchMode(false);
            viewFindViewById2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda89
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view2, boolean z) {
                    HomeFragment.setupTopBarAndFilterChips$lambda$4$1(f3, gradientDrawable3, view2, z);
                }
            });
            viewFindViewById2.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda90
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return HomeFragment.setupTopBarAndFilterChips$lambda$4$2(view, viewFindViewById, viewFindViewById2, view2, i, keyEvent);
                }
            });
        }
        if (viewFindViewById2 != null) {
            viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda91
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    HomeFragment.setupTopBarAndFilterChips$lambda$5(this.f$0, view2);
                }
            });
        }
    }

    private static final void setupTopBarAndFilterChips$refreshDnsState(HomeFragment homeFragment, TextView textView) {
        Context context = homeFragment.getContext();
        if (context == null) {
            return;
        }
        if (VpnHelperKt.isVpnActivatedInPrefs(context) && VpnHelperKt.getVpnControlAvailability(context) == VpnControlAvailability.READY) {
            if (textView != null) {
                textView.setText(homeFragment.getString(R.string.home_dns_on));
            }
            if (textView != null) {
                textView.setTextColor(Color.parseColor("#81C784"));
            }
            if (textView != null) {
                textView.setBackgroundTintList(ColorStateList.valueOf(Color.parseColor("#2E4CAF50")));
                return;
            }
            return;
        }
        if (textView != null) {
            textView.setText(homeFragment.getString(R.string.home_dns_off));
        }
        if (textView != null) {
            textView.setTextColor(Color.parseColor("#B0B0C0"));
        }
        if (textView != null) {
            textView.setBackgroundTintList(ColorStateList.valueOf(Color.parseColor("#26FFFFFF")));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopBarAndFilterChips$lambda$0$1(float f, GradientDrawable gradientDrawable, View view, boolean z) {
        view.animate().cancel();
        if (z) {
            view.animate().scaleX(1.1f).scaleY(1.1f).translationZ(f * 12.0f).setDuration(150L).start();
            view.setForeground(gradientDrawable);
        } else {
            view.animate().scaleX(1.0f).scaleY(1.0f).translationZ(0.0f).setDuration(150L).start();
            view.setForeground(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupTopBarAndFilterChips$lambda$0$2(View view, View view2, TextView textView, View view3, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i == 20) {
            View viewFindViewById = view.findViewById(R.id.btn_hero_play);
            if (viewFindViewById != null) {
                viewFindViewById.requestFocus();
            }
            return true;
        }
        if (i != 66) {
            if (i == 22) {
                if (view2 != null) {
                    view2.requestFocus();
                }
                return true;
            }
            if (i != 23) {
                return false;
            }
        }
        textView.performClick();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopBarAndFilterChips$lambda$1(HomeFragment homeFragment, TextView textView, View view) {
        Context context = homeFragment.getContext();
        if (context == null) {
            return;
        }
        if (VpnHelperKt.isVpnActivatedInPrefs(context) && VpnHelperKt.getVpnControlAvailability(context) == VpnControlAvailability.READY) {
            VpnHelperKt.setVpnActivatedInPrefs(context, false);
            VpnConnectionManager.INSTANCE.unbindVpn(context, true);
            Toast.makeText(context, homeFragment.getString(R.string.home_dns_toast_disabled), 0).show();
        } else {
            int i = WhenMappings.$EnumSwitchMapping$0[VpnHelperKt.getVpnControlAvailability(context).ordinal()];
            if (i == 1) {
                VpnHelperKt.setVpnActivatedInPrefs(context, true);
                if (VpnConnectionManager.INSTANCE.bindVpn(context, true)) {
                    Toast.makeText(context, homeFragment.getString(R.string.home_dns_toast_enabled), 0).show();
                } else {
                    VpnHelperKt.setVpnActivatedInPrefs(context, false);
                }
            } else if (i == 2) {
                Toast.makeText(context, homeFragment.getString(R.string.home_dns_toast_app_missing), 1).show();
                FragmentActivity activity = homeFragment.getActivity();
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity != null) {
                    MainActivity.openSettings$default(mainActivity, null, 1, null);
                }
            } else {
                if (i != 3) {
                    throw new NoWhenBranchMatchedException();
                }
                Toast.makeText(context, homeFragment.getString(R.string.home_dns_toast_unsupported), 0).show();
            }
        }
        setupTopBarAndFilterChips$refreshDnsState(homeFragment, textView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopBarAndFilterChips$lambda$2$1(float f, GradientDrawable gradientDrawable, View view, boolean z) {
        view.animate().cancel();
        if (z) {
            view.animate().scaleX(1.12f).scaleY(1.12f).translationZ(f * 12.0f).setDuration(150L).start();
            view.setForeground(gradientDrawable);
        } else {
            view.animate().scaleX(1.0f).scaleY(1.0f).translationZ(0.0f).setDuration(150L).start();
            view.setForeground(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupTopBarAndFilterChips$lambda$2$2(View view, TextView textView, View view2, View view3, View view4, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i != 66) {
            switch (i) {
                case 20:
                    View viewFindViewById = view.findViewById(R.id.btn_hero_play);
                    if (viewFindViewById != null) {
                        viewFindViewById.requestFocus();
                    }
                    return true;
                case 21:
                    if (textView != null) {
                        textView.requestFocus();
                    }
                    return true;
                case 22:
                    if (view2 != null) {
                        view2.requestFocus();
                    }
                    return true;
                case 23:
                    break;
                default:
                    return false;
            }
        }
        view3.performClick();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopBarAndFilterChips$lambda$3(HomeFragment homeFragment, View view) {
        homeFragment.getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(homeFragment).add(R.id.main_content, ChannelSearchFragment.Companion.newInstance$default(ChannelSearchFragment.INSTANCE, "all", null, true, 2, null)).addToBackStack(null).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopBarAndFilterChips$lambda$4$1(float f, GradientDrawable gradientDrawable, View view, boolean z) {
        view.animate().cancel();
        if (z) {
            view.animate().scaleX(1.12f).scaleY(1.12f).translationZ(f * 12.0f).setDuration(150L).start();
            view.setForeground(gradientDrawable);
        } else {
            view.animate().scaleX(1.0f).scaleY(1.0f).translationZ(0.0f).setDuration(150L).start();
            view.setForeground(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupTopBarAndFilterChips$lambda$4$2(View view, View view2, View view3, View view4, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i == 20) {
            View viewFindViewById = view.findViewById(R.id.btn_hero_watchlist);
            if (viewFindViewById != null) {
                viewFindViewById.requestFocus();
            } else {
                View viewFindViewById2 = view.findViewById(R.id.btn_hero_play);
                if (viewFindViewById2 != null) {
                    viewFindViewById2.requestFocus();
                }
            }
            return true;
        }
        if (i == 21) {
            if (view2 != null) {
                view2.requestFocus();
            }
            return true;
        }
        if (i != 23 && i != 66) {
            return false;
        }
        view3.performClick();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopBarAndFilterChips$lambda$5(HomeFragment homeFragment, View view) {
        FragmentActivity activity = homeFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            MainActivity.openSettings$default(mainActivity, null, 1, null);
        }
    }

    private final void setupWindowInsetsAndNotch(View view) {
        final View viewFindViewById = view.findViewById(R.id.home_content_layout);
        if (viewFindViewById == null) {
            return;
        }
        final int paddingTop = viewFindViewById.getPaddingTop();
        final int paddingStart = viewFindViewById.getPaddingStart();
        final int paddingEnd = viewFindViewById.getPaddingEnd();
        final int paddingBottom = viewFindViewById.getPaddingBottom();
        ViewCompat.setOnApplyWindowInsetsListener(view, new OnApplyWindowInsetsListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda26
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view2, WindowInsetsCompat windowInsetsCompat) {
                return HomeFragment.setupWindowInsetsAndNotch$lambda$0(viewFindViewById, paddingStart, paddingTop, paddingEnd, paddingBottom, view2, windowInsetsCompat);
            }
        });
        ViewCompat.requestApplyInsets(view);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WindowInsetsCompat setupWindowInsetsAndNotch$lambda$0(View view, int i, int i2, int i3, int i4, View view2, WindowInsetsCompat insets) {
        Intrinsics.checkNotNullParameter(view2, "<unused var>");
        Intrinsics.checkNotNullParameter(insets, "insets");
        Insets insets2 = insets.getInsets(WindowInsetsCompat.Type.displayCutout() | WindowInsetsCompat.Type.statusBars());
        Intrinsics.checkNotNullExpressionValue(insets2, "getInsets(...)");
        view.setPaddingRelative(i + insets2.left, i2 + insets2.top, i3 + insets2.right, i4);
        return insets;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setupHeroBanner(final View view) {
        String logo;
        String str;
        String str2;
        String str3;
        String posterUrl;
        String string;
        View viewFindViewById = view.findViewById(R.id.hero_banner_card);
        if (viewFindViewById == null) {
            return;
        }
        ImageView imageView = (ImageView) view.findViewById(R.id.iv_hero_backdrop);
        TextView textView = (TextView) view.findViewById(R.id.tv_hero_eyebrow);
        TextView textView2 = (TextView) view.findViewById(R.id.tv_hero_title);
        TextView textView3 = (TextView) view.findViewById(R.id.tv_hero_meta);
        final View viewFindViewById2 = view.findViewById(R.id.btn_hero_play);
        MaterialButton materialButton = (MaterialButton) view.findViewById(R.id.btn_hero_play);
        final View viewFindViewById3 = view.findViewById(R.id.btn_hero_watchlist);
        MaterialButton materialButton2 = (MaterialButton) view.findViewById(R.id.btn_hero_watchlist);
        final VodItemWithProgress vodItemWithProgress = (VodItemWithProgress) CollectionsKt.firstOrNull((List) cachedSeries);
        if (vodItemWithProgress == null) {
            vodItemWithProgress = (VodItemWithProgress) CollectionsKt.firstOrNull((List) cachedMovies);
        }
        final Channel channel = vodItemWithProgress == null ? (Channel) CollectionsKt.firstOrNull((List) loadRecentlyWatchedTvChannels()) : null;
        if (vodItemWithProgress != null) {
            VodItem vodItem = vodItemWithProgress.getVodItem();
            if (textView != null) {
                if (Intrinsics.areEqual(vodItem.getType(), "series")) {
                    string = getString(R.string.home_hero_continue_series);
                } else {
                    string = getString(R.string.home_hero_continue_movie);
                }
                textView.setText(string);
            }
            if (textView2 != null) {
                textView2.setText(vodItem.getName());
            }
            String episodeTitle = vodItemWithProgress.getEpisodeTitle();
            if (episodeTitle != null) {
                str = " · " + episodeTitle;
            } else {
                str = null;
            }
            if (str == null) {
                str = "";
            }
            String year = vodItem.getYear();
            if (year != null) {
                str2 = year + " · ";
            } else {
                str2 = null;
            }
            if (str2 == null) {
                str2 = "";
            }
            String imdb = vodItem.getImdb();
            if (imdb != null) {
                str3 = "★ " + imdb + " · ";
            } else {
                str3 = null;
            }
            String str4 = str3 == null ? "" : str3;
            String string2 = getString(R.string.home_hero_progress_format, Integer.valueOf(vodItemWithProgress.getProgressPercentage()));
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            if (textView3 != null) {
                textView3.setText(str2 + str4 + string2 + str);
            }
            if (materialButton != null) {
                materialButton.setText(getString(R.string.home_hero_continue_now));
            }
            if (materialButton2 != null) {
                materialButton2.setVisibility(0);
            }
            if (materialButton2 != null) {
                materialButton2.setText(getString(R.string.home_hero_my_list));
            }
            if (imageView != null && (posterUrl = vodItem.getPosterUrl()) != null && posterUrl.length() != 0) {
                Glide.with(this).load(vodItem.getPosterUrl()).centerCrop().into(imageView);
            }
            if (viewFindViewById2 != null) {
                viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda51
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        this.f$0.handleVodItemClick(vodItemWithProgress);
                    }
                });
            }
            viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda54
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    this.f$0.handleVodItemClick(vodItemWithProgress);
                }
            });
            if (viewFindViewById3 != 0) {
                viewFindViewById3 = viewFindViewById3;
                viewFindViewById3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda56
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        HomeFragment.setupHeroBanner$lambda$5(view, view2);
                    }
                });
            } else {
                viewFindViewById3 = viewFindViewById3;
            }
        } else if (channel != null) {
            if (textView != null) {
                textView.setText(getString(R.string.home_hero_live_broadcast));
            }
            if (textView2 != null) {
                textView2.setText(channel.getName());
            }
            if (textView3 != null) {
                String currentEpg = channel.getCurrentEpg();
                if (currentEpg == null) {
                    currentEpg = getString(R.string.home_hero_live_streaming);
                    Intrinsics.checkNotNullExpressionValue(currentEpg, "getString(...)");
                }
                textView3.setText(currentEpg);
            }
            if (materialButton != null) {
                materialButton.setText(getString(R.string.home_hero_watch_live));
            }
            if (materialButton2 != null) {
                materialButton2.setVisibility(0);
            }
            if (materialButton2 != null) {
                materialButton2.setText(getString(R.string.home_hero_favorite));
            }
            if (imageView != null && (logo = channel.getLogo()) != null && logo.length() != 0) {
                Glide.with(this).load(channel.getLogo()).fitCenter().into(imageView);
            }
            if (viewFindViewById2 != null) {
                viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda57
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        this.f$0.handleChannelClick(channel, false);
                    }
                });
            }
            viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda58
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    this.f$0.handleChannelClick(channel, false);
                }
            });
            if (viewFindViewById3 != null) {
                viewFindViewById3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda59
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        HomeFragment.setupHeroBanner$lambda$8(this.f$0, channel, view2);
                    }
                });
            }
        } else {
            if (textView != null) {
                textView.setText(getString(R.string.home_hero_welcome));
            }
            if (textView2 != null) {
                textView2.setText(getString(R.string.home_hero_add_first_list_title));
            }
            if (textView3 != null) {
                textView3.setText(getString(R.string.home_hero_add_first_list_desc));
            }
            if (materialButton != null) {
                materialButton.setText(getString(R.string.home_hero_add_list_btn));
            }
            if (materialButton2 != null) {
                materialButton2.setVisibility(0);
            }
            if (materialButton2 != null) {
                materialButton2.setText(getString(R.string.home_hero_browse_web_btn));
            }
            if (imageView != null) {
                imageView.setImageResource(R.drawable.bg_zap_banner);
            }
            if (imageView != null) {
                imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            }
            View.OnClickListener onClickListener = new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda60
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    HomeFragment.setupHeroBanner$lambda$9(this.f$0, view2);
                }
            };
            if (viewFindViewById2 != null) {
                viewFindViewById2.setOnClickListener(onClickListener);
            }
            viewFindViewById.setOnClickListener(onClickListener);
            if (viewFindViewById3 != null) {
                viewFindViewById3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda61
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        HomeFragment.setupHeroBanner$lambda$10(this.f$0, view2);
                    }
                });
            }
        }
        if (viewFindViewById2 != null) {
            final float f = viewFindViewById2.getResources().getDisplayMetrics().density;
            viewFindViewById2.setFocusable(true);
            viewFindViewById2.setFocusableInTouchMode(false);
            viewFindViewById2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda62
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view2, boolean z) {
                    HomeFragment.setupHeroBanner$lambda$11$0(f, view2, z);
                }
            });
            viewFindViewById2.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda63
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return HomeFragment.setupHeroBanner$lambda$11$1(view, this, viewFindViewById2, view2, i, keyEvent);
                }
            });
        }
        if (viewFindViewById3 != null) {
            final float f2 = viewFindViewById3.getResources().getDisplayMetrics().density;
            viewFindViewById3.setFocusable(true);
            viewFindViewById3.setFocusableInTouchMode(false);
            viewFindViewById3.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda52
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view2, boolean z) {
                    HomeFragment.setupHeroBanner$lambda$12$0(f2, view2, z);
                }
            });
            viewFindViewById3.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda53
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return HomeFragment.setupHeroBanner$lambda$12$1(view, this, viewFindViewById3, view2, i, keyEvent);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupHeroBanner$lambda$5(View view, View view2) {
        NestedScrollView nestedScrollView;
        View viewFindViewById = view.findViewById(R.id.section_container_watchlist);
        if (viewFindViewById == null || (nestedScrollView = (NestedScrollView) view.findViewById(R.id.home_scroll_view)) == null) {
            return;
        }
        nestedScrollView.smoothScrollTo(0, viewFindViewById.getTop());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupHeroBanner$lambda$8(HomeFragment homeFragment, Channel channel, View view) {
        homeFragment.toggleFavoriteChannel(channel, true, false);
        Toast.makeText(homeFragment.getContext(), homeFragment.getString(R.string.home_toast_added_to_favorites_format, channel.getName()), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupHeroBanner$lambda$9(HomeFragment homeFragment, View view) {
        homeFragment.getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(homeFragment).add(R.id.main_content, AddChannelListFragment.Companion.newInstance$default(AddChannelListFragment.INSTANCE, 0, false, 3, null)).addToBackStack(null).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupHeroBanner$lambda$10(HomeFragment homeFragment, View view) {
        CustomBottomNavBar bottomNavigation$app_release;
        FragmentActivity activity = homeFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null || (bottomNavigation$app_release = mainActivity.getBottomNavigation$app_release()) == null) {
            return;
        }
        bottomNavigation$app_release.setSelectedItemId(R.id.nav_web);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupHeroBanner$lambda$11$0(float f, View view, boolean z) {
        view.animate().cancel();
        if (z) {
            view.animate().scaleX(1.08f).scaleY(1.08f).translationZ(16.0f * f).setDuration(150L).start();
            if (view instanceof MaterialButton) {
                MaterialButton materialButton = (MaterialButton) view;
                materialButton.setStrokeWidth((int) (f * 3.0f));
                materialButton.setStrokeColor(ColorStateList.valueOf(-1));
                return;
            }
            return;
        }
        view.animate().scaleX(1.0f).scaleY(1.0f).translationZ(0.0f).setDuration(150L).start();
        if (view instanceof MaterialButton) {
            ((MaterialButton) view).setStrokeWidth(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupHeroBanner$lambda$11$1(View view, HomeFragment homeFragment, View view2, View view3, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i == 19) {
            View viewFindViewById = view.findViewById(R.id.btn_home_dns_shield);
            if (viewFindViewById != null) {
                viewFindViewById.requestFocus();
            }
            return true;
        }
        if (i == 20) {
            View viewFindViewById2 = view.findViewById(R.id.announcement_card);
            if (viewFindViewById2 != null && viewFindViewById2.getVisibility() == 0) {
                viewFindViewById2.requestFocus();
                return true;
            }
            Pair pair = (Pair) CollectionsKt.firstOrNull((List) homeFragment.getVisibleSections(view));
            if (pair == null) {
                return false;
            }
            ((TextView) pair.getFirst()).requestFocus();
            return true;
        }
        if (i != 22) {
            if (i != 23 && i != 66) {
                return false;
            }
            view2.performClick();
            return true;
        }
        View viewFindViewById3 = view.findViewById(R.id.btn_hero_watchlist);
        if (viewFindViewById3 == null || viewFindViewById3.getVisibility() != 0) {
            return false;
        }
        viewFindViewById3.requestFocus();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupHeroBanner$lambda$12$0(float f, View view, boolean z) {
        view.animate().cancel();
        if (z) {
            view.animate().scaleX(1.08f).scaleY(1.08f).translationZ(16.0f * f).setDuration(150L).start();
            if (view instanceof MaterialButton) {
                MaterialButton materialButton = (MaterialButton) view;
                materialButton.setStrokeWidth((int) (f * 3.0f));
                materialButton.setStrokeColor(ColorStateList.valueOf(Color.parseColor("#FFD54F")));
                return;
            }
            return;
        }
        view.animate().scaleX(1.0f).scaleY(1.0f).translationZ(0.0f).setDuration(150L).start();
        if (view instanceof MaterialButton) {
            MaterialButton materialButton2 = (MaterialButton) view;
            materialButton2.setStrokeWidth((int) (f * 1.0f));
            AppColors appColors = AppColors.INSTANCE;
            Context context = materialButton2.getContext();
            Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
            materialButton2.setStrokeColor(ColorStateList.valueOf(appColors.border(context)));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupHeroBanner$lambda$12$1(View view, HomeFragment homeFragment, View view2, View view3, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i != 23 && i != 66) {
            switch (i) {
                case 19:
                    View viewFindViewById = view.findViewById(R.id.btn_home_search);
                    if (viewFindViewById != null) {
                        viewFindViewById.requestFocus();
                    } else {
                        View viewFindViewById2 = view.findViewById(R.id.btn_home_dns_shield);
                        if (viewFindViewById2 != null) {
                            viewFindViewById2.requestFocus();
                        }
                    }
                    return true;
                case 20:
                    View viewFindViewById3 = view.findViewById(R.id.announcement_card);
                    if (viewFindViewById3 != null && viewFindViewById3.getVisibility() == 0) {
                        viewFindViewById3.requestFocus();
                        return true;
                    }
                    Pair pair = (Pair) CollectionsKt.firstOrNull((List) homeFragment.getVisibleSections(view));
                    if (pair == null) {
                        return false;
                    }
                    ((TextView) pair.getFirst()).requestFocus();
                    return true;
                case 21:
                    View viewFindViewById4 = view.findViewById(R.id.btn_hero_play);
                    if (viewFindViewById4 != null) {
                        viewFindViewById4.requestFocus();
                    }
                    return true;
                default:
                    return false;
            }
        }
        view2.performClick();
        return true;
    }

    private final void setupRecentlyWatchedTv(View view) {
        RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.featured_channels_recycler);
        recyclerView.setLayoutManager(new LinearLayoutManager(getContext(), 0, false));
        List<Channel> listLoadRecentlyWatchedTvChannels = loadRecentlyWatchedTvChannels();
        RecyclerView.Adapter adapter = recyclerView.getAdapter();
        ChannelAdapter channelAdapter = adapter instanceof ChannelAdapter ? (ChannelAdapter) adapter : null;
        if (channelAdapter == null) {
            recyclerView.setAdapter(new ChannelAdapter(CollectionsKt.toMutableList((Collection) listLoadRecentlyWatchedTvChannels), new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda14
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupRecentlyWatchedTv$lambda$1$0(this.f$0, (Channel) obj);
                }
            }, new Function2() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda15
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return HomeFragment.setupRecentlyWatchedTv$lambda$1$1(this.f$0, (Channel) obj, ((Boolean) obj2).booleanValue());
                }
            }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda16
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupRecentlyWatchedTv$lambda$1$2(this.f$0, (Channel) obj);
                }
            }, false, null, null, 112, null));
        } else {
            List<Channel> listLoadFavoriteChannels = loadFavoriteChannels(false);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listLoadFavoriteChannels, 10));
            Iterator<T> it = listLoadFavoriteChannels.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            channelAdapter.updateChannels(listLoadRecentlyWatchedTvChannels, CollectionsKt.toSet(arrayList));
        }
        final TextView textView = (TextView) view.findViewById(R.id.recent_channels_title);
        int i = (listLoadRecentlyWatchedTvChannels.isEmpty() || !isSectionEnabled(HomeSectionsPreferenceManager.ID_RECENT_CHANNELS)) ? 8 : 0;
        View viewFindViewById = view.findViewById(R.id.section_container_recent_channels);
        if (viewFindViewById != null) {
            viewFindViewById.setVisibility(i);
        }
        textView.setVisibility(i);
        recyclerView.setVisibility(i);
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                HomeFragment.setupRecentlyWatchedTv$lambda$2(this.f$0, textView, view2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedTv$lambda$1$0(HomeFragment homeFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        homeFragment.handleChannelClick(channel, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedTv$lambda$1$1(HomeFragment homeFragment, Channel channel, boolean z) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        homeFragment.toggleFavoriteChannel(channel, z, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedTv$lambda$1$2(HomeFragment homeFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        homeFragment.showRemoveDialog(channel, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupRecentlyWatchedTv$lambda$2(HomeFragment homeFragment, TextView textView, View view) {
        List<Channel> listLoadRecentlyWatchedTvChannels = homeFragment.loadRecentlyWatchedTvChannels();
        if (listLoadRecentlyWatchedTvChannels.isEmpty()) {
            return;
        }
        homeFragment.showChannelGrid(textView.getText().toString(), listLoadRecentlyWatchedTvChannels, false);
    }

    private final void setupFavoriteChannels(View view) {
        RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.featured_favorites_recycler);
        if (recyclerView == null) {
            return;
        }
        recyclerView.setLayoutManager(new LinearLayoutManager(getContext(), 0, false));
        List<Channel> listLoadFavoriteChannels = loadFavoriteChannels(false);
        cachedFavoriteChannels = listLoadFavoriteChannels;
        if (this.favoriteChannelsAdapter == null) {
            ChannelAdapter channelAdapter = new ChannelAdapter(CollectionsKt.toMutableList((Collection) listLoadFavoriteChannels), new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda6
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupFavoriteChannels$lambda$0(this.f$0, (Channel) obj);
                }
            }, new Function2() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda7
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return HomeFragment.setupFavoriteChannels$lambda$1(this.f$0, (Channel) obj, ((Boolean) obj2).booleanValue());
                }
            }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda8
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupFavoriteChannels$lambda$2(this.f$0, (Channel) obj);
                }
            }, false, null, null, 112, null);
            this.favoriteChannelsAdapter = channelAdapter;
            recyclerView.setAdapter(channelAdapter);
        } else {
            RecyclerView.Adapter adapter = recyclerView.getAdapter();
            ChannelAdapter channelAdapter2 = this.favoriteChannelsAdapter;
            ChannelAdapter channelAdapter3 = null;
            if (channelAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("favoriteChannelsAdapter");
                channelAdapter2 = null;
            }
            if (adapter != channelAdapter2) {
                ChannelAdapter channelAdapter4 = this.favoriteChannelsAdapter;
                if (channelAdapter4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("favoriteChannelsAdapter");
                    channelAdapter4 = null;
                }
                recyclerView.setAdapter(channelAdapter4);
            }
            ChannelAdapter channelAdapter5 = this.favoriteChannelsAdapter;
            if (channelAdapter5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("favoriteChannelsAdapter");
            } else {
                channelAdapter3 = channelAdapter5;
            }
            List<Channel> list = listLoadFavoriteChannels;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            channelAdapter3.updateChannels(listLoadFavoriteChannels, CollectionsKt.toSet(arrayList));
        }
        final TextView textView = (TextView) view.findViewById(R.id.favorite_channels_title);
        View viewFindViewById = view.findViewById(R.id.section_container_favorite_channels);
        int i = (listLoadFavoriteChannels.isEmpty() || !isSectionEnabled(HomeSectionsPreferenceManager.ID_FAVORITE_CHANNELS)) ? 8 : 0;
        if (viewFindViewById != null) {
            viewFindViewById.setVisibility(i);
        }
        if (textView != null) {
            textView.setVisibility(i);
        }
        recyclerView.setVisibility(i);
        if (textView != null) {
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    HomeFragment.setupFavoriteChannels$lambda$4(this.f$0, textView, view2);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupFavoriteChannels$lambda$0(HomeFragment homeFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        homeFragment.handleChannelClick(channel, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupFavoriteChannels$lambda$1(HomeFragment homeFragment, Channel channel, boolean z) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        homeFragment.toggleFavoriteChannel(channel, z, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupFavoriteChannels$lambda$2(HomeFragment homeFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        homeFragment.showRemoveFavoriteChannelDialog(channel);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupFavoriteChannels$lambda$4(HomeFragment homeFragment, TextView textView, View view) {
        List<Channel> listLoadFavoriteChannels = homeFragment.loadFavoriteChannels(false);
        if (listLoadFavoriteChannels.isEmpty()) {
            return;
        }
        homeFragment.showChannelGrid(textView.getText().toString(), listLoadFavoriteChannels, false);
    }

    private final void setupRecentlyWatchedRadio(View view) {
        RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.recently_watched_radios_recycler);
        recyclerView.setLayoutManager(new LinearLayoutManager(getContext(), 0, false));
        List<Channel> listLoadRecentlyWatchedRadioChannels = loadRecentlyWatchedRadioChannels();
        RecyclerView.Adapter adapter = recyclerView.getAdapter();
        ChannelAdapter channelAdapter = adapter instanceof ChannelAdapter ? (ChannelAdapter) adapter : null;
        if (channelAdapter == null) {
            recyclerView.setAdapter(new ChannelAdapter(CollectionsKt.toMutableList((Collection) listLoadRecentlyWatchedRadioChannels), new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda28
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupRecentlyWatchedRadio$lambda$1$0(this.f$0, (Channel) obj);
                }
            }, new Function2() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda29
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return HomeFragment.setupRecentlyWatchedRadio$lambda$1$1(this.f$0, (Channel) obj, ((Boolean) obj2).booleanValue());
                }
            }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda30
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupRecentlyWatchedRadio$lambda$1$2(this.f$0, (Channel) obj);
                }
            }, false, null, null, 112, null));
        } else {
            List<Channel> listLoadFavoriteChannels = loadFavoriteChannels(true);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listLoadFavoriteChannels, 10));
            Iterator<T> it = listLoadFavoriteChannels.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            channelAdapter.updateChannels(listLoadRecentlyWatchedRadioChannels, CollectionsKt.toSet(arrayList));
        }
        final TextView textView = (TextView) view.findViewById(R.id.radio_title);
        int i = (listLoadRecentlyWatchedRadioChannels.isEmpty() || !isSectionEnabled(HomeSectionsPreferenceManager.ID_RECENT_RADIOS)) ? 8 : 0;
        View viewFindViewById = view.findViewById(R.id.section_container_recent_radios);
        if (viewFindViewById != null) {
            viewFindViewById.setVisibility(i);
        }
        textView.setVisibility(i);
        recyclerView.setVisibility(i);
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                HomeFragment.setupRecentlyWatchedRadio$lambda$2(this.f$0, textView, view2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedRadio$lambda$1$0(HomeFragment homeFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        homeFragment.handleChannelClick(channel, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedRadio$lambda$1$1(HomeFragment homeFragment, Channel channel, boolean z) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        homeFragment.toggleFavoriteChannel(channel, z, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedRadio$lambda$1$2(HomeFragment homeFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        homeFragment.showRemoveDialog(channel, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupRecentlyWatchedRadio$lambda$2(HomeFragment homeFragment, TextView textView, View view) {
        List<Channel> listLoadRecentlyWatchedRadioChannels = homeFragment.loadRecentlyWatchedRadioChannels();
        if (listLoadRecentlyWatchedRadioChannels.isEmpty()) {
            return;
        }
        homeFragment.showChannelGrid(textView.getText().toString(), listLoadRecentlyWatchedRadioChannels, true);
    }

    private final void setupRecentlyWatchedVod(View view) {
        RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.movies_recycler);
        RecyclerView recyclerView2 = (RecyclerView) view.findViewById(R.id.series_recycler);
        if (recyclerView.getLayoutManager() == null) {
            recyclerView.setLayoutManager(new LinearLayoutManager(getContext(), 0, false));
        }
        if (recyclerView2.getLayoutManager() == null) {
            recyclerView2.setLayoutManager(new LinearLayoutManager(getContext(), 0, false));
        }
        if (this.recentlyWatchedMoviesAdapter == null) {
            this.recentlyWatchedMoviesAdapter = new VodItemAdapter(new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda71
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupRecentlyWatchedVod$lambda$0(this.f$0, (VodItemWithProgress) obj);
                }
            }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda72
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupRecentlyWatchedVod$lambda$1(this.f$0, (VodItemWithProgress) obj);
                }
            });
        }
        RecyclerView.Adapter adapter = recyclerView.getAdapter();
        VodItemAdapter vodItemAdapter = this.recentlyWatchedMoviesAdapter;
        VodItemAdapter vodItemAdapter2 = null;
        if (vodItemAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("recentlyWatchedMoviesAdapter");
            vodItemAdapter = null;
        }
        if (adapter != vodItemAdapter) {
            VodItemAdapter vodItemAdapter3 = this.recentlyWatchedMoviesAdapter;
            if (vodItemAdapter3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("recentlyWatchedMoviesAdapter");
                vodItemAdapter3 = null;
            }
            recyclerView.setAdapter(vodItemAdapter3);
        }
        if (this.recentlyWatchedSeriesAdapter == null) {
            this.recentlyWatchedSeriesAdapter = new VodItemAdapter(new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda73
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupRecentlyWatchedVod$lambda$2(this.f$0, (VodItemWithProgress) obj);
                }
            }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda74
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupRecentlyWatchedVod$lambda$3(this.f$0, (VodItemWithProgress) obj);
                }
            });
        }
        RecyclerView.Adapter adapter2 = recyclerView2.getAdapter();
        VodItemAdapter vodItemAdapter4 = this.recentlyWatchedSeriesAdapter;
        if (vodItemAdapter4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("recentlyWatchedSeriesAdapter");
            vodItemAdapter4 = null;
        }
        if (adapter2 != vodItemAdapter4) {
            VodItemAdapter vodItemAdapter5 = this.recentlyWatchedSeriesAdapter;
            if (vodItemAdapter5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("recentlyWatchedSeriesAdapter");
                vodItemAdapter5 = null;
            }
            recyclerView2.setAdapter(vodItemAdapter5);
        }
        boolean zIsSectionEnabled = isSectionEnabled(HomeSectionsPreferenceManager.ID_RECENT_MOVIES);
        if (!cachedMovies.isEmpty()) {
            int i = zIsSectionEnabled ? 0 : 8;
            View viewFindViewById = view.findViewById(R.id.section_container_recent_movies);
            if (viewFindViewById != null) {
                viewFindViewById.setVisibility(i);
            }
            TextView textView = (TextView) view.findViewById(R.id.movies_title);
            if (textView != null) {
                textView.setVisibility(i);
            }
            RecyclerView recyclerView3 = (RecyclerView) view.findViewById(R.id.movies_recycler);
            if (recyclerView3 != null) {
                recyclerView3.setVisibility(i);
            }
            VodItemAdapter vodItemAdapter6 = this.recentlyWatchedMoviesAdapter;
            if (vodItemAdapter6 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("recentlyWatchedMoviesAdapter");
                vodItemAdapter6 = null;
            }
            vodItemAdapter6.submitList(cachedMovies);
        }
        boolean zIsSectionEnabled2 = isSectionEnabled(HomeSectionsPreferenceManager.ID_RECENT_SERIES);
        if (!cachedSeries.isEmpty()) {
            int i2 = zIsSectionEnabled2 ? 0 : 8;
            View viewFindViewById2 = view.findViewById(R.id.section_container_recent_series);
            if (viewFindViewById2 != null) {
                viewFindViewById2.setVisibility(i2);
            }
            TextView textView2 = (TextView) view.findViewById(R.id.series_title);
            if (textView2 != null) {
                textView2.setVisibility(i2);
            }
            RecyclerView recyclerView4 = (RecyclerView) view.findViewById(R.id.series_recycler);
            if (recyclerView4 != null) {
                recyclerView4.setVisibility(i2);
            }
            VodItemAdapter vodItemAdapter7 = this.recentlyWatchedSeriesAdapter;
            if (vodItemAdapter7 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("recentlyWatchedSeriesAdapter");
            } else {
                vodItemAdapter2 = vodItemAdapter7;
            }
            vodItemAdapter2.submitList(cachedSeries);
        }
        ((TextView) view.findViewById(R.id.movies_title)).setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda75
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                HomeFragment.setupRecentlyWatchedVod$lambda$4(this.f$0, view2);
            }
        });
        ((TextView) view.findViewById(R.id.series_title)).setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda76
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                HomeFragment.setupRecentlyWatchedVod$lambda$5(this.f$0, view2);
            }
        });
        loadAndDisplayRecentlyWatchedVodItems();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedVod$lambda$0(HomeFragment homeFragment, VodItemWithProgress vodItemWithProgress) {
        Intrinsics.checkNotNullParameter(vodItemWithProgress, "vodItemWithProgress");
        homeFragment.handleVodItemClick(vodItemWithProgress);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedVod$lambda$1(HomeFragment homeFragment, VodItemWithProgress vodItemWithProgress) {
        Intrinsics.checkNotNullParameter(vodItemWithProgress, "vodItemWithProgress");
        homeFragment.showRemoveVodItemDialog(vodItemWithProgress);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedVod$lambda$2(HomeFragment homeFragment, VodItemWithProgress vodItemWithProgress) {
        Intrinsics.checkNotNullParameter(vodItemWithProgress, "vodItemWithProgress");
        homeFragment.handleVodItemClick(vodItemWithProgress);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedVod$lambda$3(HomeFragment homeFragment, VodItemWithProgress vodItemWithProgress) {
        Intrinsics.checkNotNullParameter(vodItemWithProgress, "vodItemWithProgress");
        homeFragment.showRemoveVodItemDialog(vodItemWithProgress);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupRecentlyWatchedVod$lambda$4(HomeFragment homeFragment, View view) {
        VodItemAdapter vodItemAdapter = homeFragment.recentlyWatchedMoviesAdapter;
        if (vodItemAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("recentlyWatchedMoviesAdapter");
            vodItemAdapter = null;
        }
        List<VodItemWithProgress> items = vodItemAdapter.getItems();
        if (items.isEmpty()) {
            return;
        }
        String string = homeFragment.getString(R.string.movies_title);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        homeFragment.showVodGrid(string, items);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupRecentlyWatchedVod$lambda$5(HomeFragment homeFragment, View view) {
        VodItemAdapter vodItemAdapter = homeFragment.recentlyWatchedSeriesAdapter;
        if (vodItemAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("recentlyWatchedSeriesAdapter");
            vodItemAdapter = null;
        }
        List<VodItemWithProgress> items = vodItemAdapter.getItems();
        if (items.isEmpty()) {
            return;
        }
        String string = homeFragment.getString(R.string.series_title);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        homeFragment.showVodGrid(string, items);
    }

    private final void setupWatchlist(View view) {
        RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.watchlist_recycler);
        if (recyclerView == null) {
            return;
        }
        if (recyclerView.getLayoutManager() == null) {
            recyclerView.setLayoutManager(new LinearLayoutManager(getContext(), 0, false));
        }
        if (this.watchlistAdapter == null) {
            this.watchlistAdapter = new HomeWatchlistAdapter(new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda92
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupWatchlist$lambda$0(this.f$0, (WatchlistItem) obj);
                }
            }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda93
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupWatchlist$lambda$1(this.f$0, (WatchlistItem) obj);
                }
            });
        }
        RecyclerView.Adapter adapter = recyclerView.getAdapter();
        HomeWatchlistAdapter homeWatchlistAdapter = this.watchlistAdapter;
        HomeWatchlistAdapter homeWatchlistAdapter2 = null;
        if (homeWatchlistAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("watchlistAdapter");
            homeWatchlistAdapter = null;
        }
        if (adapter != homeWatchlistAdapter) {
            HomeWatchlistAdapter homeWatchlistAdapter3 = this.watchlistAdapter;
            if (homeWatchlistAdapter3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("watchlistAdapter");
                homeWatchlistAdapter3 = null;
            }
            recyclerView.setAdapter(homeWatchlistAdapter3);
        }
        boolean zIsSectionEnabled = isSectionEnabled(HomeSectionsPreferenceManager.ID_WATCHLIST);
        if (!cachedWatchlistItems.isEmpty()) {
            int i = zIsSectionEnabled ? 0 : 8;
            View viewFindViewById = view.findViewById(R.id.section_container_watchlist);
            if (viewFindViewById != null) {
                viewFindViewById.setVisibility(i);
            }
            TextView textView = (TextView) view.findViewById(R.id.watchlist_title);
            if (textView != null) {
                textView.setVisibility(i);
            }
            recyclerView.setVisibility(i);
            HomeWatchlistAdapter homeWatchlistAdapter4 = this.watchlistAdapter;
            if (homeWatchlistAdapter4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("watchlistAdapter");
            } else {
                homeWatchlistAdapter2 = homeWatchlistAdapter4;
            }
            homeWatchlistAdapter2.submitList(cachedWatchlistItems);
        }
        TextView textView2 = (TextView) view.findViewById(R.id.watchlist_title);
        if (textView2 != null) {
            textView2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda94
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    HomeFragment.setupWatchlist$lambda$2(this.f$0, view2);
                }
            });
        }
        loadAndDisplayWatchlistItems();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupWatchlist$lambda$0(HomeFragment homeFragment, WatchlistItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        homeFragment.handleWatchlistItemClick(item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupWatchlist$lambda$1(HomeFragment homeFragment, WatchlistItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        homeFragment.showRemoveWatchlistDialog(item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupWatchlist$lambda$2(HomeFragment homeFragment, View view) {
        HomeWatchlistAdapter homeWatchlistAdapter = homeFragment.watchlistAdapter;
        if (homeWatchlistAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("watchlistAdapter");
            homeWatchlistAdapter = null;
        }
        List<WatchlistItem> items = homeWatchlistAdapter.getItems();
        if (items.isEmpty()) {
            return;
        }
        String string = homeFragment.getString(R.string.home_section_watchlist);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        homeFragment.showWatchlistGrid(string, items);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void loadAndDisplayWatchlistItems() {
        VodDao vodDao = getVodDao();
        if (vodDao == null) {
            return;
        }
        Job job = this.loadWatchlistJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        this.loadWatchlistJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C05831(vodDao, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$loadAndDisplayWatchlistItems$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HomeFragment$loadAndDisplayWatchlistItems$1", f = "HomeFragment.kt", i = {}, l = {824}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05831 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ VodDao $dao;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05831(VodDao vodDao, Continuation<? super C05831> continuation) {
            super(2, continuation);
            this.$dao = vodDao;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return HomeFragment.this.new C05831(this.$dao, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05831) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            RecyclerView recyclerView;
            TextView textView;
            View viewFindViewById;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            HomeWatchlistAdapter homeWatchlistAdapter = null;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new HomeFragment$loadAndDisplayWatchlistItems$1$items$1(this.$dao, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            List<WatchlistItem> list = (List) obj;
            Companion companion = HomeFragment.INSTANCE;
            HomeFragment.cachedWatchlistItems = list;
            int i2 = (list.isEmpty() || !HomeFragment.this.isSectionEnabled(HomeSectionsPreferenceManager.ID_WATCHLIST)) ? 8 : 0;
            View view = HomeFragment.this.getView();
            if (view != null && (viewFindViewById = view.findViewById(R.id.section_container_watchlist)) != null) {
                viewFindViewById.setVisibility(i2);
            }
            View view2 = HomeFragment.this.getView();
            if (view2 != null && (textView = (TextView) view2.findViewById(R.id.watchlist_title)) != null) {
                textView.setVisibility(i2);
            }
            View view3 = HomeFragment.this.getView();
            if (view3 != null && (recyclerView = (RecyclerView) view3.findViewById(R.id.watchlist_recycler)) != null) {
                recyclerView.setVisibility(i2);
            }
            if (HomeFragment.this.watchlistAdapter != null) {
                HomeWatchlistAdapter homeWatchlistAdapter2 = HomeFragment.this.watchlistAdapter;
                if (homeWatchlistAdapter2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("watchlistAdapter");
                } else {
                    homeWatchlistAdapter = homeWatchlistAdapter2;
                }
                homeWatchlistAdapter.submitList(list);
            }
            HomeWatchlistAdapter homeWatchlistAdapter3 = HomeFragment.this.watchlistGridAdapter;
            if (homeWatchlistAdapter3 != null) {
                HomeFragment homeFragment = HomeFragment.this;
                if (list.isEmpty()) {
                    homeFragment.hideGrid();
                } else {
                    homeWatchlistAdapter3.submitList(list);
                }
            }
            return Unit.INSTANCE;
        }
    }

    private final void handleWatchlistItemClick(WatchlistItem item) {
        getParentFragmentManager().beginTransaction().replace(R.id.main_content, VodDetailFragment.INSTANCE.newInstance(item.getSourceId(), item.getStreamId())).addToBackStack(null).commit();
    }

    private final void showRemoveWatchlistDialog(final WatchlistItem item) {
        new AlertDialog.Builder(requireContext()).setTitle(item.getName()).setMessage(R.string.dialog_watchlist_remove_confirm).setPositiveButton(R.string.common_remove, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda79
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                HomeFragment.showRemoveWatchlistDialog$lambda$0(this.f$0, item, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showRemoveWatchlistDialog$lambda$0(HomeFragment homeFragment, WatchlistItem watchlistItem, DialogInterface dialogInterface, int i) {
        LifecycleOwner viewLifecycleOwner = homeFragment.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getIO(), null, new HomeFragment$showRemoveWatchlistDialog$1$1(homeFragment, watchlistItem, null), 2, null);
    }

    private final void showRemoveFavoriteChannelDialog(final Channel channel) {
        new AlertDialog.Builder(requireContext()).setTitle(channel.getName()).setMessage(R.string.channel_action_remove_from_favorites).setPositiveButton(R.string.common_remove, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda50
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.toggleFavoriteChannel(channel, false, false);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    private final void setupRecentlyWatchedWeb(View view) {
        RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.web_watched_recycler);
        if (recyclerView.getLayoutManager() == null) {
            recyclerView.setLayoutManager(new LinearLayoutManager(getContext(), 0, false));
        }
        if (this.webWatchedAdapter == null) {
            this.webWatchedAdapter = new WebWatchAdapter(new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda42
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupRecentlyWatchedWeb$lambda$0(this.f$0, (WebWatchItem) obj);
                }
            }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda43
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return HomeFragment.setupRecentlyWatchedWeb$lambda$1(this.f$0, (WebWatchItem) obj);
                }
            });
        }
        RecyclerView.Adapter adapter = recyclerView.getAdapter();
        WebWatchAdapter webWatchAdapter = this.webWatchedAdapter;
        WebWatchAdapter webWatchAdapter2 = null;
        if (webWatchAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("webWatchedAdapter");
            webWatchAdapter = null;
        }
        if (adapter != webWatchAdapter) {
            WebWatchAdapter webWatchAdapter3 = this.webWatchedAdapter;
            if (webWatchAdapter3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("webWatchedAdapter");
                webWatchAdapter3 = null;
            }
            recyclerView.setAdapter(webWatchAdapter3);
        }
        boolean zIsSectionEnabled = isSectionEnabled(HomeSectionsPreferenceManager.ID_RECENT_WEB);
        if (!cachedWebItems.isEmpty()) {
            int i = zIsSectionEnabled ? 0 : 8;
            View viewFindViewById = view.findViewById(R.id.section_container_recent_web);
            if (viewFindViewById != null) {
                viewFindViewById.setVisibility(i);
            }
            TextView textView = (TextView) view.findViewById(R.id.web_watched_title);
            if (textView != null) {
                textView.setVisibility(i);
            }
            recyclerView.setVisibility(i);
            WebWatchAdapter webWatchAdapter4 = this.webWatchedAdapter;
            if (webWatchAdapter4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("webWatchedAdapter");
            } else {
                webWatchAdapter2 = webWatchAdapter4;
            }
            webWatchAdapter2.submitList(cachedWebItems);
        }
        TextView textView2 = (TextView) view.findViewById(R.id.web_watched_title);
        if (textView2 != null) {
            textView2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda45
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    HomeFragment.setupRecentlyWatchedWeb$lambda$2(this.f$0, view2);
                }
            });
        }
        loadAndDisplayRecentlyWatchedWebItems();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedWeb$lambda$0(HomeFragment homeFragment, WebWatchItem webItem) {
        Intrinsics.checkNotNullParameter(webItem, "webItem");
        homeFragment.handleWebWatchItemClick(webItem);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecentlyWatchedWeb$lambda$1(HomeFragment homeFragment, WebWatchItem webItem) {
        Intrinsics.checkNotNullParameter(webItem, "webItem");
        homeFragment.showRemoveWebWatchItemDialog(webItem);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupRecentlyWatchedWeb$lambda$2(HomeFragment homeFragment, View view) {
        WebWatchAdapter webWatchAdapter = homeFragment.webWatchedAdapter;
        if (webWatchAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("webWatchedAdapter");
            webWatchAdapter = null;
        }
        List<WebWatchItem> items = webWatchAdapter.getItems();
        if (items.isEmpty()) {
            return;
        }
        String string = homeFragment.getString(R.string.web_watched_title);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        homeFragment.showWebGrid(string, items);
    }

    private final void loadAndDisplayRecentlyWatchedWebItems() {
        Context applicationContext;
        Context context = getContext();
        if (context == null || (applicationContext = context.getApplicationContext()) == null) {
            return;
        }
        Job job = this.loadWebJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        this.loadWebJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C05821(applicationContext, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1", f = "HomeFragment.kt", i = {}, l = {ConscryptStatsLog.CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05821 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $appContext;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05821(Context context, Continuation<? super C05821> continuation) {
            super(2, continuation);
            this.$appContext = context;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return HomeFragment.this.new C05821(this.$appContext, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05821) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            RecyclerView recyclerView;
            TextView textView;
            View viewFindViewById;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            WebWatchAdapter webWatchAdapter = null;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new HomeFragment$loadAndDisplayRecentlyWatchedWebItems$1$rawItems$1(this.$appContext, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            ArrayList arrayList = (List) obj;
            List list = HomeFragment.cachedMovies;
            ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator it = list.iterator();
            while (it.hasNext()) {
                String lowerCase = StringsKt.trim((CharSequence) ((VodItemWithProgress) it.next()).getVodItem().getName()).toString().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                arrayList2.add(lowerCase);
            }
            ArrayList arrayList3 = arrayList2;
            List list2 = HomeFragment.cachedSeries;
            ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
            Iterator it2 = list2.iterator();
            while (it2.hasNext()) {
                String lowerCase2 = StringsKt.trim((CharSequence) ((VodItemWithProgress) it2.next()).getVodItem().getName()).toString().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                arrayList4.add(lowerCase2);
            }
            Set set = CollectionsKt.toSet(CollectionsKt.plus((Collection) arrayList3, (Iterable) arrayList4));
            if (!set.isEmpty()) {
                ArrayList arrayList5 = new ArrayList();
                for (Object obj2 : arrayList) {
                    String lowerCase3 = StringsKt.trim((CharSequence) ((WebWatchItem) obj2).getTitle()).toString().toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                    if (!set.contains(lowerCase3)) {
                        arrayList5.add(obj2);
                    }
                }
                arrayList = arrayList5;
            }
            Companion companion = HomeFragment.INSTANCE;
            HomeFragment.cachedWebItems = arrayList;
            int i2 = (arrayList.isEmpty() || !HomeFragment.this.isSectionEnabled(HomeSectionsPreferenceManager.ID_RECENT_WEB)) ? 8 : 0;
            View view = HomeFragment.this.getView();
            if (view != null && (viewFindViewById = view.findViewById(R.id.section_container_recent_web)) != null) {
                viewFindViewById.setVisibility(i2);
            }
            View view2 = HomeFragment.this.getView();
            if (view2 != null && (textView = (TextView) view2.findViewById(R.id.web_watched_title)) != null) {
                textView.setVisibility(i2);
            }
            View view3 = HomeFragment.this.getView();
            if (view3 != null && (recyclerView = (RecyclerView) view3.findViewById(R.id.web_watched_recycler)) != null) {
                recyclerView.setVisibility(i2);
            }
            if (HomeFragment.this.webWatchedAdapter != null) {
                WebWatchAdapter webWatchAdapter2 = HomeFragment.this.webWatchedAdapter;
                if (webWatchAdapter2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("webWatchedAdapter");
                } else {
                    webWatchAdapter = webWatchAdapter2;
                }
                webWatchAdapter.submitList(arrayList);
            }
            WebWatchAdapter webWatchAdapter3 = HomeFragment.this.webGridAdapter;
            if (webWatchAdapter3 != null) {
                HomeFragment homeFragment = HomeFragment.this;
                if (arrayList.isEmpty()) {
                    homeFragment.hideGrid();
                } else {
                    webWatchAdapter3.submitList(arrayList);
                }
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void loadAndDisplayRecentlyWatchedVodItems() {
        Context applicationContext;
        Context context = getContext();
        if (context == null || (applicationContext = context.getApplicationContext()) == null) {
            return;
        }
        Job job = this.loadVodJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        this.loadVodJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C05811(applicationContext, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$loadAndDisplayRecentlyWatchedVodItems$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HomeFragment$loadAndDisplayRecentlyWatchedVodItems$1", f = "HomeFragment.kt", i = {}, l = {972}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05811 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $appContext;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05811(Context context, Continuation<? super C05811> continuation) {
            super(2, continuation);
            this.$appContext = context;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return HomeFragment.this.new C05811(this.$appContext, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05811) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            RecyclerView recyclerView;
            TextView textView;
            View viewFindViewById;
            RecyclerView recyclerView2;
            TextView textView2;
            View viewFindViewById2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new HomeFragment$loadAndDisplayRecentlyWatchedVodItems$1$recentlyWatchedVodItems$1(HomeFragment.this, this.$appContext, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            List list = (List) obj;
            ArrayList arrayList = new ArrayList();
            for (Object obj2 : list) {
                if (Intrinsics.areEqual(((VodItemWithProgress) obj2).getVodItem().getType(), "movie")) {
                    arrayList.add(obj2);
                }
            }
            ArrayList arrayList2 = arrayList;
            ArrayList arrayList3 = new ArrayList();
            for (Object obj3 : list) {
                if (Intrinsics.areEqual(((VodItemWithProgress) obj3).getVodItem().getType(), "series")) {
                    arrayList3.add(obj3);
                }
            }
            ArrayList arrayList4 = arrayList3;
            Companion companion = HomeFragment.INSTANCE;
            HomeFragment.cachedMovies = arrayList2;
            Companion companion2 = HomeFragment.INSTANCE;
            HomeFragment.cachedSeries = arrayList4;
            View view = HomeFragment.this.getView();
            if (view != null) {
                HomeFragment.this.setupHeroBanner(view);
            }
            int i2 = (arrayList2.isEmpty() || !HomeFragment.this.isSectionEnabled(HomeSectionsPreferenceManager.ID_RECENT_MOVIES)) ? 8 : 0;
            View view2 = HomeFragment.this.getView();
            if (view2 != null && (viewFindViewById2 = view2.findViewById(R.id.section_container_recent_movies)) != null) {
                viewFindViewById2.setVisibility(i2);
            }
            View view3 = HomeFragment.this.getView();
            if (view3 != null && (textView2 = (TextView) view3.findViewById(R.id.movies_title)) != null) {
                textView2.setVisibility(i2);
            }
            View view4 = HomeFragment.this.getView();
            if (view4 != null && (recyclerView2 = (RecyclerView) view4.findViewById(R.id.movies_recycler)) != null) {
                recyclerView2.setVisibility(i2);
            }
            VodItemAdapter vodItemAdapter = HomeFragment.this.recentlyWatchedMoviesAdapter;
            if (vodItemAdapter == null) {
                Intrinsics.throwUninitializedPropertyAccessException("recentlyWatchedMoviesAdapter");
                vodItemAdapter = null;
            }
            vodItemAdapter.submitList(arrayList2);
            int i3 = (arrayList4.isEmpty() || !HomeFragment.this.isSectionEnabled(HomeSectionsPreferenceManager.ID_RECENT_SERIES)) ? 8 : 0;
            View view5 = HomeFragment.this.getView();
            if (view5 != null && (viewFindViewById = view5.findViewById(R.id.section_container_recent_series)) != null) {
                viewFindViewById.setVisibility(i3);
            }
            View view6 = HomeFragment.this.getView();
            if (view6 != null && (textView = (TextView) view6.findViewById(R.id.series_title)) != null) {
                textView.setVisibility(i3);
            }
            View view7 = HomeFragment.this.getView();
            if (view7 != null && (recyclerView = (RecyclerView) view7.findViewById(R.id.series_recycler)) != null) {
                recyclerView.setVisibility(i3);
            }
            VodItemAdapter vodItemAdapter2 = HomeFragment.this.recentlyWatchedSeriesAdapter;
            if (vodItemAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("recentlyWatchedSeriesAdapter");
                vodItemAdapter2 = null;
            }
            vodItemAdapter2.submitList(arrayList4);
            FragmentActivity activity = HomeFragment.this.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null) {
                MainActivityTvHomeKt.requestPreviewChannelApprovalIfNeeded(mainActivity);
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:31:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:62:0x0197 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x0098, code lost:
    
        if (r6 == r3) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0103, code lost:
    
        if (r1 == r3) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x0105, code lost:
    
        return r3;
     */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:34:0x0103 -> B:13:0x0058). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object loadRecentlyWatchedVodItems(android.content.Context r23, kotlin.coroutines.Continuation<? super java.util.List<com.gunes.tv.VodItemWithProgress>> r24) {
        /*
            Method dump skipped, instruction units count: 416
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.HomeFragment.loadRecentlyWatchedVodItems(android.content.Context, kotlin.coroutines.Continuation):java.lang.Object");
    }

    private final void setupKeyListeners(final View view) {
        final NestedScrollView nestedScrollView = (NestedScrollView) view.findViewById(R.id.home_scroll_view);
        RemoteLongPressHandler remoteLongPressHandler = this.homeScrollLongPressHandler;
        if (remoteLongPressHandler != null) {
            remoteLongPressHandler.cancel();
        }
        Intrinsics.checkNotNull(nestedScrollView);
        this.homeScrollLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler(nestedScrollView, SetsKt.setOf((Object[]) new Integer[]{20, 19}), new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda65
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeFragment.setupKeyListeners$lambda$0(this.f$0, view, ((Integer) obj).intValue());
            }
        });
        nestedScrollView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda67
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                return HomeFragment.setupKeyListeners$lambda$1(this.f$0, view, nestedScrollView, view2, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupKeyListeners$lambda$0(HomeFragment homeFragment, View view, int i) {
        if (i == 19) {
            View viewFindViewById = view.findViewById(R.id.announcement_card);
            if (viewFindViewById != null && viewFindViewById.getVisibility() == 0) {
                viewFindViewById.requestFocus();
            } else {
                View viewFindViewById2 = view.findViewById(R.id.btn_hero_play);
                if (viewFindViewById2 != null) {
                    viewFindViewById2.requestFocus();
                }
            }
        } else if (i == 20) {
            FragmentActivity activity = homeFragment.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null) {
                mainActivity.requestBottomNavFocus();
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupKeyListeners$lambda$1(HomeFragment homeFragment, View view, NestedScrollView nestedScrollView, View view2, int i, KeyEvent keyEvent) {
        MainActivity mainActivity;
        RemoteLongPressHandler remoteLongPressHandler = homeFragment.homeScrollLongPressHandler;
        if (remoteLongPressHandler != null) {
            Intrinsics.checkNotNull(keyEvent);
            if (remoteLongPressHandler.handle(i, keyEvent)) {
                return true;
            }
        }
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (keyEvent.getRepeatCount() > 0) {
            if (keyEvent.getRepeatCount() == 1) {
                if (i != 19) {
                    if (i != 20) {
                        return false;
                    }
                    FragmentActivity activity = homeFragment.getActivity();
                    mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                    if (mainActivity != null) {
                        mainActivity.requestBottomNavFocus();
                    }
                    return true;
                }
                View viewFindViewById = view.findViewById(R.id.announcement_card);
                if (viewFindViewById != null && viewFindViewById.getVisibility() == 0) {
                    viewFindViewById.requestFocus();
                } else {
                    View viewFindViewById2 = view.findViewById(R.id.btn_hero_play);
                    if (viewFindViewById2 != null) {
                        viewFindViewById2.requestFocus();
                    }
                }
            }
            return true;
        }
        if (i != 20 || nestedScrollView.canScrollVertically(1)) {
            return false;
        }
        FragmentActivity activity2 = homeFragment.getActivity();
        mainActivity = activity2 instanceof MainActivity ? (MainActivity) activity2 : null;
        if (mainActivity != null) {
            mainActivity.requestBottomNavFocus();
        }
        return true;
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        RemoteLongPressHandler remoteLongPressHandler = this.homeScrollLongPressHandler;
        if (remoteLongPressHandler != null) {
            remoteLongPressHandler.cancel();
        }
        this.homeScrollLongPressHandler = null;
        super.onDestroyView();
    }

    private final void setupBottomNavigationFocus(final View view) {
        view.post(new Runnable() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                HomeFragment.setupBottomNavigationFocus$lambda$0(this.f$0, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupBottomNavigationFocus$lambda$0(HomeFragment homeFragment, View view) {
        int i;
        FragmentActivity activity = homeFragment.getActivity();
        if (activity != null) {
            View viewFindViewById = activity.findViewById(R.id.bottom_navigation);
            View viewFindViewById2 = view.findViewById(R.id.announcement_card);
            if (viewFindViewById != null) {
                if (viewFindViewById2 != null && viewFindViewById2.getVisibility() == 0) {
                    i = R.id.announcement_card;
                } else {
                    i = R.id.btn_hero_play;
                }
                viewFindViewById.setNextFocusUpId(i);
            }
        }
    }

    private final void setupInitialFocus(final View view) {
        view.post(new Runnable() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda68
            @Override // java.lang.Runnable
            public final void run() {
                HomeFragment.setupInitialFocus$lambda$0(this.f$0, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:45:0x00cd  */
    public static final void setupInitialFocus$lambda$0(HomeFragment homeFragment, View view) {
        Integer numValueOf;
        RecyclerView recyclerView;
        View viewFindViewByPosition;
        Context context = homeFragment.getContext();
        if (context == null) {
            return;
        }
        List<HomeSectionConfig> sections = HomeSectionsPreferenceManager.INSTANCE.getInstance(context).getSections();
        ArrayList arrayList = new ArrayList();
        for (Object obj : sections) {
            if (((HomeSectionConfig) obj).isEnabled()) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            switch (((HomeSectionConfig) it.next()).getId()) {
                case "favorite_channels":
                    numValueOf = Integer.valueOf(R.id.featured_favorites_recycler);
                    break;
                case "watchlist":
                    numValueOf = Integer.valueOf(R.id.watchlist_recycler);
                    break;
                case "recent_web":
                    numValueOf = Integer.valueOf(R.id.web_watched_recycler);
                    break;
                case "recent_movies":
                    numValueOf = Integer.valueOf(R.id.movies_recycler);
                    break;
                case "recent_radios":
                    numValueOf = Integer.valueOf(R.id.recently_watched_radios_recycler);
                    break;
                case "recent_series":
                    numValueOf = Integer.valueOf(R.id.series_recycler);
                    break;
                case "recent_channels":
                    numValueOf = Integer.valueOf(R.id.featured_channels_recycler);
                    break;
                default:
                    numValueOf = null;
                    break;
            }
            if (numValueOf != null && (recyclerView = (RecyclerView) view.findViewById(numValueOf.intValue())) != null && recyclerView.getVisibility() == 0) {
                RecyclerView.Adapter adapter = recyclerView.getAdapter();
                if ((adapter != null ? adapter.getItemCount() : 0) > 0) {
                    RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
                    if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                        return;
                    }
                    viewFindViewByPosition.requestFocus();
                    return;
                }
            }
        }
        View viewFindViewById = view.findViewById(R.id.announcement_card);
        if (viewFindViewById != null && viewFindViewById.getVisibility() == 0) {
            viewFindViewById.requestFocus();
            return;
        }
        View viewFindViewById2 = view.findViewById(R.id.btn_hero_play);
        if (viewFindViewById2 != null) {
            viewFindViewById2.requestFocus();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:42:0x00b3  */
    private final void applyHomeSectionsOrderAndVisibility(View view) {
        Context context;
        Integer numValueOf;
        View viewFindViewById;
        LinearLayout linearLayout = (LinearLayout) view.findViewById(R.id.home_content_layout);
        if (linearLayout == null || (context = getContext()) == null) {
            return;
        }
        for (HomeSectionConfig homeSectionConfig : HomeSectionsPreferenceManager.INSTANCE.getInstance(context).getSections()) {
            switch (homeSectionConfig.getId()) {
                case "favorite_channels":
                    numValueOf = Integer.valueOf(R.id.section_container_favorite_channels);
                    break;
                case "watchlist":
                    numValueOf = Integer.valueOf(R.id.section_container_watchlist);
                    break;
                case "recent_web":
                    numValueOf = Integer.valueOf(R.id.section_container_recent_web);
                    break;
                case "recent_movies":
                    numValueOf = Integer.valueOf(R.id.section_container_recent_movies);
                    break;
                case "recent_radios":
                    numValueOf = Integer.valueOf(R.id.section_container_recent_radios);
                    break;
                case "recent_series":
                    numValueOf = Integer.valueOf(R.id.section_container_recent_series);
                    break;
                case "recent_channels":
                    numValueOf = Integer.valueOf(R.id.section_container_recent_channels);
                    break;
                default:
                    numValueOf = null;
                    break;
            }
            if (numValueOf != null && (viewFindViewById = view.findViewById(numValueOf.intValue())) != null) {
                linearLayout.removeView(viewFindViewById);
                linearLayout.addView(viewFindViewById);
                if (!homeSectionConfig.isEnabled()) {
                    viewFindViewById.setVisibility(8);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:64:0x0191  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final List<Pair<TextView, RecyclerView>> getVisibleSections(View view) {
        Pair pair;
        Context context = getContext();
        if (context == null) {
            return CollectionsKt.emptyList();
        }
        List<HomeSectionConfig> sections = HomeSectionsPreferenceManager.INSTANCE.getInstance(context).getSections();
        ArrayList arrayList = new ArrayList();
        for (Object obj : sections) {
            if (((HomeSectionConfig) obj).isEnabled()) {
                arrayList.add(obj);
            }
        }
        ArrayList<Pair> arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (true) {
            Pair pair2 = null;
            if (!it.hasNext()) {
                ArrayList arrayList3 = new ArrayList();
                for (Pair pair3 : arrayList2) {
                    int iIntValue = ((Number) pair3.component1()).intValue();
                    int iIntValue2 = ((Number) pair3.component2()).intValue();
                    TextView textView = (TextView) view.findViewById(iIntValue);
                    RecyclerView recyclerView = (RecyclerView) view.findViewById(iIntValue2);
                    if (textView == null || textView.getVisibility() != 0) {
                        pair = null;
                    } else {
                        Object parent = textView.getParent();
                        View view2 = parent instanceof View ? (View) parent : null;
                        if (view2 == null || view2.getVisibility() != 8) {
                            pair = new Pair(textView, recyclerView);
                        } else {
                            pair = null;
                        }
                    }
                    if (pair != null) {
                        arrayList3.add(pair);
                    }
                }
                return arrayList3;
            }
            String id = ((HomeSectionConfig) it.next()).getId();
            switch (id.hashCode()) {
                case -2015716589:
                    if (id.equals(HomeSectionsPreferenceManager.ID_FAVORITE_CHANNELS)) {
                        pair2 = new Pair(Integer.valueOf(R.id.favorite_channels_title), Integer.valueOf(R.id.featured_favorites_recycler));
                    }
                    break;
                case -279939603:
                    if (id.equals(HomeSectionsPreferenceManager.ID_WATCHLIST)) {
                        pair2 = new Pair(Integer.valueOf(R.id.watchlist_title), Integer.valueOf(R.id.watchlist_recycler));
                    }
                    break;
                case 350395248:
                    if (id.equals(HomeSectionsPreferenceManager.ID_RECENT_WEB)) {
                        pair2 = new Pair(Integer.valueOf(R.id.web_watched_title), Integer.valueOf(R.id.web_watched_recycler));
                    }
                    break;
                case 1577947559:
                    if (id.equals(HomeSectionsPreferenceManager.ID_RECENT_MOVIES)) {
                        pair2 = new Pair(Integer.valueOf(R.id.movies_title), Integer.valueOf(R.id.movies_recycler));
                    }
                    break;
                case 1707628092:
                    if (id.equals(HomeSectionsPreferenceManager.ID_RECENT_RADIOS)) {
                        pair2 = new Pair(Integer.valueOf(R.id.radio_title), Integer.valueOf(R.id.recently_watched_radios_recycler));
                    }
                    break;
                case 1740368091:
                    if (id.equals(HomeSectionsPreferenceManager.ID_RECENT_SERIES)) {
                        pair2 = new Pair(Integer.valueOf(R.id.series_title), Integer.valueOf(R.id.series_recycler));
                    }
                    break;
                case 1816986932:
                    if (id.equals(HomeSectionsPreferenceManager.ID_RECENT_CHANNELS)) {
                        pair2 = new Pair(Integer.valueOf(R.id.recent_channels_title), Integer.valueOf(R.id.featured_channels_recycler));
                    }
                    break;
            }
            if (pair2 != null) {
                arrayList2.add(pair2);
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:45:0x012e  */
    private final void setupSectionNavigation(View view) {
        final RecyclerView recyclerView;
        Pair pair;
        final View viewFindViewById = view.findViewById(R.id.announcement_card);
        Context context = getContext();
        if (context != null) {
            List<HomeSectionConfig> sections = HomeSectionsPreferenceManager.INSTANCE.getInstance(context).getSections();
            ArrayList arrayList = new ArrayList();
            for (Object obj : sections) {
                if (((HomeSectionConfig) obj).isEnabled()) {
                    arrayList.add(obj);
                }
            }
            ArrayList<Pair> arrayList2 = new ArrayList();
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                switch (((HomeSectionConfig) it.next()).getId()) {
                    case "favorite_channels":
                        pair = new Pair(Integer.valueOf(R.id.favorite_channels_title), Integer.valueOf(R.id.featured_favorites_recycler));
                        break;
                    case "watchlist":
                        pair = new Pair(Integer.valueOf(R.id.watchlist_title), Integer.valueOf(R.id.watchlist_recycler));
                        break;
                    case "recent_web":
                        pair = new Pair(Integer.valueOf(R.id.web_watched_title), Integer.valueOf(R.id.web_watched_recycler));
                        break;
                    case "recent_movies":
                        pair = new Pair(Integer.valueOf(R.id.movies_title), Integer.valueOf(R.id.movies_recycler));
                        break;
                    case "recent_radios":
                        pair = new Pair(Integer.valueOf(R.id.radio_title), Integer.valueOf(R.id.recently_watched_radios_recycler));
                        break;
                    case "recent_series":
                        pair = new Pair(Integer.valueOf(R.id.series_title), Integer.valueOf(R.id.series_recycler));
                        break;
                    case "recent_channels":
                        pair = new Pair(Integer.valueOf(R.id.recent_channels_title), Integer.valueOf(R.id.featured_channels_recycler));
                        break;
                    default:
                        pair = null;
                        break;
                }
                if (pair != null) {
                    arrayList2.add(pair);
                }
            }
            for (Pair pair2 : arrayList2) {
                int iIntValue = ((Number) pair2.component1()).intValue();
                int iIntValue2 = ((Number) pair2.component2()).intValue();
                final TextView textView = (TextView) view.findViewById(iIntValue);
                if (textView != null && (recyclerView = (RecyclerView) view.findViewById(iIntValue2)) != null) {
                    final View view2 = view;
                    textView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda78
                        @Override // android.view.View.OnKeyListener
                        public final boolean onKey(View view3, int i, KeyEvent keyEvent) {
                            return HomeFragment.setupSectionNavigation$lambda$2(recyclerView, this, view2, viewFindViewById, textView, view3, i, keyEvent);
                        }
                    });
                    recyclerView.setOnHierarchyChangeListener(new AnonymousClass2(view2, textView));
                    view = view2;
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSectionNavigation$lambda$2(final RecyclerView recyclerView, HomeFragment homeFragment, View view, View view2, TextView textView, View view3, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() == 0) {
            if (i == 19) {
                List<Pair<TextView, RecyclerView>> visibleSections = homeFragment.getVisibleSections(view);
                Iterator<Pair<TextView, RecyclerView>> it = visibleSections.iterator();
                int i2 = 0;
                while (true) {
                    if (!it.hasNext()) {
                        i2 = -1;
                        break;
                    }
                    if (it.next().getFirst() == textView) {
                        break;
                    }
                    i2++;
                }
                if (i2 > 0) {
                    final RecyclerView recyclerViewComponent2 = visibleSections.get(i2 - 1).component2();
                    recyclerViewComponent2.scrollToPosition(0);
                    recyclerViewComponent2.post(new Runnable() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda70
                        @Override // java.lang.Runnable
                        public final void run() {
                            HomeFragment.setupSectionNavigation$lambda$2$2(recyclerViewComponent2);
                        }
                    });
                } else if (view2 != null && view2.getVisibility() == 0) {
                    view2.requestFocus();
                } else {
                    View viewFindViewById = view.findViewById(R.id.btn_hero_play);
                    if (viewFindViewById != null) {
                        viewFindViewById.requestFocus();
                    }
                }
                return true;
            }
            if (i == 20) {
                recyclerView.scrollToPosition(0);
                recyclerView.post(new Runnable() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda69
                    @Override // java.lang.Runnable
                    public final void run() {
                        HomeFragment.setupSectionNavigation$lambda$2$0(recyclerView);
                    }
                });
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSectionNavigation$lambda$2$0(RecyclerView recyclerView) {
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(0);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSectionNavigation$lambda$2$2(RecyclerView recyclerView) {
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(0);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$setupSectionNavigation$2, reason: invalid class name */
    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(d1 = {"\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005H\u0016J\u001c\u0010\u0007\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005H\u0016¨\u0006\b"}, d2 = {"com/gunes/tv/HomeFragment$setupSectionNavigation$2", "Landroid/view/ViewGroup$OnHierarchyChangeListener;", "onChildViewAdded", "", "parent", "Landroid/view/View;", "child", "onChildViewRemoved", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class AnonymousClass2 implements ViewGroup.OnHierarchyChangeListener {
        final /* synthetic */ TextView $title;
        final /* synthetic */ View $view;

        @Override // android.view.ViewGroup.OnHierarchyChangeListener
        public void onChildViewRemoved(View parent, View child) {
        }

        AnonymousClass2(View view, TextView textView) {
            this.$view = view;
            this.$title = textView;
        }

        @Override // android.view.ViewGroup.OnHierarchyChangeListener
        public void onChildViewAdded(View parent, View child) {
            if (child != null) {
                final HomeFragment homeFragment = HomeFragment.this;
                final View view = this.$view;
                final TextView textView = this.$title;
                child.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeFragment$setupSectionNavigation$2$$ExternalSyntheticLambda0
                    @Override // android.view.View.OnKeyListener
                    public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                        return HomeFragment.AnonymousClass2.onChildViewAdded$lambda$0(homeFragment, view, textView, view2, i, keyEvent);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean onChildViewAdded$lambda$0(HomeFragment homeFragment, View view, TextView textView, View view2, int i, KeyEvent keyEvent) {
            if (keyEvent.getAction() == 0) {
                if (i == 19) {
                    textView.requestFocus();
                    return true;
                }
                if (i == 20) {
                    List visibleSections = homeFragment.getVisibleSections(view);
                    Iterator it = visibleSections.iterator();
                    int i2 = 0;
                    while (true) {
                        if (!it.hasNext()) {
                            i2 = -1;
                            break;
                        }
                        if (((Pair) it.next()).getFirst() == textView) {
                            break;
                        }
                        i2++;
                    }
                    if (i2 >= 0 && i2 < visibleSections.size() - 1) {
                        ((TextView) ((Pair) visibleSections.get(i2 + 1)).getFirst()).requestFocus();
                        return true;
                    }
                }
            }
            return false;
        }
    }

    private final void setupTitleFocusAnimations(View view) {
        Iterator it = CollectionsKt.listOf((Object[]) new Integer[]{Integer.valueOf(R.id.recent_channels_title), Integer.valueOf(R.id.favorite_channels_title), Integer.valueOf(R.id.radio_title), Integer.valueOf(R.id.movies_title), Integer.valueOf(R.id.series_title), Integer.valueOf(R.id.watchlist_title), Integer.valueOf(R.id.web_watched_title)}).iterator();
        while (it.hasNext()) {
            TextView textView = (TextView) view.findViewById(((Number) it.next()).intValue());
            if (textView != null) {
                applyCategoryFocusAnimation(textView);
            }
        }
    }

    private final void applyCategoryFocusAnimation(TextView textView) {
        textView.setPivotX(0.0f);
        textView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda10
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                HomeFragment.applyCategoryFocusAnimation$lambda$0(this.f$0, view, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyCategoryFocusAnimation$lambda$0(HomeFragment homeFragment, View view, boolean z) {
        Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.TextView");
        TextView textView = (TextView) view;
        if (z) {
            AppColors appColors = AppColors.INSTANCE;
            Context context = textView.getContext();
            Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
            textView.setTextColor(appColors.accent(context));
            textView.animate().scaleX(1.15f).scaleY(1.15f).translationX(15.0f).setDuration(200L).start();
            return;
        }
        textView.setTextColor(homeFragment.resolveThemeTextColor(textView));
        textView.animate().scaleX(1.0f).scaleY(1.0f).translationX(0.0f).setDuration(200L).start();
    }

    private final int resolveThemeTextColor(View view) {
        AppColors appColors = AppColors.INSTANCE;
        Context context = view.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        return appColors.text(context);
    }

    private final void setupGridOverlay(View view) {
        this.gridBackCallback = new OnBackPressedCallback() { // from class: com.gunes.tv.HomeFragment.setupGridOverlay.1
            {
                super(false);
            }

            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                HomeFragment.this.hideGrid();
            }
        };
        OnBackPressedDispatcher onBackPressedDispatcher = requireActivity().getOnBackPressedDispatcher();
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        OnBackPressedCallback onBackPressedCallback = this.gridBackCallback;
        Intrinsics.checkNotNull(onBackPressedCallback);
        onBackPressedDispatcher.addCallback(viewLifecycleOwner, onBackPressedCallback);
        view.findViewById(R.id.grid_overlay_back).setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda64
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.hideGrid();
            }
        });
    }

    private final void showChannelGrid(String title, List<Channel> channels, final boolean isRadio) {
        LinearLayout linearLayout;
        View view;
        TextView textView;
        View view2;
        final RecyclerView recyclerView;
        View view3;
        View viewFindViewById;
        View view4 = getView();
        if (view4 == null || (linearLayout = (LinearLayout) view4.findViewById(R.id.home_grid_overlay)) == null || (view = getView()) == null || (textView = (TextView) view.findViewById(R.id.grid_overlay_title)) == null || (view2 = getView()) == null || (recyclerView = (RecyclerView) view2.findViewById(R.id.home_grid_recycler)) == null || (view3 = getView()) == null || (viewFindViewById = view3.findViewById(R.id.home_scroll_view)) == null) {
            return;
        }
        textView.setText(title);
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        recyclerView.setLayoutManager(new GridLayoutManager(getContext(), RangesKt.coerceAtLeast((int) ((displayMetrics.widthPixels / displayMetrics.density) / ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA), 2)));
        recyclerView.setAdapter(new ChannelAdapter(CollectionsKt.toMutableList((Collection) channels), new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda46
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeFragment.showChannelGrid$lambda$0(this.f$0, isRadio, (Channel) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda47
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return HomeFragment.showChannelGrid$lambda$1(this.f$0, isRadio, (Channel) obj, ((Boolean) obj2).booleanValue());
            }
        }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda48
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeFragment.showChannelGrid$lambda$2(this.f$0, isRadio, (Channel) obj);
            }
        }, false, null, null, 112, null));
        viewFindViewById.setVisibility(8);
        linearLayout.setVisibility(0);
        OnBackPressedCallback onBackPressedCallback = this.gridBackCallback;
        if (onBackPressedCallback != null) {
            onBackPressedCallback.setEnabled(true);
        }
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda49
            @Override // java.lang.Runnable
            public final void run() {
                HomeFragment.showChannelGrid$lambda$3(recyclerView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showChannelGrid$lambda$0(HomeFragment homeFragment, boolean z, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        homeFragment.hideGrid();
        homeFragment.handleChannelClick(ch, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showChannelGrid$lambda$1(HomeFragment homeFragment, boolean z, Channel ch, boolean z2) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        homeFragment.toggleFavoriteChannel(ch, z2, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showChannelGrid$lambda$2(HomeFragment homeFragment, boolean z, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        homeFragment.showRemoveDialog(ch, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showChannelGrid$lambda$3(RecyclerView recyclerView) {
        View viewFindViewByPosition;
        RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
            return;
        }
        viewFindViewByPosition.requestFocus();
    }

    private final void showVodGrid(String title, List<VodItemWithProgress> items) {
        LinearLayout linearLayout;
        View view;
        TextView textView;
        View view2;
        final RecyclerView recyclerView;
        View view3;
        View viewFindViewById;
        View view4 = getView();
        if (view4 == null || (linearLayout = (LinearLayout) view4.findViewById(R.id.home_grid_overlay)) == null || (view = getView()) == null || (textView = (TextView) view.findViewById(R.id.grid_overlay_title)) == null || (view2 = getView()) == null || (recyclerView = (RecyclerView) view2.findViewById(R.id.home_grid_recycler)) == null || (view3 = getView()) == null || (viewFindViewById = view3.findViewById(R.id.home_scroll_view)) == null) {
            return;
        }
        textView.setText(title);
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        recyclerView.setLayoutManager(new GridLayoutManager(getContext(), RangesKt.coerceAtLeast((int) ((displayMetrics.widthPixels / displayMetrics.density) / 130), 2)));
        VodItemAdapter vodItemAdapter = new VodItemAdapter(new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeFragment.showVodGrid$lambda$0(this.f$0, (VodItemWithProgress) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeFragment.showVodGrid$lambda$1(this.f$0, (VodItemWithProgress) obj);
            }
        });
        recyclerView.setAdapter(vodItemAdapter);
        vodItemAdapter.submitList(items);
        viewFindViewById.setVisibility(8);
        linearLayout.setVisibility(0);
        OnBackPressedCallback onBackPressedCallback = this.gridBackCallback;
        if (onBackPressedCallback != null) {
            onBackPressedCallback.setEnabled(true);
        }
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                HomeFragment.showVodGrid$lambda$2(recyclerView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showVodGrid$lambda$0(HomeFragment homeFragment, VodItemWithProgress item) {
        Intrinsics.checkNotNullParameter(item, "item");
        homeFragment.hideGrid();
        homeFragment.handleVodItemClick(item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showVodGrid$lambda$1(HomeFragment homeFragment, VodItemWithProgress item) {
        Intrinsics.checkNotNullParameter(item, "item");
        homeFragment.showRemoveVodItemDialog(item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showVodGrid$lambda$2(RecyclerView recyclerView) {
        View viewFindViewByPosition;
        RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
            return;
        }
        viewFindViewByPosition.requestFocus();
    }

    private final void showWebGrid(String title, List<WebWatchItem> items) {
        LinearLayout linearLayout;
        View view;
        TextView textView;
        View view2;
        final RecyclerView recyclerView;
        View view3;
        View viewFindViewById;
        View view4 = getView();
        if (view4 == null || (linearLayout = (LinearLayout) view4.findViewById(R.id.home_grid_overlay)) == null || (view = getView()) == null || (textView = (TextView) view.findViewById(R.id.grid_overlay_title)) == null || (view2 = getView()) == null || (recyclerView = (RecyclerView) view2.findViewById(R.id.home_grid_recycler)) == null || (view3 = getView()) == null || (viewFindViewById = view3.findViewById(R.id.home_scroll_view)) == null) {
            return;
        }
        textView.setText(title);
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        recyclerView.setLayoutManager(new GridLayoutManager(getContext(), RangesKt.coerceAtLeast((int) ((displayMetrics.widthPixels / displayMetrics.density) / 130), 2)));
        WebWatchAdapter webWatchAdapter = new WebWatchAdapter(new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda18
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeFragment.showWebGrid$lambda$0(this.f$0, (WebWatchItem) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda19
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeFragment.showWebGrid$lambda$1(this.f$0, (WebWatchItem) obj);
            }
        });
        this.webGridAdapter = webWatchAdapter;
        recyclerView.setAdapter(webWatchAdapter);
        webWatchAdapter.submitList(items);
        viewFindViewById.setVisibility(8);
        linearLayout.setVisibility(0);
        OnBackPressedCallback onBackPressedCallback = this.gridBackCallback;
        if (onBackPressedCallback != null) {
            onBackPressedCallback.setEnabled(true);
        }
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                HomeFragment.showWebGrid$lambda$2(recyclerView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showWebGrid$lambda$0(HomeFragment homeFragment, WebWatchItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        homeFragment.hideGrid();
        homeFragment.handleWebWatchItemClick(item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showWebGrid$lambda$1(HomeFragment homeFragment, WebWatchItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        homeFragment.showRemoveWebWatchItemDialog(item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showWebGrid$lambda$2(RecyclerView recyclerView) {
        View viewFindViewByPosition;
        RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
            return;
        }
        viewFindViewByPosition.requestFocus();
    }

    private final void showWatchlistGrid(String title, List<WatchlistItem> items) {
        LinearLayout linearLayout;
        View view;
        TextView textView;
        View view2;
        final RecyclerView recyclerView;
        View view3;
        View viewFindViewById;
        View view4 = getView();
        if (view4 == null || (linearLayout = (LinearLayout) view4.findViewById(R.id.home_grid_overlay)) == null || (view = getView()) == null || (textView = (TextView) view.findViewById(R.id.grid_overlay_title)) == null || (view2 = getView()) == null || (recyclerView = (RecyclerView) view2.findViewById(R.id.home_grid_recycler)) == null || (view3 = getView()) == null || (viewFindViewById = view3.findViewById(R.id.home_scroll_view)) == null) {
            return;
        }
        textView.setText(title);
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        recyclerView.setLayoutManager(new GridLayoutManager(getContext(), RangesKt.coerceAtLeast((int) ((displayMetrics.widthPixels / displayMetrics.density) / 130), 2)));
        HomeWatchlistAdapter homeWatchlistAdapter = new HomeWatchlistAdapter(new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda32
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeFragment.showWatchlistGrid$lambda$0(this.f$0, (WatchlistItem) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda34
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeFragment.showWatchlistGrid$lambda$1(this.f$0, (WatchlistItem) obj);
            }
        });
        this.watchlistGridAdapter = homeWatchlistAdapter;
        recyclerView.setAdapter(homeWatchlistAdapter);
        homeWatchlistAdapter.submitList(items);
        viewFindViewById.setVisibility(8);
        linearLayout.setVisibility(0);
        OnBackPressedCallback onBackPressedCallback = this.gridBackCallback;
        if (onBackPressedCallback != null) {
            onBackPressedCallback.setEnabled(true);
        }
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                HomeFragment.showWatchlistGrid$lambda$2(recyclerView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showWatchlistGrid$lambda$0(HomeFragment homeFragment, WatchlistItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        homeFragment.hideGrid();
        homeFragment.handleWatchlistItemClick(item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showWatchlistGrid$lambda$1(HomeFragment homeFragment, WatchlistItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        homeFragment.showRemoveWatchlistDialog(item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showWatchlistGrid$lambda$2(RecyclerView recyclerView) {
        View viewFindViewByPosition;
        RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
            return;
        }
        viewFindViewByPosition.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void hideGrid() {
        View viewFindViewById;
        View view;
        View viewFindViewById2;
        View view2 = getView();
        if (view2 == null || (viewFindViewById = view2.findViewById(R.id.home_grid_overlay)) == null || (view = getView()) == null || (viewFindViewById2 = view.findViewById(R.id.home_scroll_view)) == null) {
            return;
        }
        this.webGridAdapter = null;
        this.watchlistGridAdapter = null;
        viewFindViewById.setVisibility(8);
        viewFindViewById2.setVisibility(0);
        OnBackPressedCallback onBackPressedCallback = this.gridBackCallback;
        if (onBackPressedCallback != null) {
            onBackPressedCallback.setEnabled(false);
        }
    }

    private final void applyAnnouncementColors(View view) {
        Context context = view.getContext();
        MaterialCardView materialCardView = (MaterialCardView) view.findViewById(R.id.announcement_card);
        if (materialCardView == null) {
            return;
        }
        TextView textView = (TextView) view.findViewById(R.id.announcement_text);
        TextView textView2 = (TextView) view.findViewById(R.id.announcement_badge);
        AppColors appColors = AppColors.INSTANCE;
        Intrinsics.checkNotNull(context);
        materialCardView.setCardBackgroundColor(appColors.announcementBackground(context));
        materialCardView.setStrokeColor(AppColors.INSTANCE.announcementBorder(context));
        if (textView != null) {
            textView.setTextColor(AppColors.INSTANCE.announcementText(context));
        }
        if (textView2 != null) {
            textView2.setTextColor(AppColors.INSTANCE.announcementBadgeText(context));
            textView2.setBackground(UiColorDrawables.INSTANCE.buildRoundedRect(context, AppColors.INSTANCE.announcementBadgeBackground(context), 6.0f));
        }
        setupAnnouncementFocus(view);
    }

    private final void setupAnnouncementFocus(final View view) {
        final MaterialCardView materialCardView = (MaterialCardView) view.findViewById(R.id.announcement_card);
        if (materialCardView == null) {
            return;
        }
        final View viewFindViewById = view.findViewById(R.id.btn_dismiss_announcement);
        final float f = materialCardView.getResources().getDisplayMetrics().density;
        AppColors appColors = AppColors.INSTANCE;
        Context context = materialCardView.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        final int iAnnouncementBorder = appColors.announcementBorder(context);
        final int color = Color.parseColor("#FFD54F");
        materialCardView.setFocusable(true);
        materialCardView.setFocusableInTouchMode(false);
        materialCardView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda88
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view2, boolean z) {
                HomeFragment.setupAnnouncementFocus$lambda$0(f, color, iAnnouncementBorder, view2, z);
            }
        });
        materialCardView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda95
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                return HomeFragment.setupAnnouncementFocus$lambda$1(view, this, viewFindViewById, materialCardView, view2, i, keyEvent);
            }
        });
        if (viewFindViewById != null) {
            final GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(1);
            gradientDrawable.setColor(0);
            gradientDrawable.setStroke((int) (2.5f * f), color);
            viewFindViewById.setFocusable(true);
            viewFindViewById.setFocusableInTouchMode(false);
            viewFindViewById.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda1
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view2, boolean z) {
                    HomeFragment.setupAnnouncementFocus$lambda$2$1(f, gradientDrawable, view2, z);
                }
            });
            viewFindViewById.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda2
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return HomeFragment.setupAnnouncementFocus$lambda$2$2(materialCardView, view, this, viewFindViewById, view2, i, keyEvent);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupAnnouncementFocus$lambda$0(float f, int i, int i2, View view, boolean z) {
        MaterialCardView materialCardView = view instanceof MaterialCardView ? (MaterialCardView) view : null;
        if (materialCardView == null) {
            return;
        }
        materialCardView.animate().cancel();
        if (z) {
            materialCardView.animate().scaleX(1.025f).scaleY(1.025f).translationZ(12.0f * f).setDuration(150L).start();
            materialCardView.setStrokeWidth((int) (f * 3.0f));
            materialCardView.setStrokeColor(i);
        } else {
            materialCardView.animate().scaleX(1.0f).scaleY(1.0f).translationZ(0.0f).setDuration(150L).start();
            materialCardView.setStrokeWidth((int) (f * 1.0f));
            materialCardView.setStrokeColor(i2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupAnnouncementFocus$lambda$1(View view, HomeFragment homeFragment, View view2, MaterialCardView materialCardView, View view3, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i == 19) {
            View viewFindViewById = view.findViewById(R.id.btn_hero_play);
            if (viewFindViewById != null) {
                viewFindViewById.requestFocus();
            }
            return true;
        }
        if (i == 20) {
            Pair pair = (Pair) CollectionsKt.firstOrNull((List) homeFragment.getVisibleSections(view));
            if (pair == null) {
                return false;
            }
            ((TextView) pair.getFirst()).requestFocus();
            return true;
        }
        if (i != 22) {
            if (i != 23 && i != 66) {
                return false;
            }
            materialCardView.performClick();
            return true;
        }
        if (view2 == null || view2.getVisibility() != 0) {
            return false;
        }
        view2.requestFocus();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupAnnouncementFocus$lambda$2$1(float f, GradientDrawable gradientDrawable, View view, boolean z) {
        view.animate().cancel();
        if (z) {
            view.animate().scaleX(1.2f).scaleY(1.2f).translationZ(f * 12.0f).setDuration(150L).start();
            view.setForeground(gradientDrawable);
        } else {
            view.animate().scaleX(1.0f).scaleY(1.0f).translationZ(0.0f).setDuration(150L).start();
            view.setForeground(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupAnnouncementFocus$lambda$2$2(MaterialCardView materialCardView, View view, HomeFragment homeFragment, View view2, View view3, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i != 23 && i != 66) {
            switch (i) {
                case 19:
                    View viewFindViewById = view.findViewById(R.id.btn_hero_watchlist);
                    if (viewFindViewById != null) {
                        viewFindViewById.requestFocus();
                    } else {
                        View viewFindViewById2 = view.findViewById(R.id.btn_hero_play);
                        if (viewFindViewById2 != null) {
                            viewFindViewById2.requestFocus();
                        }
                    }
                    return true;
                case 20:
                    Pair pair = (Pair) CollectionsKt.firstOrNull((List) homeFragment.getVisibleSections(view));
                    if (pair == null) {
                        return false;
                    }
                    ((TextView) pair.getFirst()).requestFocus();
                    return true;
                case 21:
                    materialCardView.requestFocus();
                    return true;
                default:
                    return false;
            }
        }
        view2.performClick();
        return true;
    }

    private final void fetchAnnouncement(View view) {
        TextView textView = (TextView) view.findViewById(R.id.announcement_text);
        View viewFindViewById = view.findViewById(R.id.announcement_card);
        View viewFindViewById2 = view.findViewById(R.id.btn_dismiss_announcement);
        textView.setSelected(true);
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getIO(), null, new C05801("https://raw.githubusercontent.com/Oktay2617/gunestv/refs/heads/main/duyuru.txt", textView, viewFindViewById, viewFindViewById2, view, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$fetchAnnouncement$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HomeFragment$fetchAnnouncement$1", f = "HomeFragment.kt", i = {0, 1, 1, 2}, l = {1626, 1627, 1663}, m = "invokeSuspend", n = {"ctx", "ctx", "announcement", "e"}, s = {"L$0", "L$0", "L$1", "L$0"}, v = 1)
    static final class C05801 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ View $announcementCard;
        final /* synthetic */ TextView $announcementText;
        final /* synthetic */ String $announcementUrl;
        final /* synthetic */ View $btnDismiss;
        final /* synthetic */ View $view;
        Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05801(String str, TextView textView, View view, View view2, View view3, Continuation<? super C05801> continuation) {
            super(2, continuation);
            this.$announcementUrl = str;
            this.$announcementText = textView;
            this.$announcementCard = view;
            this.$btnDismiss = view2;
            this.$view = view3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return HomeFragment.this.new C05801(this.$announcementUrl, this.$announcementText, this.$announcementCard, this.$btnDismiss, this.$view, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05801) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:32:0x00bc, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.HomeFragment.C05801.AnonymousClass2(r13.$announcementCard, null), r13) == r1) goto L33;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r14) {
            /*
                r13 = this;
                java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r0 = r13.label
                r2 = 3
                r3 = 2
                r4 = 1
                if (r0 == 0) goto L37
                if (r0 == r4) goto L2e
                if (r0 == r3) goto L22
                if (r0 != r2) goto L1a
                java.lang.Object r0 = r13.L$0
                java.lang.Exception r0 = (java.lang.Exception) r0
                kotlin.ResultKt.throwOnFailure(r14)
                goto Lbf
            L1a:
                java.lang.IllegalStateException r14 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r14.<init>(r0)
                throw r14
            L22:
                java.lang.Object r0 = r13.L$1
                java.lang.String r0 = (java.lang.String) r0
                java.lang.Object r0 = r13.L$0
                android.content.Context r0 = (android.content.Context) r0
                kotlin.ResultKt.throwOnFailure(r14)     // Catch: java.lang.Exception -> L8f
                goto L8c
            L2e:
                java.lang.Object r0 = r13.L$0
                android.content.Context r0 = (android.content.Context) r0
                kotlin.ResultKt.throwOnFailure(r14)     // Catch: java.lang.Exception -> L8f
                r6 = r0
                goto L59
            L37:
                kotlin.ResultKt.throwOnFailure(r14)
                com.gunes.tv.HomeFragment r14 = com.gunes.tv.HomeFragment.this     // Catch: java.lang.Exception -> L8f
                android.content.Context r5 = r14.getContext()     // Catch: java.lang.Exception -> L8f
                if (r5 != 0) goto L45
                kotlin.Unit r14 = kotlin.Unit.INSTANCE     // Catch: java.lang.Exception -> L8f
                return r14
            L45:
                java.lang.String r6 = r13.$announcementUrl     // Catch: java.lang.Exception -> L8f
                r8 = r13
                kotlin.coroutines.Continuation r8 = (kotlin.coroutines.Continuation) r8     // Catch: java.lang.Exception -> L8f
                r13.L$0 = r5     // Catch: java.lang.Exception -> L8f
                r13.label = r4     // Catch: java.lang.Exception -> L8f
                r7 = 0
                r9 = 4
                r10 = 0
                java.lang.Object r14 = com.gunes.tv.MainActivityChannelFetchKt.executeCronetRequest$default(r5, r6, r7, r8, r9, r10)     // Catch: java.lang.Exception -> L8f
                if (r14 != r1) goto L58
                goto Lbe
            L58:
                r6 = r5
            L59:
                r5 = r14
                java.lang.String r5 = (java.lang.String) r5     // Catch: java.lang.Exception -> L8f
                kotlinx.coroutines.MainCoroutineDispatcher r14 = kotlinx.coroutines.Dispatchers.getMain()     // Catch: java.lang.Exception -> L8f
                kotlin.coroutines.CoroutineContext r14 = (kotlin.coroutines.CoroutineContext) r14     // Catch: java.lang.Exception -> L8f
                com.gunes.tv.HomeFragment$fetchAnnouncement$1$1 r4 = new com.gunes.tv.HomeFragment$fetchAnnouncement$1$1     // Catch: java.lang.Exception -> L8f
                android.widget.TextView r7 = r13.$announcementText     // Catch: java.lang.Exception -> L8f
                android.view.View r8 = r13.$announcementCard     // Catch: java.lang.Exception -> L8f
                android.view.View r9 = r13.$btnDismiss     // Catch: java.lang.Exception -> L8f
                com.gunes.tv.HomeFragment r10 = com.gunes.tv.HomeFragment.this     // Catch: java.lang.Exception -> L8f
                android.view.View r11 = r13.$view     // Catch: java.lang.Exception -> L8f
                r12 = 0
                r4.<init>(r5, r6, r7, r8, r9, r10, r11, r12)     // Catch: java.lang.Exception -> L8f
                kotlin.jvm.functions.Function2 r4 = (kotlin.jvm.functions.Function2) r4     // Catch: java.lang.Exception -> L8f
                r0 = r13
                kotlin.coroutines.Continuation r0 = (kotlin.coroutines.Continuation) r0     // Catch: java.lang.Exception -> L8f
                java.lang.Object r6 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r6)     // Catch: java.lang.Exception -> L8f
                r13.L$0 = r6     // Catch: java.lang.Exception -> L8f
                java.lang.Object r5 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r5)     // Catch: java.lang.Exception -> L8f
                r13.L$1 = r5     // Catch: java.lang.Exception -> L8f
                r13.label = r3     // Catch: java.lang.Exception -> L8f
                java.lang.Object r14 = kotlinx.coroutines.BuildersKt.withContext(r14, r4, r0)     // Catch: java.lang.Exception -> L8f
                if (r14 != r1) goto L8c
                goto Lbe
            L8c:
                kotlin.Unit r14 = (kotlin.Unit) r14     // Catch: java.lang.Exception -> L8f
                goto Lbf
            L8f:
                r0 = move-exception
                r14 = r0
                java.lang.String r0 = "Duyuru çekilemedi."
                r3 = r14
                java.lang.Throwable r3 = (java.lang.Throwable) r3
                java.lang.String r4 = "HomeFragment"
                android.util.Log.e(r4, r0, r3)
                kotlinx.coroutines.MainCoroutineDispatcher r0 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r0 = (kotlin.coroutines.CoroutineContext) r0
                com.gunes.tv.HomeFragment$fetchAnnouncement$1$2 r3 = new com.gunes.tv.HomeFragment$fetchAnnouncement$1$2
                android.view.View r4 = r13.$announcementCard
                r5 = 0
                r3.<init>(r4, r5)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r4 = r13
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                java.lang.Object r14 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r14)
                r13.L$0 = r14
                r13.L$1 = r5
                r13.label = r2
                java.lang.Object r14 = kotlinx.coroutines.BuildersKt.withContext(r0, r3, r4)
                if (r14 != r1) goto Lbf
            Lbe:
                return r1
            Lbf:
                kotlin.Unit r14 = kotlin.Unit.INSTANCE
                return r14
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.HomeFragment.C05801.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$fetchAnnouncement$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: HomeFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.HomeFragment$fetchAnnouncement$1$1", f = "HomeFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01411 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $announcement;
            final /* synthetic */ View $announcementCard;
            final /* synthetic */ TextView $announcementText;
            final /* synthetic */ View $btnDismiss;
            final /* synthetic */ Context $ctx;
            final /* synthetic */ View $view;
            int label;
            final /* synthetic */ HomeFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01411(String str, Context context, TextView textView, View view, View view2, HomeFragment homeFragment, View view3, Continuation<? super C01411> continuation) {
                super(2, continuation);
                this.$announcement = str;
                this.$ctx = context;
                this.$announcementText = textView;
                this.$announcementCard = view;
                this.$btnDismiss = view2;
                this.this$0 = homeFragment;
                this.$view = view3;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01411(this.$announcement, this.$ctx, this.$announcementText, this.$announcementCard, this.$btnDismiss, this.this$0, this.$view, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01411) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                final String string = StringsKt.trim((CharSequence) this.$announcement).toString();
                final SharedPreferences sharedPreferences = this.$ctx.getSharedPreferences("GunesTvPrefs", 0);
                String string2 = sharedPreferences.getString("dismissed_announcement_content", null);
                String str = string;
                if (str.length() > 0 && !Intrinsics.areEqual(string, string2)) {
                    this.$announcementText.setText(str);
                    this.$announcementCard.setVisibility(0);
                    View view = this.$announcementCard;
                    final HomeFragment homeFragment = this.this$0;
                    view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$fetchAnnouncement$1$1$$ExternalSyntheticLambda0
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) {
                            HomeFragment.access$showAnnouncementDialog(homeFragment, string);
                        }
                    });
                    View view2 = this.$btnDismiss;
                    if (view2 == null) {
                        return null;
                    }
                    final View view3 = this.$announcementCard;
                    final View view4 = this.$view;
                    view2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$fetchAnnouncement$1$1$$ExternalSyntheticLambda1
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view5) {
                            HomeFragment.C05801.C01411.invokeSuspend$lambda$1(sharedPreferences, string, view3, view4, view5);
                        }
                    });
                    return Unit.INSTANCE;
                }
                this.$announcementCard.setVisibility(8);
                return Unit.INSTANCE;
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void invokeSuspend$lambda$1(SharedPreferences sharedPreferences, String str, final View view, final View view2, View view3) {
                sharedPreferences.edit().putString("dismissed_announcement_content", str).apply();
                view.animate().alpha(0.0f).translationY(-15.0f).setDuration(220L).withEndAction(new Runnable() { // from class: com.gunes.tv.HomeFragment$fetchAnnouncement$1$1$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        HomeFragment.C05801.C01411.invokeSuspend$lambda$1$0(view, view2);
                    }
                }).start();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void invokeSuspend$lambda$1$0(View view, View view2) {
                view.setVisibility(8);
                view.setAlpha(1.0f);
                view.setTranslationY(0.0f);
                View viewFindViewById = view2.findViewById(R.id.btn_hero_play);
                if (viewFindViewById != null) {
                    viewFindViewById.requestFocus();
                }
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$fetchAnnouncement$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: HomeFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.HomeFragment$fetchAnnouncement$1$2", f = "HomeFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ View $announcementCard;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(View view, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$announcementCard = view;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$announcementCard, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.$announcementCard.setVisibility(8);
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showAnnouncementDialog(String text) {
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        AlertDialog.Builder builder = new AlertDialog.Builder(contextRequireContext);
        builder.setTitle(R.string.dialog_announcement_title);
        builder.setMessage(text);
        builder.setPositiveButton(R.string.common_close, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda77
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
            }
        });
        AlertDialog alertDialogCreate = builder.create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        alertDialogCreate.show();
        TextView textView = (TextView) alertDialogCreate.findViewById(android.R.id.message);
        if (textView != null) {
            Linkify.addLinks(textView, 1);
            textView.setMovementMethod(LinkMovementMethod.getInstance());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handleChannelClick(Channel channel, boolean isRadio) {
        String youtube_channel_id;
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        if (isRadio) {
            saveRecentlyWatchedRadioChannel(channel);
        } else {
            saveRecentlyWatchedTvChannel(channel);
        }
        if (Intrinsics.areEqual(channel.getStream_type(), "youtube") && (youtube_channel_id = channel.getYoutube_channel_id()) != null && youtube_channel_id.length() != 0) {
            mainActivity.fetchAndPlayYouTubeLiveStream(channel.getYoutube_channel_id(), channel.getName());
            return;
        }
        MainActivityNotificationKt.showPlaybackNotification(mainActivity, channel.getName(), channel.getUrl(), channel.getLogo());
        HashMap map = new HashMap();
        String userAgent = channel.getUserAgent();
        if (userAgent != null) {
            map.put("User-Agent", userAgent);
        }
        String referrer = channel.getReferrer();
        if (referrer != null) {
            map.put(HttpHeaders.REFERER, referrer);
        }
        String origin = channel.getOrigin();
        if (origin != null) {
            map.put(HttpHeaders.ORIGIN, origin);
        }
        ArrayList arrayList = new ArrayList(isRadio ? loadRecentlyWatchedRadioChannels() : loadRecentlyWatchedTvChannels());
        Iterator it = arrayList.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(((Channel) it.next()).getId(), channel.getId())) {
                break;
            } else {
                i++;
            }
        }
        Integer numValueOf = Integer.valueOf(i);
        if (numValueOf.intValue() == -1) {
            numValueOf = null;
        }
        PlayerViewModel.load$default(getPlayerViewModel(), new ChannelGenerator(arrayList, numValueOf != null ? numValueOf.intValue() : 0), map.isEmpty() ? null : map, isRadio, null, 8, null);
        getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(this).add(R.id.main_content, PlayerFragment.Companion.newInstance$default(PlayerFragment.INSTANCE, null, 1, null)).addToBackStack(null).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handleVodItemClick(VodItemWithProgress vodItemWithProgress) {
        int sourceId = vodItemWithProgress.getVodItem().getSourceId();
        String playbackStreamId = vodItemWithProgress.getPlaybackStreamId();
        long lastPositionMs = vodItemWithProgress.getLastPositionMs();
        Integer episodeNumber = vodItemWithProgress.getEpisodeNumber();
        String episodeTitle = vodItemWithProgress.getEpisodeTitle();
        Log.d("HomeFragment", "VOD öğesi tıklandı: " + vodItemWithProgress.getVodItem().getName());
        getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(this).add(R.id.main_content, PlayerFragment.Companion.newInstanceForVod$default(PlayerFragment.INSTANCE, sourceId, playbackStreamId, lastPositionMs, episodeNumber, episodeTitle, null, null, null, false, null, "origin_vod", 992, null)).addToBackStack(null).commit();
    }

    private final TextView createOptionTextView(Context context, String text, int color, final Function0<Unit> onClick) {
        TextView textView = new TextView(context);
        textView.setText(text);
        textView.setTextColor(color);
        textView.setTextSize(16.0f);
        textView.setGravity(8388611);
        textView.setPadding(50, 30, 70, 30);
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda41
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                onClick.invoke();
            }
        });
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(android.R.attr.selectableItemBackground, typedValue, true);
        textView.setBackgroundResource(typedValue.resourceId);
        return textView;
    }

    private final void showRemoveVodItemDialog(final VodItemWithProgress vodItemWithProgress) {
        String string;
        String string2;
        final VodItem vodItem = vodItemWithProgress.getVodItem();
        if (Intrinsics.areEqual(vodItem.getType(), "movie")) {
            string = getString(R.string.vod_remove_target_movie);
        } else {
            string = getString(R.string.vod_remove_target_series);
        }
        Intrinsics.checkNotNull(string);
        if (Intrinsics.areEqual(vodItem.getType(), "movie")) {
            string2 = getString(R.string.history_category_movies);
        } else {
            string2 = getString(R.string.history_category_series);
        }
        final String str = string2;
        Intrinsics.checkNotNull(str);
        final Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iAccent = AppColors.INSTANCE.accent(contextRequireContext);
        LinearLayout linearLayout = new LinearLayout(contextRequireContext);
        linearLayout.setOrientation(1);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(contextRequireContext).setTitle(R.string.dialog_remove_movie_series_title).setMessage(getString(R.string.dialog_remove_recent_vod_message_format, vodItem.getName(), string)).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        String string3 = getString(R.string.common_remove);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        linearLayout.addView(createOptionTextView(contextRequireContext, string3, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda36
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return HomeFragment.showRemoveVodItemDialog$lambda$0(this.f$0, vodItemWithProgress, contextRequireContext, vodItem, alertDialogCreate);
            }
        }));
        String string4 = getString(R.string.dialog_watchlist_add_action_pin);
        Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
        linearLayout.addView(createOptionTextView(contextRequireContext, string4, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda37
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return HomeFragment.showRemoveVodItemDialog$lambda$1(this.f$0, vodItem, alertDialogCreate);
            }
        }));
        String string5 = getString(R.string.dialog_history_delete_all);
        Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
        linearLayout.addView(createOptionTextView(contextRequireContext, string5, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda38
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return HomeFragment.showRemoveVodItemDialog$lambda$2(this.f$0, vodItem, contextRequireContext, str, alertDialogCreate);
            }
        }));
        String string6 = getString(R.string.common_cancel);
        Intrinsics.checkNotNullExpressionValue(string6, "getString(...)");
        linearLayout.addView(createOptionTextView(contextRequireContext, string6, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda39
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return HomeFragment.showRemoveVodItemDialog$lambda$3(alertDialogCreate);
            }
        }));
        alertDialogCreate.setView(linearLayout);
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveVodItemDialog$lambda$0(HomeFragment homeFragment, VodItemWithProgress vodItemWithProgress, Context context, VodItem vodItem, AlertDialog alertDialog) {
        homeFragment.removeRecentlyWatchedVodItem(vodItemWithProgress);
        Toast.makeText(context, homeFragment.getString(R.string.toast_item_removed_format, vodItem.getName()), 0).show();
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveVodItemDialog$lambda$1(HomeFragment homeFragment, VodItem vodItem, AlertDialog alertDialog) {
        homeFragment.addVodToWatchlist(vodItem);
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveVodItemDialog$lambda$2(HomeFragment homeFragment, VodItem vodItem, Context context, String str, AlertDialog alertDialog) {
        homeFragment.clearAllVodHistory(vodItem.getType());
        Toast.makeText(context, homeFragment.getString(R.string.toast_all_history_cleared_format, str), 0).show();
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveVodItemDialog$lambda$3(AlertDialog alertDialog) {
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    static /* synthetic */ void playWebItem$default(HomeFragment homeFragment, WebWatchItem webWatchItem, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        homeFragment.playWebItem(webWatchItem, z);
    }

    private final void playWebItem(WebWatchItem webItem, boolean forceFromStart) {
        PlayerFragment playerFragmentNewInstanceForDirectMedia;
        long lastPositionMs = (forceFromStart || webItem.isWatched()) ? 0L : webItem.getLastPositionMs();
        Log.d("HomeFragment", "Web izlenen öğe başlatılıyor: " + webItem.getTitle() + " pos=" + lastPositionMs + " mode=" + webItem.getPlaybackMode());
        if (Intrinsics.areEqual(webItem.getPlaybackMode(), "iframe")) {
            playerFragmentNewInstanceForDirectMedia = PlayerFragment.INSTANCE.newInstanceForIframe(webItem.getMediaUrl(), webItem.getTitle(), (8096 & 4) != 0 ? null : webItem.getExtraHeaders(), (8096 & 8) != 0 ? 0L : lastPositionMs, (8096 & 16) != 0 ? null : webItem.getPosterUrl(), (8096 & 32) != 0 ? null : webItem.getId(), (8096 & 64) != 0 ? null : webItem.getPageUrl(), (8096 & 128) != 0 ? null : null, (8096 & 256) != 0 ? null : null, (8096 & 512) != 0 ? null : null, (8096 & 1024) != 0 ? null : null, (8096 & 2048) != 0 ? null : null, (8096 & 4096) != 0 ? null : null, (8096 & 8192) != 0 ? null : null, (8096 & 16384) != 0 ? false : false, (8096 & 32768) != 0 ? null : null);
        } else {
            playerFragmentNewInstanceForDirectMedia = PlayerFragment.INSTANCE.newInstanceForDirectMedia(webItem.getMediaUrl(), webItem.getTitle(), (32468 & 4) != 0 ? null : webItem.getExtraHeaders(), (32468 & 8) != 0 ? CollectionsKt.emptyList() : webItem.getSubtitles(), (32468 & 16) != 0 ? 0L : lastPositionMs, (32468 & 32) != 0 ? null : webItem.getPosterUrl(), (32468 & 64) != 0 ? null : webItem.getId(), (32468 & 128) != 0 ? null : webItem.getPageUrl(), (32468 & 256) != 0 ? null : null, (32468 & 512) != 0 ? null : null, (32468 & 1024) != 0 ? null : null, (32468 & 2048) != 0 ? null : null, (32468 & 4096) != 0 ? null : null, (32468 & 8192) != 0 ? null : null, (32468 & 16384) != 0 ? null : null, (32468 & 32768) != 0 ? null : null);
        }
        getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(this).add(R.id.main_content, playerFragmentNewInstanceForDirectMedia).addToBackStack(null).commit();
    }

    private final void handleWebWatchItemClick(WebWatchItem webItem) {
        playWebItem(webItem, false);
    }

    private final void showRemoveWebWatchItemDialog(final WebWatchItem webItem) {
        final Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iAccent = AppColors.INSTANCE.accent(contextRequireContext);
        LinearLayout linearLayout = new LinearLayout(contextRequireContext);
        linearLayout.setOrientation(1);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(contextRequireContext).setTitle(webItem.getTitle()).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        if (webItem.getLastPositionMs() > 0 && !webItem.isWatched()) {
            String string = getString(R.string.ui_browser_resume_play);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            linearLayout.addView(createOptionTextView(contextRequireContext, string, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return HomeFragment.showRemoveWebWatchItemDialog$lambda$1(alertDialogCreate, this, webItem);
                }
            }));
            String string2 = getString(R.string.ui_browser_play_from_start);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            linearLayout.addView(createOptionTextView(contextRequireContext, string2, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda11
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return HomeFragment.showRemoveWebWatchItemDialog$lambda$2(alertDialogCreate, this, webItem);
                }
            }));
        } else {
            String string3 = getString(R.string.ui_browser_play_from_start);
            Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
            linearLayout.addView(createOptionTextView(contextRequireContext, string3, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda22
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return HomeFragment.showRemoveWebWatchItemDialog$lambda$3(alertDialogCreate, this, webItem);
                }
            }));
        }
        if (!StringsKt.isBlank(webItem.getPageUrl()) && !Intrinsics.areEqual(webItem.getPageUrl(), "about:blank")) {
            String string4 = getString(R.string.ui_browser_open_in_browser);
            Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
            linearLayout.addView(createOptionTextView(contextRequireContext, string4, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda33
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return HomeFragment.showRemoveWebWatchItemDialog$lambda$4(alertDialogCreate, this, webItem);
                }
            }));
        }
        String string5 = getString(R.string.common_remove);
        Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
        linearLayout.addView(createOptionTextView(contextRequireContext, string5, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda44
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return HomeFragment.showRemoveWebWatchItemDialog$lambda$5(alertDialogCreate, contextRequireContext, webItem, this);
            }
        }));
        String string6 = getString(R.string.dialog_history_delete_all);
        Intrinsics.checkNotNullExpressionValue(string6, "getString(...)");
        linearLayout.addView(createOptionTextView(contextRequireContext, string6, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda55
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return HomeFragment.showRemoveWebWatchItemDialog$lambda$6(alertDialogCreate, contextRequireContext, this);
            }
        }));
        String string7 = getString(R.string.common_cancel);
        Intrinsics.checkNotNullExpressionValue(string7, "getString(...)");
        linearLayout.addView(createOptionTextView(contextRequireContext, string7, iAccent, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda66
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return HomeFragment.showRemoveWebWatchItemDialog$lambda$7(alertDialogCreate);
            }
        }));
        alertDialogCreate.setView(linearLayout);
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveWebWatchItemDialog$lambda$1(AlertDialog alertDialog, HomeFragment homeFragment, WebWatchItem webWatchItem) {
        alertDialog.dismiss();
        homeFragment.playWebItem(webWatchItem, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveWebWatchItemDialog$lambda$2(AlertDialog alertDialog, HomeFragment homeFragment, WebWatchItem webWatchItem) {
        alertDialog.dismiss();
        homeFragment.playWebItem(webWatchItem, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveWebWatchItemDialog$lambda$3(AlertDialog alertDialog, HomeFragment homeFragment, WebWatchItem webWatchItem) {
        alertDialog.dismiss();
        homeFragment.playWebItem(webWatchItem, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveWebWatchItemDialog$lambda$4(AlertDialog alertDialog, HomeFragment homeFragment, WebWatchItem webWatchItem) {
        alertDialog.dismiss();
        FragmentActivity activity = homeFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            MainActivity.openWebBrowser$default(mainActivity, webWatchItem.getPageUrl(), false, 2, null);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveWebWatchItemDialog$lambda$5(AlertDialog alertDialog, Context context, WebWatchItem webWatchItem, HomeFragment homeFragment) {
        alertDialog.dismiss();
        WebWatchHistoryManager.INSTANCE.getInstance(context).removeItem(webWatchItem.getId());
        homeFragment.loadAndDisplayRecentlyWatchedWebItems();
        Toast.makeText(context, homeFragment.getString(R.string.toast_item_removed_format, webWatchItem.getTitle()), 0).show();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveWebWatchItemDialog$lambda$6(AlertDialog alertDialog, Context context, HomeFragment homeFragment) {
        alertDialog.dismiss();
        WebWatchHistoryManager.INSTANCE.getInstance(context).clearAll();
        homeFragment.loadAndDisplayRecentlyWatchedWebItems();
        Toast.makeText(context, homeFragment.getString(R.string.toast_all_history_cleared_format, homeFragment.getString(R.string.web_watched_title)), 0).show();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveWebWatchItemDialog$lambda$7(AlertDialog alertDialog) {
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$addVodToWatchlist$1, reason: invalid class name */
    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HomeFragment$addVodToWatchlist$1", f = "HomeFragment.kt", i = {0, 0, 1, 1, 1, 2, 2, 2, 3, 3, 3}, l = {1930, 1932, 1937, 1946}, m = "invokeSuspend", n = {"mainActivity", "vodDao", "mainActivity", "vodDao", "alreadyExists", "mainActivity", "vodDao", "alreadyExists", "mainActivity", "vodDao", "alreadyExists"}, s = {"L$0", "L$1", "L$0", "L$1", "Z$0", "L$0", "L$1", "Z$0", "L$0", "L$1", "Z$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ VodItem $vodItem;
        Object L$0;
        Object L$1;
        boolean Z$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(VodItem vodItem, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$vodItem = vodItem;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return HomeFragment.this.new AnonymousClass1(this.$vodItem, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:28:0x00c7, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.HomeFragment.AnonymousClass1.C01401(r21.this$0, r21.$vodItem, null), r21) == r1) goto L38;
         */
        /* JADX WARN: Code restructure failed: missing block: B:37:0x0138, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.HomeFragment.AnonymousClass1.AnonymousClass2(r21.this$0, r21.$vodItem, r5, null), r21) == r1) goto L38;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r22) {
            /*
                Method dump skipped, instruction units count: 318
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.HomeFragment.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$addVodToWatchlist$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: HomeFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.HomeFragment$addVodToWatchlist$1$1", f = "HomeFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01401 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ VodItem $vodItem;
            int label;
            final /* synthetic */ HomeFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01401(HomeFragment homeFragment, VodItem vodItem, Continuation<? super C01401> continuation) {
                super(2, continuation);
                this.this$0 = homeFragment;
                this.$vodItem = vodItem;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01401(this.this$0, this.$vodItem, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01401) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_watchlist_already_exists_format, this.$vodItem.getName()), 0).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$addVodToWatchlist$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: HomeFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.HomeFragment$addVodToWatchlist$1$2", f = "HomeFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ MainActivity $mainActivity;
            final /* synthetic */ VodItem $vodItem;
            int label;
            final /* synthetic */ HomeFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(HomeFragment homeFragment, VodItem vodItem, MainActivity mainActivity, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = homeFragment;
                this.$vodItem = vodItem;
                this.$mainActivity = mainActivity;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$vodItem, this.$mainActivity, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_watchlist_added_format, this.$vodItem.getName()), 0).show();
                MainActivityDrawerKt.refreshDrawerContent$default(this.$mainActivity, null, 1, null);
                MainActivityTvHomeKt.refreshWatchlistChannel(this.$mainActivity);
                return Unit.INSTANCE;
            }
        }
    }

    private final void addVodToWatchlist(VodItem vodItem) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new AnonymousClass1(vodItem, null), 2, null);
    }

    private final void showRemoveDialog(final Channel channel, final boolean isRadio) {
        final String string;
        boolean z;
        if (isRadio) {
            string = getString(R.string.history_category_radio);
        } else {
            string = getString(R.string.history_category_tv_channels);
        }
        Intrinsics.checkNotNull(string);
        List<Channel> listLoadFavoriteChannels = loadFavoriteChannels(isRadio);
        if (!(listLoadFavoriteChannels instanceof Collection) || !listLoadFavoriteChannels.isEmpty()) {
            Iterator<T> it = listLoadFavoriteChannels.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z = false;
                    break;
                } else if (Intrinsics.areEqual(((Channel) it.next()).getId(), channel.getId())) {
                    z = true;
                    break;
                }
            }
        } else {
            z = false;
            break;
        }
        HomeFragment homeFragment = this;
        String str = isRadio ? "radio" : "tv";
        Function1 function1 = new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda21
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return HomeFragment.showRemoveDialog$lambda$1(this.f$0, channel, isRadio, ((Boolean) obj).booleanValue());
            }
        };
        String string2 = getString(R.string.common_remove);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        String string3 = getString(R.string.dialog_history_delete_all);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        ChannelActionMenuKt.showLiveChannelActionMenu$default(homeFragment, channel, str, null, z, function1, CollectionsKt.listOf((Object[]) new ChannelActionMenuExtra[]{new ChannelActionMenuExtra(string2, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda23
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return HomeFragment.showRemoveDialog$lambda$2(isRadio, this, channel);
            }
        }), new ChannelActionMenuExtra(string3, new Function0() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda24
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return HomeFragment.showRemoveDialog$lambda$3(isRadio, this, string);
            }
        })}), 4, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveDialog$lambda$1(HomeFragment homeFragment, Channel channel, boolean z, boolean z2) {
        homeFragment.toggleFavoriteChannel(channel, z2, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveDialog$lambda$2(boolean z, HomeFragment homeFragment, Channel channel) {
        if (z) {
            homeFragment.removeRecentlyWatchedRadioChannel(channel);
        } else {
            homeFragment.removeRecentlyWatchedTvChannel(channel);
        }
        Toast.makeText(homeFragment.requireContext(), homeFragment.getString(R.string.toast_item_removed_format, channel.getName()), 0).show();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showRemoveDialog$lambda$3(boolean z, HomeFragment homeFragment, String str) {
        if (z) {
            homeFragment.clearAllRadioHistory();
        } else {
            homeFragment.clearAllTvHistory();
        }
        Toast.makeText(homeFragment.requireContext(), homeFragment.getString(R.string.toast_all_history_cleared_format, str), 0).show();
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$removeRecentlyWatchedVodItem$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HomeFragment$removeRecentlyWatchedVodItem$1", f = "HomeFragment.kt", i = {}, l = {2000, 2001}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05851 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ VodItemWithProgress $vodItemWithProgress;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05851(VodItemWithProgress vodItemWithProgress, Continuation<? super C05851> continuation) {
            super(2, continuation);
            this.$vodItemWithProgress = vodItemWithProgress;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return HomeFragment.this.new C05851(this.$vodItemWithProgress, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05851) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:16:0x0056, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.HomeFragment.C05851.C01421(r6.this$0, r6.$vodItemWithProgress, null), r6) == r0) goto L17;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r7) {
            /*
                r6 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r6.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L1e
                if (r1 == r3) goto L1a
                if (r1 != r2) goto L12
                kotlin.ResultKt.throwOnFailure(r7)
                goto L59
            L12:
                java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r7.<init>(r0)
                throw r7
            L1a:
                kotlin.ResultKt.throwOnFailure(r7)
                goto L3b
            L1e:
                kotlin.ResultKt.throwOnFailure(r7)
                com.gunes.tv.HomeFragment r7 = com.gunes.tv.HomeFragment.this
                com.gunes.tv.VodDao r7 = com.gunes.tv.HomeFragment.access$getVodDao(r7)
                if (r7 == 0) goto L3b
                com.gunes.tv.VodItemWithProgress r1 = r6.$vodItemWithProgress
                java.lang.String r1 = r1.getPlaybackStreamId()
                r4 = r6
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                r6.label = r3
                java.lang.Object r7 = r7.deletePlaybackState(r1, r4)
                if (r7 != r0) goto L3b
                goto L58
            L3b:
                kotlinx.coroutines.MainCoroutineDispatcher r7 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r7 = (kotlin.coroutines.CoroutineContext) r7
                com.gunes.tv.HomeFragment$removeRecentlyWatchedVodItem$1$1 r1 = new com.gunes.tv.HomeFragment$removeRecentlyWatchedVodItem$1$1
                com.gunes.tv.HomeFragment r3 = com.gunes.tv.HomeFragment.this
                com.gunes.tv.VodItemWithProgress r4 = r6.$vodItemWithProgress
                r5 = 0
                r1.<init>(r3, r4, r5)
                kotlin.jvm.functions.Function2 r1 = (kotlin.jvm.functions.Function2) r1
                r3 = r6
                kotlin.coroutines.Continuation r3 = (kotlin.coroutines.Continuation) r3
                r6.label = r2
                java.lang.Object r7 = kotlinx.coroutines.BuildersKt.withContext(r7, r1, r3)
                if (r7 != r0) goto L59
            L58:
                return r0
            L59:
                kotlin.Unit r7 = kotlin.Unit.INSTANCE
                return r7
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.HomeFragment.C05851.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$removeRecentlyWatchedVodItem$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: HomeFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.HomeFragment$removeRecentlyWatchedVodItem$1$1", f = "HomeFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01421 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ VodItemWithProgress $vodItemWithProgress;
            int label;
            final /* synthetic */ HomeFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01421(HomeFragment homeFragment, VodItemWithProgress vodItemWithProgress, Continuation<? super C01421> continuation) {
                super(2, continuation);
                this.this$0 = homeFragment;
                this.$vodItemWithProgress = vodItemWithProgress;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01421(this.this$0, this.$vodItemWithProgress, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01421) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.loadAndDisplayRecentlyWatchedVodItems();
                    FragmentActivity activity = this.this$0.getActivity();
                    MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                    if (mainActivity != null) {
                        MainActivityTvHomeKt.removeFromWatchNext(mainActivity, this.$vodItemWithProgress.getPlaybackStreamId());
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    private final void removeRecentlyWatchedVodItem(VodItemWithProgress vodItemWithProgress) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C05851(vodItemWithProgress, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$clearAllVodHistory$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HomeFragment$clearAllVodHistory$1", f = "HomeFragment.kt", i = {1, 1, 1, 1, 1, 1, 1, 2, 2}, l = {2013, CastStatusCodes.DEVICE_CONNECTION_SUSPENDED, 2018}, m = "invokeSuspend", n = {"allItems", "itemsToDelete", "$this$forEach$iv", "element$iv", "item", "$i$f$forEach", "$i$a$-forEach-HomeFragment$clearAllVodHistory$1$1", "allItems", "itemsToDelete"}, s = {"L$0", "L$1", "L$2", "L$5", "L$6", "I$0", "I$1", "L$0", "L$1"}, v = 1)
    static final class C05791 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $appContext;
        final /* synthetic */ String $type;
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05791(Context context, String str, Continuation<? super C05791> continuation) {
            super(2, continuation);
            this.$appContext = context;
            this.$type = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return HomeFragment.this.new C05791(this.$appContext, this.$type, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05791) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:24:0x00a5  */
        /* JADX WARN: Code duplicated, block: B:35:0x00b2 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:36:0x0116 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:38:0x009f A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:39:0x009f A[SYNTHETIC] */
        /* JADX WARN: Code restructure failed: missing block: B:13:0x0059, code lost:
        
            if (r15 == r0) goto L31;
         */
        /* JADX WARN: Code restructure failed: missing block: B:30:0x0114, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.HomeFragment.C05791.AnonymousClass2(r14.this$0, null), r14) == r0) goto L31;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r15) {
            /*
                Method dump skipped, instruction units count: 282
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.HomeFragment.C05791.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.HomeFragment$clearAllVodHistory$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: HomeFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.HomeFragment$clearAllVodHistory$1$2", f = "HomeFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ HomeFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(HomeFragment homeFragment, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = homeFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.loadAndDisplayRecentlyWatchedVodItems();
                    FragmentActivity activity = this.this$0.getActivity();
                    MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                    if (mainActivity != null) {
                        MainActivityTvHomeKt.refreshWatchNext(mainActivity);
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    private final void clearAllVodHistory(String type) {
        Context applicationContext;
        Context context = getContext();
        if (context == null || (applicationContext = context.getApplicationContext()) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C05791(applicationContext, type, null), 2, null);
    }

    private final void clearAllTvHistory() {
        requireContext().getSharedPreferences("recently_watched", 0).edit().remove(this.RECENTLY_WATCHED_TV_KEY).apply();
        View view = getView();
        if (view != null) {
            setupRecentlyWatchedTv(view);
        }
    }

    private final void clearAllRadioHistory() {
        requireContext().getSharedPreferences("recently_watched_radios", 0).edit().remove(this.RECENTLY_WATCHED_RADIO_KEY).apply();
        View view = getView();
        if (view != null) {
            setupRecentlyWatchedRadio(view);
        }
    }

    private final List<Channel> loadRecentlyWatchedTvChannels() {
        List<Channel> listTake;
        String string = requireContext().getSharedPreferences("recently_watched", 0).getString(this.RECENTLY_WATCHED_TV_KEY, null);
        if (string != null) {
            try {
                List list = (List) this.gson.fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.HomeFragment$loadRecentlyWatchedTvChannels$type$1
                }.getType());
                return (list == null || (listTake = CollectionsKt.take(list, this.MAX_RECENT_ITEMS)) == null) ? CollectionsKt.emptyList() : listTake;
            } catch (Exception unused) {
                return CollectionsKt.emptyList();
            }
        }
        return CollectionsKt.emptyList();
    }

    private final List<Channel> loadRecentlyWatchedRadioChannels() {
        List<Channel> listTake;
        String string = requireContext().getSharedPreferences("recently_watched_radios", 0).getString(this.RECENTLY_WATCHED_RADIO_KEY, null);
        if (string != null) {
            try {
                List list = (List) this.gson.fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.HomeFragment$loadRecentlyWatchedRadioChannels$type$1
                }.getType());
                return (list == null || (listTake = CollectionsKt.take(list, this.MAX_RECENT_ITEMS)) == null) ? CollectionsKt.emptyList() : listTake;
            } catch (Exception unused) {
                return CollectionsKt.emptyList();
            }
        }
        return CollectionsKt.emptyList();
    }

    private final void saveRecentlyWatchedTvChannel(final Channel channel) {
        RecyclerView recyclerView;
        SharedPreferences sharedPreferences = requireContext().getSharedPreferences("recently_watched", 0);
        List mutableList = CollectionsKt.toMutableList((Collection) loadRecentlyWatchedTvChannels());
        CollectionsKt.removeAll(mutableList, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(HomeFragment.saveRecentlyWatchedTvChannel$lambda$0(channel, (Channel) obj));
            }
        });
        mutableList.add(0, channel);
        List<Channel> listTake = CollectionsKt.take(mutableList, this.MAX_RECENT_ITEMS);
        sharedPreferences.edit().putString(this.RECENTLY_WATCHED_TV_KEY, this.gson.toJson(listTake)).apply();
        View view = getView();
        RecyclerView.Adapter adapter = (view == null || (recyclerView = (RecyclerView) view.findViewById(R.id.featured_channels_recycler)) == null) ? null : recyclerView.getAdapter();
        ChannelAdapter channelAdapter = adapter instanceof ChannelAdapter ? (ChannelAdapter) adapter : null;
        if (channelAdapter != null) {
            List<Channel> listLoadFavoriteChannels = loadFavoriteChannels(false);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listLoadFavoriteChannels, 10));
            Iterator<T> it = listLoadFavoriteChannels.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            channelAdapter.updateChannels(listTake, CollectionsKt.toSet(arrayList));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean saveRecentlyWatchedTvChannel$lambda$0(Channel channel, Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), channel.getId());
    }

    private final void saveRecentlyWatchedRadioChannel(final Channel channel) {
        RecyclerView recyclerView;
        SharedPreferences sharedPreferences = requireContext().getSharedPreferences("recently_watched_radios", 0);
        List mutableList = CollectionsKt.toMutableList((Collection) loadRecentlyWatchedRadioChannels());
        CollectionsKt.removeAll(mutableList, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda27
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(HomeFragment.saveRecentlyWatchedRadioChannel$lambda$0(channel, (Channel) obj));
            }
        });
        mutableList.add(0, channel);
        List<Channel> listTake = CollectionsKt.take(mutableList, this.MAX_RECENT_ITEMS);
        sharedPreferences.edit().putString(this.RECENTLY_WATCHED_RADIO_KEY, this.gson.toJson(listTake)).apply();
        View view = getView();
        RecyclerView.Adapter adapter = (view == null || (recyclerView = (RecyclerView) view.findViewById(R.id.recently_watched_radios_recycler)) == null) ? null : recyclerView.getAdapter();
        ChannelAdapter channelAdapter = adapter instanceof ChannelAdapter ? (ChannelAdapter) adapter : null;
        if (channelAdapter != null) {
            List<Channel> listLoadFavoriteChannels = loadFavoriteChannels(true);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listLoadFavoriteChannels, 10));
            Iterator<T> it = listLoadFavoriteChannels.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            channelAdapter.updateChannels(listTake, CollectionsKt.toSet(arrayList));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean saveRecentlyWatchedRadioChannel$lambda$0(Channel channel, Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), channel.getId());
    }

    private final void removeRecentlyWatchedTvChannel(final Channel channel) {
        RecyclerView recyclerView;
        SharedPreferences sharedPreferences = requireContext().getSharedPreferences("recently_watched", 0);
        List<Channel> mutableList = CollectionsKt.toMutableList((Collection) loadRecentlyWatchedTvChannels());
        CollectionsKt.removeAll((List) mutableList, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda40
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(HomeFragment.removeRecentlyWatchedTvChannel$lambda$0(channel, (Channel) obj));
            }
        });
        sharedPreferences.edit().putString(this.RECENTLY_WATCHED_TV_KEY, this.gson.toJson(mutableList)).apply();
        View view = getView();
        RecyclerView.Adapter adapter = (view == null || (recyclerView = (RecyclerView) view.findViewById(R.id.featured_channels_recycler)) == null) ? null : recyclerView.getAdapter();
        ChannelAdapter channelAdapter = adapter instanceof ChannelAdapter ? (ChannelAdapter) adapter : null;
        if (channelAdapter != null) {
            List<Channel> listLoadFavoriteChannels = loadFavoriteChannels(false);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listLoadFavoriteChannels, 10));
            Iterator<T> it = listLoadFavoriteChannels.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            channelAdapter.updateChannels(mutableList, CollectionsKt.toSet(arrayList));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeRecentlyWatchedTvChannel$lambda$0(Channel channel, Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), channel.getId());
    }

    private final void removeRecentlyWatchedRadioChannel(final Channel channel) {
        RecyclerView recyclerView;
        SharedPreferences sharedPreferences = requireContext().getSharedPreferences("recently_watched_radios", 0);
        List<Channel> mutableList = CollectionsKt.toMutableList((Collection) loadRecentlyWatchedRadioChannels());
        CollectionsKt.removeAll((List) mutableList, new Function1() { // from class: com.gunes.tv.HomeFragment$$ExternalSyntheticLambda25
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(HomeFragment.removeRecentlyWatchedRadioChannel$lambda$0(channel, (Channel) obj));
            }
        });
        sharedPreferences.edit().putString(this.RECENTLY_WATCHED_RADIO_KEY, this.gson.toJson(mutableList)).apply();
        View view = getView();
        RecyclerView.Adapter adapter = (view == null || (recyclerView = (RecyclerView) view.findViewById(R.id.recently_watched_radios_recycler)) == null) ? null : recyclerView.getAdapter();
        ChannelAdapter channelAdapter = adapter instanceof ChannelAdapter ? (ChannelAdapter) adapter : null;
        if (channelAdapter != null) {
            List<Channel> listLoadFavoriteChannels = loadFavoriteChannels(true);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listLoadFavoriteChannels, 10));
            Iterator<T> it = listLoadFavoriteChannels.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            channelAdapter.updateChannels(mutableList, CollectionsKt.toSet(arrayList));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeRecentlyWatchedRadioChannel$lambda$0(Channel channel, Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), channel.getId());
    }

    private final List<Channel> loadFavoriteChannels(boolean isRadio) {
        SharedPreferences sharedPreferences = requireContext().getSharedPreferences("favorites", 0);
        String str = isRadio ? "global_radio_favorites" : "global_tv_favorites";
        String string = sharedPreferences.getString(str, null);
        if (string != null) {
            try {
                List<Channel> list = (List) this.gson.fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.HomeFragment$loadFavoriteChannels$type$1
                }.getType());
                return list == null ? CollectionsKt.emptyList() : list;
            } catch (Exception e) {
                Log.e("HomeFragment", "Global favori JSON ayrıştırma hatası: ".concat(str), e);
                return CollectionsKt.emptyList();
            }
        }
        return CollectionsKt.emptyList();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:24:0x007b A[LOOP:1: B:22:0x0075->B:24:0x007b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:27:0x0098  */
    /* JADX WARN: Code duplicated, block: B:28:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:31:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:32:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:34:0x00b4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:35:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:36:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:39:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:40:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:42:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:43:0x00cf A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:44:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:45:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:48:0x00db  */
    /* JADX WARN: Code duplicated, block: B:49:0x00de  */
    /* JADX WARN: Code duplicated, block: B:51:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:54:0x00ec A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:55:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:60:0x0108  */
    /* JADX WARN: Code duplicated, block: B:77:0x0143  */
    /* JADX WARN: Code duplicated, block: B:79:0x014b  */
    /* JADX WARN: Code duplicated, block: B:81:0x0150  */
    /* JADX WARN: Code duplicated, block: B:86:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:87:? A[RETURN, SYNTHETIC] */
    public final void toggleFavoriteChannel(Channel channel, boolean isFavorite, boolean isRadio) {
        ArrayList arrayList;
        Iterator it;
        Set<String> set;
        View view;
        RecyclerView recyclerView;
        View view2;
        RecyclerView recyclerView2;
        RecyclerView.Adapter adapter;
        ChannelAdapter channelAdapter;
        ChannelAdapter channelAdapter2;
        int i;
        View view3;
        View view4;
        View view5;
        RecyclerView recyclerView3;
        TextView textView;
        View viewFindViewById;
        MainActivity mainActivity;
        RecyclerView.Adapter adapter2;
        ChannelAdapter channelAdapter3;
        SharedPreferences sharedPreferences = requireContext().getSharedPreferences("favorites", 0);
        String str = isRadio ? "global_radio_favorites" : "global_tv_favorites";
        List<Channel> mutableList = CollectionsKt.toMutableList((Collection) loadFavoriteChannels(isRadio));
        Iterator<Channel> it2 = mutableList.iterator();
        int i2 = 0;
        while (true) {
            if (!it2.hasNext()) {
                i2 = -1;
                break;
            } else if (Intrinsics.areEqual(it2.next().getId(), channel.getId())) {
                break;
            } else {
                i2++;
            }
        }
        if (isFavorite && i2 == -1) {
            mutableList.add(0, channel);
        } else {
            if (!isFavorite && i2 != -1) {
                mutableList.remove(i2);
            }
            List<Channel> list = mutableList;
            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            set = CollectionsKt.toSet(arrayList);
            view = getView();
            if (view != null) {
                recyclerView = (RecyclerView) view.findViewById(R.id.featured_channels_recycler);
            } else {
                recyclerView = null;
            }
            view2 = getView();
            if (view2 != null) {
                recyclerView2 = (RecyclerView) view2.findViewById(R.id.recently_watched_radios_recycler);
            } else {
                recyclerView2 = null;
            }
            if (isRadio) {
                if (recyclerView2 != null) {
                    adapter2 = recyclerView2.getAdapter();
                } else {
                    adapter2 = null;
                }
                if (adapter2 instanceof ChannelAdapter) {
                    channelAdapter3 = (ChannelAdapter) adapter2;
                } else {
                    channelAdapter3 = null;
                }
                if (channelAdapter3 != null) {
                    channelAdapter3.updateChannels(loadRecentlyWatchedRadioChannels(), set);
                }
            } else {
                if (recyclerView != null) {
                    adapter = recyclerView.getAdapter();
                } else {
                    adapter = null;
                }
                if (adapter instanceof ChannelAdapter) {
                    channelAdapter = (ChannelAdapter) adapter;
                } else {
                    channelAdapter = null;
                }
                if (channelAdapter != null) {
                    channelAdapter.updateChannels(loadRecentlyWatchedTvChannels(), set);
                }
                channelAdapter2 = this.favoriteChannelsAdapter;
                if (channelAdapter2 != null) {
                    if (channelAdapter2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("favoriteChannelsAdapter");
                        channelAdapter2 = null;
                    }
                    channelAdapter2.updateChannels(mutableList, set);
                    i = (mutableList.isEmpty() && isSectionEnabled(HomeSectionsPreferenceManager.ID_FAVORITE_CHANNELS)) ? 0 : 8;
                    view3 = getView();
                    if (view3 != null && (viewFindViewById = view3.findViewById(R.id.section_container_favorite_channels)) != null) {
                        viewFindViewById.setVisibility(i);
                    }
                    view4 = getView();
                    if (view4 != null && (textView = (TextView) view4.findViewById(R.id.favorite_channels_title)) != null) {
                        textView.setVisibility(i);
                    }
                    view5 = getView();
                    if (view5 != null && (recyclerView3 = (RecyclerView) view5.findViewById(R.id.featured_favorites_recycler)) != null) {
                        recyclerView3.setVisibility(i);
                    }
                }
            }
            if (isRadio) {
            }
            FragmentActivity activity = getActivity();
            mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null) {
                MainActivityTvHomeKt.refreshFavoritesChannel(mainActivity);
            }
        }
        sharedPreferences.edit().putString(str, this.gson.toJson(mutableList)).apply();
        List<Channel> list2 = mutableList;
        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
        it = list2.iterator();
        while (it.hasNext()) {
            arrayList.add(((Channel) it.next()).getId());
        }
        set = CollectionsKt.toSet(arrayList);
        view = getView();
        if (view != null) {
            recyclerView = (RecyclerView) view.findViewById(R.id.featured_channels_recycler);
        } else {
            recyclerView = null;
        }
        view2 = getView();
        if (view2 != null) {
            recyclerView2 = (RecyclerView) view2.findViewById(R.id.recently_watched_radios_recycler);
        } else {
            recyclerView2 = null;
        }
        if (isRadio) {
            if (recyclerView2 != null) {
                adapter2 = recyclerView2.getAdapter();
            } else {
                adapter2 = null;
            }
            if (adapter2 instanceof ChannelAdapter) {
                channelAdapter3 = (ChannelAdapter) adapter2;
            } else {
                channelAdapter3 = null;
            }
            if (channelAdapter3 != null) {
                channelAdapter3.updateChannels(loadRecentlyWatchedRadioChannels(), set);
            }
        } else {
            if (recyclerView != null) {
                adapter = recyclerView.getAdapter();
            } else {
                adapter = null;
            }
            if (adapter instanceof ChannelAdapter) {
                channelAdapter = (ChannelAdapter) adapter;
            } else {
                channelAdapter = null;
            }
            if (channelAdapter != null) {
                channelAdapter.updateChannels(loadRecentlyWatchedTvChannels(), set);
            }
            channelAdapter2 = this.favoriteChannelsAdapter;
            if (channelAdapter2 != null) {
                if (channelAdapter2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("favoriteChannelsAdapter");
                    channelAdapter2 = null;
                }
                channelAdapter2.updateChannels(mutableList, set);
                if (mutableList.isEmpty()) {
                }
                view3 = getView();
                if (view3 != null) {
                    viewFindViewById.setVisibility(i);
                }
                view4 = getView();
                if (view4 != null) {
                    textView.setVisibility(i);
                }
                view5 = getView();
                if (view5 != null) {
                    recyclerView3.setVisibility(i);
                }
            }
        }
        if (isRadio) {
            FragmentActivity activity2 = getActivity();
            if (activity2 instanceof MainActivity) {
            }
            if (mainActivity != null) {
                MainActivityTvHomeKt.refreshFavoritesChannel(mainActivity);
            }
        }
    }
}
