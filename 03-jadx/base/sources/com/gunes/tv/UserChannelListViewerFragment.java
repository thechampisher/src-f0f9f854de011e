package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import androidx.activity.OnBackPressedCallback;
import androidx.activity.OnBackPressedDispatcher;
import androidx.appcompat.app.AlertDialog;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.material.button.MaterialButton;
import com.google.common.net.HttpHeaders;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import com.gunes.tv.databinding.FragmentChannelListBinding;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: UserChannelListViewerFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0098\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0015\n\u0002\u0010\"\n\u0002\b\u0005\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0007\u0018\u0000 Q2\u00020\u0001:\u0001QB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010&\u001a\u00020'2\b\u0010(\u001a\u0004\u0018\u00010)H\u0016J\u0010\u0010*\u001a\u00020'2\u0006\u0010+\u001a\u00020)H\u0016J$\u0010,\u001a\u00020-2\u0006\u0010.\u001a\u00020/2\b\u00100\u001a\u0004\u0018\u0001012\b\u0010(\u001a\u0004\u0018\u00010)H\u0016J\u001a\u00102\u001a\u00020'2\u0006\u00103\u001a\u00020-2\b\u0010(\u001a\u0004\u0018\u00010)H\u0016J\b\u00104\u001a\u00020'H\u0016J\b\u00105\u001a\u00020'H\u0002J\b\u00106\u001a\u00020'H\u0002J\b\u00107\u001a\u00020'H\u0002J\b\u00108\u001a\u00020'H\u0002J\b\u00109\u001a\u00020'H\u0002J\u0016\u0010:\u001a\u00020'2\f\u0010;\u001a\b\u0012\u0004\u0012\u00020\u00120\u0011H\u0002J\u0016\u0010<\u001a\u00020'2\f\u0010;\u001a\b\u0012\u0004\u0012\u00020\u00120\u0011H\u0002J\b\u0010=\u001a\u00020'H\u0002J\u0010\u0010>\u001a\u00020'2\u0006\u0010?\u001a\u00020\u0015H\u0002J\u0010\u0010@\u001a\u00020'2\u0006\u0010?\u001a\u00020\u0015H\u0002J\u000e\u0010A\u001a\b\u0012\u0004\u0012\u00020\u00150\u0011H\u0002J\u0018\u0010B\u001a\u00020'2\u0006\u0010?\u001a\u00020\u00152\u0006\u0010C\u001a\u00020\u001eH\u0002J\b\u0010D\u001a\u00020'H\u0002J\b\u0010E\u001a\u00020'H\u0002J\u000e\u0010F\u001a\b\u0012\u0004\u0012\u00020\f0GH\u0002J\b\u0010H\u001a\u00020\fH\u0002J\u0010\u0010I\u001a\u00020'2\u0006\u0010?\u001a\u00020\u0015H\u0002J\u0010\u0010J\u001a\u00020'2\u0006\u0010K\u001a\u00020\fH\u0002J\u0018\u0010L\u001a\u00020M2\u0006\u0010N\u001a\u00020O2\u0006\u0010P\u001a\u00020MH\u0002R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00120\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u001d\u001a\u00020\u001e8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u001d\u0010\u001fR\u001b\u0010 \u001a\u00020!8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b$\u0010%\u001a\u0004\b\"\u0010#¨\u0006R"}, d2 = {"Lcom/gunes/tv/UserChannelListViewerFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentChannelListBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentChannelListBinding;", "listId", "", "listName", "", "contentType", "gson", "Lcom/google/gson/Gson;", "allEntries", "", "Lcom/gunes/tv/UserChannelListChannelEntry;", "favoriteChannels", "", "Lcom/gunes/tv/Channel;", "selectedCategory", "categoryAdapter", "Lcom/gunes/tv/CategoryAdapter;", "gridChannelAdapter", "Lcom/gunes/tv/ChannelAdapter;", "gridItemDecoration", "Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;", "isRadioContent", "", "()Z", "playerViewModel", "Lcom/gunes/tv/PlayerViewModel;", "getPlayerViewModel", "()Lcom/gunes/tv/PlayerViewModel;", "playerViewModel$delegate", "Lkotlin/Lazy;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onSaveInstanceState", "outState", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onViewCreated", "view", "onDestroyView", "setupTopMenu", "setupAdapters", "setupBackHandling", "loadListContent", "renderEntries", "showCategoryMode", RemoteConfigConstants.ResponseFieldKey.ENTRIES, "showGridMode", "showCategorySelectionDialog", "showChannelActions", TvContractCompat.PARAM_CHANNEL, "playChannel", "currentPlaybackQueue", "toggleFavoriteChannel", "shouldFavorite", "loadFavoriteChannels", "saveFavoriteChannels", "favoriteChannelIds", "", "favoritesPreferenceKey", "saveRecentlyWatchedChannel", "showError", "message", "calculateBestSpanCount", "", "context", "Landroid/content/Context;", "columnWidthDp", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class UserChannelListViewerFragment extends Fragment {
    private static final String ARG_CONTENT_TYPE = "arg_user_channel_list_content_type";
    private static final String ARG_LIST_ID = "arg_user_channel_list_id";
    private static final String ARG_LIST_NAME = "arg_user_channel_list_name";
    private static final int MAX_RECENT_CHANNELS = 20;
    private static final String STATE_SELECTED_CATEGORY = "state_selected_category";
    private FragmentChannelListBinding _binding;
    private CategoryAdapter categoryAdapter;
    private ChannelAdapter gridChannelAdapter;
    private ChannelListFragment.GridSpacingItemDecoration gridItemDecoration;
    private long listId;
    private String selectedCategory;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private String listName = "";
    private String contentType = "tv";
    private final Gson gson = new Gson();
    private List<UserChannelListChannelEntry> allEntries = CollectionsKt.emptyList();
    private List<Channel> favoriteChannels = new ArrayList();

    /* JADX INFO: renamed from: playerViewModel$delegate, reason: from kotlin metadata */
    private final Lazy playerViewModel = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda15
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return UserChannelListViewerFragment.playerViewModel_delegate$lambda$0(this.f$0);
        }
    });

    private final FragmentChannelListBinding getBinding() {
        FragmentChannelListBinding fragmentChannelListBinding = this._binding;
        Intrinsics.checkNotNull(fragmentChannelListBinding);
        return fragmentChannelListBinding;
    }

    private final boolean isRadioContent() {
        return Intrinsics.areEqual(this.contentType, "radio");
    }

    private final PlayerViewModel getPlayerViewModel() {
        return (PlayerViewModel) this.playerViewModel.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PlayerViewModel playerViewModel_delegate$lambda$0(UserChannelListViewerFragment userChannelListViewerFragment) {
        FragmentActivity activity = userChannelListViewerFragment.getActivity();
        Intrinsics.checkNotNull(activity, "null cannot be cast to non-null type com.gunes.tv.MainActivity");
        return ((MainActivity) activity).getPlayerViewModel$app_release();
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.listId = arguments.getLong(ARG_LIST_ID);
            String string = arguments.getString(ARG_LIST_NAME);
            if (string == null) {
                string = "";
            }
            this.listName = string;
            this.contentType = UserChannelListsDatabaseKt.normalizeLiveContentType(arguments.getString(ARG_CONTENT_TYPE));
        }
        if (savedInstanceState != null) {
            this.selectedCategory = savedInstanceState.getString(STATE_SELECTED_CATEGORY);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle outState) {
        Intrinsics.checkNotNullParameter(outState, "outState");
        super.onSaveInstanceState(outState);
        outState.putString(STATE_SELECTED_CATEGORY, this.selectedCategory);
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
        setupTopMenu();
        setupAdapters();
        setupBackHandling();
        loadListContent();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        this._binding = null;
        this.gridChannelAdapter = null;
    }

    private final void setupTopMenu() {
        getBinding().btnGridBack.setVisibility(0);
        getBinding().btnOpenSearch.setVisibility(8);
        getBinding().btnSort.setVisibility(8);
        getBinding().btnCategoryFilter.setText(getString(R.string.ui_categories));
        getBinding().btnCategoryFilter.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showCategorySelectionDialog();
            }
        });
        getBinding().btnGridBack.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserChannelListViewerFragment.setupTopMenu$lambda$1(this.f$0, view);
            }
        });
        getBinding().loadingAnimationView.setVisibility(0);
        getBinding().loadingAnimationView.playAnimation();
        getBinding().errorLayout.setVisibility(8);
        getBinding().contentLayout.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTopMenu$lambda$1(UserChannelListViewerFragment userChannelListViewerFragment, View view) {
        if (userChannelListViewerFragment.selectedCategory != null) {
            userChannelListViewerFragment.selectedCategory = null;
            userChannelListViewerFragment.renderEntries();
        } else {
            userChannelListViewerFragment.getParentFragmentManager().popBackStack();
        }
    }

    private final void setupAdapters() {
        this.categoryAdapter = new CategoryAdapter(new ArrayList(), new HashMap(), new Function1() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListViewerFragment.setupAdapters$lambda$0(this.f$0, (Channel) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return UserChannelListViewerFragment.setupAdapters$lambda$1(this.f$0, (Channel) obj, ((Boolean) obj2).booleanValue());
            }
        }, new Function1() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListViewerFragment.setupAdapters$lambda$2(this.f$0, (Channel) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListViewerFragment.setupAdapters$lambda$3(this.f$0, (String) obj);
            }
        }, null, null, 192, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupAdapters$lambda$0(UserChannelListViewerFragment userChannelListViewerFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        userChannelListViewerFragment.playChannel(channel);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupAdapters$lambda$1(UserChannelListViewerFragment userChannelListViewerFragment, Channel channel, boolean z) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        userChannelListViewerFragment.toggleFavoriteChannel(channel, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupAdapters$lambda$2(UserChannelListViewerFragment userChannelListViewerFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        userChannelListViewerFragment.showChannelActions(channel);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupAdapters$lambda$3(UserChannelListViewerFragment userChannelListViewerFragment, String categoryName) {
        Intrinsics.checkNotNullParameter(categoryName, "categoryName");
        userChannelListViewerFragment.selectedCategory = categoryName;
        userChannelListViewerFragment.renderEntries();
        return Unit.INSTANCE;
    }

    private final void setupBackHandling() {
        OnBackPressedDispatcher onBackPressedDispatcher = requireActivity().getOnBackPressedDispatcher();
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        onBackPressedDispatcher.addCallback(viewLifecycleOwner, new OnBackPressedCallback() { // from class: com.gunes.tv.UserChannelListViewerFragment.setupBackHandling.1
            {
                super(true);
            }

            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                if (UserChannelListViewerFragment.this.selectedCategory != null) {
                    UserChannelListViewerFragment.this.selectedCategory = null;
                    UserChannelListViewerFragment.this.renderEntries();
                } else {
                    setEnabled(false);
                    UserChannelListViewerFragment.this.requireActivity().onBackPressed();
                }
            }
        });
    }

    /* JADX INFO: renamed from: com.gunes.tv.UserChannelListViewerFragment$loadListContent$1, reason: invalid class name */
    /* JADX INFO: compiled from: UserChannelListViewerFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.UserChannelListViewerFragment$loadListContent$1", f = "UserChannelListViewerFragment.kt", i = {}, l = {150}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return UserChannelListViewerFragment.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new UserChannelListViewerFragment$loadListContent$1$entries$1(UserChannelListViewerFragment.this, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            UserChannelListViewerFragment.this.allEntries = (List) obj;
            UserChannelListViewerFragment.this.renderEntries();
            return Unit.INSTANCE;
        }
    }

    private final void loadListContent() {
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass1(null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void renderEntries() {
        if (this._binding == null) {
            return;
        }
        List<UserChannelListChannelEntry> list = this.allEntries;
        if (list.isEmpty()) {
            String string = getString(R.string.user_channel_list_empty_format, this.listName);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            showError(string);
            return;
        }
        getBinding().loadingAnimationView.cancelAnimation();
        getBinding().loadingAnimationView.setVisibility(8);
        getBinding().errorLayout.setVisibility(8);
        getBinding().contentLayout.setVisibility(0);
        getBinding().btnCategoryFilter.setEnabled(true);
        MaterialButton materialButton = getBinding().btnCategoryFilter;
        String string2 = this.selectedCategory;
        if (string2 == null) {
            string2 = getString(R.string.ui_categories);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        }
        materialButton.setText(string2);
        if (this.selectedCategory == null) {
            showCategoryMode(list);
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (Intrinsics.areEqual(((UserChannelListChannelEntry) obj).getCategoryName(), this.selectedCategory)) {
                arrayList.add(obj);
            }
        }
        showGridMode(arrayList);
    }

    private final void showCategoryMode(List<UserChannelListChannelEntry> entries) {
        final RecyclerView categoryRecyclerView = getBinding().categoryRecyclerView;
        Intrinsics.checkNotNullExpressionValue(categoryRecyclerView, "categoryRecyclerView");
        ChannelListFragment.GridSpacingItemDecoration gridSpacingItemDecoration = this.gridItemDecoration;
        CategoryAdapter categoryAdapter = null;
        if (gridSpacingItemDecoration != null) {
            categoryRecyclerView.removeItemDecoration(gridSpacingItemDecoration);
            this.gridItemDecoration = null;
        }
        categoryRecyclerView.setLayoutManager(new LinearLayoutManager(requireContext()));
        CategoryAdapter categoryAdapter2 = this.categoryAdapter;
        if (categoryAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
            categoryAdapter2 = null;
        }
        categoryRecyclerView.setAdapter(categoryAdapter2);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (UserChannelListChannelEntry userChannelListChannelEntry : entries) {
            LinkedHashMap linkedHashMap2 = linkedHashMap;
            String categoryName = userChannelListChannelEntry.getCategoryName();
            Object obj = linkedHashMap2.get(categoryName);
            if (obj == null) {
                obj = (List) new ArrayList();
                linkedHashMap2.put(categoryName, obj);
            }
            ((List) obj).add(userChannelListChannelEntry.getChannel());
        }
        LinkedHashMap linkedHashMap3 = linkedHashMap;
        ArrayList arrayList = new ArrayList(linkedHashMap3.size());
        for (Map.Entry entry : linkedHashMap3.entrySet()) {
            arrayList.add(new Category((String) entry.getKey(), (List) entry.getValue()));
        }
        ArrayList arrayList2 = arrayList;
        CategoryAdapter categoryAdapter3 = this.categoryAdapter;
        if (categoryAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
        } else {
            categoryAdapter = categoryAdapter3;
        }
        categoryAdapter.updateCategories(arrayList2, favoriteChannelIds());
        categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                UserChannelListViewerFragment.showCategoryMode$lambda$3(categoryRecyclerView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showCategoryMode$lambda$3(RecyclerView recyclerView) {
        RecyclerView.LayoutManager layoutManager;
        View viewFindViewByPosition;
        RecyclerView.LayoutManager layoutManager2 = recyclerView.getLayoutManager();
        View viewFindViewByPosition2 = layoutManager2 != null ? layoutManager2.findViewByPosition(0) : null;
        RecyclerView recyclerView2 = viewFindViewByPosition2 != null ? (RecyclerView) viewFindViewByPosition2.findViewById(R.id.channel_recycler_view) : null;
        if (recyclerView2 == null || (layoutManager = recyclerView2.getLayoutManager()) == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
            return;
        }
        viewFindViewByPosition.requestFocus();
    }

    private final void showGridMode(List<UserChannelListChannelEntry> entries) {
        final RecyclerView categoryRecyclerView = getBinding().categoryRecyclerView;
        Intrinsics.checkNotNullExpressionValue(categoryRecyclerView, "categoryRecyclerView");
        List<UserChannelListChannelEntry> list = entries;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((UserChannelListChannelEntry) it.next()).getChannel());
        }
        ArrayList arrayList2 = arrayList;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iCalculateBestSpanCount = calculateBestSpanCount(contextRequireContext, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA);
        categoryRecyclerView.setLayoutManager(new GridLayoutManager(requireContext(), iCalculateBestSpanCount));
        ChannelListFragment.GridSpacingItemDecoration gridSpacingItemDecoration = this.gridItemDecoration;
        if (gridSpacingItemDecoration != null) {
            categoryRecyclerView.removeItemDecoration(gridSpacingItemDecoration);
        }
        ChannelListFragment.GridSpacingItemDecoration gridSpacingItemDecoration2 = new ChannelListFragment.GridSpacingItemDecoration(iCalculateBestSpanCount, 8, true);
        this.gridItemDecoration = gridSpacingItemDecoration2;
        Intrinsics.checkNotNull(gridSpacingItemDecoration2);
        categoryRecyclerView.addItemDecoration(gridSpacingItemDecoration2);
        ChannelAdapter channelAdapter = this.gridChannelAdapter;
        if (channelAdapter == null) {
            this.gridChannelAdapter = new ChannelAdapter(CollectionsKt.toMutableList((Collection) arrayList2), new Function1() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda7
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return UserChannelListViewerFragment.showGridMode$lambda$2(this.f$0, (Channel) obj);
                }
            }, new Function2() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda8
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return UserChannelListViewerFragment.showGridMode$lambda$3(this.f$0, (Channel) obj, ((Boolean) obj2).booleanValue());
                }
            }, new Function1() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda9
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return UserChannelListViewerFragment.showGridMode$lambda$4(this.f$0, (Channel) obj);
                }
            }, false, null, null, 112, null);
        } else if (channelAdapter != null) {
            channelAdapter.updateChannels(arrayList2, favoriteChannelIds());
        }
        categoryRecyclerView.setAdapter(this.gridChannelAdapter);
        categoryRecyclerView.post(new Runnable() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                UserChannelListViewerFragment.showGridMode$lambda$5(categoryRecyclerView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showGridMode$lambda$2(UserChannelListViewerFragment userChannelListViewerFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        userChannelListViewerFragment.playChannel(channel);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showGridMode$lambda$3(UserChannelListViewerFragment userChannelListViewerFragment, Channel channel, boolean z) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        userChannelListViewerFragment.toggleFavoriteChannel(channel, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showGridMode$lambda$4(UserChannelListViewerFragment userChannelListViewerFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        userChannelListViewerFragment.showChannelActions(channel);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showGridMode$lambda$5(RecyclerView recyclerView) {
        View view;
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(0);
        if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
            return;
        }
        view.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showCategorySelectionDialog() {
        if (this.allEntries.isEmpty()) {
            return;
        }
        List<UserChannelListChannelEntry> list = this.allEntries;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((UserChannelListChannelEntry) it.next()).getCategoryName());
        }
        List listDistinct = CollectionsKt.distinct(arrayList);
        List listCreateListBuilder = CollectionsKt.createListBuilder();
        String string = getString(R.string.ui_show_all);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        listCreateListBuilder.add(string);
        listCreateListBuilder.addAll(listDistinct);
        List listBuild = CollectionsKt.build(listCreateListBuilder);
        Context context = getContext();
        if (context == null) {
            return;
        }
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setTitle(this.listName).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        float f = getResources().getDisplayMetrics().density;
        final LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        int i = (int) (24 * f);
        int i2 = (int) (12 * f);
        linearLayout.setPadding(i, i2, i, i2);
        final int i3 = 0;
        for (Object obj : listBuild) {
            int i4 = i3 + 1;
            if (i3 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            final String str = (String) obj;
            Button button = new Button(context);
            button.setText(str);
            button.setBackground(context.getDrawable(R.drawable.channel_card_selector));
            button.setAllCaps(false);
            button.setTextColor(AppColors.INSTANCE.text(context));
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    UserChannelListViewerFragment.showCategorySelectionDialog$lambda$3$0$0(this.f$0, i3, str, alertDialogCreate, view);
                }
            });
            linearLayout.addView(button);
            i3 = i4;
        }
        alertDialogCreate.setView(linearLayout);
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                UserChannelListViewerFragment.showCategorySelectionDialog$lambda$4(linearLayout, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showCategorySelectionDialog$lambda$3$0$0(UserChannelListViewerFragment userChannelListViewerFragment, int i, String str, AlertDialog alertDialog, View view) {
        if (i == 0) {
            str = null;
        }
        userChannelListViewerFragment.selectedCategory = str;
        userChannelListViewerFragment.renderEntries();
        alertDialog.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showCategorySelectionDialog$lambda$4(LinearLayout linearLayout, DialogInterface dialogInterface) {
        View childAt = linearLayout.getChildAt(0);
        if (childAt != null) {
            childAt.requestFocus();
        }
    }

    private final void showChannelActions(final Channel channel) {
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
        ChannelActionMenuKt.showLiveChannelActionMenu$default(this, channel, this.contentType, null, z, new Function1() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return UserChannelListViewerFragment.showChannelActions$lambda$1(this.f$0, channel, ((Boolean) obj).booleanValue());
            }
        }, null, 36, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showChannelActions$lambda$1(UserChannelListViewerFragment userChannelListViewerFragment, Channel channel, boolean z) {
        userChannelListViewerFragment.toggleFavoriteChannel(channel, z);
        return Unit.INSTANCE;
    }

    private final void playChannel(Channel channel) {
        String youtube_channel_id;
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        saveRecentlyWatchedChannel(channel);
        if (Intrinsics.areEqual(channel.getStream_type(), "youtube") && (youtube_channel_id = channel.getYoutube_channel_id()) != null && youtube_channel_id.length() != 0) {
            mainActivity.fetchAndPlayYouTubeLiveStream(channel.getYoutube_channel_id(), channel.getName());
            return;
        }
        MainActivityNotificationKt.showPlaybackNotification(mainActivity, channel.getName(), channel.getUrl(), channel.getLogo());
        List<Channel> listCurrentPlaybackQueue = currentPlaybackQueue();
        Iterator<Channel> it = listCurrentPlaybackQueue.iterator();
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
        int iIntValue = numValueOf != null ? numValueOf.intValue() : 0;
        HashMap map = new HashMap();
        String userAgent = channel.getUserAgent();
        if (userAgent != null) {
        }
        String referrer = channel.getReferrer();
        if (referrer != null) {
        }
        String origin = channel.getOrigin();
        if (origin != null) {
            map.put(HttpHeaders.ORIGIN, origin);
        }
        PlayerViewModel.load$default(getPlayerViewModel(), new ChannelGenerator(new ArrayList(listCurrentPlaybackQueue), iIntValue), !map.isEmpty() ? map : null, isRadioContent(), null, 8, null);
        getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(this).add(R.id.main_content, PlayerFragment.Companion.newInstance$default(PlayerFragment.INSTANCE, null, 1, null)).addToBackStack(null).commit();
    }

    private final List<Channel> currentPlaybackQueue() {
        ChannelAdapter channelAdapter;
        List<Channel> channels$app_release;
        if (this.selectedCategory != null && (channelAdapter = this.gridChannelAdapter) != null) {
            return (channelAdapter == null || (channels$app_release = channelAdapter.getChannels$app_release()) == null) ? CollectionsKt.emptyList() : channels$app_release;
        }
        List<UserChannelListChannelEntry> list = this.allEntries;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((UserChannelListChannelEntry) it.next()).getChannel());
        }
        return arrayList;
    }

    private final void toggleFavoriteChannel(Channel channel, boolean shouldFavorite) {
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
        if (shouldFavorite && i == -1) {
            this.favoriteChannels.add(0, channel);
        } else if (!shouldFavorite && i != -1) {
            this.favoriteChannels.remove(i);
        }
        saveFavoriteChannels();
        Set<String> setFavoriteChannelIds = favoriteChannelIds();
        ChannelAdapter channelAdapter = this.gridChannelAdapter;
        if (channelAdapter != null) {
            channelAdapter.updateFavoriteIds(setFavoriteChannelIds);
        }
        CategoryAdapter categoryAdapter = this.categoryAdapter;
        if (categoryAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("categoryAdapter");
            categoryAdapter = null;
        }
        categoryAdapter.updateFavoriteIds(setFavoriteChannelIds);
    }

    private final void loadFavoriteChannels() {
        ArrayList arrayList;
        String string = requireContext().getSharedPreferences("favorites", 0).getString(favoritesPreferenceKey(), null);
        if (string != null) {
            try {
                List list = (List) this.gson.fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.UserChannelListViewerFragment$loadFavoriteChannels$type$1
                }.getType());
                if (list == null || (arrayList = CollectionsKt.toMutableList((Collection) list)) == null) {
                    arrayList = new ArrayList();
                }
            } catch (Exception unused) {
                arrayList = new ArrayList();
            }
        } else {
            arrayList = new ArrayList();
        }
        this.favoriteChannels = arrayList;
    }

    private final void saveFavoriteChannels() {
        requireContext().getSharedPreferences("favorites", 0).edit().putString(favoritesPreferenceKey(), this.gson.toJson(this.favoriteChannels)).apply();
        if (isRadioContent()) {
            return;
        }
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            MainActivityTvHomeKt.refreshFavoritesChannel(mainActivity);
        }
    }

    private final Set<String> favoriteChannelIds() {
        List<Channel> list = this.favoriteChannels;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((Channel) it.next()).getId());
        }
        return CollectionsKt.toSet(arrayList);
    }

    private final String favoritesPreferenceKey() {
        return isRadioContent() ? "global_radio_favorites" : "global_tv_favorites";
    }

    private final void saveRecentlyWatchedChannel(final Channel channel) {
        ArrayList arrayList;
        String str = isRadioContent() ? "recently_watched_radios" : "recently_watched";
        String str2 = isRadioContent() ? "recently_watched_radios" : "recently_watched_channels";
        SharedPreferences sharedPreferences = requireContext().getSharedPreferences(str, 0);
        String string = sharedPreferences.getString(str2, null);
        if (string != null) {
            try {
                List list = (List) this.gson.fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.UserChannelListViewerFragment$saveRecentlyWatchedChannel$recentChannels$type$1
                }.getType());
                if (list == null || (arrayList = CollectionsKt.toMutableList((Collection) list)) == null) {
                    arrayList = new ArrayList();
                }
            } catch (Exception unused) {
                arrayList = new ArrayList();
            }
        } else {
            arrayList = new ArrayList();
        }
        CollectionsKt.removeAll(arrayList, new Function1() { // from class: com.gunes.tv.UserChannelListViewerFragment$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(UserChannelListViewerFragment.saveRecentlyWatchedChannel$lambda$0(channel, (Channel) obj));
            }
        });
        arrayList.add(0, channel);
        while (arrayList.size() > 20) {
            arrayList.remove(CollectionsKt.getLastIndex(arrayList));
        }
        sharedPreferences.edit().putString(str2, this.gson.toJson(arrayList)).apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean saveRecentlyWatchedChannel$lambda$0(Channel channel, Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), channel.getId());
    }

    private final void showError(String message) {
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

    private final int calculateBestSpanCount(Context context, int columnWidthDp) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        int i = (int) ((displayMetrics.widthPixels / displayMetrics.density) / columnWidthDp);
        if (i < 2) {
            return 2;
        }
        return i;
    }

    /* JADX INFO: compiled from: UserChannelListViewerFragment.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001e\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/UserChannelListViewerFragment$Companion;", "", "<init>", "()V", "ARG_LIST_ID", "", "ARG_LIST_NAME", "ARG_CONTENT_TYPE", "STATE_SELECTED_CATEGORY", "MAX_RECENT_CHANNELS", "", "newInstance", "Lcom/gunes/tv/UserChannelListViewerFragment;", "listId", "", "listName", "contentType", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final UserChannelListViewerFragment newInstance(long listId, String listName, String contentType) {
            Intrinsics.checkNotNullParameter(listName, "listName");
            Intrinsics.checkNotNullParameter(contentType, "contentType");
            UserChannelListViewerFragment userChannelListViewerFragment = new UserChannelListViewerFragment();
            Bundle bundle = new Bundle();
            bundle.putLong(UserChannelListViewerFragment.ARG_LIST_ID, listId);
            bundle.putString(UserChannelListViewerFragment.ARG_LIST_NAME, listName);
            bundle.putString(UserChannelListViewerFragment.ARG_CONTENT_TYPE, contentType);
            userChannelListViewerFragment.setArguments(bundle);
            return userChannelListViewerFragment;
        }
    }
}
