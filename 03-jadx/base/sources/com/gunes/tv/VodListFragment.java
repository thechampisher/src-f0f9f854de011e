package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Parcelable;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.PopupMenu;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.OnBackPressedCallback;
import androidx.activity.OnBackPressedDispatcher;
import androidx.appcompat.app.AlertDialog;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.ItemTouchHelper;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.window.core.layout.WindowSizeClass;
import com.google.android.material.button.MaterialButton;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.gunes.tv.databinding.FragmentVodListBinding;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: VodListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000°\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\b\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\bR\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u0000  \u00012\u00020\u0001:\u0002 \u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010C\u001a\u00020D2\b\u0010E\u001a\u0004\u0018\u00010FH\u0016J$\u0010G\u001a\u00020H2\u0006\u0010I\u001a\u00020J2\b\u0010K\u001a\u0004\u0018\u00010L2\b\u0010E\u001a\u0004\u0018\u00010FH\u0016J\u001a\u0010M\u001a\u00020D2\u0006\u0010N\u001a\u00020H2\b\u0010E\u001a\u0004\u0018\u00010FH\u0016J\b\u0010O\u001a\u00020DH\u0016J\u0010\u0010P\u001a\u00020D2\u0006\u0010Q\u001a\u00020&H\u0016J\u0012\u0010R\u001a\u00020D2\b\b\u0002\u0010S\u001a\u00020 H\u0002J\u001c\u0010T\u001a\u00020D2\u0012\u0010U\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\n0;H\u0002J\b\u0010V\u001a\u00020DH\u0002J\b\u0010W\u001a\u00020DH\u0002J\b\u0010X\u001a\u00020DH\u0002J\u0010\u0010Y\u001a\u00020D2\u0006\u0010Z\u001a\u00020 H\u0002J\b\u0010[\u001a\u00020DH\u0002J\u001a\u0010\\\u001a\u00020D2\b\u0010N\u001a\u0004\u0018\u00010H2\u0006\u0010]\u001a\u00020&H\u0002J\b\u0010^\u001a\u00020DH\u0002J\b\u0010_\u001a\u00020DH\u0002J\b\u0010`\u001a\u00020DH\u0002J\b\u0010a\u001a\u00020DH\u0002J\b\u0010b\u001a\u00020DH\u0002J\u0010\u0010c\u001a\u00020D2\u0006\u0010d\u001a\u00020 H\u0002J\u0010\u0010e\u001a\u00020 2\u0006\u0010d\u001a\u00020 H\u0002J&\u0010f\u001a\b\u0012\u0004\u0012\u00020-0,2\u0006\u0010d\u001a\u00020 2\b\b\u0002\u0010g\u001a\u00020\nH\u0082@¢\u0006\u0002\u0010hJ\u001c\u0010i\u001a\b\u0012\u0004\u0012\u00020-0,2\u0006\u0010d\u001a\u00020 H\u0082@¢\u0006\u0002\u0010jJ\u0010\u0010k\u001a\u00020D2\u0006\u0010l\u001a\u00020-H\u0002J\u0010\u0010m\u001a\u00020D2\u0006\u0010n\u001a\u00020-H\u0002J\u0010\u0010o\u001a\u00020D2\u0006\u0010n\u001a\u00020-H\u0002J\u001e\u0010p\u001a\b\u0012\u0004\u0012\u00020 0,2\u000e\u0010q\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010 0,H\u0002J\u001e\u0010r\u001a\b\u0012\u0004\u0012\u00020 0,2\u000e\u0010s\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010 0,H\u0002J\u0010\u0010t\u001a\u00020&2\u0006\u0010u\u001a\u00020 H\u0002J\b\u0010v\u001a\u00020 H\u0002J\b\u0010w\u001a\u00020DH\u0002J\b\u0010x\u001a\u00020DH\u0002J\u0016\u0010y\u001a\u00020D2\f\u0010z\u001a\b\u0012\u0004\u0012\u00020 0,H\u0002J\u0016\u0010{\u001a\u00020D2\f\u0010|\u001a\b\u0012\u0004\u0012\u00020 0,H\u0002J\u0010\u0010}\u001a\u00020D2\u0006\u0010d\u001a\u00020 H\u0002J\b\u0010~\u001a\u00020DH\u0002J\b\u0010\u007f\u001a\u00020DH\u0002J\t\u0010\u0080\u0001\u001a\u00020DH\u0002J\u0011\u0010\u0081\u0001\u001a\u00020D2\u0006\u0010N\u001a\u00020HH\u0002J\u0012\u0010\u0082\u0001\u001a\u00020D2\u0007\u0010\u0083\u0001\u001a\u00020 H\u0002J\t\u0010\u0084\u0001\u001a\u00020DH\u0002J\u0012\u0010\u0085\u0001\u001a\u00020D2\u0007\u0010\u0086\u0001\u001a\u00020 H\u0002J\t\u0010\u0087\u0001\u001a\u00020DH\u0002J\t\u0010\u0088\u0001\u001a\u00020DH\u0002J\t\u0010\u0089\u0001\u001a\u00020DH\u0002J\t\u0010\u008a\u0001\u001a\u00020DH\u0002J\u0012\u0010\u008b\u0001\u001a\u00020D2\u0007\u0010\u008c\u0001\u001a\u00020&H\u0002J\u001c\u0010\u008d\u0001\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\n0;H\u0082@¢\u0006\u0003\u0010\u008e\u0001J&\u0010\u008f\u0001\u001a\u00020D2\u0006\u0010S\u001a\u00020 2\u0013\u0010\u0090\u0001\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\n0;H\u0002J0\u0010\u0091\u0001\u001a\u00020D2\u0013\u0010\u0092\u0001\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\n0*2\u0007\u0010\u0093\u0001\u001a\u00020 2\u0007\u0010\u0094\u0001\u001a\u00020\nH\u0002J\u0012\u0010\u0095\u0001\u001a\u00020D2\u0007\u0010\u0096\u0001\u001a\u00020&H\u0002J\u0012\u0010\u0097\u0001\u001a\u00020D2\u0007\u0010\u008c\u0001\u001a\u00020&H\u0002J\t\u0010\u0098\u0001\u001a\u00020DH\u0002J\t\u0010\u0099\u0001\u001a\u00020DH\u0002J\u0012\u0010\u009a\u0001\u001a\u00020&2\u0007\u0010\u0093\u0001\u001a\u00020 H\u0002J\u0012\u0010\u009b\u0001\u001a\u00020&2\u0007\u0010\u0093\u0001\u001a\u00020 H\u0002J\t\u0010\u009c\u0001\u001a\u00020DH\u0016J\u0013\u0010\u009d\u0001\u001a\u00020D2\b\u0010\u009e\u0001\u001a\u00030\u009f\u0001H\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.¢\u0006\u0002\n\u0000R\u001d\u0010\u000f\u001a\u0004\u0018\u00010\u00108BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0013\u0010\u0014\u001a\u0004\b\u0011\u0010\u0012R\u001d\u0010\u0015\u001a\u0004\u0018\u00010\u00168BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0019\u0010\u0014\u001a\u0004\b\u0017\u0010\u0018R\u001b\u0010\u001a\u001a\u00020\u001b8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001e\u0010\u0014\u001a\u0004\b\u001c\u0010\u001dR\u000e\u0010\u001f\u001a\u00020 X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020 X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010 X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010 X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010$\u001a\u0004\u0018\u00010 X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010'\u001a\u0004\u0018\u00010(X\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010)\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0006\u0012\u0004\u0018\u00010(0*X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010+\u001a\u0014\u0012\u0004\u0012\u00020 \u0012\n\u0012\b\u0012\u0004\u0012\u00020-0,0*X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010/\u001a\u0004\u0018\u000100X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u000100X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020&X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00103\u001a\u000204X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00105\u001a\u000206X\u0082D¢\u0006\u0002\n\u0000R\u000e\u00107\u001a\u000208X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020&X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010:\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\n0;X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010<\u001a\u0004\u0018\u00010 X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010=\u001a\u0004\u0018\u00010 X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020&X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020&X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020\nX\u0082D¢\u0006\u0002\n\u0000R\u0010\u0010B\u001a\u0004\u0018\u00010 X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006¡\u0001"}, d2 = {"Lcom/gunes/tv/VodListFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentVodListBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentVodListBinding;", "sourceId", "", "vodCategoryAdapter", "Lcom/gunes/tv/VodCategoryAdapter;", "vodGridAdapter", "Lcom/gunes/tv/VodGridAdapter;", "mainActivity", "Lcom/gunes/tv/MainActivity;", "getMainActivity", "()Lcom/gunes/tv/MainActivity;", "mainActivity$delegate", "Lkotlin/Lazy;", "vodDao", "Lcom/gunes/tv/VodDao;", "getVodDao", "()Lcom/gunes/tv/VodDao;", "vodDao$delegate", "prefsManager", "Lcom/gunes/tv/CategoryPreferenceManager;", "getPrefsManager", "()Lcom/gunes/tv/CategoryPreferenceManager;", "prefsManager$delegate", "currentFilterType", "", "currentSortOrder", "selectedCategoryName", "selectedPlatformName", "authorizedHiddenCategoryName", "isDataLoaded", "", "recyclerViewState", "Landroid/os/Parcelable;", "categoryScrollStates", "", "categoryDataCache", "", "Lcom/gunes/tv/VodListSummary;", "categoryContentGeneration", "dataJob", "Lkotlinx/coroutines/Job;", "progressRefreshJob", "isBackgroundRefreshing", "mainHandler", "Landroid/os/Handler;", "refreshIndicatorMaxVisibleMs", "", "hideRefreshIndicatorRunnable", "Ljava/lang/Runnable;", "isMenuVisible", "progressMap", "", "pendingFocusStreamId", "pendingFocusCategoryName", "pendingFocusRetryCount", "isPendingFocusRestoreScheduled", "shouldRestoreFocusOnReturn", "maxPendingFocusRetries", "lastProgressDebugSignature", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onViewCreated", "view", "onResume", "onHiddenChanged", "hidden", "forceRefreshProgress", "reason", "applyProgressMap", "newProgressMap", "setupBackPressHandler", "clearCategorySelection", "clearPlatformSelection", "selectPlatformAndRefresh", "platformName", "refreshAfterPlatformChange", "updateViewStyle", "isActive", "updateFilterButtonStyles", "setupScrollMenuBehavior", "hideMenu", "showMenu", "setupRecyclerViews", "selectCategoryAndLoad", "categoryName", "buildCategoryCacheKey", "fetchItemsForCategoryPreview", "limit", "(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchItemsForCategory", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "navigateToDetail", "vodItem", "handleVodLongClick", "item", "addToWatchlist", "cleanCategoryNames", "rawCategories", "cleanPlatformNames", "rawPlatforms", "isShowAllSelection", "value", "platformPreferenceKey", "observeCategories", "setupCategoryButton", "showCategorySelectionDialog", "categories", "showPlatformSelectionDialog", "platforms", "loadGridContent", "restoreScrollPosition", "setupSearchButton", "setupSortButton", "showSortMenu", "applySort", "sortType", "setupFilterButtons", "changeFilter", "type", "resetStateForNewFilter", "refreshDisplayedVodContent", "setupPlatformButton", "startBackgroundRefresh", "showError", "show", "loadProgressMap", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "logProgressDebugSnapshot", "currentMap", "putProgressForStreamFamily", TypedValues.AttributesType.S_TARGET, "streamId", "progress", "showLoading", "isLoading", "showRefreshIndicator", "saveScrollPosition", "restorePendingFocus", "isFocusOnPendingItem", "focusGridItem", "onDestroyView", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodListFragment extends Fragment {
    private static final String ARG_INITIAL_FILTER_TYPE = "initial_filter_type";
    private static final String ARG_SOURCE_ID = "source_id";
    private FragmentVodListBinding _binding;
    private String authorizedHiddenCategoryName;
    private int categoryContentGeneration;
    private Job dataJob;
    private boolean isBackgroundRefreshing;
    private boolean isDataLoaded;
    private boolean isPendingFocusRestoreScheduled;
    private String lastProgressDebugSignature;
    private String pendingFocusCategoryName;
    private int pendingFocusRetryCount;
    private String pendingFocusStreamId;
    private Job progressRefreshJob;
    private Parcelable recyclerViewState;
    private String selectedCategoryName;
    private String selectedPlatformName;
    private boolean shouldRestoreFocusOnReturn;
    private VodCategoryAdapter vodCategoryAdapter;
    private VodGridAdapter vodGridAdapter;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private int sourceId = -1;

    /* JADX INFO: renamed from: mainActivity$delegate, reason: from kotlin metadata */
    private final Lazy mainActivity = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda24
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return VodListFragment.mainActivity_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: vodDao$delegate, reason: from kotlin metadata */
    private final Lazy vodDao = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda25
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return VodListFragment.vodDao_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: prefsManager$delegate, reason: from kotlin metadata */
    private final Lazy prefsManager = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda26
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return VodListFragment.prefsManager_delegate$lambda$0(this.f$0);
        }
    });
    private String currentFilterType = "movie";
    private String currentSortOrder = "date_desc";
    private final Map<String, Parcelable> categoryScrollStates = new LinkedHashMap();
    private final Map<String, List<VodListSummary>> categoryDataCache = new LinkedHashMap();
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final long refreshIndicatorMaxVisibleMs = 10000;
    private final Runnable hideRefreshIndicatorRunnable = new Runnable() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda27
        @Override // java.lang.Runnable
        public final void run() {
            VodListFragment.hideRefreshIndicatorRunnable$lambda$0(this.f$0);
        }
    };
    private boolean isMenuVisible = true;
    private Map<String, Integer> progressMap = MapsKt.emptyMap();
    private final int maxPendingFocusRetries = 25;

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$fetchItemsForCategory$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment", f = "VodListFragment.kt", i = {0, 0, 0, 1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 6, 6, 6, 7, 7, 7}, l = {471, 472, 473, 474, 478, 479, WindowSizeClass.HEIGHT_DP_MEDIUM_LOWER_BOUND, 481}, m = "fetchItemsForCategory", n = {"categoryName", "otherLabel", "isNoCategory", "categoryName", "otherLabel", "isNoCategory", "categoryName", "otherLabel", "isNoCategory", "categoryName", "otherLabel", "isNoCategory", "categoryName", "otherLabel", "isNoCategory", "categoryName", "otherLabel", "isNoCategory", "categoryName", "otherLabel", "isNoCategory", "categoryName", "otherLabel", "isNoCategory"}, s = {"L$0", "L$1", "I$0", "L$0", "L$1", "I$0", "L$0", "L$1", "I$0", "L$0", "L$1", "I$0", "L$0", "L$1", "I$0", "L$0", "L$1", "I$0", "L$0", "L$1", "I$0", "L$0", "L$1", "I$0"}, v = 1)
    static final class C07121 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C07121(Continuation<? super C07121> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodListFragment.this.fetchItemsForCategory(null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$fetchItemsForCategoryPreview$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment", f = "VodListFragment.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 7}, l = {444, 445, 446, 447, 451, 452, 453, 454}, m = "fetchItemsForCategoryPreview", n = {"categoryName", "otherLabel", "limit", "isNoCategory", "categoryName", "otherLabel", "limit", "isNoCategory", "categoryName", "otherLabel", "limit", "isNoCategory", "categoryName", "otherLabel", "limit", "isNoCategory", "categoryName", "otherLabel", "limit", "isNoCategory", "categoryName", "otherLabel", "limit", "isNoCategory", "categoryName", "otherLabel", "limit", "isNoCategory", "categoryName", "otherLabel", "limit", "isNoCategory"}, s = {"L$0", "L$1", "I$0", "I$1", "L$0", "L$1", "I$0", "I$1", "L$0", "L$1", "I$0", "I$1", "L$0", "L$1", "I$0", "I$1", "L$0", "L$1", "I$0", "I$1", "L$0", "L$1", "I$0", "I$1", "L$0", "L$1", "I$0", "I$1", "L$0", "L$1", "I$0", "I$1"}, v = 1)
    static final class C07131 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C07131(Continuation<? super C07131> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodListFragment.this.fetchItemsForCategoryPreview(null, 0, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$loadProgressMap$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment", f = "VodListFragment.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2}, l = {1124, 1130, 1131}, m = "loadProgressMap", n = {"dao", "progressByVodStreamId", "currentSourceId", "dao", "progressByVodStreamId", "states", RemoteConfigConstants.ResponseFieldKey.STATE, "currentSourceId", "progress", "dao", "progressByVodStreamId", "states", RemoteConfigConstants.ResponseFieldKey.STATE, "currentSourceId", "progress"}, s = {"L$0", "L$1", "I$0", "L$0", "L$1", "L$2", "L$4", "I$0", "I$1", "L$0", "L$1", "L$2", "L$4", "I$0", "I$1"}, v = 1)
    static final class C07161 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C07161(Continuation<? super C07161> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodListFragment.this.loadProgressMap(this);
        }
    }

    public static final /* synthetic */ void access$forceRefreshProgress(VodListFragment vodListFragment, String str) {
        vodListFragment.forceRefreshProgress(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final FragmentVodListBinding getBinding() {
        FragmentVodListBinding fragmentVodListBinding = this._binding;
        Intrinsics.checkNotNull(fragmentVodListBinding);
        return fragmentVodListBinding;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MainActivity getMainActivity() {
        return (MainActivity) this.mainActivity.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MainActivity mainActivity_delegate$lambda$0(VodListFragment vodListFragment) {
        FragmentActivity activity = vodListFragment.getActivity();
        if (activity instanceof MainActivity) {
            return (MainActivity) activity;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final VodDao getVodDao() {
        return (VodDao) this.vodDao.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodDao vodDao_delegate$lambda$0(VodListFragment vodListFragment) {
        VodDatabase vodDatabase$app_release;
        MainActivity mainActivity = vodListFragment.getMainActivity();
        if (mainActivity == null || (vodDatabase$app_release = mainActivity.getVodDatabase$app_release()) == null) {
            return null;
        }
        return vodDatabase$app_release.vodDao();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final CategoryPreferenceManager getPrefsManager() {
        return (CategoryPreferenceManager) this.prefsManager.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CategoryPreferenceManager prefsManager_delegate$lambda$0(VodListFragment vodListFragment) {
        Context contextRequireContext = vodListFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        return new CategoryPreferenceManager(contextRequireContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void hideRefreshIndicatorRunnable$lambda$0(VodListFragment vodListFragment) {
        if (vodListFragment._binding != null) {
            vodListFragment.showRefreshIndicator(false);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.sourceId = arguments.getInt(ARG_SOURCE_ID);
            String string = arguments.getString(ARG_INITIAL_FILTER_TYPE);
            if (string != null) {
                this.currentFilterType = string;
            }
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = FragmentVodListBinding.inflate(inflater, container, false);
        ConstraintLayout root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        setupRecyclerViews();
        setupFilterButtons();
        setupSearchButton();
        setupSortButton();
        setupCategoryButton();
        setupPlatformButton();
        setupScrollMenuBehavior();
        ImageButton imageButton = getBinding().btnGridBack;
        if (imageButton != null) {
            imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda35
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    this.f$0.clearCategorySelection();
                }
            });
        }
        setupBackPressHandler();
        if (!this.isDataLoaded) {
            startBackgroundRefresh();
        }
        Bundle arguments = getArguments();
        if ((arguments != null ? arguments.getString(ARG_INITIAL_FILTER_TYPE) : null) == null && this.sourceId != -1) {
            LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C07192(null), 3, null);
        }
        String str = this.selectedCategoryName;
        if (str != null) {
            Intrinsics.checkNotNull(str);
            loadGridContent(str);
        } else {
            observeCategories();
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$onViewCreated$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment$onViewCreated$2", f = "VodListFragment.kt", i = {}, l = {ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07192 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C07192(Continuation<? super C07192> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodListFragment.this.new C07192(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07192) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new VodListFragment$onViewCreated$2$counts$1(VodListFragment.this, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            VodTypeCounts vodTypeCounts = (VodTypeCounts) obj;
            if (vodTypeCounts != null && vodTypeCounts.getMovieCount() == 0 && vodTypeCounts.getSeriesCount() > 0 && Intrinsics.areEqual(VodListFragment.this.currentFilterType, "movie")) {
                VodListFragment.this.changeFilter("series");
            }
            return Unit.INSTANCE;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        forceRefreshProgress("onResume");
        if (this.shouldRestoreFocusOnReturn) {
            restorePendingFocus();
        }
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                VodListFragment.onResume$lambda$0(this.f$0);
            }
        }, 500L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onResume$lambda$0(VodListFragment vodListFragment) {
        if (vodListFragment._binding != null) {
            vodListFragment.forceRefreshProgress("onResumeDelayed");
            if (vodListFragment.shouldRestoreFocusOnReturn) {
                vodListFragment.restorePendingFocus();
            }
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onHiddenChanged(boolean hidden) {
        FragmentVodListBinding fragmentVodListBinding;
        RecyclerView recyclerView;
        super.onHiddenChanged(hidden);
        if (hidden || !this.shouldRestoreFocusOnReturn || (fragmentVodListBinding = this._binding) == null || (recyclerView = fragmentVodListBinding.vodRecyclerView) == null) {
            return;
        }
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                VodListFragment.onHiddenChanged$lambda$0(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onHiddenChanged$lambda$0(VodListFragment vodListFragment) {
        if (vodListFragment._binding != null) {
            vodListFragment.restorePendingFocus();
        }
    }

    static /* synthetic */ void forceRefreshProgress$default(VodListFragment vodListFragment, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            str = PlayerSettingsManager.SOURCE_SWITCH_MODE_MANUAL;
        }
        vodListFragment.forceRefreshProgress(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void forceRefreshProgress(String reason) {
        if (this._binding == null || getView() == null || !isAdded()) {
            return;
        }
        if (!this.isBackgroundRefreshing || this.isDataLoaded) {
            Job job = this.progressRefreshJob;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            this.progressRefreshJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C07141(reason, null), 3, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$forceRefreshProgress$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment$forceRefreshProgress$1", f = "VodListFragment.kt", i = {}, l = {192}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07141 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $reason;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07141(String str, Continuation<? super C07141> continuation) {
            super(2, continuation);
            this.$reason = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodListFragment.this.new C07141(this.$reason, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07141) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new VodListFragment$forceRefreshProgress$1$newProgressMap$1(VodListFragment.this, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            Map map = (Map) obj;
            if (VodListFragment.this._binding == null) {
                return Unit.INSTANCE;
            }
            VodListFragment.this.applyProgressMap(map);
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void applyProgressMap(Map<String, Integer> newProgressMap) {
        this.progressMap = newProgressMap;
        VodCategoryAdapter vodCategoryAdapter = this.vodCategoryAdapter;
        if (vodCategoryAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
            vodCategoryAdapter = null;
        }
        vodCategoryAdapter.setProgressMap(this.progressMap);
        getBinding().vodRecyclerView.post(new Runnable() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                VodListFragment.applyProgressMap$lambda$0(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyProgressMap$lambda$0(VodListFragment vodListFragment) {
        VodGridAdapter vodGridAdapter;
        if (vodListFragment._binding == null) {
            return;
        }
        RecyclerView vodRecyclerView = vodListFragment.getBinding().vodRecyclerView;
        Intrinsics.checkNotNullExpressionValue(vodRecyclerView, "vodRecyclerView");
        int childCount = vodRecyclerView.getChildCount();
        int i = 0;
        while (true) {
            vodGridAdapter = null;
            if (i >= childCount) {
                break;
            }
            RecyclerView.ViewHolder childViewHolder = vodRecyclerView.getChildViewHolder(vodRecyclerView.getChildAt(i));
            if (childViewHolder instanceof VodCategoryAdapter.VodCategoryViewHolder) {
                RecyclerView.Adapter adapter = ((VodCategoryAdapter.VodCategoryViewHolder) childViewHolder).getBinding().channelRecyclerView.getAdapter();
                VodAdapter vodAdapter = adapter instanceof VodAdapter ? (VodAdapter) adapter : null;
                if (vodAdapter != null) {
                    vodAdapter.updateProgressMap(vodListFragment.progressMap);
                }
            }
            i++;
        }
        VodGridAdapter vodGridAdapter2 = vodListFragment.vodGridAdapter;
        if (vodGridAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
            vodGridAdapter2 = null;
        }
        List<VodListSummary> currentList = vodGridAdapter2.getCurrentList();
        Intrinsics.checkNotNullExpressionValue(currentList, "getCurrentList(...)");
        if (currentList.isEmpty()) {
            return;
        }
        VodGridAdapter vodGridAdapter3 = vodListFragment.vodGridAdapter;
        if (vodGridAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
        } else {
            vodGridAdapter = vodGridAdapter3;
        }
        vodGridAdapter.updateProgressMap(vodListFragment.progressMap);
    }

    private final void setupBackPressHandler() {
        OnBackPressedDispatcher onBackPressedDispatcher = requireActivity().getOnBackPressedDispatcher();
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        onBackPressedDispatcher.addCallback(viewLifecycleOwner, new OnBackPressedCallback() { // from class: com.gunes.tv.VodListFragment.setupBackPressHandler.1
            {
                super(true);
            }

            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                if (VodListFragment.this.selectedCategoryName != null) {
                    VodListFragment.this.clearCategorySelection();
                } else {
                    setEnabled(false);
                    VodListFragment.this.requireActivity().onBackPressed();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void clearCategorySelection() {
        VodCategoryAdapter vodCategoryAdapter = null;
        this.selectedCategoryName = null;
        this.authorizedHiddenCategoryName = null;
        Button button = getBinding().btnFilterCategory;
        if (button != null) {
            button.setText(getString(R.string.ui_kategori));
        }
        ImageButton imageButton = getBinding().btnGridBack;
        if (imageButton != null) {
            imageButton.setVisibility(8);
        }
        updateViewStyle(getBinding().btnFilterCategory, false);
        VodCategoryAdapter vodCategoryAdapter2 = this.vodCategoryAdapter;
        if (vodCategoryAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
        } else {
            vodCategoryAdapter = vodCategoryAdapter2;
        }
        vodCategoryAdapter.submitList(CollectionsKt.emptyList());
        observeCategories();
    }

    private final void clearPlatformSelection() {
        this.selectedPlatformName = null;
        Button button = getBinding().btnFilterPlatform;
        if (button != null) {
            button.setText(getString(R.string.ui_platform));
        }
        updateViewStyle(getBinding().btnFilterPlatform, false);
        refreshAfterPlatformChange();
    }

    private final void selectPlatformAndRefresh(String platformName) {
        this.selectedPlatformName = platformName;
        Button button = getBinding().btnFilterPlatform;
        if (button != null) {
            button.setText(platformName);
        }
        updateViewStyle(getBinding().btnFilterPlatform, true);
        refreshAfterPlatformChange();
    }

    private final void refreshAfterPlatformChange() {
        Job job = this.dataJob;
        VodGridAdapter vodGridAdapter = null;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        VodCategoryAdapter vodCategoryAdapter = this.vodCategoryAdapter;
        if (vodCategoryAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
            vodCategoryAdapter = null;
        }
        vodCategoryAdapter.submitList(CollectionsKt.emptyList());
        VodGridAdapter vodGridAdapter2 = this.vodGridAdapter;
        if (vodGridAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
        } else {
            vodGridAdapter = vodGridAdapter2;
        }
        vodGridAdapter.submitList(CollectionsKt.emptyList());
        showLoading(true);
        showError(false);
        resetStateForNewFilter();
        String str = this.selectedCategoryName;
        if (str != null) {
            Intrinsics.checkNotNull(str);
            loadGridContent(str);
        } else {
            observeCategories();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateViewStyle(View view, boolean isActive) {
        if (view == null) {
            return;
        }
        Context context = view.getContext();
        AppColorCustomizationPrefs appColorCustomizationPrefs = AppColorCustomizationPrefs.INSTANCE;
        Intrinsics.checkNotNull(context);
        if (appColorCustomizationPrefs.hasColor(context, AppColorCustomizationCatalog.CATEGORY_ACTION_ACTIVE_BG) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.CATEGORY_ACTION_INACTIVE_BG) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.CATEGORY_ACTION_TEXT)) {
            int iCategoryActionActiveBackground = AppColors.INSTANCE.categoryActionActiveBackground(context);
            int iCategoryActionInactiveBackground = AppColors.INSTANCE.categoryActionInactiveBackground(context);
            int iCategoryActionText = AppColors.INSTANCE.categoryActionText(context);
            if (!isActive) {
                iCategoryActionActiveBackground = iCategoryActionInactiveBackground;
            }
            view.setBackgroundTintList(ColorStateList.valueOf(iCategoryActionActiveBackground));
            if (view instanceof TextView) {
                ((TextView) view).setTextColor(iCategoryActionText);
            }
            if (view instanceof ImageView) {
                ((ImageView) view).setImageTintList(ColorStateList.valueOf(iCategoryActionText));
            }
            if (view instanceof MaterialButton) {
                ((MaterialButton) view).setIconTint(ColorStateList.valueOf(iCategoryActionText));
                return;
            }
            return;
        }
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iAccent = appColors.accent(contextRequireContext);
        AppColors appColors2 = AppColors.INSTANCE;
        Context contextRequireContext2 = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext2, "requireContext(...)");
        int iSurface = appColors2.surface(contextRequireContext2);
        if (!isActive) {
            iAccent = iSurface;
        }
        view.setBackgroundTintList(ColorStateList.valueOf(iAccent));
    }

    private final void updateFilterButtonStyles() {
        updateViewStyle(getBinding().btnFilterMovies, Intrinsics.areEqual(this.currentFilterType, "movie"));
        updateViewStyle(getBinding().btnFilterSeries, Intrinsics.areEqual(this.currentFilterType, "series"));
    }

    private final void setupScrollMenuBehavior() {
        getBinding().vodRecyclerView.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.gunes.tv.VodListFragment.setupScrollMenuBehavior.1
            @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
            public void onScrolled(RecyclerView recyclerView, int dx, int dy) {
                Intrinsics.checkNotNullParameter(recyclerView, "recyclerView");
                super.onScrolled(recyclerView, dx, dy);
                if (dy <= 10 || !VodListFragment.this.isMenuVisible) {
                    if (dy < -10 && !VodListFragment.this.isMenuVisible) {
                        VodListFragment.this.showMenu();
                    }
                } else {
                    VodListFragment.this.hideMenu();
                }
                if (recyclerView.canScrollVertically(-1)) {
                    return;
                }
                VodListFragment.this.showMenu();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void hideMenu() {
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        ViewPropertyAnimator viewPropertyAnimatorAlpha;
        ViewPropertyAnimator interpolator;
        ViewPropertyAnimator duration;
        HorizontalScrollView horizontalScrollView = getBinding().chipsContainer;
        if (horizontalScrollView != null && (viewPropertyAnimatorAnimate = horizontalScrollView.animate()) != null) {
            HorizontalScrollView horizontalScrollView2 = getBinding().chipsContainer;
            Intrinsics.checkNotNull(horizontalScrollView2);
            ViewPropertyAnimator viewPropertyAnimatorTranslationY = viewPropertyAnimatorAnimate.translationY(-horizontalScrollView2.getHeight());
            if (viewPropertyAnimatorTranslationY != null && (viewPropertyAnimatorAlpha = viewPropertyAnimatorTranslationY.alpha(0.0f)) != null && (interpolator = viewPropertyAnimatorAlpha.setInterpolator(new DecelerateInterpolator())) != null && (duration = interpolator.setDuration(300L)) != null) {
                duration.start();
            }
        }
        this.isMenuVisible = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showMenu() {
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        ViewPropertyAnimator viewPropertyAnimatorTranslationY;
        ViewPropertyAnimator viewPropertyAnimatorAlpha;
        ViewPropertyAnimator interpolator;
        ViewPropertyAnimator duration;
        HorizontalScrollView horizontalScrollView = getBinding().chipsContainer;
        if (horizontalScrollView != null && (viewPropertyAnimatorAnimate = horizontalScrollView.animate()) != null && (viewPropertyAnimatorTranslationY = viewPropertyAnimatorAnimate.translationY(0.0f)) != null && (viewPropertyAnimatorAlpha = viewPropertyAnimatorTranslationY.alpha(1.0f)) != null && (interpolator = viewPropertyAnimatorAlpha.setInterpolator(new DecelerateInterpolator())) != null && (duration = interpolator.setDuration(300L)) != null) {
            duration.start();
        }
        this.isMenuVisible = true;
    }

    private final void setupRecyclerViews() {
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        VodCategoryAdapter vodCategoryAdapter = null;
        this.vodCategoryAdapter = new VodCategoryAdapter(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), this.categoryScrollStates, new C07221(null), new Function2() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda22
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return VodListFragment.setupRecyclerViews$lambda$0(this.f$0, (String) obj, (List) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda33
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodListFragment.setupRecyclerViews$lambda$1(this.f$0, (VodListSummary) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda39
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodListFragment.setupRecyclerViews$lambda$2(this.f$0, (String) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda40
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodListFragment.setupRecyclerViews$lambda$3(this.f$0, (String) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda41
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodListFragment.setupRecyclerViews$lambda$4(this.f$0, (VodListSummary) obj);
            }
        });
        this.vodGridAdapter = new VodGridAdapter(new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda42
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodListFragment.setupRecyclerViews$lambda$5(this.f$0, (VodListSummary) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda43
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodListFragment.setupRecyclerViews$lambda$6(this.f$0, (VodListSummary) obj);
            }
        });
        getBinding().vodRecyclerView.setLayoutManager(new LinearLayoutManager(getContext()));
        RecyclerView recyclerView = getBinding().vodRecyclerView;
        VodCategoryAdapter vodCategoryAdapter2 = this.vodCategoryAdapter;
        if (vodCategoryAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
        } else {
            vodCategoryAdapter = vodCategoryAdapter2;
        }
        recyclerView.setAdapter(vodCategoryAdapter);
        getBinding().vodRecyclerView.setHasFixedSize(true);
        getBinding().vodRecyclerView.setItemViewCacheSize(10);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$setupRecyclerViews$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VodListSummary;", "categoryName", ""}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment$setupRecyclerViews$1", f = "VodListFragment.kt", i = {0}, l = {360}, m = "invokeSuspend", n = {"categoryName"}, s = {"L$0"}, v = 1)
    static final class C07221 extends SuspendLambda implements Function2<String, Continuation<? super List<? extends VodListSummary>>, Object> {
        /* synthetic */ Object L$0;
        int label;

        C07221(Continuation<? super C07221> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C07221 c07221 = VodListFragment.this.new C07221(continuation);
            c07221.L$0 = obj;
            return c07221;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(String str, Continuation<? super List<? extends VodListSummary>> continuation) {
            return invoke2(str, (Continuation<? super List<VodListSummary>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(String str, Continuation<? super List<VodListSummary>> continuation) {
            return ((C07221) create(str, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String str = (String) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                return obj;
            }
            ResultKt.throwOnFailure(obj);
            this.L$0 = SpillingKt.nullOutSpilledVariable(str);
            this.label = 1;
            Object objFetchItemsForCategoryPreview = VodListFragment.this.fetchItemsForCategoryPreview(str, 60, this);
            return objFetchItemsForCategoryPreview == coroutine_suspended ? coroutine_suspended : objFetchItemsForCategoryPreview;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerViews$lambda$0(VodListFragment vodListFragment, String cacheKey, List items) {
        Intrinsics.checkNotNullParameter(cacheKey, "cacheKey");
        Intrinsics.checkNotNullParameter(items, "items");
        vodListFragment.categoryDataCache.put(cacheKey, items);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerViews$lambda$1(VodListFragment vodListFragment, VodListSummary vodItem) {
        Intrinsics.checkNotNullParameter(vodItem, "vodItem");
        vodListFragment.navigateToDetail(vodItem);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerViews$lambda$2(final VodListFragment vodListFragment, final String categoryName) {
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        if (vodListFragment.getPrefsManager().isHidden(categoryName, vodListFragment.sourceId, vodListFragment.currentFilterType)) {
            HiddenCategoryPinManagerKt.requireHiddenCategoryPinAccess(vodListFragment, new Function0() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda7
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return VodListFragment.setupRecyclerViews$lambda$2$0(this.f$0, categoryName);
                }
            });
        } else {
            vodListFragment.selectCategoryAndLoad(categoryName);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerViews$lambda$2$0(VodListFragment vodListFragment, String str) {
        vodListFragment.authorizedHiddenCategoryName = str;
        vodListFragment.selectCategoryAndLoad(str);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerViews$lambda$3(final VodListFragment vodListFragment, final String categoryName) {
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        HiddenCategoryPinManagerKt.requireHiddenCategoryPinAccess(vodListFragment, new Function0() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return VodListFragment.setupRecyclerViews$lambda$3$0(this.f$0, categoryName);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerViews$lambda$3$0(VodListFragment vodListFragment, String str) {
        String string;
        if (vodListFragment.getPrefsManager().toggleHidden(str, vodListFragment.sourceId, vodListFragment.currentFilterType)) {
            string = vodListFragment.getString(R.string.toast_category_hidden_format, str);
        } else {
            string = vodListFragment.getString(R.string.toast_category_shown_format, str);
        }
        Intrinsics.checkNotNull(string);
        Toast.makeText(vodListFragment.requireContext(), string, 0).show();
        VodCategoryAdapter vodCategoryAdapter = vodListFragment.vodCategoryAdapter;
        VodCategoryAdapter vodCategoryAdapter2 = null;
        if (vodCategoryAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
            vodCategoryAdapter = null;
        }
        vodCategoryAdapter.setHiddenCategories(vodListFragment.getPrefsManager().getHiddenCategories(vodListFragment.sourceId, vodListFragment.currentFilterType));
        VodCategoryAdapter vodCategoryAdapter3 = vodListFragment.vodCategoryAdapter;
        if (vodCategoryAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
        } else {
            vodCategoryAdapter2 = vodCategoryAdapter3;
        }
        vodCategoryAdapter2.notifyDataSetChanged();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerViews$lambda$4(VodListFragment vodListFragment, VodListSummary vodItem) {
        Intrinsics.checkNotNullParameter(vodItem, "vodItem");
        vodListFragment.handleVodLongClick(vodItem);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerViews$lambda$5(VodListFragment vodListFragment, VodListSummary vodItem) {
        Intrinsics.checkNotNullParameter(vodItem, "vodItem");
        vodListFragment.navigateToDetail(vodItem);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerViews$lambda$6(VodListFragment vodListFragment, VodListSummary vodItem) {
        Intrinsics.checkNotNullParameter(vodItem, "vodItem");
        vodListFragment.handleVodLongClick(vodItem);
        return Unit.INSTANCE;
    }

    private final void selectCategoryAndLoad(final String categoryName) {
        if (!Intrinsics.areEqual(categoryName, this.authorizedHiddenCategoryName)) {
            this.authorizedHiddenCategoryName = null;
        }
        if (getPrefsManager().isHidden(categoryName, this.sourceId, this.currentFilterType) && !Intrinsics.areEqual(this.authorizedHiddenCategoryName, categoryName)) {
            HiddenCategoryPinManagerKt.requireHiddenCategoryPinAccess(this, new Function0() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda23
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return VodListFragment.selectCategoryAndLoad$lambda$0(this.f$0, categoryName);
                }
            });
            return;
        }
        this.selectedCategoryName = categoryName;
        Button button = getBinding().btnFilterCategory;
        if (button != null) {
            button.setText(categoryName);
        }
        updateViewStyle(getBinding().btnFilterCategory, true);
        loadGridContent(categoryName);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit selectCategoryAndLoad$lambda$0(VodListFragment vodListFragment, String str) {
        vodListFragment.authorizedHiddenCategoryName = str;
        vodListFragment.selectCategoryAndLoad(str);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String buildCategoryCacheKey(String categoryName) {
        String str = this.selectedPlatformName;
        if (str == null) {
            str = "__all_platforms";
        }
        return this.sourceId + "_" + this.currentFilterType + "_" + this.currentSortOrder + "_" + str + "_" + this.categoryContentGeneration + "_" + categoryName;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:129:0x028f  */
    /* JADX WARN: Code duplicated, block: B:72:0x0191  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:103:0x0232, code lost:
    
        if (r15 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:117:0x0274, code lost:
    
        if (r15 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:130:0x02ad, code lost:
    
        if (r15 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:141:0x02de, code lost:
    
        if (r15 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x0136, code lost:
    
        if (r15 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:60:0x0173, code lost:
    
        if (r15 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:73:0x01b0, code lost:
    
        if (r15 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:84:0x01e4, code lost:
    
        if (r15 == r0) goto L142;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object fetchItemsForCategoryPreview(java.lang.String r13, int r14, kotlin.coroutines.Continuation<? super java.util.List<com.gunes.tv.VodListSummary>> r15) {
        /*
            Method dump skipped, instruction units count: 770
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodListFragment.fetchItemsForCategoryPreview(java.lang.String, int, kotlin.coroutines.Continuation):java.lang.Object");
    }

    static /* synthetic */ Object fetchItemsForCategoryPreview$default(VodListFragment vodListFragment, String str, int i, Continuation continuation, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 60;
        }
        return vodListFragment.fetchItemsForCategoryPreview(str, i, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:127:0x0256 A[PHI: r4 r7
      0x0256: PHI (r4v2 java.lang.String) = (r4v1 java.lang.String), (r4v3 java.lang.String), (r4v6 java.lang.String) binds: [B:126:0x0254, B:112:0x021c, B:96:0x01d6] A[DONT_GENERATE, DONT_INLINE]
      0x0256: PHI (r7v2 int) = (r7v1 int), (r7v4 int), (r7v6 int) binds: [B:126:0x0254, B:112:0x021c, B:96:0x01d6] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:129:0x025c  */
    /* JADX WARN: Code duplicated, block: B:70:0x016a  */
    /* JADX WARN: Code duplicated, block: B:72:0x0170  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:103:0x0205, code lost:
    
        if (r14 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:117:0x0240, code lost:
    
        if (r14 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:130:0x0278, code lost:
    
        if (r14 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:141:0x02a7, code lost:
    
        if (r14 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x011f, code lost:
    
        if (r14 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:60:0x0155, code lost:
    
        if (r14 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:73:0x018b, code lost:
    
        if (r14 == r0) goto L142;
     */
    /* JADX WARN: Code restructure failed: missing block: B:84:0x01bb, code lost:
    
        if (r14 == r0) goto L142;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object fetchItemsForCategory(java.lang.String r13, kotlin.coroutines.Continuation<? super java.util.List<com.gunes.tv.VodListSummary>> r14) {
        /*
            Method dump skipped, instruction units count: 716
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodListFragment.fetchItemsForCategory(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    private final void navigateToDetail(VodListSummary vodItem) {
        this.pendingFocusStreamId = vodItem.getStreamId();
        this.pendingFocusCategoryName = this.selectedCategoryName;
        this.pendingFocusRetryCount = 0;
        this.isPendingFocusRestoreScheduled = false;
        this.shouldRestoreFocusOnReturn = true;
        saveScrollPosition();
        getParentFragmentManager().beginTransaction().hide(this).add(R.id.main_content, VodDetailFragment.INSTANCE.newInstance(vodItem.getSourceId(), vodItem.getStreamId())).addToBackStack(null).commit();
    }

    private final void handleVodLongClick(final VodListSummary item) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        new AlertDialog.Builder(context).setTitle(item.getName()).setMessage(R.string.dialog_watchlist_add_action_pin).setNegativeButton(R.string.common_add, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda28
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.addToWatchlist(item);
            }
        }).setPositiveButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$addToWatchlist$1, reason: invalid class name */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment$addToWatchlist$1", f = "VodListFragment.kt", i = {0, 1, 1, 2, 2, 3, 3}, l = {521, 523, 528, 537}, m = "invokeSuspend", n = {"vodDao", "vodDao", "alreadyExists", "vodDao", "alreadyExists", "vodDao", "alreadyExists"}, s = {"L$0", "L$0", "Z$0", "L$0", "Z$0", "L$0", "Z$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ VodListSummary $item;
        Object L$0;
        boolean Z$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(VodListSummary vodListSummary, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$item = vodListSummary;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodListFragment.this.new AnonymousClass1(this.$item, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:30:0x00ac, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodListFragment.AnonymousClass1.C01801(r19.this$0, r19.$item, null), r19) == r1) goto L40;
         */
        /* JADX WARN: Code restructure failed: missing block: B:39:0x0114, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodListFragment.AnonymousClass1.AnonymousClass2(r19.this$0, r19.$item, null), r19) == r1) goto L40;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r20) {
            /*
                Method dump skipped, instruction units count: 285
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodListFragment.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$addToWatchlist$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodListFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodListFragment$addToWatchlist$1$1", f = "VodListFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01801 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ VodListSummary $item;
            int label;
            final /* synthetic */ VodListFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01801(VodListFragment vodListFragment, VodListSummary vodListSummary, Continuation<? super C01801> continuation) {
                super(2, continuation);
                this.this$0 = vodListFragment;
                this.$item = vodListSummary;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01801(this.this$0, this.$item, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01801) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_watchlist_already_exists_format, this.$item.getName()), 0).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$addToWatchlist$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: VodListFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodListFragment$addToWatchlist$1$2", f = "VodListFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ VodListSummary $item;
            int label;
            final /* synthetic */ VodListFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(VodListFragment vodListFragment, VodListSummary vodListSummary, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = vodListFragment;
                this.$item = vodListSummary;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$item, continuation);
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
                Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_watchlist_added_format, this.$item.getName()), 0).show();
                FragmentActivity activity = this.this$0.getActivity();
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity != null) {
                    MainActivityDrawerKt.refreshDrawerContent$default(mainActivity, null, 1, null);
                    MainActivityTvHomeKt.refreshWatchlistChannel(mainActivity);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void addToWatchlist(VodListSummary item) {
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getIO(), null, new AnonymousClass1(item, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<String> cleanCategoryNames(List<String> rawCategories) {
        ArrayList arrayListListOf;
        String string = getString(R.string.vod_category_other);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        ArrayList arrayList = new ArrayList();
        for (String str : rawCategories) {
            String string2 = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
            if (string2 == null) {
                string2 = "";
            }
            String str2 = string2;
            if (StringsKt.isBlank(str2) || Intrinsics.areEqual(string2, "Diğer") || Intrinsics.areEqual(string2, "DiÄŸer")) {
                arrayListListOf = CollectionsKt.listOf(string);
            } else {
                List listSplit$default = StringsKt.split$default((CharSequence) str2, new String[]{","}, false, 0, 6, (Object) null);
                ArrayList arrayList2 = new ArrayList();
                Iterator it = listSplit$default.iterator();
                while (it.hasNext()) {
                    String string3 = StringsKt.trim((CharSequence) it.next()).toString();
                    if (string3.length() <= 0) {
                        string3 = null;
                    }
                    if (string3 != null) {
                        arrayList2.add(string3);
                    }
                }
                arrayListListOf = arrayList2;
            }
            CollectionsKt.addAll(arrayList, arrayListListOf);
        }
        List listSortedWith = CollectionsKt.sortedWith(CollectionsKt.distinct(arrayList), StringsKt.getCASE_INSENSITIVE_ORDER(StringCompanionObject.INSTANCE));
        final List listListOf = CollectionsKt.listOf((Object[]) new String[]{"Yeni Bölümler", "Yeni Eklenen", "Yeni Eklenenler"});
        ArrayList arrayList3 = new ArrayList();
        ArrayList arrayList4 = new ArrayList();
        for (Object obj : listSortedWith) {
            String str3 = (String) obj;
            List list = listListOf;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator it2 = list.iterator();
                while (true) {
                    if (it2.hasNext()) {
                        if (StringsKt.equals((String) it2.next(), str3, true)) {
                            arrayList3.add(obj);
                            break;
                        }
                    }
                }
            }
            arrayList4.add(obj);
        }
        Pair pair = new Pair(arrayList3, arrayList4);
        return CollectionsKt.plus((Collection) CollectionsKt.sortedWith((List) pair.component1(), new Comparator() { // from class: com.gunes.tv.VodListFragment$cleanCategoryNames$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int i;
                String str4 = (String) t;
                Iterator it3 = listListOf.iterator();
                int i2 = 0;
                int i3 = 0;
                while (true) {
                    i = -1;
                    if (!it3.hasNext()) {
                        i3 = -1;
                        break;
                    }
                    if (StringsKt.equals((String) it3.next(), str4, true)) {
                        break;
                    }
                    i3++;
                }
                Integer numValueOf = Integer.valueOf(i3);
                String str5 = (String) t2;
                Iterator it4 = listListOf.iterator();
                while (it4.hasNext()) {
                    if (StringsKt.equals((String) it4.next(), str5, true)) {
                        i = i2;
                        break;
                    }
                    i2++;
                }
                return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(i));
            }
        }), (Iterable) pair.component2());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<String> cleanPlatformNames(List<String> rawPlatforms) {
        String string;
        ArrayList arrayList = new ArrayList();
        for (String str : rawPlatforms) {
            String str2 = null;
            if (str != null && (string = StringsKt.trim((CharSequence) str).toString()) != null && string.length() > 0) {
                str2 = string;
            }
            if (str2 != null) {
                arrayList.add(str2);
            }
        }
        return CollectionsKt.sortedWith(CollectionsKt.distinct(arrayList), StringsKt.getCASE_INSENSITIVE_ORDER(StringCompanionObject.INSTANCE));
    }

    private final boolean isShowAllSelection(String value) {
        return Intrinsics.areEqual(value, getString(R.string.ui_show_all)) || Intrinsics.areEqual(value, "Tümünü Göster") || Intrinsics.areEqual(value, "TÃ¼mÃ¼nÃ¼ GÃ¶ster");
    }

    private final String platformPreferenceKey() {
        return this.currentFilterType + "_platform";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void observeCategories() {
        if (this.sourceId != -1 && this.selectedCategoryName == null) {
            Job job = this.dataJob;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            if (!this.isDataLoaded) {
                LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
                Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
                BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C07181(null), 3, null);
            }
            RecyclerView.Adapter adapter = getBinding().vodRecyclerView.getAdapter();
            VodCategoryAdapter vodCategoryAdapter = this.vodCategoryAdapter;
            if (vodCategoryAdapter == null) {
                Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
                vodCategoryAdapter = null;
            }
            if (!Intrinsics.areEqual(adapter, vodCategoryAdapter)) {
                getBinding().vodRecyclerView.setLayoutManager(new LinearLayoutManager(getContext()));
                RecyclerView recyclerView = getBinding().vodRecyclerView;
                VodCategoryAdapter vodCategoryAdapter2 = this.vodCategoryAdapter;
                if (vodCategoryAdapter2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
                    vodCategoryAdapter2 = null;
                }
                recyclerView.setAdapter(vodCategoryAdapter2);
            }
            LifecycleOwner viewLifecycleOwner2 = getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner2, "getViewLifecycleOwner(...)");
            this.dataJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner2), null, null, new AnonymousClass2(null), 3, null);
            if (this.isDataLoaded) {
                return;
            }
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda14
                @Override // java.lang.Runnable
                public final void run() {
                    VodListFragment.observeCategories$lambda$0(this.f$0);
                }
            }, 8000L);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$observeCategories$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment$observeCategories$1", f = "VodListFragment.kt", i = {}, l = {595}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07181 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C07181(Continuation<? super C07181> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodListFragment.this.new C07181(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07181) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:16:0x003f  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            int iIntValue;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                VodDao vodDao = VodListFragment.this.getVodDao();
                if (vodDao != null) {
                    this.label = 1;
                    obj = vodDao.getItemCountForSource(VodListFragment.this.sourceId, this);
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    iIntValue = 0;
                }
                if (!(iIntValue > 0) && !VodListFragment.this.isDataLoaded && VodListFragment.this._binding != null) {
                    VodListFragment.this.showLoading(true);
                }
                return Unit.INSTANCE;
            }
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            iIntValue = ((Number) obj).intValue();
            if (!(iIntValue > 0)) {
                VodListFragment.this.showLoading(true);
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$observeCategories$2, reason: invalid class name */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment$observeCategories$2", f = "VodListFragment.kt", i = {}, l = {TypedValues.MotionType.TYPE_DRAW_PATH}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodListFragment.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$observeCategories$2$1, reason: invalid class name */
        /* JADX INFO: compiled from: VodListFragment.kt */
        @Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u0003H\n"}, d2 = {"<anonymous>", "", "categories", "", ""}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodListFragment$observeCategories$2$1", f = "VodListFragment.kt", i = {0, 0}, l = {641}, m = "invokeSuspend", n = {"categories", "cleanCategories"}, s = {"L$0", "L$1"}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<List<? extends String>, Continuation<? super Unit>, Object> {
            /* synthetic */ Object L$0;
            Object L$1;
            int label;
            final /* synthetic */ VodListFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(VodListFragment vodListFragment, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$0 = vodListFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, continuation);
                anonymousClass1.L$0 = obj;
                return anonymousClass1;
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ Object invoke(List<? extends String> list, Continuation<? super Unit> continuation) {
                return invoke2((List<String>) list, continuation);
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final Object invoke2(List<String> list, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(list, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX WARN: Code duplicated, block: B:41:0x0127  */
            /* JADX WARN: Code duplicated, block: B:43:0x012f  */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                VodCategoryAdapter vodCategoryAdapter;
                List list = (List) this.L$0;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i = this.label;
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.this$0._binding == null) {
                        return Unit.INSTANCE;
                    }
                    List<String> listCleanCategoryNames = this.this$0.cleanCategoryNames(list);
                    VodCategoryAdapter vodCategoryAdapter2 = null;
                    if (!listCleanCategoryNames.isEmpty()) {
                        this.this$0.showLoading(false);
                        this.this$0.showError(false);
                        this.this$0.isDataLoaded = true;
                        List<String> listSortCategories = this.this$0.getPrefsManager().sortCategories(listCleanCategoryNames, this.this$0.sourceId, this.this$0.currentFilterType);
                        VodListFragment vodListFragment = this.this$0;
                        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortCategories, 10));
                        for (String str : listSortCategories) {
                            String strBuildCategoryCacheKey = vodListFragment.buildCategoryCacheKey(str);
                            List listEmptyList = (List) vodListFragment.categoryDataCache.get(strBuildCategoryCacheKey);
                            if (listEmptyList == null) {
                                listEmptyList = CollectionsKt.emptyList();
                            }
                            arrayList.add(new VodCategory(str, vodListFragment.currentFilterType, strBuildCategoryCacheKey, listEmptyList));
                        }
                        ArrayList arrayList2 = arrayList;
                        VodCategoryAdapter vodCategoryAdapter3 = this.this$0.vodCategoryAdapter;
                        if (vodCategoryAdapter3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
                            vodCategoryAdapter3 = null;
                        }
                        vodCategoryAdapter3.setHiddenCategories(this.this$0.getPrefsManager().getHiddenCategories(this.this$0.sourceId, this.this$0.currentFilterType));
                        VodCategoryAdapter vodCategoryAdapter4 = this.this$0.vodCategoryAdapter;
                        if (vodCategoryAdapter4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
                            vodCategoryAdapter4 = null;
                        }
                        vodCategoryAdapter4.setProgressMap(this.this$0.progressMap);
                        final boolean z = !this.this$0.isBackgroundRefreshing;
                        VodCategoryAdapter vodCategoryAdapter5 = this.this$0.vodCategoryAdapter;
                        if (vodCategoryAdapter5 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
                        } else {
                            vodCategoryAdapter2 = vodCategoryAdapter5;
                        }
                        final VodListFragment vodListFragment2 = this.this$0;
                        vodCategoryAdapter2.submitList(arrayList2, new Runnable() { // from class: com.gunes.tv.VodListFragment$observeCategories$2$1$$ExternalSyntheticLambda0
                            @Override // java.lang.Runnable
                            public final void run() {
                                VodListFragment.AnonymousClass2.AnonymousClass1.invokeSuspend$lambda$1(vodListFragment2, z);
                            }
                        });
                    } else {
                        if (!this.this$0.isBackgroundRefreshing || !this.this$0.isDataLoaded) {
                            vodCategoryAdapter = this.this$0.vodCategoryAdapter;
                            if (vodCategoryAdapter == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
                                vodCategoryAdapter = null;
                            }
                            vodCategoryAdapter.submitList(CollectionsKt.emptyList());
                        } else {
                            VodCategoryAdapter vodCategoryAdapter6 = this.this$0.vodCategoryAdapter;
                            if (vodCategoryAdapter6 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
                                vodCategoryAdapter6 = null;
                            }
                            if (vodCategoryAdapter6.getItemCount() <= 0) {
                                vodCategoryAdapter = this.this$0.vodCategoryAdapter;
                                if (vodCategoryAdapter == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
                                    vodCategoryAdapter = null;
                                }
                                vodCategoryAdapter.submitList(CollectionsKt.emptyList());
                            }
                        }
                        if (Intrinsics.areEqual(this.this$0.currentFilterType, "movie") && this.this$0.selectedCategoryName == null) {
                            this.L$0 = SpillingKt.nullOutSpilledVariable(list);
                            this.L$1 = SpillingKt.nullOutSpilledVariable(listCleanCategoryNames);
                            this.label = 1;
                            obj = BuildersKt.withContext(Dispatchers.getIO(), new VodListFragment$observeCategories$2$1$counts$1(this.this$0, null), this);
                            if (obj == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                    }
                    return Unit.INSTANCE;
                }
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                VodTypeCounts vodTypeCounts = (VodTypeCounts) obj;
                if (vodTypeCounts != null && vodTypeCounts.getMovieCount() == 0 && vodTypeCounts.getSeriesCount() > 0) {
                    this.this$0.changeFilter("series");
                    return Unit.INSTANCE;
                }
                return Unit.INSTANCE;
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void invokeSuspend$lambda$1(VodListFragment vodListFragment, boolean z) {
                vodListFragment.restoreScrollPosition();
                if (z) {
                    vodListFragment.forceRefreshProgress("observeCategories");
                }
            }
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Flow<List<String>> distinctCategories;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                VodDao vodDao = VodListFragment.this.getVodDao();
                if (vodDao != null && (distinctCategories = vodDao.getDistinctCategories(VodListFragment.this.sourceId, VodListFragment.this.currentFilterType, VodListFragment.this.selectedPlatformName)) != null) {
                    this.label = 1;
                    if (FlowKt.collectLatest(distinctCategories, new AnonymousClass1(VodListFragment.this, null), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void observeCategories$lambda$0(VodListFragment vodListFragment) {
        if (vodListFragment._binding == null || vodListFragment.isBackgroundRefreshing || vodListFragment.isDataLoaded) {
            return;
        }
        VodCategoryAdapter vodCategoryAdapter = vodListFragment.vodCategoryAdapter;
        if (vodCategoryAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
            vodCategoryAdapter = null;
        }
        if (vodCategoryAdapter.getItemCount() == 0 && vodListFragment.selectedCategoryName == null) {
            vodListFragment.showLoading(false);
            vodListFragment.showError(true);
        }
    }

    private final void setupCategoryButton() {
        updateViewStyle(getBinding().btnFilterCategory, this.selectedCategoryName != null);
        Button button = getBinding().btnFilterCategory;
        if (button != null) {
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda32
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    VodListFragment.setupCategoryButton$lambda$0(this.f$0, view);
                }
            });
        }
        Button button2 = getBinding().btnFilterCategory;
        if (button2 != null) {
            button2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda34
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    VodListFragment.setupCategoryButton$lambda$1(this.f$0, view, z);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupCategoryButton$lambda$0(VodListFragment vodListFragment, View view) {
        LifecycleOwner viewLifecycleOwner = vodListFragment.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new VodListFragment$setupCategoryButton$1$1(vodListFragment, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupCategoryButton$lambda$1(VodListFragment vodListFragment, View view, boolean z) {
        if (vodListFragment.selectedCategoryName == null) {
            vodListFragment.updateViewStyle(view, z);
        } else {
            vodListFragment.updateViewStyle(view, true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showCategorySelectionDialog(List<String> categories) {
        if (categories.isEmpty()) {
            Toast.makeText(getContext(), getString(R.string.toast_category_not_found), 0).show();
            return;
        }
        String string = getString(R.string.ui_show_all);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        ArrayList arrayList = new ArrayList();
        for (Object obj : categories) {
            if (!isShowAllSelection((String) obj)) {
                arrayList.add(obj);
            }
        }
        List mutableList = CollectionsKt.toMutableList((Collection) getPrefsManager().sortCategories(arrayList, this.sourceId, this.currentFilterType));
        mutableList.add(0, string);
        View viewInflate = LayoutInflater.from(requireContext()).inflate(R.layout.dialog_category_sort, (ViewGroup) null);
        final RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(R.id.recycler_categories);
        Button button = (Button) viewInflate.findViewById(R.id.btn_close_dialog);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(requireContext()).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        final ItemTouchHelper itemTouchHelper = new ItemTouchHelper(new ItemTouchHelper.SimpleCallback() { // from class: com.gunes.tv.VodListFragment$showCategorySelectionDialog$touchHelper$1
            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean isLongPressDragEnabled() {
                return false;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSwiped(RecyclerView.ViewHolder viewHolder, int direction) {
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean onMove(RecyclerView rv, RecyclerView.ViewHolder viewHolder, RecyclerView.ViewHolder target) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
                Intrinsics.checkNotNullParameter(target, "target");
                RecyclerView.Adapter adapter = rv.getAdapter();
                CategorySortAdapter categorySortAdapter = adapter instanceof CategorySortAdapter ? (CategorySortAdapter) adapter : null;
                if (categorySortAdapter != null) {
                    return categorySortAdapter.onItemMove(viewHolder.getBindingAdapterPosition(), target.getBindingAdapterPosition());
                }
                return false;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void clearView(RecyclerView rv, RecyclerView.ViewHolder viewHolder) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
                super.clearView(rv, viewHolder);
                RecyclerView.Adapter adapter = rv.getAdapter();
                CategorySortAdapter categorySortAdapter = adapter instanceof CategorySortAdapter ? (CategorySortAdapter) adapter : null;
                if (categorySortAdapter != null) {
                    categorySortAdapter.stopSelection();
                }
            }
        });
        CategorySortAdapter categorySortAdapter = new CategorySortAdapter(mutableList, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda8
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return VodListFragment.showCategorySelectionDialog$lambda$1(this.f$0, alertDialogCreate, (String) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return VodListFragment.showCategorySelectionDialog$lambda$2(this.f$0, (List) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return VodListFragment.showCategorySelectionDialog$lambda$3(itemTouchHelper, (RecyclerView.ViewHolder) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return VodListFragment.showCategorySelectionDialog$lambda$4(recyclerView, ((Integer) obj2).intValue());
            }
        });
        recyclerView.setLayoutManager(new LinearLayoutManager(getContext()));
        recyclerView.setAdapter(categorySortAdapter);
        recyclerView.setItemAnimator(null);
        itemTouchHelper.attachToRecyclerView(recyclerView);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$1(VodListFragment vodListFragment, AlertDialog alertDialog, String selected) {
        Intrinsics.checkNotNullParameter(selected, "selected");
        if (vodListFragment.isShowAllSelection(selected)) {
            vodListFragment.clearCategorySelection();
        } else {
            vodListFragment.selectCategoryAndLoad(selected);
        }
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$2(VodListFragment vodListFragment, List newList) {
        Intrinsics.checkNotNullParameter(newList, "newList");
        ArrayList arrayList = new ArrayList();
        for (Object obj : newList) {
            if (!vodListFragment.isShowAllSelection((String) obj)) {
                arrayList.add(obj);
            }
        }
        vodListFragment.getPrefsManager().saveCategoryOrder(arrayList, vodListFragment.sourceId, vodListFragment.currentFilterType);
        if (vodListFragment.selectedCategoryName == null) {
            vodListFragment.observeCategories();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$3(ItemTouchHelper itemTouchHelper, RecyclerView.ViewHolder viewHolder) {
        Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
        itemTouchHelper.startDrag(viewHolder);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$4(final RecyclerView recyclerView, final int i) {
        recyclerView.scrollToPosition(i);
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                VodListFragment.showCategorySelectionDialog$lambda$4$0(recyclerView, i);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showCategorySelectionDialog$lambda$4$0(RecyclerView recyclerView, int i) {
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showPlatformSelectionDialog(List<String> platforms) {
        if (platforms.isEmpty()) {
            Toast.makeText(getContext(), getString(R.string.toast_platform_not_found), 0).show();
            return;
        }
        String string = getString(R.string.ui_show_all);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        ArrayList arrayList = new ArrayList();
        for (Object obj : platforms) {
            if (!isShowAllSelection((String) obj)) {
                arrayList.add(obj);
            }
        }
        List mutableList = CollectionsKt.toMutableList((Collection) getPrefsManager().sortCategories(arrayList, this.sourceId, platformPreferenceKey()));
        mutableList.add(0, string);
        View viewInflate = LayoutInflater.from(requireContext()).inflate(R.layout.dialog_category_sort, (ViewGroup) null);
        final RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(R.id.recycler_categories);
        Button button = (Button) viewInflate.findViewById(R.id.btn_close_dialog);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(requireContext()).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        final ItemTouchHelper itemTouchHelper = new ItemTouchHelper(new ItemTouchHelper.SimpleCallback() { // from class: com.gunes.tv.VodListFragment$showPlatformSelectionDialog$touchHelper$1
            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean isLongPressDragEnabled() {
                return false;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSwiped(RecyclerView.ViewHolder viewHolder, int direction) {
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean onMove(RecyclerView rv, RecyclerView.ViewHolder viewHolder, RecyclerView.ViewHolder target) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
                Intrinsics.checkNotNullParameter(target, "target");
                RecyclerView.Adapter adapter = rv.getAdapter();
                CategorySortAdapter categorySortAdapter = adapter instanceof CategorySortAdapter ? (CategorySortAdapter) adapter : null;
                if (categorySortAdapter != null) {
                    return categorySortAdapter.onItemMove(viewHolder.getBindingAdapterPosition(), target.getBindingAdapterPosition());
                }
                return false;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void clearView(RecyclerView rv, RecyclerView.ViewHolder viewHolder) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
                super.clearView(rv, viewHolder);
                RecyclerView.Adapter adapter = rv.getAdapter();
                CategorySortAdapter categorySortAdapter = adapter instanceof CategorySortAdapter ? (CategorySortAdapter) adapter : null;
                if (categorySortAdapter != null) {
                    categorySortAdapter.stopSelection();
                }
            }
        });
        CategorySortAdapter categorySortAdapter = new CategorySortAdapter(mutableList, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return VodListFragment.showPlatformSelectionDialog$lambda$1(this.f$0, alertDialogCreate, (String) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda16
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return VodListFragment.showPlatformSelectionDialog$lambda$2(this.f$0, (List) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda17
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return VodListFragment.showPlatformSelectionDialog$lambda$3(itemTouchHelper, (RecyclerView.ViewHolder) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda18
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return VodListFragment.showPlatformSelectionDialog$lambda$4(recyclerView, ((Integer) obj2).intValue());
            }
        });
        recyclerView.setLayoutManager(new LinearLayoutManager(getContext()));
        recyclerView.setAdapter(categorySortAdapter);
        recyclerView.setItemAnimator(null);
        itemTouchHelper.attachToRecyclerView(recyclerView);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlatformSelectionDialog$lambda$1(VodListFragment vodListFragment, AlertDialog alertDialog, String selected) {
        Intrinsics.checkNotNullParameter(selected, "selected");
        if (vodListFragment.isShowAllSelection(selected)) {
            vodListFragment.clearPlatformSelection();
        } else {
            vodListFragment.selectPlatformAndRefresh(selected);
        }
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlatformSelectionDialog$lambda$2(VodListFragment vodListFragment, List newList) {
        Intrinsics.checkNotNullParameter(newList, "newList");
        ArrayList arrayList = new ArrayList();
        for (Object obj : newList) {
            if (!vodListFragment.isShowAllSelection((String) obj)) {
                arrayList.add(obj);
            }
        }
        vodListFragment.getPrefsManager().saveCategoryOrder(arrayList, vodListFragment.sourceId, vodListFragment.platformPreferenceKey());
        if (vodListFragment.selectedCategoryName == null) {
            vodListFragment.observeCategories();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlatformSelectionDialog$lambda$3(ItemTouchHelper itemTouchHelper, RecyclerView.ViewHolder viewHolder) {
        Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
        itemTouchHelper.startDrag(viewHolder);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showPlatformSelectionDialog$lambda$4(final RecyclerView recyclerView, final int i) {
        recyclerView.scrollToPosition(i);
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                VodListFragment.showPlatformSelectionDialog$lambda$4$0(recyclerView, i);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPlatformSelectionDialog$lambda$4$0(RecyclerView recyclerView, int i) {
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x004a  */
    /* JADX WARN: Code duplicated, block: B:52:0x0103  */
    /* JADX WARN: Code duplicated, block: B:54:0x0109  */
    /* JADX WARN: Code duplicated, block: B:55:0x0115  */
    /* JADX WARN: Code duplicated, block: B:78:0x016c  */
    /* JADX WARN: Code duplicated, block: B:80:0x0172  */
    private final void loadGridContent(String categoryName) {
        Flow<List<VodListSummary>> itemsWithNoCategoryDateDescFlow;
        VodDao vodDao;
        VodDao vodDao2;
        Job job = this.dataJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        ImageButton imageButton = getBinding().btnGridBack;
        if (imageButton != null) {
            imageButton.setVisibility(0);
        }
        int i = getResources().getConfiguration().orientation == 2 ? 5 : 3;
        if (getBinding().vodRecyclerView.getLayoutManager() instanceof GridLayoutManager) {
            RecyclerView.LayoutManager layoutManager = getBinding().vodRecyclerView.getLayoutManager();
            Intrinsics.checkNotNull(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
            if (((GridLayoutManager) layoutManager).getSpanCount() != i) {
                getBinding().vodRecyclerView.setLayoutManager(new GridLayoutManager(getContext(), i));
            }
        } else {
            getBinding().vodRecyclerView.setLayoutManager(new GridLayoutManager(getContext(), i));
        }
        RecyclerView.Adapter adapter = getBinding().vodRecyclerView.getAdapter();
        VodGridAdapter vodGridAdapter = this.vodGridAdapter;
        if (vodGridAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
            vodGridAdapter = null;
        }
        if (!Intrinsics.areEqual(adapter, vodGridAdapter)) {
            RecyclerView recyclerView = getBinding().vodRecyclerView;
            VodGridAdapter vodGridAdapter2 = this.vodGridAdapter;
            if (vodGridAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
                vodGridAdapter2 = null;
            }
            recyclerView.setAdapter(vodGridAdapter2);
        }
        String string = getString(R.string.vod_category_other);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        if (Intrinsics.areEqual(categoryName, string) || Intrinsics.areEqual(categoryName, "Diğer") || Intrinsics.areEqual(categoryName, "DiÄŸer")) {
            String str = this.currentSortOrder;
            int iHashCode = str.hashCode();
            if (iHashCode != -249338750) {
                if (iHashCode != 1233394629) {
                    if (iHashCode == 1793069664 && str.equals("date_asc")) {
                        VodDao vodDao3 = getVodDao();
                        if (vodDao3 != null) {
                            itemsWithNoCategoryDateDescFlow = vodDao3.getItemsWithNoCategoryDateAscFlow(this.sourceId, this.currentFilterType, this.selectedPlatformName);
                        } else {
                            itemsWithNoCategoryDateDescFlow = null;
                        }
                    } else {
                        vodDao = getVodDao();
                        if (vodDao != null) {
                            itemsWithNoCategoryDateDescFlow = vodDao.getItemsWithNoCategoryAscFlow(this.sourceId, this.currentFilterType, this.selectedPlatformName);
                        } else {
                            itemsWithNoCategoryDateDescFlow = null;
                        }
                    }
                } else if (str.equals("name_desc")) {
                    VodDao vodDao4 = getVodDao();
                    if (vodDao4 != null) {
                        itemsWithNoCategoryDateDescFlow = vodDao4.getItemsWithNoCategoryDescFlow(this.sourceId, this.currentFilterType, this.selectedPlatformName);
                    } else {
                        itemsWithNoCategoryDateDescFlow = null;
                    }
                } else {
                    vodDao = getVodDao();
                    if (vodDao != null) {
                        itemsWithNoCategoryDateDescFlow = vodDao.getItemsWithNoCategoryAscFlow(this.sourceId, this.currentFilterType, this.selectedPlatformName);
                    } else {
                        itemsWithNoCategoryDateDescFlow = null;
                    }
                }
            } else if (str.equals("date_desc")) {
                VodDao vodDao5 = getVodDao();
                if (vodDao5 != null) {
                    itemsWithNoCategoryDateDescFlow = vodDao5.getItemsWithNoCategoryDateDescFlow(this.sourceId, this.currentFilterType, this.selectedPlatformName);
                } else {
                    itemsWithNoCategoryDateDescFlow = null;
                }
            } else {
                vodDao = getVodDao();
                if (vodDao != null) {
                    itemsWithNoCategoryDateDescFlow = vodDao.getItemsWithNoCategoryAscFlow(this.sourceId, this.currentFilterType, this.selectedPlatformName);
                } else {
                    itemsWithNoCategoryDateDescFlow = null;
                }
            }
        } else {
            String str2 = this.currentSortOrder;
            int iHashCode2 = str2.hashCode();
            if (iHashCode2 != -249338750) {
                if (iHashCode2 != 1233394629) {
                    if (iHashCode2 == 1793069664 && str2.equals("date_asc")) {
                        VodDao vodDao6 = getVodDao();
                        if (vodDao6 != null) {
                            itemsWithNoCategoryDateDescFlow = vodDao6.getItemsByCategoryDateAscFlow(this.sourceId, this.currentFilterType, categoryName, this.selectedPlatformName);
                        } else {
                            itemsWithNoCategoryDateDescFlow = null;
                        }
                    } else {
                        vodDao2 = getVodDao();
                        if (vodDao2 != null) {
                            itemsWithNoCategoryDateDescFlow = vodDao2.getItemsByCategoryAscFlow(this.sourceId, this.currentFilterType, categoryName, this.selectedPlatformName);
                        } else {
                            itemsWithNoCategoryDateDescFlow = null;
                        }
                    }
                } else if (str2.equals("name_desc")) {
                    VodDao vodDao7 = getVodDao();
                    if (vodDao7 != null) {
                        itemsWithNoCategoryDateDescFlow = vodDao7.getItemsByCategoryDescFlow(this.sourceId, this.currentFilterType, categoryName, this.selectedPlatformName);
                    } else {
                        itemsWithNoCategoryDateDescFlow = null;
                    }
                } else {
                    vodDao2 = getVodDao();
                    if (vodDao2 != null) {
                        itemsWithNoCategoryDateDescFlow = vodDao2.getItemsByCategoryAscFlow(this.sourceId, this.currentFilterType, categoryName, this.selectedPlatformName);
                    } else {
                        itemsWithNoCategoryDateDescFlow = null;
                    }
                }
            } else if (str2.equals("date_desc")) {
                VodDao vodDao8 = getVodDao();
                if (vodDao8 != null) {
                    itemsWithNoCategoryDateDescFlow = vodDao8.getItemsByCategoryDateDescFlow(this.sourceId, this.currentFilterType, categoryName, this.selectedPlatformName);
                } else {
                    itemsWithNoCategoryDateDescFlow = null;
                }
            } else {
                vodDao2 = getVodDao();
                if (vodDao2 != null) {
                    itemsWithNoCategoryDateDescFlow = vodDao2.getItemsByCategoryAscFlow(this.sourceId, this.currentFilterType, categoryName, this.selectedPlatformName);
                } else {
                    itemsWithNoCategoryDateDescFlow = null;
                }
            }
        }
        VodGridAdapter vodGridAdapter3 = this.vodGridAdapter;
        if (vodGridAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
            vodGridAdapter3 = null;
        }
        if (vodGridAdapter3.getCurrentList().isEmpty()) {
            showLoading(true);
            showError(false);
        }
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        this.dataJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C07151(itemsWithNoCategoryDateDescFlow, this, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$loadGridContent$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment$loadGridContent$1", f = "VodListFragment.kt", i = {}, l = {883}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07151 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Flow<List<VodListSummary>> $flow;
        int label;
        final /* synthetic */ VodListFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C07151(Flow<? extends List<VodListSummary>> flow, VodListFragment vodListFragment, Continuation<? super C07151> continuation) {
            super(2, continuation);
            this.$flow = flow;
            this.this$0 = vodListFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07151(this.$flow, this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07151) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$loadGridContent$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodListFragment.kt */
        @Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003H\n"}, d2 = {"<anonymous>", "", FirebaseAnalytics.Param.ITEMS, "", "Lcom/gunes/tv/VodListSummary;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodListFragment$loadGridContent$1$1", f = "VodListFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01811 extends SuspendLambda implements Function2<List<? extends VodListSummary>, Continuation<? super Unit>, Object> {
            /* synthetic */ Object L$0;
            int label;
            final /* synthetic */ VodListFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01811(VodListFragment vodListFragment, Continuation<? super C01811> continuation) {
                super(2, continuation);
                this.this$0 = vodListFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                C01811 c01811 = new C01811(this.this$0, continuation);
                c01811.L$0 = obj;
                return c01811;
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ Object invoke(List<? extends VodListSummary> list, Continuation<? super Unit> continuation) {
                return invoke2((List<VodListSummary>) list, continuation);
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final Object invoke2(List<VodListSummary> list, Continuation<? super Unit> continuation) {
                return ((C01811) create(list, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                List list = (List) this.L$0;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.this$0._binding == null) {
                        return Unit.INSTANCE;
                    }
                    this.this$0.showLoading(false);
                    if (!list.isEmpty()) {
                        this.this$0.showError(false);
                        VodGridAdapter vodGridAdapter = this.this$0.vodGridAdapter;
                        VodGridAdapter vodGridAdapter2 = null;
                        if (vodGridAdapter == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
                            vodGridAdapter = null;
                        }
                        vodGridAdapter.setProgressMap(this.this$0.progressMap);
                        VodGridAdapter vodGridAdapter3 = this.this$0.vodGridAdapter;
                        if (vodGridAdapter3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
                        } else {
                            vodGridAdapter2 = vodGridAdapter3;
                        }
                        final VodListFragment vodListFragment = this.this$0;
                        vodGridAdapter2.submitList(list, new Runnable() { // from class: com.gunes.tv.VodListFragment$loadGridContent$1$1$$ExternalSyntheticLambda0
                            @Override // java.lang.Runnable
                            public final void run() {
                                VodListFragment.access$forceRefreshProgress(vodListFragment, "loadGridContent");
                            }
                        });
                    } else if (!this.this$0.isBackgroundRefreshing) {
                        this.this$0.showError(true);
                        this.this$0.getBinding().errorTextView.setText(this.this$0.getString(R.string.vod_list_empty_category));
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                Flow<List<VodListSummary>> flow = this.$flow;
                if (flow != null) {
                    this.label = 1;
                    if (FlowKt.collectLatest(flow, new C01811(this.this$0, null), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void restoreScrollPosition() {
        RecyclerView.LayoutManager layoutManager;
        if (this._binding == null || this.recyclerViewState == null || (layoutManager = getBinding().vodRecyclerView.getLayoutManager()) == null) {
            return;
        }
        layoutManager.onRestoreInstanceState(this.recyclerViewState);
    }

    private final void setupSearchButton() {
        ImageButton imageButton = getBinding().btnOpenSearch;
        if (imageButton != null) {
            updateViewStyle(imageButton, false);
            imageButton.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda29
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    this.f$0.updateViewStyle(view, z);
                }
            });
            imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda30
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    VodListFragment.setupSearchButton$lambda$0$1(this.f$0, view);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSearchButton$lambda$0$1(VodListFragment vodListFragment, View view) {
        vodListFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, VodSearchFragment.INSTANCE.newInstance(vodListFragment.sourceId)).addToBackStack(FirebaseAnalytics.Event.SEARCH).commit();
    }

    private final void setupSortButton() {
        updateViewStyle(getBinding().btnSort, false);
        Button button = getBinding().btnSort;
        if (button != null) {
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda36
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    VodListFragment.setupSortButton$lambda$0(this.f$0, view);
                }
            });
        }
        Button button2 = getBinding().btnSort;
        if (button2 != null) {
            button2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda37
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    this.f$0.updateViewStyle(view, z);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSortButton$lambda$0(VodListFragment vodListFragment, View view) {
        Intrinsics.checkNotNull(view);
        vodListFragment.showSortMenu(view);
    }

    private final void showSortMenu(View view) {
        PopupMenu popupMenu = new PopupMenu(requireContext(), view);
        popupMenu.getMenu().add(0, 1, 0, getString(R.string.ui_a_z_s_rala));
        popupMenu.getMenu().add(0, 2, 0, getString(R.string.ui_z_a_s_rala));
        popupMenu.getMenu().add(0, 3, 0, getString(R.string.ui_son_eklenenler));
        popupMenu.getMenu().add(0, 4, 0, getString(R.string.ui_lk_eklenenler));
        popupMenu.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda44
            @Override // android.widget.PopupMenu.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return VodListFragment.showSortMenu$lambda$0(this.f$0, menuItem);
            }
        });
        popupMenu.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean showSortMenu$lambda$0(VodListFragment vodListFragment, MenuItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        int itemId = item.getItemId();
        if (itemId == 1) {
            vodListFragment.applySort("name_asc");
        } else if (itemId == 2) {
            vodListFragment.applySort("name_desc");
        } else if (itemId == 3) {
            vodListFragment.applySort("date_desc");
        } else if (itemId == 4) {
            vodListFragment.applySort("date_asc");
        }
        return true;
    }

    private final void applySort(String sortType) {
        if (Intrinsics.areEqual(this.currentSortOrder, sortType)) {
            return;
        }
        this.currentSortOrder = sortType;
        String str = this.selectedCategoryName;
        if (str != null) {
            Intrinsics.checkNotNull(str);
            loadGridContent(str);
            return;
        }
        VodCategoryAdapter vodCategoryAdapter = this.vodCategoryAdapter;
        if (vodCategoryAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
            vodCategoryAdapter = null;
        }
        vodCategoryAdapter.submitList(CollectionsKt.emptyList());
        resetStateForNewFilter();
        observeCategories();
    }

    private final void setupFilterButtons() {
        updateFilterButtonStyles();
        Button button = getBinding().btnFilterMovies;
        if (button != null) {
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda20
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.changeFilter("movie");
                }
            });
        }
        Button button2 = getBinding().btnFilterSeries;
        if (button2 != null) {
            button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda21
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.changeFilter("series");
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void changeFilter(String type) {
        if (Intrinsics.areEqual(this.currentFilterType, type)) {
            return;
        }
        this.currentFilterType = type;
        VodGridAdapter vodGridAdapter = null;
        this.selectedCategoryName = null;
        this.selectedPlatformName = null;
        this.authorizedHiddenCategoryName = null;
        Button button = getBinding().btnFilterCategory;
        if (button != null) {
            button.setText(getString(R.string.ui_kategori));
        }
        Button button2 = getBinding().btnFilterPlatform;
        if (button2 != null) {
            button2.setText(getString(R.string.ui_platform));
        }
        ImageButton imageButton = getBinding().btnGridBack;
        if (imageButton != null) {
            imageButton.setVisibility(8);
        }
        updateViewStyle(getBinding().btnFilterCategory, false);
        updateViewStyle(getBinding().btnFilterPlatform, false);
        Job job = this.dataJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        VodCategoryAdapter vodCategoryAdapter = this.vodCategoryAdapter;
        if (vodCategoryAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
            vodCategoryAdapter = null;
        }
        vodCategoryAdapter.submitList(CollectionsKt.emptyList());
        VodGridAdapter vodGridAdapter2 = this.vodGridAdapter;
        if (vodGridAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
        } else {
            vodGridAdapter = vodGridAdapter2;
        }
        vodGridAdapter.submitList(CollectionsKt.emptyList());
        applyProgressMap(MapsKt.emptyMap());
        showLoading(true);
        showError(false);
        resetStateForNewFilter();
        updateFilterButtonStyles();
        observeCategories();
    }

    private final void resetStateForNewFilter() {
        this.recyclerViewState = null;
        this.categoryDataCache.clear();
        this.categoryContentGeneration++;
        this.isDataLoaded = false;
        Job job = this.progressRefreshJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void refreshDisplayedVodContent() {
        if (this._binding == null) {
            return;
        }
        Job job = this.progressRefreshJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        if (this.selectedCategoryName != null) {
            return;
        }
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C07201(null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$refreshDisplayedVodContent$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment$refreshDisplayedVodContent$1", f = "VodListFragment.kt", i = {1, 1, 1, 2, 2}, l = {1010, 1018, 1035}, m = "invokeSuspend", n = {"categories", "cleanCategories", "sortedCategoryNames", "categories", "cleanCategories"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1"}, v = 1)
    static final class C07201 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;

        C07201(Continuation<? super C07201> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodListFragment.this.new C07201(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07201) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:28:0x0073 A[Catch: Exception -> 0x003c, TryCatch #0 {Exception -> 0x003c, blocks: (B:8:0x001a, B:61:0x0185, B:63:0x0189, B:65:0x018f, B:67:0x0195, B:69:0x01a0, B:13:0x0033, B:38:0x00e5, B:40:0x00ef, B:42:0x00f2, B:45:0x00fd, B:46:0x0101, B:48:0x0122, B:49:0x0126, B:51:0x0137, B:53:0x013c, B:14:0x0038, B:26:0x006f, B:28:0x0073, B:29:0x0077, B:31:0x007f, B:33:0x0082, B:35:0x0091, B:54:0x0148, B:56:0x0156, B:58:0x015e, B:19:0x0042, B:21:0x004a, B:23:0x0062), top: B:74:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:31:0x007f A[Catch: Exception -> 0x003c, TryCatch #0 {Exception -> 0x003c, blocks: (B:8:0x001a, B:61:0x0185, B:63:0x0189, B:65:0x018f, B:67:0x0195, B:69:0x01a0, B:13:0x0033, B:38:0x00e5, B:40:0x00ef, B:42:0x00f2, B:45:0x00fd, B:46:0x0101, B:48:0x0122, B:49:0x0126, B:51:0x0137, B:53:0x013c, B:14:0x0038, B:26:0x006f, B:28:0x0073, B:29:0x0077, B:31:0x007f, B:33:0x0082, B:35:0x0091, B:54:0x0148, B:56:0x0156, B:58:0x015e, B:19:0x0042, B:21:0x004a, B:23:0x0062), top: B:74:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:33:0x0082 A[Catch: Exception -> 0x003c, TryCatch #0 {Exception -> 0x003c, blocks: (B:8:0x001a, B:61:0x0185, B:63:0x0189, B:65:0x018f, B:67:0x0195, B:69:0x01a0, B:13:0x0033, B:38:0x00e5, B:40:0x00ef, B:42:0x00f2, B:45:0x00fd, B:46:0x0101, B:48:0x0122, B:49:0x0126, B:51:0x0137, B:53:0x013c, B:14:0x0038, B:26:0x006f, B:28:0x0073, B:29:0x0077, B:31:0x007f, B:33:0x0082, B:35:0x0091, B:54:0x0148, B:56:0x0156, B:58:0x015e, B:19:0x0042, B:21:0x004a, B:23:0x0062), top: B:74:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:35:0x0091 A[Catch: Exception -> 0x003c, TryCatch #0 {Exception -> 0x003c, blocks: (B:8:0x001a, B:61:0x0185, B:63:0x0189, B:65:0x018f, B:67:0x0195, B:69:0x01a0, B:13:0x0033, B:38:0x00e5, B:40:0x00ef, B:42:0x00f2, B:45:0x00fd, B:46:0x0101, B:48:0x0122, B:49:0x0126, B:51:0x0137, B:53:0x013c, B:14:0x0038, B:26:0x006f, B:28:0x0073, B:29:0x0077, B:31:0x007f, B:33:0x0082, B:35:0x0091, B:54:0x0148, B:56:0x0156, B:58:0x015e, B:19:0x0042, B:21:0x004a, B:23:0x0062), top: B:74:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:37:0x00e3  */
        /* JADX WARN: Code duplicated, block: B:40:0x00ef A[Catch: Exception -> 0x003c, TryCatch #0 {Exception -> 0x003c, blocks: (B:8:0x001a, B:61:0x0185, B:63:0x0189, B:65:0x018f, B:67:0x0195, B:69:0x01a0, B:13:0x0033, B:38:0x00e5, B:40:0x00ef, B:42:0x00f2, B:45:0x00fd, B:46:0x0101, B:48:0x0122, B:49:0x0126, B:51:0x0137, B:53:0x013c, B:14:0x0038, B:26:0x006f, B:28:0x0073, B:29:0x0077, B:31:0x007f, B:33:0x0082, B:35:0x0091, B:54:0x0148, B:56:0x0156, B:58:0x015e, B:19:0x0042, B:21:0x004a, B:23:0x0062), top: B:74:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:42:0x00f2 A[Catch: Exception -> 0x003c, TRY_LEAVE, TryCatch #0 {Exception -> 0x003c, blocks: (B:8:0x001a, B:61:0x0185, B:63:0x0189, B:65:0x018f, B:67:0x0195, B:69:0x01a0, B:13:0x0033, B:38:0x00e5, B:40:0x00ef, B:42:0x00f2, B:45:0x00fd, B:46:0x0101, B:48:0x0122, B:49:0x0126, B:51:0x0137, B:53:0x013c, B:14:0x0038, B:26:0x006f, B:28:0x0073, B:29:0x0077, B:31:0x007f, B:33:0x0082, B:35:0x0091, B:54:0x0148, B:56:0x0156, B:58:0x015e, B:19:0x0042, B:21:0x004a, B:23:0x0062), top: B:74:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:45:0x00fd A[Catch: Exception -> 0x003c, TRY_ENTER, TryCatch #0 {Exception -> 0x003c, blocks: (B:8:0x001a, B:61:0x0185, B:63:0x0189, B:65:0x018f, B:67:0x0195, B:69:0x01a0, B:13:0x0033, B:38:0x00e5, B:40:0x00ef, B:42:0x00f2, B:45:0x00fd, B:46:0x0101, B:48:0x0122, B:49:0x0126, B:51:0x0137, B:53:0x013c, B:14:0x0038, B:26:0x006f, B:28:0x0073, B:29:0x0077, B:31:0x007f, B:33:0x0082, B:35:0x0091, B:54:0x0148, B:56:0x0156, B:58:0x015e, B:19:0x0042, B:21:0x004a, B:23:0x0062), top: B:74:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:48:0x0122 A[Catch: Exception -> 0x003c, TryCatch #0 {Exception -> 0x003c, blocks: (B:8:0x001a, B:61:0x0185, B:63:0x0189, B:65:0x018f, B:67:0x0195, B:69:0x01a0, B:13:0x0033, B:38:0x00e5, B:40:0x00ef, B:42:0x00f2, B:45:0x00fd, B:46:0x0101, B:48:0x0122, B:49:0x0126, B:51:0x0137, B:53:0x013c, B:14:0x0038, B:26:0x006f, B:28:0x0073, B:29:0x0077, B:31:0x007f, B:33:0x0082, B:35:0x0091, B:54:0x0148, B:56:0x0156, B:58:0x015e, B:19:0x0042, B:21:0x004a, B:23:0x0062), top: B:74:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:51:0x0137 A[Catch: Exception -> 0x003c, TryCatch #0 {Exception -> 0x003c, blocks: (B:8:0x001a, B:61:0x0185, B:63:0x0189, B:65:0x018f, B:67:0x0195, B:69:0x01a0, B:13:0x0033, B:38:0x00e5, B:40:0x00ef, B:42:0x00f2, B:45:0x00fd, B:46:0x0101, B:48:0x0122, B:49:0x0126, B:51:0x0137, B:53:0x013c, B:14:0x0038, B:26:0x006f, B:28:0x0073, B:29:0x0077, B:31:0x007f, B:33:0x0082, B:35:0x0091, B:54:0x0148, B:56:0x0156, B:58:0x015e, B:19:0x0042, B:21:0x004a, B:23:0x0062), top: B:74:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:52:0x013b  */
        /* JADX WARN: Code duplicated, block: B:54:0x0148 A[Catch: Exception -> 0x003c, TryCatch #0 {Exception -> 0x003c, blocks: (B:8:0x001a, B:61:0x0185, B:63:0x0189, B:65:0x018f, B:67:0x0195, B:69:0x01a0, B:13:0x0033, B:38:0x00e5, B:40:0x00ef, B:42:0x00f2, B:45:0x00fd, B:46:0x0101, B:48:0x0122, B:49:0x0126, B:51:0x0137, B:53:0x013c, B:14:0x0038, B:26:0x006f, B:28:0x0073, B:29:0x0077, B:31:0x007f, B:33:0x0082, B:35:0x0091, B:54:0x0148, B:56:0x0156, B:58:0x015e, B:19:0x0042, B:21:0x004a, B:23:0x0062), top: B:74:0x000a }] */
        /* JADX WARN: Code restructure failed: missing block: B:59:0x0182, code lost:
        
            if (r9 == r0) goto L60;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r9) {
            /*
                Method dump skipped, instruction units count: 451
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodListFragment.C07201.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$0(VodListFragment vodListFragment) {
            vodListFragment.restoreScrollPosition();
            vodListFragment.forceRefreshProgress("refreshDisplayedVodContent");
        }
    }

    private final void setupPlatformButton() {
        updateViewStyle(getBinding().btnFilterPlatform, this.selectedPlatformName != null);
        Button button = getBinding().btnFilterPlatform;
        if (button != null) {
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    VodListFragment.setupPlatformButton$lambda$0(this.f$0, view);
                }
            });
        }
        Button button2 = getBinding().btnFilterPlatform;
        if (button2 != null) {
            button2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda11
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    VodListFragment.setupPlatformButton$lambda$1(this.f$0, view, z);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupPlatformButton$lambda$0(VodListFragment vodListFragment, View view) {
        LifecycleOwner viewLifecycleOwner = vodListFragment.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new VodListFragment$setupPlatformButton$1$1(vodListFragment, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupPlatformButton$lambda$1(VodListFragment vodListFragment, View view, boolean z) {
        if (vodListFragment.selectedPlatformName == null) {
            vodListFragment.updateViewStyle(view, z);
        } else {
            vodListFragment.updateViewStyle(view, true);
        }
    }

    private final void startBackgroundRefresh() {
        if (this.sourceId == -1 || this.isBackgroundRefreshing) {
            return;
        }
        this.isBackgroundRefreshing = true;
        showRefreshIndicator(true);
        this.mainHandler.removeCallbacks(this.hideRefreshIndicatorRunnable);
        this.mainHandler.postDelayed(this.hideRefreshIndicatorRunnable, this.refreshIndicatorMaxVisibleMs);
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C07241(null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$startBackgroundRefresh$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment$startBackgroundRefresh$1", f = "VodListFragment.kt", i = {}, l = {1077}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07241 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C07241(Continuation<? super C07241> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodListFragment.this.new C07241(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07241) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:22:0x005a A[DONT_GENERATE] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    MainActivity mainActivity = VodListFragment.this.getMainActivity();
                    if (mainActivity != null) {
                        this.label = 1;
                        obj = MainActivityXtreamParserKt.fetchVodContent(mainActivity, VodListFragment.this.sourceId, true, this);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        VodListFragment.this.isBackgroundRefreshing = false;
                        VodListFragment.this.mainHandler.removeCallbacks(VodListFragment.this.hideRefreshIndicatorRunnable);
                        if (VodListFragment.this._binding != null) {
                        }
                    }
                    return Unit.INSTANCE;
                }
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                VodListFragment.this.isBackgroundRefreshing = false;
                VodListFragment.this.mainHandler.removeCallbacks(VodListFragment.this.hideRefreshIndicatorRunnable);
                if (VodListFragment.this._binding != null) {
                }
            } catch (Exception e) {
                Log.e("VodListFragment", "fetchVodContent background error: " + e.getMessage(), e);
            } finally {
                VodListFragment.this.isBackgroundRefreshing = false;
                VodListFragment.this.mainHandler.removeCallbacks(VodListFragment.this.hideRefreshIndicatorRunnable);
                if (VodListFragment.this._binding != null) {
                    VodListFragment.this.showRefreshIndicator(false);
                    VodListFragment.this.refreshDisplayedVodContent();
                }
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showError(boolean show) {
        if (this._binding == null) {
            return;
        }
        if (show) {
            StackTraceElement[] stackTrace = new Throwable().getStackTrace();
            Intrinsics.checkNotNullExpressionValue(stackTrace, "getStackTrace(...)");
            StackTraceElement stackTraceElement = (StackTraceElement) ArraysKt.getOrNull(stackTrace, 1);
            VodCategoryAdapter vodCategoryAdapter = null;
            String methodName = stackTraceElement != null ? stackTraceElement.getMethodName() : null;
            Integer numValueOf = stackTraceElement != null ? Integer.valueOf(stackTraceElement.getLineNumber()) : null;
            int i = this.sourceId;
            String str = this.selectedCategoryName;
            boolean z = this.isDataLoaded;
            boolean z2 = this.isBackgroundRefreshing;
            VodCategoryAdapter vodCategoryAdapter2 = this.vodCategoryAdapter;
            if (vodCategoryAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
            } else {
                vodCategoryAdapter = vodCategoryAdapter2;
            }
            Log.w("VOD_UI_ERROR", "showError(true) caller=" + methodName + ":" + numValueOf + ", sourceId=" + i + ", selectedCategory=" + str + ", isDataLoaded=" + z + ", isBackgroundRefreshing=" + z2 + ", adapterCount=" + vodCategoryAdapter.getItemCount());
            getBinding().errorLayout.setVisibility(0);
            getBinding().errorAnimationView.playAnimation();
            getBinding().vodRecyclerView.setVisibility(8);
            getBinding().loadingAnimationView.setVisibility(8);
            getBinding().loadingAnimationView.cancelAnimation();
            getBinding().errorTextView.setText(getString(R.string.vod_list_error_or_empty));
            return;
        }
        getBinding().errorLayout.setVisibility(8);
        getBinding().errorAnimationView.cancelAnimation();
        getBinding().vodRecyclerView.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:40:0x00c0 A[Catch: Exception -> 0x0165, CancellationException -> 0x0182, TryCatch #2 {CancellationException -> 0x0182, Exception -> 0x0165, blocks: (B:14:0x0048, B:51:0x012d, B:53:0x0132, B:58:0x013c, B:60:0x0148, B:38:0x00ba, B:40:0x00c0, B:42:0x00da, B:46:0x010a, B:48:0x010e, B:63:0x0162, B:61:0x0152, B:19:0x006d, B:22:0x007c, B:37:0x00b4, B:25:0x0083, B:27:0x0089, B:29:0x008e, B:31:0x0093, B:33:0x0098), top: B:70:0x0028 }] */
    /* JADX WARN: Code duplicated, block: B:44:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:45:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:48:0x010e A[Catch: Exception -> 0x0165, CancellationException -> 0x0182, TryCatch #2 {CancellationException -> 0x0182, Exception -> 0x0165, blocks: (B:14:0x0048, B:51:0x012d, B:53:0x0132, B:58:0x013c, B:60:0x0148, B:38:0x00ba, B:40:0x00c0, B:42:0x00da, B:46:0x010a, B:48:0x010e, B:63:0x0162, B:61:0x0152, B:19:0x006d, B:22:0x007c, B:37:0x00b4, B:25:0x0083, B:27:0x0089, B:29:0x008e, B:31:0x0093, B:33:0x0098), top: B:70:0x0028 }] */
    /* JADX WARN: Code duplicated, block: B:57:0x013a A[PHI: r0 r4 r7 r8 r9 r10 r11 r12
      0x013a: PHI (r0v19 com.gunes.tv.VodItem) = (r0v14 com.gunes.tv.VodItem), (r0v26 com.gunes.tv.VodItem), (r0v25 com.gunes.tv.VodItem) binds: [B:47:0x010c, B:56:0x0139, B:55:0x0138] A[DONT_GENERATE, DONT_INLINE]
      0x013a: PHI (r4v7 int) = (r4v4 int), (r4v9 int), (r4v9 int) binds: [B:47:0x010c, B:56:0x0139, B:55:0x0138] A[DONT_GENERATE, DONT_INLINE]
      0x013a: PHI (r7v9 int) = (r7v5 int), (r7v11 int), (r7v11 int) binds: [B:47:0x010c, B:56:0x0139, B:55:0x0138] A[DONT_GENERATE, DONT_INLINE]
      0x013a: PHI (r8v5 com.gunes.tv.PlaybackState) = (r8v2 com.gunes.tv.PlaybackState), (r8v8 com.gunes.tv.PlaybackState), (r8v8 com.gunes.tv.PlaybackState) binds: [B:47:0x010c, B:56:0x0139, B:55:0x0138] A[DONT_GENERATE, DONT_INLINE]
      0x013a: PHI (r9v3 java.util.Iterator) = (r9v1 java.util.Iterator), (r9v4 java.util.Iterator), (r9v4 java.util.Iterator) binds: [B:47:0x010c, B:56:0x0139, B:55:0x0138] A[DONT_GENERATE, DONT_INLINE]
      0x013a: PHI (r10v5 java.util.List) = (r10v0 java.util.List), (r10v6 java.util.List), (r10v6 java.util.List) binds: [B:47:0x010c, B:56:0x0139, B:55:0x0138] A[DONT_GENERATE, DONT_INLINE]
      0x013a: PHI (r11v5 java.util.LinkedHashMap) = (r11v0 java.util.LinkedHashMap), (r11v6 java.util.LinkedHashMap), (r11v6 java.util.LinkedHashMap) binds: [B:47:0x010c, B:56:0x0139, B:55:0x0138] A[DONT_GENERATE, DONT_INLINE]
      0x013a: PHI (r12v4 com.gunes.tv.VodDao) = (r12v0 com.gunes.tv.VodDao), (r12v5 com.gunes.tv.VodDao), (r12v5 com.gunes.tv.VodDao) binds: [B:47:0x010c, B:56:0x0139, B:55:0x0138] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:58:0x013c A[Catch: Exception -> 0x0165, CancellationException -> 0x0182, TryCatch #2 {CancellationException -> 0x0182, Exception -> 0x0165, blocks: (B:14:0x0048, B:51:0x012d, B:53:0x0132, B:58:0x013c, B:60:0x0148, B:38:0x00ba, B:40:0x00c0, B:42:0x00da, B:46:0x010a, B:48:0x010e, B:63:0x0162, B:61:0x0152, B:19:0x006d, B:22:0x007c, B:37:0x00b4, B:25:0x0083, B:27:0x0089, B:29:0x008e, B:31:0x0093, B:33:0x0098), top: B:70:0x0028 }] */
    /* JADX WARN: Code duplicated, block: B:60:0x0148 A[Catch: Exception -> 0x0165, CancellationException -> 0x0182, TryCatch #2 {CancellationException -> 0x0182, Exception -> 0x0165, blocks: (B:14:0x0048, B:51:0x012d, B:53:0x0132, B:58:0x013c, B:60:0x0148, B:38:0x00ba, B:40:0x00c0, B:42:0x00da, B:46:0x010a, B:48:0x010e, B:63:0x0162, B:61:0x0152, B:19:0x006d, B:22:0x007c, B:37:0x00b4, B:25:0x0083, B:27:0x0089, B:29:0x008e, B:31:0x0093, B:33:0x0098), top: B:70:0x0028 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x0152 A[Catch: Exception -> 0x0165, CancellationException -> 0x0182, TryCatch #2 {CancellationException -> 0x0182, Exception -> 0x0165, blocks: (B:14:0x0048, B:51:0x012d, B:53:0x0132, B:58:0x013c, B:60:0x0148, B:38:0x00ba, B:40:0x00c0, B:42:0x00da, B:46:0x010a, B:48:0x010e, B:63:0x0162, B:61:0x0152, B:19:0x006d, B:22:0x007c, B:37:0x00b4, B:25:0x0083, B:27:0x0089, B:29:0x008e, B:31:0x0093, B:33:0x0098), top: B:70:0x0028 }] */
    /* JADX WARN: Code duplicated, block: B:72:0x00da A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:74:? A[LOOP:0: B:38:0x00ba->B:74:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:47:0x010c -> B:57:0x013a). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:49:0x012a -> B:51:0x012d). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object loadProgressMap(kotlin.coroutines.Continuation<? super java.util.Map<java.lang.String, java.lang.Integer>> r21) {
        /*
            Method dump skipped, instruction units count: 388
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodListFragment.loadProgressMap(kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void logProgressDebugSnapshot(String reason, Map<String, Integer> currentMap) {
        if (this._binding == null || getView() == null || !isAdded()) {
            return;
        }
        int i = this.sourceId;
        String str = this.currentFilterType;
        String str2 = this.selectedCategoryName;
        VodCategoryAdapter vodCategoryAdapter = this.vodCategoryAdapter;
        VodGridAdapter vodGridAdapter = null;
        if (vodCategoryAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
            vodCategoryAdapter = null;
        }
        int itemCount = vodCategoryAdapter.getItemCount();
        VodGridAdapter vodGridAdapter2 = this.vodGridAdapter;
        if (vodGridAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
        } else {
            vodGridAdapter = vodGridAdapter2;
        }
        BuildersKt__Builders_commonKt.launch$default(GunesTvApp.INSTANCE.getProcessScope(), Dispatchers.getIO(), null, new C07171(i, str, currentMap, reason, str2, itemCount, vodGridAdapter.getCurrentList().size(), null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodListFragment$logProgressDebugSnapshot$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodListFragment$logProgressDebugSnapshot$1", f = "VodListFragment.kt", i = {0, 1, 1, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3}, l = {1160, 1161, 1169, 1170}, m = "invokeSuspend", n = {"dao", "dao", "allItems", "dao", "allItems", "states", "itemStreamIds", "matches", RemoteConfigConstants.ResponseFieldKey.STATE, "progress", "dao", "allItems", "states", "itemStreamIds", "matches", RemoteConfigConstants.ResponseFieldKey.STATE, "sourceItem", "progress"}, s = {"L$0", "L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$6", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$6", "L$7", "I$0"}, v = 1)
    static final class C07171 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $categoryCount;
        final /* synthetic */ String $currentCategory;
        final /* synthetic */ Map<String, Integer> $currentMap;
        final /* synthetic */ int $currentSourceId;
        final /* synthetic */ String $currentType;
        final /* synthetic */ int $gridCount;
        final /* synthetic */ String $reason;
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07171(int i, String str, Map<String, Integer> map, String str2, String str3, int i2, int i3, Continuation<? super C07171> continuation) {
            super(2, continuation);
            this.$currentSourceId = i;
            this.$currentType = str;
            this.$currentMap = map;
            this.$reason = str2;
            this.$currentCategory = str3;
            this.$categoryCount = i2;
            this.$gridCount = i3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodListFragment.this.new C07171(this.$currentSourceId, this.$currentType, this.$currentMap, this.$reason, this.$currentCategory, this.$categoryCount, this.$gridCount, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07171) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:107:0x0152 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:109:? A[LOOP:3: B:36:0x0132->B:109:?, LOOP_END, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:38:0x0138  */
        /* JADX WARN: Code duplicated, block: B:43:0x017e  */
        /* JADX WARN: Code duplicated, block: B:47:0x01b2  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:47:0x01b2 -> B:48:0x01b8). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r22) {
            /*
                Method dump skipped, instruction units count: 1026
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodListFragment.C07171.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final CharSequence invokeSuspend$lambda$4(VodListSummary vodListSummary) {
            return vodListSummary.getName() + ":" + vodListSummary.getStreamId();
        }
    }

    private final void putProgressForStreamFamily(Map<String, Integer> target, String streamId, int progress) {
        List<String> listBuildVodStreamLookupPrefixes = VodStreamIdsKt.buildVodStreamLookupPrefixes(streamId);
        if (listBuildVodStreamLookupPrefixes.isEmpty()) {
            target.putIfAbsent(streamId, Integer.valueOf(progress));
            return;
        }
        Iterator<T> it = listBuildVodStreamLookupPrefixes.iterator();
        while (it.hasNext()) {
            target.putIfAbsent((String) it.next(), Integer.valueOf(progress));
        }
        target.putIfAbsent(streamId, Integer.valueOf(progress));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showLoading(boolean isLoading) {
        if (this._binding == null) {
            return;
        }
        if (isLoading) {
            getBinding().loadingAnimationView.setVisibility(0);
            getBinding().loadingAnimationView.playAnimation();
            getBinding().vodRecyclerView.setVisibility(8);
            getBinding().errorLayout.setVisibility(8);
            return;
        }
        getBinding().loadingAnimationView.setVisibility(8);
        getBinding().loadingAnimationView.cancelAnimation();
        if (getBinding().errorLayout.getVisibility() != 0) {
            getBinding().vodRecyclerView.setVisibility(0);
        }
        getBinding().errorLayout.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showRefreshIndicator(boolean show) {
        if (this._binding == null) {
            return;
        }
        getBinding().refreshStatusTextView.setVisibility(show ? 0 : 8);
    }

    private final void saveScrollPosition() {
        if (this._binding != null) {
            RecyclerView.LayoutManager layoutManager = getBinding().vodRecyclerView.getLayoutManager();
            this.recyclerViewState = layoutManager != null ? layoutManager.onSaveInstanceState() : null;
        }
    }

    private final void restorePendingFocus() {
        String str;
        if (this._binding == null || !this.shouldRestoreFocusOnReturn || (str = this.pendingFocusStreamId) == null) {
            return;
        }
        if (this.selectedCategoryName != null) {
            focusGridItem(str);
        } else {
            VodCategoryAdapter vodCategoryAdapter = this.vodCategoryAdapter;
            if (vodCategoryAdapter == null) {
                Intrinsics.throwUninitializedPropertyAccessException("vodCategoryAdapter");
                vodCategoryAdapter = null;
            }
            RecyclerView vodRecyclerView = getBinding().vodRecyclerView;
            Intrinsics.checkNotNullExpressionValue(vodRecyclerView, "vodRecyclerView");
            vodCategoryAdapter.focusItem(vodRecyclerView, this.pendingFocusCategoryName, str);
        }
        if (isFocusOnPendingItem(str)) {
            this.pendingFocusStreamId = null;
            this.pendingFocusCategoryName = null;
            this.pendingFocusRetryCount = 0;
            this.isPendingFocusRestoreScheduled = false;
            this.shouldRestoreFocusOnReturn = false;
            return;
        }
        int i = this.pendingFocusRetryCount;
        if (i >= this.maxPendingFocusRetries) {
            this.pendingFocusRetryCount = 0;
            this.isPendingFocusRestoreScheduled = false;
            this.shouldRestoreFocusOnReturn = false;
        } else {
            if (this.isPendingFocusRestoreScheduled) {
                return;
            }
            this.isPendingFocusRestoreScheduled = true;
            this.pendingFocusRetryCount = i + 1;
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    VodListFragment.restorePendingFocus$lambda$0(this.f$0);
                }
            }, 120L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void restorePendingFocus$lambda$0(VodListFragment vodListFragment) {
        vodListFragment.isPendingFocusRestoreScheduled = false;
        vodListFragment.restorePendingFocus();
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x000d, code lost:
    
        r0 = null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private final boolean isFocusOnPendingItem(java.lang.String r4) {
        /*
            r3 = this;
            androidx.fragment.app.FragmentActivity r0 = r3.getActivity()
            r1 = 0
            if (r0 == 0) goto Lc
            android.view.View r0 = r0.getCurrentFocus()
            goto Ld
        Lc:
            r0 = r1
        Ld:
            if (r0 == 0) goto L26
            java.lang.Object r2 = r0.getTag()
            boolean r2 = kotlin.jvm.internal.Intrinsics.areEqual(r2, r4)
            if (r2 == 0) goto L1b
            r4 = 1
            return r4
        L1b:
            android.view.ViewParent r0 = r0.getParent()
            boolean r2 = r0 instanceof android.view.View
            if (r2 == 0) goto Lc
            android.view.View r0 = (android.view.View) r0
            goto Ld
        L26:
            r4 = 0
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodListFragment.isFocusOnPendingItem(java.lang.String):boolean");
    }

    private final boolean focusGridItem(String streamId) {
        VodGridAdapter vodGridAdapter = this.vodGridAdapter;
        if (vodGridAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodGridAdapter");
            vodGridAdapter = null;
        }
        List<VodListSummary> currentList = vodGridAdapter.getCurrentList();
        Intrinsics.checkNotNullExpressionValue(currentList, "getCurrentList(...)");
        Iterator<VodListSummary> it = currentList.iterator();
        final int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            }
            if (Intrinsics.areEqual(it.next().getStreamId(), streamId)) {
                break;
            }
            i++;
        }
        if (i == -1) {
            return false;
        }
        getBinding().vodRecyclerView.scrollToPosition(i);
        getBinding().vodRecyclerView.post(new Runnable() { // from class: com.gunes.tv.VodListFragment$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                VodListFragment.focusGridItem$lambda$1(this.f$0, i);
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void focusGridItem$lambda$1(VodListFragment vodListFragment, int i) {
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = vodListFragment.getBinding().vodRecyclerView.findViewHolderForAdapterPosition(i);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        saveScrollPosition();
        Job job = this.dataJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        Job job2 = this.progressRefreshJob;
        if (job2 != null) {
            Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
        }
        this.mainHandler.removeCallbacks(this.hideRefreshIndicatorRunnable);
        super.onDestroyView();
        this._binding = null;
    }

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onConfigurationChanged(newConfig);
        if (this.selectedCategoryName == null || !(getBinding().vodRecyclerView.getLayoutManager() instanceof GridLayoutManager)) {
            return;
        }
        int i = newConfig.orientation == 2 ? 5 : 3;
        RecyclerView.LayoutManager layoutManager = getBinding().vodRecyclerView.getLayoutManager();
        Intrinsics.checkNotNull(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
        ((GridLayoutManager) layoutManager).setSpanCount(i);
    }

    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001a\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Lcom/gunes/tv/VodListFragment$Companion;", "", "<init>", "()V", "ARG_SOURCE_ID", "", "ARG_INITIAL_FILTER_TYPE", "newInstance", "Lcom/gunes/tv/VodListFragment;", "sourceId", "", "initialFilterType", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ VodListFragment newInstance$default(Companion companion, int i, String str, int i2, Object obj) {
            if ((i2 & 2) != 0) {
                str = null;
            }
            return companion.newInstance(i, str);
        }

        public final VodListFragment newInstance(int sourceId, String initialFilterType) {
            VodListFragment vodListFragment = new VodListFragment();
            Bundle bundle = new Bundle();
            bundle.putInt(VodListFragment.ARG_SOURCE_ID, sourceId);
            if (initialFilterType != null) {
                bundle.putString(VodListFragment.ARG_INITIAL_FILTER_TYPE, initialFilterType);
            }
            vodListFragment.setArguments(bundle);
            return vodListFragment;
        }
    }
}
