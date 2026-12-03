package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.Toast;
import androidx.activity.OnBackPressedCallback;
import androidx.activity.OnBackPressedDispatcher;
import androidx.appcompat.app.AlertDialog;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.ItemTouchHelper;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.material.button.MaterialButton;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import com.gunes.tv.databinding.FragmentChannelListBinding;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Set;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: RadioListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000Ø\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0013\b\u0007\u0018\u0000 \u008f\u00012\u00020\u00012\u00020\u0002:\u0004\u008e\u0001\u008f\u0001B\u0007¢\u0006\u0004\b\u0003\u0010\u0004J\u0010\u0010A\u001a\u00020B2\u0006\u0010C\u001a\u000203H\u0016J\u0012\u0010D\u001a\u00020B2\b\u0010E\u001a\u0004\u0018\u00010FH\u0016J\u0010\u0010G\u001a\u00020B2\u0006\u0010H\u001a\u00020FH\u0016J$\u0010I\u001a\u00020J2\u0006\u0010K\u001a\u00020L2\b\u0010M\u001a\u0004\u0018\u00010N2\b\u0010E\u001a\u0004\u0018\u00010FH\u0016J\u001a\u0010O\u001a\u00020B2\u0006\u0010P\u001a\u00020J2\b\u0010E\u001a\u0004\u0018\u00010FH\u0017J\b\u0010Q\u001a\u00020BH\u0002J$\u0010R\u001a\b\u0012\u0004\u0012\u00020\u00160\u00152\f\u0010S\u001a\b\u0012\u0004\u0012\u00020\u00160\u00152\u0006\u0010T\u001a\u00020\u0013H\u0002J \u0010U\u001a\u0002032\u0006\u0010V\u001a\u0002072\u0006\u0010W\u001a\u0002072\u0006\u0010X\u001a\u00020YH\u0002J\u001a\u0010Z\u001a\u00020B2\b\u0010P\u001a\u0004\u0018\u00010J2\u0006\u0010[\u001a\u000203H\u0002J\b\u0010\\\u001a\u00020BH\u0002J\b\u0010]\u001a\u00020BH\u0002J\b\u0010^\u001a\u00020BH\u0002J\u0010\u0010_\u001a\u00020B2\u0006\u0010`\u001a\u00020aH\u0016J\b\u0010b\u001a\u00020BH\u0002J\b\u0010c\u001a\u00020BH\u0002J\u0010\u0010d\u001a\u00020B2\u0006\u0010P\u001a\u00020JH\u0002J\b\u0010e\u001a\u00020BH\u0016J\u0010\u0010f\u001a\u00020B2\u0006\u0010g\u001a\u00020\u0013H\u0016J\u0010\u0010h\u001a\u00020B2\u0006\u0010i\u001a\u00020\u0016H\u0002J\u0016\u0010j\u001a\b\u0012\u0004\u0012\u00020k0\u00152\u0006\u0010i\u001a\u00020\u0016H\u0002J\n\u0010l\u001a\u0004\u0018\u00010mH\u0002J\u0018\u0010n\u001a\u00020B2\u0006\u0010o\u001a\u00020m2\u0006\u0010i\u001a\u00020\u0016H\u0002J\u0010\u0010p\u001a\u00020B2\u0006\u0010i\u001a\u00020\u0016H\u0002J\b\u0010q\u001a\u00020BH\u0002J\u000e\u0010r\u001a\b\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J\u0010\u0010s\u001a\u00020B2\u0006\u0010i\u001a\u00020\u0016H\u0002J\b\u0010t\u001a\u00020BH\u0003J\b\u0010u\u001a\u00020BH\u0002J\b\u0010v\u001a\u00020BH\u0002J\u0016\u0010w\u001a\u00020B2\f\u0010S\u001a\b\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J\u0016\u0010x\u001a\u00020B2\f\u0010y\u001a\b\u0012\u0004\u0012\u00020z0\u0015H\u0002J\u0018\u0010{\u001a\u0002072\u0006\u0010|\u001a\u00020}2\u0006\u0010~\u001a\u000207H\u0002J\b\u0010\u007f\u001a\u00020BH\u0003J@\u0010\u0080\u0001\u001a\u00020B2\f\u0010S\u001a\b\u0012\u0004\u0012\u00020\u00160\u00152'\u0010\u0081\u0001\u001a\"\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u00010+j\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u0001`-H\u0017J\u001d\u0010\u0082\u0001\u001a\b\u0012\u0004\u0012\u00020z0\u00152\f\u0010S\u001a\b\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J\u000f\u0010\u0083\u0001\u001a\b\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J\t\u0010\u0084\u0001\u001a\u00020BH\u0002J\u0011\u0010\u0085\u0001\u001a\u00020B2\u0006\u0010i\u001a\u00020\u0016H\u0002J\u001a\u0010\u0086\u0001\u001a\u00020B2\u0006\u0010i\u001a\u00020\u00162\u0007\u0010\u0087\u0001\u001a\u000203H\u0002J\t\u0010\u0088\u0001\u001a\u00020BH\u0002J\t\u0010\u0089\u0001\u001a\u00020BH\u0002J\t\u0010\u008a\u0001\u001a\u00020BH\u0002J\u0012\u0010\u008b\u0001\u001a\u00020B2\u0007\u0010\u008c\u0001\u001a\u00020\u0013H\u0002J\t\u0010\u008d\u0001\u001a\u00020BH\u0016R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u00020\u00068BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\b\u0010\tR\u000e\u0010\n\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\f\u001a\u0004\u0018\u00010\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R \u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00160\u0015X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0017\u0010\u0018\"\u0004\b\u0019\u0010\u001aR\u0014\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u00160\u001cX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\u001f\u001a\u00020 8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b#\u0010$\u001a\u0004\b!\u0010\"R\u001b\u0010%\u001a\u00020&8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b)\u0010$\u001a\u0004\b'\u0010(R.\u0010*\u001a\"\u0012\u0004\u0012\u00020\u0013\u0012\u0006\u0012\u0004\u0018\u00010,0+j\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0006\u0012\u0004\u0018\u00010,`-X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010/\u001a\b\u0012\u0004\u0012\u00020\u00130\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u00101\u001a\b\u0012\u0004\u0012\u00020\u00130\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00102\u001a\u000203X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00104\u001a\u000203X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00105\u001a\u000203X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000207X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00108\u001a\u000203X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u0013X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u000207X\u0082D¢\u0006\u0002\n\u0000R.\u0010;\u001a\"\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u00010+j\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u0001`-X\u0082\u000e¢\u0006\u0002\n\u0000R\u001b\u0010<\u001a\u00020=8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b@\u0010$\u001a\u0004\b>\u0010?¨\u0006\u0090\u0001"}, d2 = {"Lcom/gunes/tv/RadioListFragment;", "Landroidx/fragment/app/Fragment;", "Lcom/gunes/tv/IListFragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentChannelListBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentChannelListBinding;", "categoryAdapter", "Lcom/gunes/tv/CategoryAdapter;", "gridChannelAdapter", "Lcom/gunes/tv/ChannelAdapter;", "gridItemDecoration", "Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;", "itemTouchHelper", "Landroidx/recyclerview/widget/ItemTouchHelper;", "providerId", "", "allChannels", "", "Lcom/gunes/tv/Channel;", "getAllChannels$app_release", "()Ljava/util/List;", "setAllChannels$app_release", "(Ljava/util/List;)V", "favoriteChannels", "", "gson", "Lcom/google/gson/Gson;", "prefsManager", "Lcom/gunes/tv/CategoryPreferenceManager;", "getPrefsManager", "()Lcom/gunes/tv/CategoryPreferenceManager;", "prefsManager$delegate", "Lkotlin/Lazy;", "sortPrefs", "Landroid/content/SharedPreferences;", "getSortPrefs", "()Landroid/content/SharedPreferences;", "sortPrefs$delegate", "categoryScrollStates", "Ljava/util/HashMap;", "Landroid/os/Parcelable;", "Lkotlin/collections/HashMap;", "selectedCountry", "allCountries", "selectedCategory", "allCategories", "isGridMode", "", "isEditMode", "isReordering", "reorderPosition", "", "isMenuVisible", "RECENTLY_WATCHED_KEY", "MAX_RECENT_CHANNELS", "customHeaders", "playerViewModel", "Lcom/gunes/tv/PlayerViewModel;", "getPlayerViewModel", "()Lcom/gunes/tv/PlayerViewModel;", "playerViewModel$delegate", "onHiddenChanged", "", "hidden", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onSaveInstanceState", "outState", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onViewCreated", "view", "saveCurrentSortOrder", "applySavedSortOrder", "channels", "categoryName", "handleGridKey", "currentPos", "keyCode", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "updateViewStyle", "isActive", "setupScrollListener", "hideMenu", "showMenu", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "setupTopMenu", "toggleEditMode", "setupFocusEffect", "showLoading", "showError", "message", "handleChannelLongClick", TvContractCompat.PARAM_CHANNEL, "managedUserListChannelActions", "Lcom/gunes/tv/ChannelActionMenuExtra;", "currentManagedUserM3uProvider", "Lcom/gunes/tv/Provider$M3u8;", "removeChannelFromManagedUserList", "provider", "startReordering", "stopReordering", "buildRadioPlayerChannelList", "handleChannelClick", "setupCategoryAdapter", "showCategorySelectionDialog", "filterChannels", "switchToGridMode", "switchToCategoryMode", "categories", "Lcom/gunes/tv/Category;", "calculateBestSpanCount", "context", "Landroid/content/Context;", "columnWidthDp", "loadChannels", "updateChannels", "headers", "groupChannelsByCategory", "loadFavoriteChannels", "saveFavoriteChannels", "saveRecentlyWatched", "toggleFavoriteChannel", "isFavorite", "updateFavoriteChannels", "saveHorizontalScrollPositions", "restoreHorizontalScrollPositions", "findAndFocusChannel", "channelId", "onDestroyView", "GridSpacingItemDecoration", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class RadioListFragment extends Fragment implements IListFragment {
    private static final String ARG_PROVIDER_ID = "provider_id";
    private FragmentChannelListBinding _binding;
    private CategoryAdapter categoryAdapter;
    private HashMap<String, String> customHeaders;
    private ChannelAdapter gridChannelAdapter;
    private GridSpacingItemDecoration gridItemDecoration;
    private boolean isEditMode;
    private boolean isGridMode;
    private boolean isReordering;
    private ItemTouchHelper itemTouchHelper;
    private String providerId;
    private String selectedCategory;
    private String selectedCountry;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private List<Channel> allChannels = CollectionsKt.emptyList();
    private List<Channel> favoriteChannels = new ArrayList();
    private final Gson gson = new Gson();

    /* JADX INFO: renamed from: prefsManager$delegate, reason: from kotlin metadata */
    private final Lazy prefsManager = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda11
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return RadioListFragment.prefsManager_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: sortPrefs$delegate, reason: from kotlin metadata */
    private final Lazy sortPrefs = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda22
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return RadioListFragment.sortPrefs_delegate$lambda$0(this.f$0);
        }
    });
    private final HashMap<String, Parcelable> categoryScrollStates = new HashMap<>();
    private List<String> allCountries = CollectionsKt.emptyList();
    private List<String> allCategories = CollectionsKt.emptyList();
    private int reorderPosition = -1;
    private boolean isMenuVisible = true;
    private final String RECENTLY_WATCHED_KEY = "recently_watched_radios";
    private final int MAX_RECENT_CHANNELS = 20;

    /* JADX INFO: renamed from: playerViewModel$delegate, reason: from kotlin metadata */
    private final Lazy playerViewModel = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda24
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return RadioListFragment.playerViewModel_delegate$lambda$0(this.f$0);
        }
    });

    @Override // com.gunes.tv.IListFragment
    public /* bridge */ void showRefreshIndicator(boolean z) {
        super.showRefreshIndicator(z);
    }

    @Override // com.gunes.tv.IListFragment
    public /* bridge */ void triggerEpgRefreshIfPossible(String str) {
        super.triggerEpgRefreshIfPossible(str);
    }

    @Override // com.gunes.tv.IListFragment
    public /* bridge */ void updateEpgUrl(String str) {
        super.updateEpgUrl(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final FragmentChannelListBinding getBinding() {
        FragmentChannelListBinding fragmentChannelListBinding = this._binding;
        Intrinsics.checkNotNull(fragmentChannelListBinding);
        return fragmentChannelListBinding;
    }

    public final List<Channel> getAllChannels$app_release() {
        return this.allChannels;
    }

    public final void setAllChannels$app_release(List<Channel> list) {
        Intrinsics.checkNotNullParameter(list, "<set-?>");
        this.allChannels = list;
    }

    private final CategoryPreferenceManager getPrefsManager() {
        return (CategoryPreferenceManager) this.prefsManager.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CategoryPreferenceManager prefsManager_delegate$lambda$0(RadioListFragment radioListFragment) {
        Context contextRequireContext = radioListFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        return new CategoryPreferenceManager(contextRequireContext);
    }

    private final SharedPreferences getSortPrefs() {
        Object value = this.sortPrefs.getValue();
        Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
        return (SharedPreferences) value;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final SharedPreferences sortPrefs_delegate$lambda$0(RadioListFragment radioListFragment) {
        return radioListFragment.requireContext().getSharedPreferences("radio_sort_prefs", 0);
    }

    private final PlayerViewModel getPlayerViewModel() {
        return (PlayerViewModel) this.playerViewModel.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PlayerViewModel playerViewModel_delegate$lambda$0(RadioListFragment radioListFragment) {
        FragmentActivity activity = radioListFragment.getActivity();
        Intrinsics.checkNotNull(activity, "null cannot be cast to non-null type com.gunes.tv.MainActivity");
        return ((MainActivity) activity).getPlayerViewModel$app_release();
    }

    @Override // androidx.fragment.app.Fragment
    public void onHiddenChanged(boolean hidden) {
        final String lastPlayedChannelId;
        View view;
        super.onHiddenChanged(hidden);
        if (hidden || (lastPlayedChannelId = getPlayerViewModel().getLastPlayedChannelId()) == null || (view = getView()) == null) {
            return;
        }
        view.post(new Runnable() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                RadioListFragment.onHiddenChanged$lambda$0$0(this.f$0, lastPlayedChannelId);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onHiddenChanged$lambda$0$0(RadioListFragment radioListFragment, String str) {
        if (radioListFragment._binding == null || !radioListFragment.isAdded()) {
            return;
        }
        radioListFragment.findAndFocusChannel(str);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.providerId = arguments.getString(ARG_PROVIDER_ID);
        }
        if (savedInstanceState != null) {
            this.isGridMode = savedInstanceState.getBoolean("isGridMode", false);
            this.selectedCategory = savedInstanceState.getString("selectedCategory");
            this.selectedCountry = savedInstanceState.getString("selectedCountry");
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle outState) {
        Intrinsics.checkNotNullParameter(outState, "outState");
        super.onSaveInstanceState(outState);
        outState.putBoolean("isGridMode", this.isGridMode);
        outState.putString("selectedCategory", this.selectedCategory);
        outState.putString("selectedCountry", this.selectedCountry);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = FragmentChannelListBinding.inflate(inflater, container, false);
        ConstraintLayout root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        loadFavoriteChannels();
        setupCategoryAdapter();
        setupTopMenu();
        setupScrollListener();
        getBinding().contentLayout.setVisibility(8);
        OnBackPressedDispatcher onBackPressedDispatcher = requireActivity().getOnBackPressedDispatcher();
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        onBackPressedDispatcher.addCallback(viewLifecycleOwner, new AnonymousClass1());
        if (!this.allChannels.isEmpty() && (this.selectedCategory != null || this.selectedCountry != null)) {
            filterChannels();
        }
        loadChannels();
        if (savedInstanceState != null && this.isGridMode && this.selectedCategory != null) {
            view.post(new Runnable() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda20
                @Override // java.lang.Runnable
                public final void run() {
                    RadioListFragment.onViewCreated$lambda$0(this.f$0);
                }
            });
        }
        getBinding().categoryRecyclerView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda21
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                return RadioListFragment.onViewCreated$lambda$1(this.f$0, view2, i, keyEvent);
            }
        });
    }

    /* JADX INFO: renamed from: com.gunes.tv.RadioListFragment$onViewCreated$1, reason: invalid class name */
    /* JADX INFO: compiled from: RadioListFragment.kt */
    @Metadata(d1 = {"\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H\u0016¨\u0006\u0004"}, d2 = {"com/gunes/tv/RadioListFragment$onViewCreated$1", "Landroidx/activity/OnBackPressedCallback;", "handleOnBackPressed", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class AnonymousClass1 extends OnBackPressedCallback {
        AnonymousClass1() {
            super(true);
        }

        @Override // androidx.activity.OnBackPressedCallback
        public void handleOnBackPressed() {
            if (RadioListFragment.this.isReordering) {
                RadioListFragment.this.stopReordering();
                return;
            }
            if (RadioListFragment.this.isEditMode) {
                RadioListFragment.this.toggleEditMode();
                return;
            }
            if (RadioListFragment.this.isGridMode) {
                RadioListFragment.this.selectedCategory = null;
                RadioListFragment.this.getBinding().btnCategoryFilter.setText(RadioListFragment.this.getString(R.string.ui_categories));
                RadioListFragment.this.filterChannels();
                RecyclerView recyclerView = RadioListFragment.this.getBinding().categoryRecyclerView;
                final RadioListFragment radioListFragment = RadioListFragment.this;
                recyclerView.post(new Runnable() { // from class: com.gunes.tv.RadioListFragment$onViewCreated$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        RadioListFragment.AnonymousClass1.handleOnBackPressed$lambda$0(radioListFragment);
                    }
                });
                return;
            }
            setEnabled(false);
            RadioListFragment.this.requireActivity().onBackPressed();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void handleOnBackPressed$lambda$0(RadioListFragment radioListFragment) {
            RecyclerView.LayoutManager layoutManager = radioListFragment.getBinding().categoryRecyclerView.getLayoutManager();
            if (layoutManager != null) {
                layoutManager.scrollToPosition(0);
            }
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = radioListFragment.getBinding().categoryRecyclerView.findViewHolderForAdapterPosition(0);
            View view = viewHolderFindViewHolderForAdapterPosition != null ? viewHolderFindViewHolderForAdapterPosition.itemView : null;
            if (view != null) {
                view.requestFocus();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$0(RadioListFragment radioListFragment) {
        try {
            List<Channel> list = radioListFragment.allChannels;
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                Channel channel = (Channel) obj;
                String category = channel.getCategory();
                if (category == null && (category = channel.getCountry()) == null) {
                    category = "Diğer";
                }
                if (Intrinsics.areEqual(category, radioListFragment.selectedCategory)) {
                    arrayList.add(obj);
                }
            }
            String str = radioListFragment.selectedCategory;
            Intrinsics.checkNotNull(str);
            List<Channel> listApplySavedSortOrder = radioListFragment.applySavedSortOrder(arrayList, str);
            if (listApplySavedSortOrder.isEmpty()) {
                return;
            }
            radioListFragment.switchToGridMode(listApplySavedSortOrder);
        } catch (Exception e) {
            Log.e("RadioListFragment", "Grid Restore Error", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onViewCreated$lambda$1(RadioListFragment radioListFragment, View view, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() == 0 && i == 19) {
            RecyclerView.LayoutManager layoutManager = radioListFragment.getBinding().categoryRecyclerView.getLayoutManager();
            LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
            if (linearLayoutManager != null && linearLayoutManager.findFirstVisibleItemPosition() == 0) {
                radioListFragment.showMenu();
                radioListFragment.getBinding().btnCategoryFilter.requestFocus();
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void saveCurrentSortOrder() {
        ChannelAdapter channelAdapter;
        if (!this.isGridMode || (channelAdapter = this.gridChannelAdapter) == null || this.selectedCategory == null) {
            return;
        }
        Intrinsics.checkNotNull(channelAdapter);
        List<Channel> channels$app_release = channelAdapter.getChannels$app_release();
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(channels$app_release, 10));
        Iterator<T> it = channels$app_release.iterator();
        while (it.hasNext()) {
            arrayList.add(((Channel) it.next()).getId());
        }
        String json = this.gson.toJson(arrayList);
        getSortPrefs().edit().putString("order_" + this.selectedCategory, json).apply();
    }

    private final List<Channel> applySavedSortOrder(List<Channel> channels, String categoryName) {
        Object next;
        String string = getSortPrefs().getString("order_" + categoryName, null);
        if (string != null) {
            try {
                Object objFromJson = this.gson.fromJson(string, new TypeToken<List<? extends String>>() { // from class: com.gunes.tv.RadioListFragment$applySavedSortOrder$type$1
                }.getType());
                Intrinsics.checkNotNullExpressionValue(objFromJson, "fromJson(...)");
                ArrayList arrayList = new ArrayList();
                List<Channel> mutableList = CollectionsKt.toMutableList((Collection) channels);
                for (String str : (List) objFromJson) {
                    Iterator it = mutableList.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!Intrinsics.areEqual(((Channel) next).getId(), str));
                    Channel channel = (Channel) next;
                    if (channel != null) {
                        channel.setP(arrayList.size());
                        arrayList.add(channel);
                        mutableList.remove(channel);
                    }
                }
                if (mutableList.size() > 1) {
                    CollectionsKt.sortWith(mutableList, new Comparator() { // from class: com.gunes.tv.RadioListFragment$applySavedSortOrder$$inlined$sortBy$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(Integer.valueOf(((Channel) t).getP()), Integer.valueOf(((Channel) t2).getP()));
                        }
                    });
                }
                for (Channel channel2 : mutableList) {
                    channel2.setP(arrayList.size());
                    arrayList.add(channel2);
                }
                return arrayList;
            } catch (Exception unused) {
                return CollectionsKt.sortedWith(channels, new Comparator() { // from class: com.gunes.tv.RadioListFragment$applySavedSortOrder$$inlined$sortedBy$2
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        return ComparisonsKt.compareValues(Integer.valueOf(((Channel) t).getP()), Integer.valueOf(((Channel) t2).getP()));
                    }
                });
            }
        }
        return CollectionsKt.sortedWith(channels, new Comparator() { // from class: com.gunes.tv.RadioListFragment$applySavedSortOrder$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(((Channel) t).getP()), Integer.valueOf(((Channel) t2).getP()));
            }
        });
    }

    private final boolean handleGridKey(int currentPos, int keyCode, KeyEvent event) {
        int i;
        if (this.isReordering && this.isGridMode && this.gridChannelAdapter != null && event.getAction() == 0) {
            RecyclerView.LayoutManager layoutManager = getBinding().categoryRecyclerView.getLayoutManager();
            Intrinsics.checkNotNull(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
            int spanCount = ((GridLayoutManager) layoutManager).getSpanCount();
            ChannelAdapter channelAdapter = this.gridChannelAdapter;
            Intrinsics.checkNotNull(channelAdapter);
            if (keyCode != 4) {
                if (keyCode != 66) {
                    switch (keyCode) {
                        case 19:
                            i = currentPos - spanCount;
                            break;
                        case 20:
                            i = currentPos + spanCount;
                            break;
                        case 21:
                            i = currentPos - 1;
                            break;
                        case 22:
                            i = currentPos + 1;
                            break;
                        case 23:
                            break;
                        default:
                            i = -1;
                            break;
                    }
                    if (i >= 0 && i < channelAdapter.getItemCount()) {
                        channelAdapter.moveItem(currentPos, i);
                        this.reorderPosition = i;
                        channelAdapter.setDragPosition(i);
                        getBinding().categoryRecyclerView.scrollToPosition(i);
                    }
                    return true;
                }
                stopReordering();
                return true;
            }
        }
        return false;
    }

    private final void updateViewStyle(View view, boolean isActive) {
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
            if (view instanceof MaterialButton) {
                MaterialButton materialButton = (MaterialButton) view;
                materialButton.setTextColor(iCategoryActionText);
                materialButton.setIconTint(ColorStateList.valueOf(iCategoryActionText));
            }
            if (view instanceof ImageButton) {
                ((ImageButton) view).setImageTintList(ColorStateList.valueOf(iCategoryActionText));
                return;
            }
            return;
        }
        int iAccent = AppColors.INSTANCE.accent(context);
        view.setBackgroundTintList(ColorStateList.valueOf(isActive ? iAccent : AppColors.INSTANCE.surface(context)));
        if (view instanceof MaterialButton) {
            MaterialButton materialButton2 = (MaterialButton) view;
            if (!isActive) {
                iAccent = AppColors.INSTANCE.text(context);
            }
            materialButton2.setStrokeColor(ColorStateList.valueOf(iAccent));
        }
    }

    private final void setupScrollListener() {
        getBinding().categoryRecyclerView.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.gunes.tv.RadioListFragment.setupScrollListener.1
            @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
            public void onScrolled(RecyclerView recyclerView, int dx, int dy) {
                Intrinsics.checkNotNullParameter(recyclerView, "recyclerView");
                super.onScrolled(recyclerView, dx, dy);
                RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
                LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
                int iFindFirstVisibleItemPosition = linearLayoutManager != null ? linearLayoutManager.findFirstVisibleItemPosition() : 0;
                int iComputeVerticalScrollOffset = recyclerView.computeVerticalScrollOffset();
                if ((iFindFirstVisibleItemPosition == 0 || dy < -10 || iComputeVerticalScrollOffset == 0) && !RadioListFragment.this.isMenuVisible) {
                    RadioListFragment.this.showMenu();
                } else if ((iFindFirstVisibleItemPosition > 0 || dy > 10) && RadioListFragment.this.isMenuVisible) {
                    RadioListFragment.this.hideMenu();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void hideMenu() {
        getBinding().topMenuContainer.post(new Runnable() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                RadioListFragment.hideMenu$lambda$0(this.f$0);
            }
        });
        this.isMenuVisible = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void hideMenu$lambda$0(RadioListFragment radioListFragment) {
        radioListFragment.getBinding().topMenuContainer.animate().translationY((-radioListFragment.getBinding().topMenuContainer.getHeight()) - 60.0f).alpha(0.0f).setInterpolator(new DecelerateInterpolator()).setDuration(300L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showMenu() {
        getBinding().topMenuContainer.animate().translationY(0.0f).alpha(1.0f).setInterpolator(new DecelerateInterpolator()).setDuration(300L).start();
        this.isMenuVisible = true;
    }

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onConfigurationChanged(newConfig);
        if (this._binding == null || !isAdded() || !this.isGridMode || this.selectedCategory == null) {
            return;
        }
        filterChannels();
    }

    private final void setupTopMenu() {
        getBinding().btnOpenSearch.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RadioListFragment.setupTopMenu$lambda$0(this.f$0, view);
            }
        });
        getBinding().btnCategoryFilter.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showCategorySelectionDialog();
            }
        });
        getBinding().btnSort.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.toggleEditMode();
            }
        });
        ImageButton btnOpenSearch = getBinding().btnOpenSearch;
        Intrinsics.checkNotNullExpressionValue(btnOpenSearch, "btnOpenSearch");
        setupFocusEffect(btnOpenSearch);
        MaterialButton btnCategoryFilter = getBinding().btnCategoryFilter;
        Intrinsics.checkNotNullExpressionValue(btnCategoryFilter, "btnCategoryFilter");
        setupFocusEffect(btnCategoryFilter);
        MaterialButton btnSort = getBinding().btnSort;
        Intrinsics.checkNotNullExpressionValue(btnSort, "btnSort");
        setupFocusEffect(btnSort);
        updateViewStyle(getBinding().btnCategoryFilter, false);
        updateViewStyle(getBinding().btnSort, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopMenu$lambda$0(RadioListFragment radioListFragment, View view) {
        radioListFragment.getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(radioListFragment).add(R.id.main_content, ChannelSearchFragment.Companion.newInstance$default(ChannelSearchFragment.INSTANCE, "radio", null, false, 6, null)).addToBackStack(null).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void toggleEditMode() {
        if (!this.isGridMode || this.gridChannelAdapter == null) {
            Toast.makeText(getContext(), getString(R.string.toast_select_category_to_edit), 0).show();
            return;
        }
        boolean z = this.isEditMode;
        this.isEditMode = !z;
        if (!z) {
            getBinding().btnSort.setText(getString(R.string.ui_done));
            getBinding().btnSort.setIconResource(R.drawable.ic_check);
            Toast.makeText(getContext(), getString(R.string.toast_edit_mode_radio_instruction), 1).show();
        } else {
            saveCurrentSortOrder();
            getBinding().btnSort.setText(getString(R.string.ui_d_zenle));
            getBinding().btnSort.setIconResource(R.drawable.ic_sort);
            stopReordering();
            Toast.makeText(getContext(), getString(R.string.toast_sort_saved), 0).show();
        }
        updateViewStyle(getBinding().btnSort, this.isEditMode);
    }

    private final void setupFocusEffect(View view) {
        view.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda30
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view2, boolean z) {
                RadioListFragment.setupFocusEffect$lambda$0(this.f$0, view2, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupFocusEffect$lambda$0(RadioListFragment radioListFragment, View view, boolean z) {
        radioListFragment.updateViewStyle(view, ((view.getId() == R.id.btn_sort) && radioListFragment.isEditMode) ? true : (!(view.getId() == R.id.btn_category_filter) || radioListFragment.selectedCategory == null) ? z : true);
        view.animate().scaleX(z ? 1.1f : 1.0f).scaleY(z ? 1.1f : 1.0f).setDuration(150L).start();
        if (!z || radioListFragment.isMenuVisible) {
            return;
        }
        radioListFragment.showMenu();
    }

    @Override // com.gunes.tv.IListFragment
    public void showLoading() {
        if (this._binding == null) {
            return;
        }
        getBinding().errorAnimationView.cancelAnimation();
        getBinding().errorLayout.setVisibility(8);
        getBinding().contentLayout.setVisibility(8);
        getBinding().loadingAnimationView.setVisibility(0);
        getBinding().loadingAnimationView.playAnimation();
    }

    @Override // com.gunes.tv.IListFragment
    public void showError(String message) {
        Intrinsics.checkNotNullParameter(message, "message");
        if (this._binding == null) {
            return;
        }
        getBinding().loadingAnimationView.cancelAnimation();
        getBinding().loadingAnimationView.setVisibility(8);
        getBinding().contentLayout.setVisibility(8);
        getBinding().errorLayout.setVisibility(0);
        getBinding().errorTextView.setText(message);
        getBinding().errorAnimationView.playAnimation();
    }

    private final void handleChannelLongClick(final Channel channel) {
        if (!this.isGridMode || this.gridChannelAdapter == null) {
            return;
        }
        if (!this.isEditMode) {
            List<Channel> list = this.favoriteChannels;
            boolean z = false;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    if (Intrinsics.areEqual(((Channel) it.next()).getId(), channel.getId())) {
                        z = true;
                        break;
                    }
                }
            }
            ChannelActionMenuKt.showLiveChannelActionMenu(this, channel, "radio", this.providerId, z, new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda19
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return RadioListFragment.handleChannelLongClick$lambda$1(this.f$0, channel, ((Boolean) obj).booleanValue());
                }
            }, managedUserListChannelActions(channel));
            return;
        }
        startReordering(channel);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit handleChannelLongClick$lambda$1(RadioListFragment radioListFragment, Channel channel, boolean z) {
        radioListFragment.toggleFavoriteChannel(channel, z);
        return Unit.INSTANCE;
    }

    private final List<ChannelActionMenuExtra> managedUserListChannelActions(final Channel channel) {
        final Provider.M3u8 m3u8CurrentManagedUserM3uProvider = currentManagedUserM3uProvider();
        if (m3u8CurrentManagedUserM3uProvider == null) {
            return CollectionsKt.emptyList();
        }
        String string = getString(R.string.channel_action_remove_from_user_list);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        return CollectionsKt.listOf(new ChannelActionMenuExtra(string, new Function0() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return RadioListFragment.managedUserListChannelActions$lambda$0(this.f$0, m3u8CurrentManagedUserM3uProvider, channel);
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit managedUserListChannelActions$lambda$0(RadioListFragment radioListFragment, Provider.M3u8 m3u8, Channel channel) {
        radioListFragment.removeChannelFromManagedUserList(m3u8, channel);
        return Unit.INSTANCE;
    }

    private final Provider.M3u8 currentManagedUserM3uProvider() {
        String str;
        Object next;
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null || (str = this.providerId) == null) {
            return null;
        }
        List<Provider> providers = mainActivity.getProviders();
        ArrayList arrayList = new ArrayList();
        for (Object obj : providers) {
            if (obj instanceof Provider.M3u8) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((Provider.M3u8) next).getId(), str));
        Provider.M3u8 m3u8 = (Provider.M3u8) next;
        if (m3u8 != null && UserM3uListManagerKt.isManagedUserM3uProvider(mainActivity, m3u8)) {
            return m3u8;
        }
        return null;
    }

    private final void removeChannelFromManagedUserList(Provider.M3u8 provider, Channel channel) {
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C06581(mainActivity, provider, channel, this, this, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.RadioListFragment$removeChannelFromManagedUserList$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: RadioListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.RadioListFragment$removeChannelFromManagedUserList$1", f = "RadioListFragment.kt", i = {0}, l = {490}, m = "invokeSuspend", n = {"result"}, s = {"L$0"}, v = 1)
    static final class C06581 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Channel $channel;
        final /* synthetic */ RadioListFragment $fragment;
        final /* synthetic */ MainActivity $mainActivity;
        final /* synthetic */ Provider.M3u8 $provider;
        Object L$0;
        int label;
        final /* synthetic */ RadioListFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06581(MainActivity mainActivity, Provider.M3u8 m3u8, Channel channel, RadioListFragment radioListFragment, RadioListFragment radioListFragment2, Continuation<? super C06581> continuation) {
            super(2, continuation);
            this.$mainActivity = mainActivity;
            this.$provider = m3u8;
            this.$channel = channel;
            this.this$0 = radioListFragment;
            this.$fragment = radioListFragment2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06581(this.$mainActivity, this.$provider, this.$channel, this.this$0, this.$fragment, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06581) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                RemoveChannelFromManagedUserM3uListResult removeChannelFromManagedUserM3uListResultRemoveChannelFromManagedUserM3uList = UserM3uListManagerKt.removeChannelFromManagedUserM3uList(this.$mainActivity, this.$provider.getId(), this.$channel);
                if (removeChannelFromManagedUserM3uListResultRemoveChannelFromManagedUserM3uList != null && removeChannelFromManagedUserM3uListResultRemoveChannelFromManagedUserM3uList.getRemoved()) {
                    Toast.makeText(this.this$0.requireContext(), this.this$0.getString(R.string.toast_channel_removed_from_user_list, this.$channel.getName(), removeChannelFromManagedUserM3uListResultRemoveChannelFromManagedUserM3uList.getListName()), 0).show();
                    this.L$0 = SpillingKt.nullOutSpilledVariable(removeChannelFromManagedUserM3uListResultRemoveChannelFromManagedUserM3uList);
                    this.label = 1;
                    if (MainActivityChannelFetchKt.invalidateLiveChannelCache(this.$mainActivity, this.$provider.getId(), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    Toast.makeText(this.this$0.requireContext(), this.this$0.getString(R.string.toast_channel_remove_from_user_list_failed, this.$provider.getName()), 0).show();
                }
                return Unit.INSTANCE;
            }
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            if (this.$fragment.isAdded() && Intrinsics.areEqual(this.$fragment.providerId, this.$provider.getId())) {
                MainActivityChannelFetchKt.fetchChannels(this.$mainActivity, this.$provider);
            }
            return Unit.INSTANCE;
        }
    }

    private final void startReordering(Channel channel) {
        if (this.isReordering) {
            return;
        }
        ChannelAdapter channelAdapter = this.gridChannelAdapter;
        Intrinsics.checkNotNull(channelAdapter);
        Iterator<Channel> it = channelAdapter.getChannels$app_release().iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(it.next().getId(), channel.getId())) {
                break;
            } else {
                i++;
            }
        }
        this.reorderPosition = i;
        if (i != -1) {
            this.isReordering = true;
            ChannelAdapter channelAdapter2 = this.gridChannelAdapter;
            Intrinsics.checkNotNull(channelAdapter2);
            channelAdapter2.setDragPosition(this.reorderPosition);
            ChannelAdapter channelAdapter3 = this.gridChannelAdapter;
            Intrinsics.checkNotNull(channelAdapter3);
            channelAdapter3.notifyItemChanged(this.reorderPosition);
            if (this.isEditMode) {
                return;
            }
            Toast.makeText(getContext(), getString(R.string.toast_reorder_use_direction_keys), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void stopReordering() {
        ChannelAdapter channelAdapter;
        if (!this.isReordering || (channelAdapter = this.gridChannelAdapter) == null) {
            return;
        }
        this.isReordering = false;
        Intrinsics.checkNotNull(channelAdapter);
        int dragPosition = channelAdapter.getDragPosition();
        ChannelAdapter channelAdapter2 = this.gridChannelAdapter;
        Intrinsics.checkNotNull(channelAdapter2);
        channelAdapter2.setDragPosition(-1);
        if (dragPosition != -1) {
            ChannelAdapter channelAdapter3 = this.gridChannelAdapter;
            Intrinsics.checkNotNull(channelAdapter3);
            channelAdapter3.notifyItemChanged(dragPosition);
        }
        if (this.isEditMode) {
            saveCurrentSortOrder();
        }
        if (Intrinsics.areEqual(this.selectedCategory, "Favori Kanallar") || Intrinsics.areEqual(this.selectedCategory, "Favoriler")) {
            this.favoriteChannels.clear();
            List<Channel> list = this.favoriteChannels;
            ChannelAdapter channelAdapter4 = this.gridChannelAdapter;
            Intrinsics.checkNotNull(channelAdapter4);
            list.addAll(channelAdapter4.getChannels$app_release());
            saveFavoriteChannels();
            Toast.makeText(getContext(), getString(R.string.toast_favorite_sort_updated), 0).show();
        }
    }

    private final List<Channel> buildRadioPlayerChannelList() {
        List<Category> listGroupChannelsByCategory = groupChannelsByCategory(this.allChannels);
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = listGroupChannelsByCategory.iterator();
        while (it.hasNext()) {
            CollectionsKt.addAll(arrayList, ((Category) it.next()).getChannels());
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.isEmpty()) {
            arrayList2 = this.allChannels;
        }
        return arrayList2;
    }

    private final void handleChannelClick(Channel channel) {
        String youtube_channel_id;
        if (this.isReordering) {
            stopReordering();
            return;
        }
        if (this.isEditMode) {
            startReordering(channel);
            return;
        }
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        saveRecentlyWatched(channel);
        if (Intrinsics.areEqual(channel.getStream_type(), "youtube") && (youtube_channel_id = channel.getYoutube_channel_id()) != null && youtube_channel_id.length() != 0) {
            mainActivity.fetchAndPlayYouTubeLiveStream(channel.getYoutube_channel_id(), channel.getName());
            return;
        }
        MainActivityNotificationKt.showPlaybackNotification(mainActivity, channel.getName(), channel.getUrl(), channel.getLogo());
        List<Channel> listBuildRadioPlayerChannelList = buildRadioPlayerChannelList();
        Iterator<Channel> it = listBuildRadioPlayerChannelList.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(it.next().getId(), channel.getId())) {
                break;
            } else {
                i++;
            }
        }
        Integer numValueOf = Integer.valueOf(i);
        if (numValueOf.intValue() == -1) {
            numValueOf = null;
        }
        PlayerViewModel.load$default(getPlayerViewModel(), new ChannelGenerator(new ArrayList(listBuildRadioPlayerChannelList), numValueOf != null ? numValueOf.intValue() : 0), this.customHeaders, true, null, 8, null);
        getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(this).add(R.id.main_content, PlayerFragment.Companion.newInstance$default(PlayerFragment.INSTANCE, null, 1, null)).addToBackStack(null).commit();
    }

    private final void setupCategoryAdapter() {
        this.categoryAdapter = new CategoryAdapter(new ArrayList(), this.categoryScrollStates, new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda8
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return RadioListFragment.setupCategoryAdapter$lambda$0(this.f$0, (Channel) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return RadioListFragment.setupCategoryAdapter$lambda$1(this.f$0, (Channel) obj, ((Boolean) obj2).booleanValue());
            }
        }, new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return RadioListFragment.setupCategoryAdapter$lambda$2(this.f$0, (Channel) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return RadioListFragment.setupCategoryAdapter$lambda$3(this.f$0, (String) obj);
            }
        }, null, null, 192, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$0(RadioListFragment radioListFragment, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        radioListFragment.handleChannelClick(ch);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$1(RadioListFragment radioListFragment, Channel ch, boolean z) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        radioListFragment.toggleFavoriteChannel(ch, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$2(RadioListFragment radioListFragment, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        radioListFragment.handleChannelLongClick(ch);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupCategoryAdapter$lambda$3(RadioListFragment radioListFragment, String catName) {
        Intrinsics.checkNotNullParameter(catName, "catName");
        radioListFragment.selectedCategory = catName;
        radioListFragment.getBinding().btnCategoryFilter.setText(catName);
        radioListFragment.filterChannels();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showCategorySelectionDialog() {
        List<String> list = this.allCategories;
        if (list.isEmpty()) {
            return;
        }
        final String string = getString(R.string.ui_show_all);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            String str = (String) obj;
            if (!Intrinsics.areEqual(str, string) && !Intrinsics.areEqual(str, "Tümünü Göster")) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        CategoryPreferenceManager prefsManager = getPrefsManager();
        String str2 = this.providerId;
        if (str2 == null) {
            str2 = "";
        }
        List mutableList = CollectionsKt.toMutableList((Collection) prefsManager.sortCategories(arrayList2, str2, "radio_channel"));
        mutableList.add(0, string);
        View viewInflate = LayoutInflater.from(requireContext()).inflate(R.layout.dialog_category_sort, (ViewGroup) null);
        final RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(R.id.recycler_categories);
        Button button = (Button) viewInflate.findViewById(R.id.btn_close_dialog);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(requireContext()).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        final ItemTouchHelper itemTouchHelper = new ItemTouchHelper(new ItemTouchHelper.SimpleCallback() { // from class: com.gunes.tv.RadioListFragment$showCategorySelectionDialog$itemTouchHelper$1
            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean isLongPressDragEnabled() {
                return false;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSwiped(RecyclerView.ViewHolder vh, int direction) {
                Intrinsics.checkNotNullParameter(vh, "vh");
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean onMove(RecyclerView rv, RecyclerView.ViewHolder vh, RecyclerView.ViewHolder target) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(vh, "vh");
                Intrinsics.checkNotNullParameter(target, "target");
                RecyclerView.Adapter adapter = rv.getAdapter();
                CategorySortAdapter categorySortAdapter = adapter instanceof CategorySortAdapter ? (CategorySortAdapter) adapter : null;
                if (categorySortAdapter != null) {
                    return categorySortAdapter.onItemMove(vh.getBindingAdapterPosition(), target.getBindingAdapterPosition());
                }
                return false;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void clearView(RecyclerView rv, RecyclerView.ViewHolder vh) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(vh, "vh");
                super.clearView(rv, vh);
                RecyclerView.Adapter adapter = rv.getAdapter();
                CategorySortAdapter categorySortAdapter = adapter instanceof CategorySortAdapter ? (CategorySortAdapter) adapter : null;
                if (categorySortAdapter != null) {
                    categorySortAdapter.stopSelection();
                }
            }
        });
        CategorySortAdapter categorySortAdapter = new CategorySortAdapter(mutableList, new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return RadioListFragment.showCategorySelectionDialog$lambda$1(string, this, alertDialogCreate, (String) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return RadioListFragment.showCategorySelectionDialog$lambda$2(this.f$0, string, (List) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda16
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return RadioListFragment.showCategorySelectionDialog$lambda$3(itemTouchHelper, (RecyclerView.ViewHolder) obj2);
            }
        }, new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda17
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return RadioListFragment.showCategorySelectionDialog$lambda$4(recyclerView, ((Integer) obj2).intValue());
            }
        });
        recyclerView.setLayoutManager(new LinearLayoutManager(getContext()));
        recyclerView.setAdapter(categorySortAdapter);
        itemTouchHelper.attachToRecyclerView(recyclerView);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$1(String str, RadioListFragment radioListFragment, AlertDialog alertDialog, String selected) {
        Intrinsics.checkNotNullParameter(selected, "selected");
        if (Intrinsics.areEqual(selected, str) || Intrinsics.areEqual(selected, "Tümünü Göster")) {
            radioListFragment.selectedCategory = null;
            radioListFragment.getBinding().btnCategoryFilter.setText(radioListFragment.getString(R.string.ui_categories));
        } else {
            radioListFragment.selectedCategory = selected;
            radioListFragment.getBinding().btnCategoryFilter.setText(selected);
        }
        radioListFragment.filterChannels();
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$2(RadioListFragment radioListFragment, String str, List newList) {
        Intrinsics.checkNotNullParameter(newList, "newList");
        ArrayList arrayList = new ArrayList();
        for (Object obj : newList) {
            String str2 = (String) obj;
            if (!Intrinsics.areEqual(str2, str) && !Intrinsics.areEqual(str2, "Tümünü Göster")) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        CategoryPreferenceManager prefsManager = radioListFragment.getPrefsManager();
        String str3 = radioListFragment.providerId;
        if (str3 == null) {
            str3 = "";
        }
        prefsManager.saveCategoryOrder(arrayList2, str3, "radio_channel");
        if (radioListFragment.selectedCategory == null) {
            radioListFragment.filterChannels();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$3(ItemTouchHelper itemTouchHelper, RecyclerView.ViewHolder vh) {
        Intrinsics.checkNotNullParameter(vh, "vh");
        itemTouchHelper.startDrag(vh);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$4(final RecyclerView recyclerView, final int i) {
        recyclerView.smoothScrollToPosition(i);
        recyclerView.post(new Runnable() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                RadioListFragment.showCategorySelectionDialog$lambda$4$0(recyclerView, i);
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
    public final void filterChannels() {
        try {
            ArrayList arrayList = this.allChannels;
            if (this.selectedCountry != null) {
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : arrayList) {
                    if (Intrinsics.areEqual(((Channel) obj).getCountry(), this.selectedCountry)) {
                        arrayList2.add(obj);
                    }
                }
                arrayList = arrayList2;
            }
            if (this.selectedCategory == null) {
                List<Category> listGroupChannelsByCategory = groupChannelsByCategory(arrayList);
                ArrayList arrayList3 = new ArrayList();
                if (!this.favoriteChannels.isEmpty()) {
                    arrayList3.add(new Category("Favori Radyolar", CollectionsKt.toList(this.favoriteChannels)));
                }
                arrayList3.addAll(listGroupChannelsByCategory);
                switchToCategoryMode(arrayList3);
            } else {
                ArrayList arrayList4 = new ArrayList();
                for (Object obj2 : arrayList) {
                    Channel channel = (Channel) obj2;
                    String category = channel.getCategory();
                    if (category == null && (category = channel.getCountry()) == null) {
                        category = "Diğer";
                    }
                    if (Intrinsics.areEqual(category, this.selectedCategory)) {
                        arrayList4.add(obj2);
                    }
                }
                ArrayList arrayList5 = arrayList4;
                if (Intrinsics.areEqual(this.selectedCategory, "Favori Kanallar") && !this.favoriteChannels.isEmpty()) {
                    switchToGridMode(this.favoriteChannels);
                } else {
                    String str = this.selectedCategory;
                    Intrinsics.checkNotNull(str);
                    switchToGridMode(applySavedSortOrder(arrayList5, str));
                }
            }
            updateViewStyle(getBinding().btnCategoryFilter, this.selectedCategory != null);
            if (this.selectedCategory == null && this.isEditMode) {
                toggleEditMode();
            }
        } catch (Exception e) {
            Log.e("RadioListFragment", "Filter Error", e);
        }
    }

    private final void switchToGridMode(List<Channel> channels) {
        if (this._binding == null || !isAdded()) {
            return;
        }
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iCalculateBestSpanCount = calculateBestSpanCount(contextRequireContext, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA);
        getBinding().categoryRecyclerView.setLayoutManager(new GridLayoutManager(getContext(), iCalculateBestSpanCount));
        GridSpacingItemDecoration gridSpacingItemDecoration = this.gridItemDecoration;
        if (gridSpacingItemDecoration != null) {
            try {
                getBinding().categoryRecyclerView.removeItemDecoration(gridSpacingItemDecoration);
            } catch (Exception unused) {
            }
        }
        this.gridItemDecoration = new GridSpacingItemDecoration(iCalculateBestSpanCount, 8, true);
        RecyclerView recyclerView = getBinding().categoryRecyclerView;
        GridSpacingItemDecoration gridSpacingItemDecoration2 = this.gridItemDecoration;
        Intrinsics.checkNotNull(gridSpacingItemDecoration2);
        recyclerView.addItemDecoration(gridSpacingItemDecoration2);
        ChannelAdapter channelAdapter = this.gridChannelAdapter;
        if (channelAdapter == null) {
            this.gridChannelAdapter = new ChannelAdapter(CollectionsKt.toMutableList((Collection) channels), new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda26
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return RadioListFragment.switchToGridMode$lambda$1(this.f$0, (Channel) obj);
                }
            }, new Function2() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda27
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return RadioListFragment.switchToGridMode$lambda$2(this.f$0, (Channel) obj, ((Boolean) obj2).booleanValue());
                }
            }, new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda28
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return RadioListFragment.switchToGridMode$lambda$3(this.f$0, (Channel) obj);
                }
            }, false, new Function3() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda29
                @Override // kotlin.jvm.functions.Function3
                public final Object invoke(Object obj, Object obj2, Object obj3) {
                    return Boolean.valueOf(RadioListFragment.switchToGridMode$lambda$4(this.f$0, ((Integer) obj).intValue(), ((Integer) obj2).intValue(), (KeyEvent) obj3));
                }
            }, null, 80, null);
        } else if (channelAdapter != null) {
            List<Channel> list = this.favoriteChannels;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            channelAdapter.updateChannels(channels, CollectionsKt.toSet(arrayList));
        }
        getBinding().categoryRecyclerView.setAdapter(this.gridChannelAdapter);
        ItemTouchHelper.Callback callback = new ItemTouchHelper.Callback() { // from class: com.gunes.tv.RadioListFragment$switchToGridMode$callback$1
            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSwiped(RecyclerView.ViewHolder viewHolder, int direction) {
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public int getMovementFlags(RecyclerView rv, RecyclerView.ViewHolder vh) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(vh, "vh");
                return ItemTouchHelper.Callback.makeMovementFlags(15, 0);
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void onSelectedChanged(RecyclerView.ViewHolder viewHolder, int actionState) {
                super.onSelectedChanged(viewHolder, actionState);
                if (actionState != 2 || viewHolder == null) {
                    return;
                }
                ChannelAdapter channelAdapter2 = this.this$0.gridChannelAdapter;
                if (channelAdapter2 != null) {
                    channelAdapter2.setDragPosition(viewHolder.getBindingAdapterPosition());
                }
                viewHolder.itemView.animate().scaleX(1.15f).scaleY(1.15f).setDuration(100L).start();
                viewHolder.itemView.setAlpha(0.9f);
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean onMove(RecyclerView rv, RecyclerView.ViewHolder vh, RecyclerView.ViewHolder target) {
                Intrinsics.checkNotNullParameter(rv, "rv");
                Intrinsics.checkNotNullParameter(vh, "vh");
                Intrinsics.checkNotNullParameter(target, "target");
                int bindingAdapterPosition = vh.getBindingAdapterPosition();
                int bindingAdapterPosition2 = target.getBindingAdapterPosition();
                ChannelAdapter channelAdapter2 = this.this$0.gridChannelAdapter;
                if (channelAdapter2 == null) {
                    return true;
                }
                channelAdapter2.moveItem(bindingAdapterPosition, bindingAdapterPosition2);
                return true;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public boolean isLongPressDragEnabled() {
                return this.this$0.isEditMode;
            }

            @Override // androidx.recyclerview.widget.ItemTouchHelper.Callback
            public void clearView(RecyclerView recyclerView2, RecyclerView.ViewHolder viewHolder) {
                Intrinsics.checkNotNullParameter(recyclerView2, "recyclerView");
                Intrinsics.checkNotNullParameter(viewHolder, "viewHolder");
                super.clearView(recyclerView2, viewHolder);
                ChannelAdapter channelAdapter2 = this.this$0.gridChannelAdapter;
                if (channelAdapter2 != null) {
                    channelAdapter2.getDragPosition();
                }
                ChannelAdapter channelAdapter3 = this.this$0.gridChannelAdapter;
                if (channelAdapter3 != null) {
                    channelAdapter3.setDragPosition(-1);
                }
                viewHolder.itemView.animate().scaleX(1.0f).scaleY(1.0f).setDuration(100L).start();
                viewHolder.itemView.setAlpha(1.0f);
                if (this.this$0.isEditMode) {
                    this.this$0.saveCurrentSortOrder();
                }
            }
        };
        ItemTouchHelper itemTouchHelper = this.itemTouchHelper;
        if (itemTouchHelper != null) {
            itemTouchHelper.attachToRecyclerView(null);
        }
        ItemTouchHelper itemTouchHelper2 = new ItemTouchHelper(callback);
        this.itemTouchHelper = itemTouchHelper2;
        itemTouchHelper2.attachToRecyclerView(getBinding().categoryRecyclerView);
        this.isGridMode = true;
        getBinding().categoryRecyclerView.requestLayout();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit switchToGridMode$lambda$1(RadioListFragment radioListFragment, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        radioListFragment.handleChannelClick(ch);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit switchToGridMode$lambda$2(RadioListFragment radioListFragment, Channel ch, boolean z) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        radioListFragment.toggleFavoriteChannel(ch, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit switchToGridMode$lambda$3(RadioListFragment radioListFragment, Channel ch) {
        Intrinsics.checkNotNullParameter(ch, "ch");
        radioListFragment.handleChannelLongClick(ch);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean switchToGridMode$lambda$4(RadioListFragment radioListFragment, int i, int i2, KeyEvent event) {
        Intrinsics.checkNotNullParameter(event, "event");
        return radioListFragment.handleGridKey(i, i2, event);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002d  */
    /* JADX WARN: Code duplicated, block: B:13:0x004b  */
    /* JADX WARN: Code duplicated, block: B:19:0x0069  */
    /* JADX WARN: Code duplicated, block: B:33:0x0058 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private final void switchToCategoryMode(List<Category> categories) {
        CategoryAdapter categoryAdapter;
        GridSpacingItemDecoration gridSpacingItemDecoration;
        ItemTouchHelper itemTouchHelper;
        RecyclerView.LayoutManager layoutManager = getBinding().categoryRecyclerView.getLayoutManager();
        CategoryAdapter categoryAdapter2 = null;
        if (this.isGridMode || !(layoutManager instanceof LinearLayoutManager)) {
            getBinding().categoryRecyclerView.setLayoutManager(new LinearLayoutManager(getContext()));
            RecyclerView recyclerView = getBinding().categoryRecyclerView;
            categoryAdapter = this.categoryAdapter;
            if (categoryAdapter == null) {
                Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
                categoryAdapter = null;
            }
            recyclerView.setAdapter(categoryAdapter);
            gridSpacingItemDecoration = this.gridItemDecoration;
            if (gridSpacingItemDecoration != null) {
                try {
                    getBinding().categoryRecyclerView.removeItemDecoration(gridSpacingItemDecoration);
                } catch (Exception unused) {
                }
            }
            this.gridItemDecoration = null;
            itemTouchHelper = this.itemTouchHelper;
            if (itemTouchHelper != null) {
                itemTouchHelper.attachToRecyclerView(null);
            }
            this.isGridMode = false;
            getBinding().categoryRecyclerView.requestLayout();
        } else {
            RecyclerView.Adapter adapter = getBinding().categoryRecyclerView.getAdapter();
            CategoryAdapter categoryAdapter3 = this.categoryAdapter;
            if (categoryAdapter3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
                categoryAdapter3 = null;
            }
            if (!Intrinsics.areEqual(adapter, categoryAdapter3)) {
                getBinding().categoryRecyclerView.setLayoutManager(new LinearLayoutManager(getContext()));
                RecyclerView recyclerView2 = getBinding().categoryRecyclerView;
                categoryAdapter = this.categoryAdapter;
                if (categoryAdapter == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
                    categoryAdapter = null;
                }
                recyclerView2.setAdapter(categoryAdapter);
                gridSpacingItemDecoration = this.gridItemDecoration;
                if (gridSpacingItemDecoration != null) {
                    getBinding().categoryRecyclerView.removeItemDecoration(gridSpacingItemDecoration);
                }
                this.gridItemDecoration = null;
                itemTouchHelper = this.itemTouchHelper;
                if (itemTouchHelper != null) {
                    itemTouchHelper.attachToRecyclerView(null);
                }
                this.isGridMode = false;
                getBinding().categoryRecyclerView.requestLayout();
            }
        }
        CategoryAdapter categoryAdapter4 = this.categoryAdapter;
        if (categoryAdapter4 != null) {
            if (categoryAdapter4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
            } else {
                categoryAdapter2 = categoryAdapter4;
            }
            List<Channel> list = this.favoriteChannels;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(((Channel) it.next()).getId());
            }
            categoryAdapter2.updateCategories(categories, CollectionsKt.toSet(arrayList));
        }
    }

    private final int calculateBestSpanCount(Context context, int columnWidthDp) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        int i = (int) ((displayMetrics.widthPixels / displayMetrics.density) / columnWidthDp);
        if (i < 2) {
            return 2;
        }
        return i;
    }

    private final void loadChannels() {
        List<Provider> providers;
        String str = this.providerId;
        if (str != null) {
            FragmentActivity activity = getActivity();
            Provider provider = null;
            Object obj = null;
            provider = null;
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null && (providers = mainActivity.getProviders()) != null) {
                for (Object obj2 : providers) {
                    if (Intrinsics.areEqual(((Provider) obj2).getId(), str)) {
                        obj = obj2;
                        break;
                    }
                }
                provider = (Provider) obj;
            }
            if (provider != null) {
                MainActivityChannelFetchKt.fetchChannels(mainActivity, provider);
            }
        }
    }

    @Override // com.gunes.tv.IListFragment
    public void updateChannels(List<Channel> channels, HashMap<String, String> headers) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        if (this._binding == null) {
            return;
        }
        if (channels.isEmpty()) {
            showError("Radyo bulunamadı.");
            return;
        }
        getBinding().loadingAnimationView.cancelAnimation();
        getBinding().loadingAnimationView.setVisibility(8);
        getBinding().errorLayout.setVisibility(8);
        getBinding().contentLayout.setVisibility(0);
        this.customHeaders = headers;
        List<Channel> list = CollectionsKt.toList(channels);
        this.allChannels = list;
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            String str = null;
            if (!it.hasNext()) {
                break;
            }
            String country = ((Channel) it.next()).getCountry();
            if (country != null && !StringsKt.isBlank(country) && !Intrinsics.areEqual(country, "Diğer")) {
                str = country;
            }
            if (str != null) {
                arrayList.add(str);
            }
        }
        this.allCountries = CollectionsKt.sorted(CollectionsKt.distinct(arrayList));
        List<Channel> list2 = this.allChannels;
        ArrayList arrayList2 = new ArrayList();
        Iterator<T> it2 = list2.iterator();
        while (it2.hasNext()) {
            String category = ((Channel) it2.next()).getCategory();
            if (category == null || StringsKt.isBlank(category)) {
                category = null;
            }
            if (category != null) {
                arrayList2.add(category);
            }
        }
        this.allCategories = CollectionsKt.distinct(arrayList2);
        boolean z = !this.allChannels.isEmpty();
        getBinding().btnCategoryFilter.setEnabled(z);
        getBinding().btnSort.setEnabled(z);
        getBinding().btnOpenSearch.setEnabled(z);
        updateFavoriteChannels();
        filterChannels();
    }

    private final List<Category> groupChannelsByCategory(List<Channel> channels) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Object obj : channels) {
            Channel channel = (Channel) obj;
            String category = channel.getCategory();
            if (category == null && (category = channel.getCountry()) == null) {
                category = "Diğer";
            }
            Object obj2 = linkedHashMap.get(category);
            if (obj2 == null) {
                obj2 = (List) new ArrayList();
                linkedHashMap.put(category, obj2);
            }
            ((List) obj2).add(obj);
        }
        List<String> list = CollectionsKt.toList(linkedHashMap.keySet());
        CategoryPreferenceManager prefsManager = getPrefsManager();
        String str = this.providerId;
        if (str == null) {
            str = "";
        }
        List<String> listSortCategories = prefsManager.sortCategories(list, str, "radio_channel");
        ArrayList arrayList = new ArrayList();
        for (String str2 : listSortCategories) {
            List<Channel> list2 = (List) linkedHashMap.get(str2);
            Category category2 = list2 != null ? new Category(str2, applySavedSortOrder(list2, str2)) : null;
            if (category2 != null) {
                arrayList.add(category2);
            }
        }
        return arrayList;
    }

    private final List<Channel> loadFavoriteChannels() {
        String string = requireContext().getSharedPreferences("favorites", 0).getString("global_radio_favorites", null);
        ArrayList arrayList = new ArrayList();
        if (string != null) {
            try {
                List list = (List) this.gson.fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.RadioListFragment$loadFavoriteChannels$type$1
                }.getType());
                if (list != null) {
                    arrayList.addAll(list);
                }
            } catch (Exception unused) {
            }
        }
        this.favoriteChannels = arrayList;
        return arrayList;
    }

    private final void saveFavoriteChannels() {
        requireContext().getSharedPreferences("favorites", 0).edit().putString("global_radio_favorites", this.gson.toJson(this.favoriteChannels)).apply();
    }

    private final void saveRecentlyWatched(final Channel channel) {
        ArrayList arrayList;
        Object arrayList2;
        SharedPreferences sharedPreferences = requireContext().getSharedPreferences("recently_watched_radios", 0);
        String string = sharedPreferences.getString(this.RECENTLY_WATCHED_KEY, null);
        try {
            if (string != null) {
                arrayList2 = this.gson.fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.RadioListFragment$saveRecentlyWatched$list$1
                }.getType());
                Intrinsics.checkNotNullExpressionValue(arrayList2, "fromJson(...)");
            } else {
                arrayList2 = new ArrayList();
            }
            arrayList = (List) arrayList2;
        } catch (Exception unused) {
            arrayList = new ArrayList();
        }
        CollectionsKt.removeAll(arrayList, new Function1() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda23
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(RadioListFragment.saveRecentlyWatched$lambda$0(channel, (Channel) obj));
            }
        });
        arrayList.add(0, channel);
        sharedPreferences.edit().putString(this.RECENTLY_WATCHED_KEY, this.gson.toJson(CollectionsKt.take(arrayList, this.MAX_RECENT_CHANNELS))).apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean saveRecentlyWatched$lambda$0(Channel channel, Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), channel.getId());
    }

    private final void toggleFavoriteChannel(Channel channel, boolean isFavorite) {
        RecyclerView.LayoutManager layoutManager;
        ChannelAdapter channelAdapter;
        List<Channel> listEmptyList;
        RecyclerView.LayoutManager layoutManager2 = getBinding().categoryRecyclerView.getLayoutManager();
        Parcelable parcelableOnSaveInstanceState = layoutManager2 != null ? layoutManager2.onSaveInstanceState() : null;
        if (!this.isGridMode) {
            saveHorizontalScrollPositions();
        }
        Iterator<Channel> it = this.favoriteChannels.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(it.next().getId(), channel.getId())) {
                break;
            } else {
                i++;
            }
        }
        if (isFavorite && i == -1) {
            this.favoriteChannels.add(0, channel);
        } else if (!isFavorite && i != -1) {
            this.favoriteChannels.remove(i);
        }
        saveFavoriteChannels();
        List<Channel> list = this.favoriteChannels;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it2 = list.iterator();
        while (it2.hasNext()) {
            arrayList.add(((Channel) it2.next()).getId());
        }
        Set<String> set = CollectionsKt.toSet(arrayList);
        boolean z = this.isGridMode;
        if (z && (channelAdapter = this.gridChannelAdapter) != null) {
            if (channelAdapter != null) {
                if (channelAdapter == null || (listEmptyList = channelAdapter.getChannels$app_release()) == null) {
                    listEmptyList = CollectionsKt.emptyList();
                }
                channelAdapter.updateChannels(listEmptyList, set);
            }
            filterChannels();
        } else if (!z && this.categoryAdapter != null) {
            filterChannels();
        }
        if (parcelableOnSaveInstanceState != null && (layoutManager = getBinding().categoryRecyclerView.getLayoutManager()) != null) {
            layoutManager.onRestoreInstanceState(parcelableOnSaveInstanceState);
        }
        if (this.isGridMode) {
            return;
        }
        restoreHorizontalScrollPositions();
    }

    private final void updateFavoriteChannels() {
        List<Channel> listLoadFavoriteChannels = loadFavoriteChannels();
        List<Channel> list = this.allChannels;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            Channel channel = (Channel) obj;
            List<Channel> list2 = listLoadFavoriteChannels;
            if (!(list2 instanceof Collection) || !list2.isEmpty()) {
                Iterator<T> it = list2.iterator();
                while (it.hasNext()) {
                    if (Intrinsics.areEqual(((Channel) it.next()).getId(), channel.getId())) {
                        arrayList.add(obj);
                        break;
                    }
                }
            }
        }
        this.favoriteChannels = CollectionsKt.toMutableList((Collection) arrayList);
    }

    private final void saveHorizontalScrollPositions() {
        RecyclerView.LayoutManager layoutManager;
        if (this.isGridMode || this._binding == null) {
            return;
        }
        RecyclerView.LayoutManager layoutManager2 = getBinding().categoryRecyclerView.getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager2 instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager2 : null;
        if (linearLayoutManager == null) {
            return;
        }
        int iFindFirstVisibleItemPosition = linearLayoutManager.findFirstVisibleItemPosition();
        int iFindLastVisibleItemPosition = linearLayoutManager.findLastVisibleItemPosition();
        if (iFindFirstVisibleItemPosition == -1 || iFindLastVisibleItemPosition == -1 || iFindFirstVisibleItemPosition > iFindLastVisibleItemPosition) {
            return;
        }
        while (true) {
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = getBinding().categoryRecyclerView.findViewHolderForAdapterPosition(iFindFirstVisibleItemPosition);
            CategoryAdapter.CategoryViewHolder categoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof CategoryAdapter.CategoryViewHolder ? (CategoryAdapter.CategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
            if (categoryViewHolder != null) {
                RecyclerView recyclerView = (RecyclerView) categoryViewHolder.itemView.findViewById(R.id.channel_recycler_view);
                Parcelable parcelableOnSaveInstanceState = (recyclerView == null || (layoutManager = recyclerView.getLayoutManager()) == null) ? null : layoutManager.onSaveInstanceState();
                if (iFindFirstVisibleItemPosition >= 0) {
                    CategoryAdapter categoryAdapter = this.categoryAdapter;
                    if (categoryAdapter == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
                        categoryAdapter = null;
                    }
                    if (iFindFirstVisibleItemPosition < categoryAdapter.getCategories$app_release().size()) {
                        HashMap<String, Parcelable> map = this.categoryScrollStates;
                        CategoryAdapter categoryAdapter2 = this.categoryAdapter;
                        if (categoryAdapter2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
                            categoryAdapter2 = null;
                        }
                        map.put(categoryAdapter2.getCategories$app_release().get(iFindFirstVisibleItemPosition).getName(), parcelableOnSaveInstanceState);
                    }
                }
            }
            if (iFindFirstVisibleItemPosition == iFindLastVisibleItemPosition) {
                return;
            } else {
                iFindFirstVisibleItemPosition++;
            }
        }
    }

    private final void restoreHorizontalScrollPositions() {
        if (this.isGridMode || this._binding == null) {
            return;
        }
        getBinding().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                RadioListFragment.restoreHorizontalScrollPositions$lambda$0(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void restoreHorizontalScrollPositions$lambda$0(RadioListFragment radioListFragment) {
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition;
        View view;
        RecyclerView recyclerView;
        RecyclerView.LayoutManager layoutManager;
        RecyclerView.LayoutManager layoutManager2 = radioListFragment.getBinding().categoryRecyclerView.getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager2 instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager2 : null;
        if (linearLayoutManager == null) {
            return;
        }
        int iFindFirstVisibleItemPosition = linearLayoutManager.findFirstVisibleItemPosition();
        int iFindLastVisibleItemPosition = linearLayoutManager.findLastVisibleItemPosition();
        if (iFindFirstVisibleItemPosition == -1 || iFindLastVisibleItemPosition == -1 || iFindFirstVisibleItemPosition > iFindLastVisibleItemPosition) {
            return;
        }
        while (true) {
            if (iFindFirstVisibleItemPosition >= 0) {
                CategoryAdapter categoryAdapter = radioListFragment.categoryAdapter;
                if (categoryAdapter == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
                    categoryAdapter = null;
                }
                if (iFindFirstVisibleItemPosition < categoryAdapter.getCategories$app_release().size()) {
                    HashMap<String, Parcelable> map = radioListFragment.categoryScrollStates;
                    CategoryAdapter categoryAdapter2 = radioListFragment.categoryAdapter;
                    if (categoryAdapter2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
                        categoryAdapter2 = null;
                    }
                    Parcelable parcelable = map.get(categoryAdapter2.getCategories$app_release().get(iFindFirstVisibleItemPosition).getName());
                    if (parcelable != null && (viewHolderFindViewHolderForAdapterPosition = radioListFragment.getBinding().categoryRecyclerView.findViewHolderForAdapterPosition(iFindFirstVisibleItemPosition)) != null && (view = viewHolderFindViewHolderForAdapterPosition.itemView) != null && (recyclerView = (RecyclerView) view.findViewById(R.id.channel_recycler_view)) != null && (layoutManager = recyclerView.getLayoutManager()) != null) {
                        layoutManager.onRestoreInstanceState(parcelable);
                    }
                }
            }
            if (iFindFirstVisibleItemPosition == iFindLastVisibleItemPosition) {
                return;
            } else {
                iFindFirstVisibleItemPosition++;
            }
        }
    }

    private final void findAndFocusChannel(final String channelId) {
        CategoryAdapter categoryAdapter;
        if (this._binding == null || !isAdded()) {
            return;
        }
        boolean z = this.isGridMode;
        final int i = 0;
        if (!z || this.gridChannelAdapter == null) {
            if (z || (categoryAdapter = this.categoryAdapter) == null) {
                return;
            }
            if (categoryAdapter == null) {
                Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
                categoryAdapter = null;
            }
            Iterator<Category> it = categoryAdapter.getCategories$app_release().iterator();
            loop2: while (true) {
                if (!it.hasNext()) {
                    i = -1;
                    break;
                }
                List<Channel> channels = it.next().getChannels();
                if (!(channels instanceof Collection) || !channels.isEmpty()) {
                    Iterator<T> it2 = channels.iterator();
                    while (it2.hasNext()) {
                        if (Intrinsics.areEqual(((Channel) it2.next()).getId(), channelId)) {
                            break loop2;
                        }
                    }
                }
                i++;
            }
            if (i != -1) {
                getBinding().categoryRecyclerView.scrollToPosition(i);
                getBinding().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        RadioListFragment.findAndFocusChannel$lambda$5(this.f$0, i, channelId);
                    }
                });
                return;
            }
            return;
        }
        List<Channel> list = this.allChannels;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            Channel channel = (Channel) obj;
            String category = channel.getCategory();
            if (category == null && (category = channel.getCountry()) == null) {
                category = "Diğer";
            }
            if (Intrinsics.areEqual(category, this.selectedCategory)) {
                arrayList.add(obj);
            }
        }
        Iterator it3 = CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.RadioListFragment$findAndFocusChannel$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(((Channel) t).getP()), Integer.valueOf(((Channel) t2).getP()));
            }
        }).iterator();
        while (true) {
            if (!it3.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(((Channel) it3.next()).getId(), channelId)) {
                break;
            } else {
                i++;
            }
        }
        if (i != -1) {
            getBinding().categoryRecyclerView.scrollToPosition(i);
            getBinding().categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.RadioListFragment$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    RadioListFragment.findAndFocusChannel$lambda$3(this.f$0, i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void findAndFocusChannel$lambda$3(RadioListFragment radioListFragment, int i) {
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = radioListFragment.getBinding().categoryRecyclerView.findViewHolderForAdapterPosition(i);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void findAndFocusChannel$lambda$5(RadioListFragment radioListFragment, int i, String str) {
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = radioListFragment.getBinding().categoryRecyclerView.findViewHolderForAdapterPosition(i);
        CategoryAdapter.CategoryViewHolder categoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof CategoryAdapter.CategoryViewHolder ? (CategoryAdapter.CategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
        if (categoryViewHolder == null || categoryViewHolder.focusChannel(str)) {
            return;
        }
        categoryViewHolder.getBinding().tvCategoryName.requestFocus();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        this._binding = null;
        this.gridChannelAdapter = null;
    }

    /* JADX INFO: compiled from: RadioListFragment.kt */
    @Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ(\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0013"}, d2 = {"Lcom/gunes/tv/RadioListFragment$GridSpacingItemDecoration;", "Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;", "spanCount", "", "spacing", "includeEdge", "", "<init>", "(IIZ)V", "getItemOffsets", "", "outRect", "Landroid/graphics/Rect;", "view", "Landroid/view/View;", "parent", "Landroidx/recyclerview/widget/RecyclerView;", RemoteConfigConstants.ResponseFieldKey.STATE, "Landroidx/recyclerview/widget/RecyclerView$State;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class GridSpacingItemDecoration extends RecyclerView.ItemDecoration {
        public static final int $stable = 8;
        private final boolean includeEdge;
        private final int spacing;
        private final int spanCount;

        public GridSpacingItemDecoration(int i, int i2, boolean z) {
            this.spanCount = i;
            this.spacing = i2;
            this.includeEdge = z;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
        public void getItemOffsets(Rect outRect, View view, RecyclerView parent, RecyclerView.State state) {
            Intrinsics.checkNotNullParameter(outRect, "outRect");
            Intrinsics.checkNotNullParameter(view, "view");
            Intrinsics.checkNotNullParameter(parent, "parent");
            Intrinsics.checkNotNullParameter(state, "state");
            int childAdapterPosition = parent.getChildAdapterPosition(view);
            int i = this.spanCount;
            int i2 = childAdapterPosition % i;
            if (this.includeEdge) {
                int i3 = this.spacing;
                outRect.left = i3 - ((i2 * i3) / i);
                outRect.right = ((i2 + 1) * this.spacing) / this.spanCount;
                if (childAdapterPosition < this.spanCount) {
                    outRect.top = this.spacing;
                }
                outRect.bottom = this.spacing;
                return;
            }
            outRect.left = (this.spacing * i2) / i;
            int i4 = this.spacing;
            outRect.right = i4 - (((i2 + 1) * i4) / this.spanCount);
            if (childAdapterPosition >= this.spanCount) {
                outRect.top = this.spacing;
            }
        }
    }

    /* JADX INFO: compiled from: RadioListFragment.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\t"}, d2 = {"Lcom/gunes/tv/RadioListFragment$Companion;", "", "<init>", "()V", "ARG_PROVIDER_ID", "", "newInstance", "Lcom/gunes/tv/RadioListFragment;", "providerId", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final RadioListFragment newInstance(String providerId) {
            Intrinsics.checkNotNullParameter(providerId, "providerId");
            RadioListFragment radioListFragment = new RadioListFragment();
            Bundle bundle = new Bundle();
            bundle.putString(RadioListFragment.ARG_PROVIDER_ID, providerId);
            radioListFragment.setArguments(bundle);
            return radioListFragment;
        }
    }
}
