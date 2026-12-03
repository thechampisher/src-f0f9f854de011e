package com.gunes.tv;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.app.FrameMetricsAggregator;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.bumptech.glide.Glide;
import com.google.android.gms.actions.SearchIntents;
import com.google.android.gms.cast.MediaError;
import com.google.android.gms.cast.MediaTrack;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.Locale;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;

/* JADX INFO: compiled from: YouTubeHubFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000¤\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u0007\n\u0002\b\u0004\b\u0007\u0018\u0000 a2\u00020\u0001:\u0003abcB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J&\u00106\u001a\u0004\u0018\u00010\u000e2\u0006\u00107\u001a\u0002082\b\u00109\u001a\u0004\u0018\u00010:2\b\u0010;\u001a\u0004\u0018\u00010<H\u0016J\u001a\u0010=\u001a\u00020>2\u0006\u0010?\u001a\u00020\u000e2\b\u0010;\u001a\u0004\u0018\u00010<H\u0016J\u0018\u0010@\u001a\u00020A2\u0006\u0010B\u001a\u00020\u000e2\u0006\u0010C\u001a\u00020\u000eH\u0002J\b\u0010D\u001a\u00020>H\u0016J\b\u0010E\u001a\u00020>H\u0002J\u0010\u0010F\u001a\u00020>2\u0006\u0010G\u001a\u00020/H\u0002J\u0016\u0010H\u001a\u00020>2\f\u0010I\u001a\b\u0012\u0004\u0012\u00020K0JH\u0002J\u0016\u0010L\u001a\u00020>2\f\u0010M\u001a\b\u0012\u0004\u0012\u00020N0JH\u0002J\b\u0010O\u001a\u00020>H\u0002J\u0010\u0010P\u001a\u00020>2\u0006\u0010Q\u001a\u00020/H\u0002J\u0010\u0010R\u001a\u00020>2\u0006\u0010S\u001a\u00020AH\u0002J\b\u0010T\u001a\u00020>H\u0002J\u0010\u0010U\u001a\u00020>2\u0006\u0010V\u001a\u00020WH\u0002J\u0010\u0010X\u001a\u00020>2\u0006\u0010S\u001a\u00020AH\u0002J\b\u0010Y\u001a\u00020>H\u0002J\b\u0010Z\u001a\u00020>H\u0002J\u0010\u0010[\u001a\u00020>2\u0006\u0010\\\u001a\u00020/H\u0002J\b\u0010]\u001a\u00020>H\u0002J\u0010\u0010^\u001a\u00020/2\u0006\u0010_\u001a\u00020`H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0010X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u000eX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0010X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020!X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0010X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020!X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0010X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u000eX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u0007X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020/X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u00010/X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u00010/X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u000103X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00104\u001a\u0004\u0018\u000103X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u000103X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006d"}, d2 = {"Lcom/gunes/tv/YouTubeHubFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "btnBack", "Landroid/widget/ImageButton;", "btnExploreChannels", "Landroid/widget/Button;", "btnBrowseWeb", "etSearch", "Landroid/widget/EditText;", "btnClearSearch", "btnSearch", "layoutSearchResultsSection", "Landroid/view/View;", "tvSearchResultsTitle", "Landroid/widget/TextView;", "btnSearchOnWeb", "scrollSearchChannelChips", "Landroid/widget/HorizontalScrollView;", "layoutSearchChannelChips", "Landroid/widget/LinearLayout;", "tvSearchEmpty", "rvSearchResults", "Landroidx/recyclerview/widget/RecyclerView;", "layoutContinueSection", "rvContinue", "tvDiscoverTitle", "btnSubscribeCategoryChannel", "btnRefreshDiscover", "layoutDiscoverCategoryChips", "layoutDiscoverChannelChips", "progressDiscover", "Landroid/widget/ProgressBar;", "tvDiscoverEmpty", "rvDiscoverVideos", "btnCatalogChannels", "btnAddChannel", "btnRefreshFeed", "layoutChannelChips", "progressFeed", "tvChannelsEmpty", "rvChannelVideos", "layoutHistorySection", "btnClearHistory", "rvHistory", "selectedDiscoverCategoryId", "", "selectedDiscoverChannelId", "selectedChannelId", "discoverFetchJob", "Lkotlinx/coroutines/Job;", "subscriptionsFetchJob", "searchFetchJob", "onCreateView", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "", "view", "isDescendantOf", "", "child", "ancestor", "onResume", "setupListeners", "updateInHubSearchResults", SearchIntents.EXTRA_QUERY, "renderSearchChannelChips", "matchingChannels", "", "Lcom/gunes/tv/YouTubeCatalogChannel;", "bindSearchVideos", "videos", "Lcom/gunes/tv/YouTubeFeedVideo;", "performYouTubeSearchOnWeb", "openLightweightYouTubeInBrowser", "targetUrl", "renderDiscoverSectionAndLoadFeed", "forceRefresh", "refreshLocalSections", "confirmRemoveHistoryItem", "item", "Lcom/gunes/tv/YouTubeHistoryEntry;", "renderChannelChipsAndLoadFeed", "showExploreChannelCatalogDialog", "showAddChannelDialog", "resolveAndSaveChannel", "rawInput", "hideKeyboard", "formatShortTime", "sec", "", "Companion", "YouTubeHistoryCardAdapter", "YouTubeFeedCardAdapter", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class YouTubeHubFragment extends Fragment {
    public static final String FRAGMENT_TAG = "youtube_hub_fragment";
    private Button btnAddChannel;
    private ImageButton btnBack;
    private Button btnBrowseWeb;
    private Button btnCatalogChannels;
    private Button btnClearHistory;
    private Button btnClearSearch;
    private Button btnExploreChannels;
    private ImageButton btnRefreshDiscover;
    private ImageButton btnRefreshFeed;
    private Button btnSearch;
    private Button btnSearchOnWeb;
    private Button btnSubscribeCategoryChannel;
    private Job discoverFetchJob;
    private EditText etSearch;
    private LinearLayout layoutChannelChips;
    private View layoutContinueSection;
    private LinearLayout layoutDiscoverCategoryChips;
    private LinearLayout layoutDiscoverChannelChips;
    private View layoutHistorySection;
    private LinearLayout layoutSearchChannelChips;
    private View layoutSearchResultsSection;
    private ProgressBar progressDiscover;
    private ProgressBar progressFeed;
    private RecyclerView rvChannelVideos;
    private RecyclerView rvContinue;
    private RecyclerView rvDiscoverVideos;
    private RecyclerView rvHistory;
    private RecyclerView rvSearchResults;
    private HorizontalScrollView scrollSearchChannelChips;
    private Job searchFetchJob;
    private String selectedChannelId;
    private String selectedDiscoverCategoryId = YouTubeLibraryManager.CATEGORY_TRENDING;
    private String selectedDiscoverChannelId;
    private Job subscriptionsFetchJob;
    private TextView tvChannelsEmpty;
    private TextView tvDiscoverEmpty;
    private TextView tvDiscoverTitle;
    private TextView tvSearchEmpty;
    private TextView tvSearchResultsTitle;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    /* JADX INFO: compiled from: YouTubeHubFragment.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\u0006\u001a\u00020\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006\b"}, d2 = {"Lcom/gunes/tv/YouTubeHubFragment$Companion;", "", "<init>", "()V", "FRAGMENT_TAG", "", "newInstance", "Lcom/gunes/tv/YouTubeHubFragment;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final YouTubeHubFragment newInstance() {
            return new YouTubeHubFragment();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        return inflater.inflate(R.layout.fragment_youtube_hub, container, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(final View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        View viewFindViewById = view.findViewById(R.id.btn_yt_hub_back);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
        this.btnBack = (ImageButton) viewFindViewById;
        View viewFindViewById2 = view.findViewById(R.id.btn_yt_hub_explore_channels);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
        this.btnExploreChannels = (Button) viewFindViewById2;
        View viewFindViewById3 = view.findViewById(R.id.btn_yt_hub_browse);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
        this.btnBrowseWeb = (Button) viewFindViewById3;
        View viewFindViewById4 = view.findViewById(R.id.et_yt_hub_search);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
        this.etSearch = (EditText) viewFindViewById4;
        View viewFindViewById5 = view.findViewById(R.id.btn_yt_hub_clear_search);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
        this.btnClearSearch = (Button) viewFindViewById5;
        View viewFindViewById6 = view.findViewById(R.id.btn_yt_hub_search);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById6, "findViewById(...)");
        this.btnSearch = (Button) viewFindViewById6;
        View viewFindViewById7 = view.findViewById(R.id.layout_yt_search_results_section);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById7, "findViewById(...)");
        this.layoutSearchResultsSection = viewFindViewById7;
        View viewFindViewById8 = view.findViewById(R.id.tv_yt_search_results_title);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById8, "findViewById(...)");
        this.tvSearchResultsTitle = (TextView) viewFindViewById8;
        View viewFindViewById9 = view.findViewById(R.id.btn_yt_search_on_web);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById9, "findViewById(...)");
        this.btnSearchOnWeb = (Button) viewFindViewById9;
        View viewFindViewById10 = view.findViewById(R.id.scroll_yt_search_channel_chips);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById10, "findViewById(...)");
        this.scrollSearchChannelChips = (HorizontalScrollView) viewFindViewById10;
        View viewFindViewById11 = view.findViewById(R.id.layout_yt_search_channel_chips);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById11, "findViewById(...)");
        this.layoutSearchChannelChips = (LinearLayout) viewFindViewById11;
        View viewFindViewById12 = view.findViewById(R.id.tv_yt_search_empty);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById12, "findViewById(...)");
        this.tvSearchEmpty = (TextView) viewFindViewById12;
        View viewFindViewById13 = view.findViewById(R.id.rv_yt_search_results);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById13, "findViewById(...)");
        this.rvSearchResults = (RecyclerView) viewFindViewById13;
        View viewFindViewById14 = view.findViewById(R.id.layout_yt_continue_section);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById14, "findViewById(...)");
        this.layoutContinueSection = viewFindViewById14;
        View viewFindViewById15 = view.findViewById(R.id.rv_yt_continue);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById15, "findViewById(...)");
        this.rvContinue = (RecyclerView) viewFindViewById15;
        View viewFindViewById16 = view.findViewById(R.id.tv_yt_discover_title);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById16, "findViewById(...)");
        this.tvDiscoverTitle = (TextView) viewFindViewById16;
        View viewFindViewById17 = view.findViewById(R.id.btn_yt_subscribe_category_channel);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById17, "findViewById(...)");
        this.btnSubscribeCategoryChannel = (Button) viewFindViewById17;
        View viewFindViewById18 = view.findViewById(R.id.btn_yt_refresh_discover);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById18, "findViewById(...)");
        this.btnRefreshDiscover = (ImageButton) viewFindViewById18;
        View viewFindViewById19 = view.findViewById(R.id.layout_yt_discover_category_chips);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById19, "findViewById(...)");
        this.layoutDiscoverCategoryChips = (LinearLayout) viewFindViewById19;
        View viewFindViewById20 = view.findViewById(R.id.layout_yt_discover_channel_chips);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById20, "findViewById(...)");
        this.layoutDiscoverChannelChips = (LinearLayout) viewFindViewById20;
        View viewFindViewById21 = view.findViewById(R.id.progress_yt_discover);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById21, "findViewById(...)");
        this.progressDiscover = (ProgressBar) viewFindViewById21;
        View viewFindViewById22 = view.findViewById(R.id.tv_yt_discover_empty);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById22, "findViewById(...)");
        this.tvDiscoverEmpty = (TextView) viewFindViewById22;
        View viewFindViewById23 = view.findViewById(R.id.rv_yt_discover_videos);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById23, "findViewById(...)");
        this.rvDiscoverVideos = (RecyclerView) viewFindViewById23;
        View viewFindViewById24 = view.findViewById(R.id.btn_yt_catalog_channels);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById24, "findViewById(...)");
        this.btnCatalogChannels = (Button) viewFindViewById24;
        View viewFindViewById25 = view.findViewById(R.id.btn_yt_add_channel);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById25, "findViewById(...)");
        this.btnAddChannel = (Button) viewFindViewById25;
        View viewFindViewById26 = view.findViewById(R.id.btn_yt_refresh_feed);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById26, "findViewById(...)");
        this.btnRefreshFeed = (ImageButton) viewFindViewById26;
        View viewFindViewById27 = view.findViewById(R.id.layout_yt_channel_chips);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById27, "findViewById(...)");
        this.layoutChannelChips = (LinearLayout) viewFindViewById27;
        View viewFindViewById28 = view.findViewById(R.id.progress_yt_feed);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById28, "findViewById(...)");
        this.progressFeed = (ProgressBar) viewFindViewById28;
        View viewFindViewById29 = view.findViewById(R.id.tv_yt_channels_empty);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById29, "findViewById(...)");
        this.tvChannelsEmpty = (TextView) viewFindViewById29;
        View viewFindViewById30 = view.findViewById(R.id.rv_yt_channel_videos);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById30, "findViewById(...)");
        this.rvChannelVideos = (RecyclerView) viewFindViewById30;
        View viewFindViewById31 = view.findViewById(R.id.layout_yt_history_section);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById31, "findViewById(...)");
        this.layoutHistorySection = viewFindViewById31;
        View viewFindViewById32 = view.findViewById(R.id.btn_yt_clear_history);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById32, "findViewById(...)");
        this.btnClearHistory = (Button) viewFindViewById32;
        View viewFindViewById33 = view.findViewById(R.id.rv_yt_history);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById33, "findViewById(...)");
        this.rvHistory = (RecyclerView) viewFindViewById33;
        RecyclerView recyclerView = this.rvSearchResults;
        Button button = null;
        if (recyclerView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rvSearchResults");
            recyclerView = null;
        }
        recyclerView.setLayoutManager(new LinearLayoutManager(requireContext(), 0, false));
        RecyclerView recyclerView2 = this.rvContinue;
        if (recyclerView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rvContinue");
            recyclerView2 = null;
        }
        recyclerView2.setLayoutManager(new LinearLayoutManager(requireContext(), 0, false));
        RecyclerView recyclerView3 = this.rvDiscoverVideos;
        if (recyclerView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rvDiscoverVideos");
            recyclerView3 = null;
        }
        recyclerView3.setLayoutManager(new LinearLayoutManager(requireContext(), 0, false));
        RecyclerView recyclerView4 = this.rvChannelVideos;
        if (recyclerView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rvChannelVideos");
            recyclerView4 = null;
        }
        recyclerView4.setLayoutManager(new LinearLayoutManager(requireContext(), 0, false));
        RecyclerView recyclerView5 = this.rvHistory;
        if (recyclerView5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rvHistory");
            recyclerView5 = null;
        }
        recyclerView5.setLayoutManager(new LinearLayoutManager(requireContext(), 0, false));
        setupListeners();
        refreshLocalSections();
        renderDiscoverSectionAndLoadFeed(false);
        renderChannelChipsAndLoadFeed(false);
        Button button2 = this.btnBrowseWeb;
        if (button2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBrowseWeb");
        } else {
            button = button2;
        }
        button.requestFocus();
        view.postDelayed(new Runnable() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                YouTubeHubFragment.onViewCreated$lambda$0(this.f$0, view);
            }
        }, 120L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$0(YouTubeHubFragment youTubeHubFragment, View view) {
        if (!youTubeHubFragment.isAdded() || youTubeHubFragment.isHidden()) {
            return;
        }
        FragmentActivity activity = youTubeHubFragment.getActivity();
        Button button = null;
        View currentFocus = activity != null ? activity.getCurrentFocus() : null;
        if (currentFocus == null || !youTubeHubFragment.isDescendantOf(currentFocus, view)) {
            Button button2 = youTubeHubFragment.btnBrowseWeb;
            if (button2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnBrowseWeb");
            } else {
                button = button2;
            }
            button.requestFocus();
        }
    }

    private final boolean isDescendantOf(View child, View ancestor) {
        for (Object parent = child; parent instanceof View; parent = ((View) parent).getParent()) {
            if (parent == ancestor) {
                return true;
            }
        }
        return false;
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        refreshLocalSections();
        View view = getView();
        if (view != null) {
            view.post(new Runnable() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda23
                @Override // java.lang.Runnable
                public final void run() {
                    YouTubeHubFragment.onResume$lambda$0(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onResume$lambda$0(YouTubeHubFragment youTubeHubFragment) {
        View view;
        if (!youTubeHubFragment.isAdded() || youTubeHubFragment.isHidden() || (view = youTubeHubFragment.getView()) == null) {
            return;
        }
        FragmentActivity activity = youTubeHubFragment.getActivity();
        Button button = null;
        View currentFocus = activity != null ? activity.getCurrentFocus() : null;
        if (currentFocus == null || !youTubeHubFragment.isDescendantOf(currentFocus, view)) {
            Button button2 = youTubeHubFragment.btnBrowseWeb;
            if (button2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnBrowseWeb");
            } else {
                button = button2;
            }
            button.requestFocus();
        }
    }

    private final void setupListeners() {
        ImageButton imageButton = this.btnBack;
        Button button = null;
        if (imageButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBack");
            imageButton = null;
        }
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubeHubFragment.setupListeners$lambda$0(this.f$0, view);
            }
        });
        Button button2 = this.btnExploreChannels;
        if (button2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnExploreChannels");
            button2 = null;
        }
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showExploreChannelCatalogDialog();
            }
        });
        Button button3 = this.btnCatalogChannels;
        if (button3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnCatalogChannels");
            button3 = null;
        }
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showExploreChannelCatalogDialog();
            }
        });
        Button button4 = this.btnBrowseWeb;
        if (button4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnBrowseWeb");
            button4 = null;
        }
        button4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.openLightweightYouTubeInBrowser("https://m.youtube.com");
            }
        });
        Button button5 = this.btnAddChannel;
        if (button5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAddChannel");
            button5 = null;
        }
        button5.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda9
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                YouTubeHubFragment.setupListeners$lambda$4(this.f$0, view, z);
            }
        });
        Button button6 = this.btnAddChannel;
        if (button6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAddChannel");
            button6 = null;
        }
        button6.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showAddChannelDialog();
            }
        });
        ImageButton imageButton2 = this.btnRefreshDiscover;
        if (imageButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnRefreshDiscover");
            imageButton2 = null;
        }
        imageButton2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.renderDiscoverSectionAndLoadFeed(true);
            }
        });
        ImageButton imageButton3 = this.btnRefreshFeed;
        if (imageButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnRefreshFeed");
            imageButton3 = null;
        }
        imageButton3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.renderChannelChipsAndLoadFeed(true);
            }
        });
        Button button7 = this.btnClearSearch;
        if (button7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnClearSearch");
            button7 = null;
        }
        button7.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubeHubFragment.setupListeners$lambda$8(this.f$0, view);
            }
        });
        Button button8 = this.btnSearch;
        if (button8 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnSearch");
            button8 = null;
        }
        button8.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.performYouTubeSearchOnWeb();
            }
        });
        Button button9 = this.btnSearchOnWeb;
        if (button9 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnSearchOnWeb");
            button9 = null;
        }
        button9.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.performYouTubeSearchOnWeb();
            }
        });
        EditText editText = this.etSearch;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etSearch");
            editText = null;
        }
        editText.addTextChangedListener(new TextWatcher() { // from class: com.gunes.tv.YouTubeHubFragment.setupListeners.12
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence s, int start, int before, int count) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable s) {
                String string;
                Button button10 = null;
                String string2 = (s == null || (string = s.toString()) == null) ? null : StringsKt.trim((CharSequence) string).toString();
                if (string2 == null) {
                    string2 = "";
                }
                Button button11 = YouTubeHubFragment.this.btnClearSearch;
                if (button11 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("btnClearSearch");
                } else {
                    button10 = button11;
                }
                button10.setVisibility(string2.length() > 0 ? 0 : 8);
                YouTubeHubFragment.this.updateInHubSearchResults(string2);
            }
        });
        EditText editText2 = this.etSearch;
        if (editText2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etSearch");
            editText2 = null;
        }
        editText2.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda4
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return YouTubeHubFragment.setupListeners$lambda$11(this.f$0, textView, i, keyEvent);
            }
        });
        Button button10 = this.btnClearHistory;
        if (button10 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnClearHistory");
        } else {
            button = button10;
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubeHubFragment.setupListeners$lambda$12(this.f$0, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$0(YouTubeHubFragment youTubeHubFragment, View view) {
        youTubeHubFragment.getParentFragmentManager().popBackStack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$4(YouTubeHubFragment youTubeHubFragment, View view, boolean z) {
        Button button = youTubeHubFragment.btnAddChannel;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnAddChannel");
            button = null;
        }
        button.setTextColor(Color.parseColor(z ? "#00E5FF" : "#FFA733"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$8(YouTubeHubFragment youTubeHubFragment, View view) {
        EditText editText = youTubeHubFragment.etSearch;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etSearch");
            editText = null;
        }
        editText.setText("");
        youTubeHubFragment.hideKeyboard();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupListeners$lambda$11(YouTubeHubFragment youTubeHubFragment, TextView textView, int i, KeyEvent keyEvent) {
        String string;
        if (i != 3 && (keyEvent == null || keyEvent.getKeyCode() != 66 || keyEvent.getAction() != 0)) {
            return false;
        }
        EditText editText = youTubeHubFragment.etSearch;
        Button button = null;
        RecyclerView recyclerView = null;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etSearch");
            editText = null;
        }
        Editable text = editText.getText();
        String string2 = (text == null || (string = text.toString()) == null) ? null : StringsKt.trim((CharSequence) string).toString();
        if (string2 == null) {
            string2 = "";
        }
        youTubeHubFragment.hideKeyboard();
        if (string2.length() > 0) {
            youTubeHubFragment.updateInHubSearchResults(string2);
            RecyclerView recyclerView2 = youTubeHubFragment.rvSearchResults;
            if (recyclerView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rvSearchResults");
                recyclerView2 = null;
            }
            RecyclerView.Adapter adapter = recyclerView2.getAdapter();
            if ((adapter != null ? adapter.getItemCount() : 0) > 0) {
                RecyclerView recyclerView3 = youTubeHubFragment.rvSearchResults;
                if (recyclerView3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("rvSearchResults");
                } else {
                    recyclerView = recyclerView3;
                }
                recyclerView.requestFocus();
                return true;
            }
            Button button2 = youTubeHubFragment.btnSearchOnWeb;
            if (button2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSearchOnWeb");
            } else {
                button = button2;
            }
            button.requestFocus();
            return true;
        }
        youTubeHubFragment.performYouTubeSearchOnWeb();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$12(final YouTubeHubFragment youTubeHubFragment, View view) {
        final Context context = youTubeHubFragment.getContext();
        if (context == null) {
            return;
        }
        new AlertDialog.Builder(context).setTitle("YouTube Geçmişini Temizle").setMessage("Tüm YouTube izleme geçmişiniz silinsin mi?").setPositiveButton("Temizle", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda29
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                YouTubeHubFragment.setupListeners$lambda$12$0(context, youTubeHubFragment, dialogInterface, i);
            }
        }).setNegativeButton(youTubeHubFragment.getString(R.string.common_cancel), (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$12$0(Context context, YouTubeHubFragment youTubeHubFragment, DialogInterface dialogInterface, int i) {
        YouTubeLibraryManager.INSTANCE.clearHistory(context);
        youTubeHubFragment.refreshLocalSections();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateInHubSearchResults(String query) {
        String str;
        Context context = getContext();
        if (context != null) {
            Job job = this.searchFetchJob;
            Button button = null;
            View view = null;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            if (StringsKt.isBlank(query)) {
                View view2 = this.layoutSearchResultsSection;
                if (view2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("layoutSearchResultsSection");
                } else {
                    view = view2;
                }
                view.setVisibility(8);
                return;
            }
            String strExtractVideoId = YouTubeHelper.INSTANCE.extractVideoId(query);
            View view3 = this.layoutSearchResultsSection;
            if (view3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutSearchResultsSection");
                view3 = null;
            }
            view3.setVisibility(0);
            TextView textView = this.tvSearchResultsTitle;
            if (textView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvSearchResultsTitle");
                textView = null;
            }
            textView.setText("🔎 Hub İçi Sonuçlar: \"" + query + "\"");
            Button button2 = this.btnSearchOnWeb;
            if (button2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSearchOnWeb");
            } else {
                button = button2;
            }
            if (strExtractVideoId != null) {
                str = "▶ Videoyu Doğrudan Aç";
            } else {
                str = "🌐 Tüm YouTube'da Ara: \"" + query + "\"";
            }
            button.setText(str);
            YouTubeHubSearchResult youTubeHubSearchResultSearchInCatalogAndFeeds = YouTubeLibraryManager.INSTANCE.searchInCatalogAndFeeds(context, query);
            renderSearchChannelChips(youTubeHubSearchResultSearchInCatalogAndFeeds.getMatchingChannels());
            bindSearchVideos(youTubeHubSearchResultSearchInCatalogAndFeeds.getMatchingVideos());
            if (!youTubeHubSearchResultSearchInCatalogAndFeeds.getMatchingChannels().isEmpty()) {
                List listTake = CollectionsKt.take(youTubeHubSearchResultSearchInCatalogAndFeeds.getMatchingChannels(), 5);
                LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
                Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
                this.searchFetchJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C07571(context, query, listTake, null), 3, null);
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.YouTubeHubFragment$updateInHubSearchResults$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: YouTubeHubFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.YouTubeHubFragment$updateInHubSearchResults$1", f = "YouTubeHubFragment.kt", i = {}, l = {MediaError.DetailedErrorCode.DASH_NETWORK}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07571 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ List<YouTubeCatalogChannel> $channelsToFetch;
        final /* synthetic */ Context $ctx;
        final /* synthetic */ String $query;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07571(Context context, String str, List<YouTubeCatalogChannel> list, Continuation<? super C07571> continuation) {
            super(2, continuation);
            this.$ctx = context;
            this.$query = str;
            this.$channelsToFetch = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return YouTubeHubFragment.this.new C07571(this.$ctx, this.$query, this.$channelsToFetch, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07571) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX INFO: renamed from: com.gunes.tv.YouTubeHubFragment$updateInHubSearchResults$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: YouTubeHubFragment.kt */
        @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00020\u00010\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/YouTubeFeedVideo;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.YouTubeHubFragment$updateInHubSearchResults$1$1", f = "YouTubeHubFragment.kt", i = {0}, l = {324}, m = "invokeSuspend", n = {"$this$withContext"}, s = {"L$0"}, v = 1)
        static final class C01931 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends List<? extends YouTubeFeedVideo>>>, Object> {
            final /* synthetic */ List<YouTubeCatalogChannel> $channelsToFetch;
            private /* synthetic */ Object L$0;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01931(List<YouTubeCatalogChannel> list, Continuation<? super C01931> continuation) {
                super(2, continuation);
                this.$channelsToFetch = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                C01931 c01931 = new C01931(this.$channelsToFetch, continuation);
                c01931.L$0 = obj;
                return c01931;
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends List<? extends YouTubeFeedVideo>>> continuation) {
                return invoke2(coroutineScope, (Continuation<? super List<? extends List<YouTubeFeedVideo>>>) continuation);
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<? extends List<YouTubeFeedVideo>>> continuation) {
                return ((C01931) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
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
                List<YouTubeCatalogChannel> list = this.$channelsToFetch;
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    arrayList.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new YouTubeHubFragment$updateInHubSearchResults$1$1$1$1((YouTubeCatalogChannel) it.next(), null), 3, null));
                }
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.label = 1;
                Object objAwaitAll = AwaitKt.awaitAll(arrayList, this);
                return objAwaitAll == coroutine_suspended ? coroutine_suspended : objAwaitAll;
            }
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (BuildersKt.withContext(Dispatchers.getIO(), new C01931(this.$channelsToFetch, null), this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            if (!YouTubeHubFragment.this.isAdded()) {
                return Unit.INSTANCE;
            }
            YouTubeHubFragment.this.bindSearchVideos(YouTubeLibraryManager.INSTANCE.searchInCatalogAndFeeds(this.$ctx, this.$query).getMatchingVideos());
            return Unit.INSTANCE;
        }
    }

    private final void renderSearchChannelChips(List<YouTubeCatalogChannel> matchingChannels) {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        LinearLayout linearLayout = this.layoutSearchChannelChips;
        HorizontalScrollView horizontalScrollView = null;
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutSearchChannelChips");
            linearLayout = null;
        }
        linearLayout.removeAllViews();
        if (matchingChannels.isEmpty()) {
            HorizontalScrollView horizontalScrollView2 = this.scrollSearchChannelChips;
            if (horizontalScrollView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("scrollSearchChannelChips");
            } else {
                horizontalScrollView = horizontalScrollView2;
            }
            horizontalScrollView.setVisibility(8);
            return;
        }
        HorizontalScrollView horizontalScrollView3 = this.scrollSearchChannelChips;
        if (horizontalScrollView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("scrollSearchChannelChips");
            horizontalScrollView3 = null;
        }
        horizontalScrollView3.setVisibility(0);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        for (final YouTubeCatalogChannel youTubeCatalogChannel : matchingChannels) {
            boolean zIsChannelSaved = YouTubeLibraryManager.INSTANCE.isChannelSaved(context, youTubeCatalogChannel.getChannelId());
            int i = R.layout.item_youtube_channel_chip;
            LinearLayout linearLayout2 = this.layoutSearchChannelChips;
            if (linearLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutSearchChannelChips");
                linearLayout2 = null;
            }
            View viewInflate = layoutInflaterFrom.inflate(i, (ViewGroup) linearLayout2, false);
            Intrinsics.checkNotNull(viewInflate, "null cannot be cast to non-null type android.widget.TextView");
            TextView textView = (TextView) viewInflate;
            String name = youTubeCatalogChannel.getName();
            textView.setText(zIsChannelSaved ? "✓ " + name : "＋ " + name + " (" + youTubeCatalogChannel.getCategoryTitle() + ")");
            textView.setTextColor(Color.parseColor(zIsChannelSaved ? "#4ADE80" : "#FFD54F"));
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    YouTubeHubFragment.renderSearchChannelChips$lambda$0(context, youTubeCatalogChannel, this, view);
                }
            });
            LinearLayout linearLayout3 = this.layoutSearchChannelChips;
            if (linearLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutSearchChannelChips");
                linearLayout3 = null;
            }
            linearLayout3.addView(textView);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderSearchChannelChips$lambda$0(Context context, YouTubeCatalogChannel youTubeCatalogChannel, YouTubeHubFragment youTubeHubFragment, View view) {
        StringBuilder sb;
        String str;
        String string;
        boolean z = YouTubeLibraryManager.INSTANCE.toggleChannelSubscription(context, youTubeCatalogChannel.getChannelId(), youTubeCatalogChannel.getName());
        String name = youTubeCatalogChannel.getName();
        if (z) {
            sb = new StringBuilder("\"");
            sb.append(name);
            str = "\" aboneliklerine eklendi";
        } else {
            sb = new StringBuilder("\"");
            sb.append(name);
            str = "\" aboneliklerden çıkarıldı";
        }
        sb.append(str);
        Toast.makeText(context, sb.toString(), 0).show();
        youTubeHubFragment.renderChannelChipsAndLoadFeed(false);
        EditText editText = youTubeHubFragment.etSearch;
        String string2 = null;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etSearch");
            editText = null;
        }
        Editable text = editText.getText();
        if (text != null && (string = text.toString()) != null) {
            string2 = StringsKt.trim((CharSequence) string).toString();
        }
        if (string2 == null) {
            string2 = "";
        }
        youTubeHubFragment.updateInHubSearchResults(string2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void bindSearchVideos(List<YouTubeFeedVideo> videos) {
        RecyclerView recyclerView = null;
        if (videos.isEmpty()) {
            TextView textView = this.tvSearchEmpty;
            if (textView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvSearchEmpty");
                textView = null;
            }
            textView.setVisibility(0);
            RecyclerView recyclerView2 = this.rvSearchResults;
            if (recyclerView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rvSearchResults");
                recyclerView2 = null;
            }
            recyclerView2.setVisibility(8);
            RecyclerView recyclerView3 = this.rvSearchResults;
            if (recyclerView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rvSearchResults");
                recyclerView3 = null;
            }
            recyclerView3.setAdapter(null);
            return;
        }
        TextView textView2 = this.tvSearchEmpty;
        if (textView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvSearchEmpty");
            textView2 = null;
        }
        textView2.setVisibility(8);
        RecyclerView recyclerView4 = this.rvSearchResults;
        if (recyclerView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rvSearchResults");
            recyclerView4 = null;
        }
        recyclerView4.setVisibility(0);
        List<YouTubeFeedVideo> list = videos;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (YouTubeFeedVideo youTubeFeedVideo : list) {
            arrayList.add(new YouTubeQueueItem(youTubeFeedVideo.getVideoId(), youTubeFeedVideo.getTitle(), youTubeFeedVideo.getChannelName()));
        }
        final ArrayList arrayList2 = arrayList;
        RecyclerView recyclerView5 = this.rvSearchResults;
        if (recyclerView5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("rvSearchResults");
        } else {
            recyclerView = recyclerView5;
        }
        recyclerView.setAdapter(new YouTubeFeedCardAdapter(this, videos, new Function1() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda16
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return YouTubeHubFragment.bindSearchVideos$lambda$1(this.f$0, arrayList2, (YouTubeFeedVideo) obj);
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit bindSearchVideos$lambda$1(YouTubeHubFragment youTubeHubFragment, List list, YouTubeFeedVideo video) {
        Intrinsics.checkNotNullParameter(video, "video");
        FragmentActivity activity = youTubeHubFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            mainActivity.openYouTubeVideo(video.getVideoId(), video.getTitle(), video.getChannelName(), list, false);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void performYouTubeSearchOnWeb() {
        String string;
        EditText editText = this.etSearch;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etSearch");
            editText = null;
        }
        Editable text = editText.getText();
        String string2 = (text == null || (string = text.toString()) == null) ? null : StringsKt.trim((CharSequence) string).toString();
        if (string2 == null) {
            string2 = "";
        }
        hideKeyboard();
        if (StringsKt.isBlank(string2)) {
            openLightweightYouTubeInBrowser("https://m.youtube.com");
            return;
        }
        String strExtractVideoId = YouTubeHelper.INSTANCE.extractVideoId(string2);
        if (strExtractVideoId != null) {
            FragmentActivity activity = getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null) {
                MainActivity.openYouTubeVideo$default(mainActivity, strExtractVideoId, "YouTube", null, null, false, 12, null);
                return;
            }
            return;
        }
        openLightweightYouTubeInBrowser("https://m.youtube.com/results?search_query=" + Uri.encode(string2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void openLightweightYouTubeInBrowser(String targetUrl) {
        Fragment fragmentPrevious;
        List<Fragment> fragments = getParentFragmentManager().getFragments();
        Intrinsics.checkNotNullExpressionValue(fragments, "getFragments(...)");
        ListIterator<Fragment> listIterator = fragments.listIterator(fragments.size());
        while (true) {
            if (!listIterator.hasPrevious()) {
                fragmentPrevious = null;
                break;
            }
            fragmentPrevious = listIterator.previous();
            Fragment fragment = fragmentPrevious;
            if ((fragment instanceof WebBrowserFragment) && ((WebBrowserFragment) fragment).isAdded()) {
                break;
            }
        }
        WebBrowserFragment webBrowserFragment = fragmentPrevious instanceof WebBrowserFragment ? (WebBrowserFragment) fragmentPrevious : null;
        getParentFragmentManager().popBackStack();
        if (webBrowserFragment != null) {
            webBrowserFragment.loadUrlFromHub(targetUrl);
            return;
        }
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            mainActivity.openWebBrowser(targetUrl, false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v18, types: [android.widget.TextView] */
    /* JADX WARN: Type inference failed for: r4v22 */
    /* JADX WARN: Type inference failed for: r4v31 */
    public final void renderDiscoverSectionAndLoadFeed(boolean forceRefresh) {
        boolean z;
        Object next;
        ProgressBar progressBar;
        StringBuilder sb;
        int color;
        final Context context = getContext();
        if (context == null) {
            return;
        }
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        LinearLayout linearLayout = this.layoutDiscoverCategoryChips;
        LinearLayout linearLayout2 = null;
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutDiscoverCategoryChips");
            linearLayout = null;
        }
        linearLayout.removeAllViews();
        Iterator<YouTubeCatalogCategory> it = YouTubeLibraryManager.INSTANCE.getDISCOVER_CATEGORIES().iterator();
        while (true) {
            z = false;
            if (!it.hasNext()) {
                break;
            }
            final YouTubeCatalogCategory next2 = it.next();
            int i = R.layout.item_youtube_channel_chip;
            LinearLayout linearLayout3 = this.layoutDiscoverCategoryChips;
            if (linearLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutDiscoverCategoryChips");
                linearLayout3 = null;
            }
            View viewInflate = layoutInflaterFrom.inflate(i, (ViewGroup) linearLayout3, false);
            Intrinsics.checkNotNull(viewInflate, "null cannot be cast to non-null type android.widget.TextView");
            TextView textView = (TextView) viewInflate;
            boolean zAreEqual = Intrinsics.areEqual(next2.getId(), this.selectedDiscoverCategoryId);
            textView.setText(next2.getTitle());
            textView.setTextColor(zAreEqual ? Color.parseColor("#FF9100") : -1);
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda24
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    YouTubeHubFragment.renderDiscoverSectionAndLoadFeed$lambda$0(this.f$0, next2, view);
                }
            });
            LinearLayout linearLayout4 = this.layoutDiscoverCategoryChips;
            if (linearLayout4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutDiscoverCategoryChips");
                linearLayout4 = null;
            }
            linearLayout4.addView(textView);
        }
        List<YouTubeCatalogChannel> channelsForDiscoverCategory = YouTubeLibraryManager.INSTANCE.getChannelsForDiscoverCategory(this.selectedDiscoverCategoryId);
        if (this.selectedDiscoverChannelId != null) {
            List<YouTubeCatalogChannel> list = channelsForDiscoverCategory;
            if ((list instanceof Collection) && list.isEmpty()) {
                this.selectedDiscoverChannelId = null;
                break;
            }
            Iterator it2 = list.iterator();
            do {
                if (!it2.hasNext()) {
                    this.selectedDiscoverChannelId = null;
                    break;
                }
            } while (!Intrinsics.areEqual(((YouTubeCatalogChannel) it2.next()).getChannelId(), this.selectedDiscoverChannelId));
        }
        LinearLayout linearLayout5 = this.layoutDiscoverChannelChips;
        if (linearLayout5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutDiscoverChannelChips");
            linearLayout5 = null;
        }
        linearLayout5.removeAllViews();
        int i2 = R.layout.item_youtube_channel_chip;
        LinearLayout linearLayout6 = this.layoutDiscoverChannelChips;
        if (linearLayout6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutDiscoverChannelChips");
            linearLayout6 = null;
        }
        View viewInflate2 = layoutInflaterFrom.inflate(i2, (ViewGroup) linearLayout6, false);
        Intrinsics.checkNotNull(viewInflate2, "null cannot be cast to non-null type android.widget.TextView");
        TextView textView2 = (TextView) viewInflate2;
        textView2.setText("Tümü (" + channelsForDiscoverCategory.size() + " Kanal)");
        textView2.setTextColor(this.selectedDiscoverChannelId == null ? Color.parseColor("#00E5FF") : Color.parseColor("#CBD5E1"));
        textView2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda25
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubeHubFragment.renderDiscoverSectionAndLoadFeed$lambda$2(this.f$0, view);
            }
        });
        LinearLayout linearLayout7 = this.layoutDiscoverChannelChips;
        if (linearLayout7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutDiscoverChannelChips");
            linearLayout7 = null;
        }
        linearLayout7.addView(textView2);
        for (final YouTubeCatalogChannel youTubeCatalogChannel : channelsForDiscoverCategory) {
            boolean zIsChannelSaved = YouTubeLibraryManager.INSTANCE.isChannelSaved(context, youTubeCatalogChannel.getChannelId());
            boolean zAreEqual2 = Intrinsics.areEqual(this.selectedDiscoverChannelId, youTubeCatalogChannel.getChannelId());
            int i3 = R.layout.item_youtube_channel_chip;
            LinearLayout linearLayout8 = this.layoutDiscoverChannelChips;
            if (linearLayout8 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutDiscoverChannelChips");
                linearLayout8 = linearLayout2;
            }
            View viewInflate3 = layoutInflaterFrom.inflate(i3, linearLayout8, z);
            Intrinsics.checkNotNull(viewInflate3, "null cannot be cast to non-null type android.widget.TextView");
            TextView textView3 = (TextView) viewInflate3;
            textView3.setText(zIsChannelSaved ? "★ " + youTubeCatalogChannel.getName() : youTubeCatalogChannel.getName());
            if (zAreEqual2) {
                color = Color.parseColor("#00E5FF");
            } else {
                color = zIsChannelSaved ? Color.parseColor("#4ADE80") : -1;
            }
            textView3.setTextColor(color);
            textView3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda26
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    YouTubeHubFragment.renderDiscoverSectionAndLoadFeed$lambda$3(this.f$0, youTubeCatalogChannel, view);
                }
            });
            textView3.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda27
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return YouTubeHubFragment.renderDiscoverSectionAndLoadFeed$lambda$4(context, youTubeCatalogChannel, this, view);
                }
            });
            LinearLayout linearLayout9 = this.layoutDiscoverChannelChips;
            if (linearLayout9 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutDiscoverChannelChips");
                linearLayout9 = null;
            }
            linearLayout9.addView(textView3);
            linearLayout2 = null;
            z = false;
        }
        Iterator it3 = channelsForDiscoverCategory.iterator();
        do {
            if (!it3.hasNext()) {
                next = null;
                break;
            }
            next = it3.next();
        } while (!Intrinsics.areEqual(((YouTubeCatalogChannel) next).getChannelId(), this.selectedDiscoverChannelId));
        final YouTubeCatalogChannel youTubeCatalogChannel2 = (YouTubeCatalogChannel) next;
        if (youTubeCatalogChannel2 != null) {
            Button button = this.btnSubscribeCategoryChannel;
            if (button == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSubscribeCategoryChannel");
                button = null;
            }
            button.setVisibility(0);
            boolean zIsChannelSaved2 = YouTubeLibraryManager.INSTANCE.isChannelSaved(context, youTubeCatalogChannel2.getChannelId());
            Button button2 = this.btnSubscribeCategoryChannel;
            if (button2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSubscribeCategoryChannel");
                button2 = null;
            }
            String name = youTubeCatalogChannel2.getName();
            if (zIsChannelSaved2) {
                sb = new StringBuilder("✓ Abone Olundu (");
                sb.append(name);
                name = ")";
            } else {
                sb = new StringBuilder("＋ Abone Ol: ");
            }
            sb.append(name);
            button2.setText(sb.toString());
            Button button3 = this.btnSubscribeCategoryChannel;
            if (button3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSubscribeCategoryChannel");
                button3 = null;
            }
            button3.setTextColor(zIsChannelSaved2 ? Color.parseColor("#4ADE80") : Color.parseColor("#FFA733"));
            Button button4 = this.btnSubscribeCategoryChannel;
            if (button4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSubscribeCategoryChannel");
                button4 = null;
            }
            button4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda28
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    YouTubeHubFragment.renderDiscoverSectionAndLoadFeed$lambda$6(context, youTubeCatalogChannel2, this, view);
                }
            });
        } else {
            Button button5 = this.btnSubscribeCategoryChannel;
            if (button5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnSubscribeCategoryChannel");
                button5 = null;
            }
            button5.setVisibility(8);
        }
        if (youTubeCatalogChannel2 != null) {
            channelsForDiscoverCategory = CollectionsKt.listOf(youTubeCatalogChannel2);
        }
        Job job = this.discoverFetchJob;
        if (job != null) {
            progressBar = null;
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        } else {
            progressBar = null;
        }
        ProgressBar progressBar2 = this.progressDiscover;
        if (progressBar2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("progressDiscover");
            progressBar2 = progressBar;
        }
        progressBar2.setVisibility(0);
        TextView textView4 = this.tvDiscoverEmpty;
        ?? r4 = textView4;
        if (textView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvDiscoverEmpty");
            r4 = progressBar;
        }
        r4.setVisibility(8);
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        this.discoverFetchJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass7(context, channelsForDiscoverCategory, forceRefresh, youTubeCatalogChannel2, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderDiscoverSectionAndLoadFeed$lambda$0(YouTubeHubFragment youTubeHubFragment, YouTubeCatalogCategory youTubeCatalogCategory, View view) {
        if (Intrinsics.areEqual(youTubeHubFragment.selectedDiscoverCategoryId, youTubeCatalogCategory.getId())) {
            return;
        }
        youTubeHubFragment.selectedDiscoverCategoryId = youTubeCatalogCategory.getId();
        youTubeHubFragment.selectedDiscoverChannelId = null;
        youTubeHubFragment.renderDiscoverSectionAndLoadFeed(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderDiscoverSectionAndLoadFeed$lambda$2(YouTubeHubFragment youTubeHubFragment, View view) {
        youTubeHubFragment.selectedDiscoverChannelId = null;
        youTubeHubFragment.renderDiscoverSectionAndLoadFeed(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderDiscoverSectionAndLoadFeed$lambda$3(YouTubeHubFragment youTubeHubFragment, YouTubeCatalogChannel youTubeCatalogChannel, View view) {
        youTubeHubFragment.selectedDiscoverChannelId = youTubeCatalogChannel.getChannelId();
        youTubeHubFragment.renderDiscoverSectionAndLoadFeed(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean renderDiscoverSectionAndLoadFeed$lambda$4(Context context, YouTubeCatalogChannel youTubeCatalogChannel, YouTubeHubFragment youTubeHubFragment, View view) {
        StringBuilder sb;
        String str;
        boolean z = YouTubeLibraryManager.INSTANCE.toggleChannelSubscription(context, youTubeCatalogChannel.getChannelId(), youTubeCatalogChannel.getName());
        String name = youTubeCatalogChannel.getName();
        if (z) {
            sb = new StringBuilder("\"");
            sb.append(name);
            str = "\" aboneliklerine eklendi";
        } else {
            sb = new StringBuilder("\"");
            sb.append(name);
            str = "\" aboneliklerden çıkarıldı";
        }
        sb.append(str);
        Toast.makeText(context, sb.toString(), 0).show();
        youTubeHubFragment.renderDiscoverSectionAndLoadFeed(false);
        youTubeHubFragment.renderChannelChipsAndLoadFeed(false);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderDiscoverSectionAndLoadFeed$lambda$6(Context context, YouTubeCatalogChannel youTubeCatalogChannel, YouTubeHubFragment youTubeHubFragment, View view) {
        StringBuilder sb;
        String str;
        boolean z = YouTubeLibraryManager.INSTANCE.toggleChannelSubscription(context, youTubeCatalogChannel.getChannelId(), youTubeCatalogChannel.getName());
        String name = youTubeCatalogChannel.getName();
        if (z) {
            sb = new StringBuilder("\"");
            sb.append(name);
            str = "\" aboneliklerine eklendi";
        } else {
            sb = new StringBuilder("\"");
            sb.append(name);
            str = "\" aboneliklerden çıkarıldı";
        }
        sb.append(str);
        Toast.makeText(context, sb.toString(), 0).show();
        youTubeHubFragment.renderDiscoverSectionAndLoadFeed(false);
        youTubeHubFragment.renderChannelChipsAndLoadFeed(false);
    }

    /* JADX INFO: renamed from: com.gunes.tv.YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7, reason: invalid class name */
    /* JADX INFO: compiled from: YouTubeHubFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7", f = "YouTubeHubFragment.kt", i = {}, l = {FrameMetricsAggregator.EVERY_DURATION}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass7 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ YouTubeCatalogChannel $activeDiscoverChannel;
        final /* synthetic */ Context $ctx;
        final /* synthetic */ boolean $forceRefresh;
        final /* synthetic */ List<YouTubeCatalogChannel> $targetChannels;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass7(Context context, List<YouTubeCatalogChannel> list, boolean z, YouTubeCatalogChannel youTubeCatalogChannel, Continuation<? super AnonymousClass7> continuation) {
            super(2, continuation);
            this.$ctx = context;
            this.$targetChannels = list;
            this.$forceRefresh = z;
            this.$activeDiscoverChannel = youTubeCatalogChannel;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return YouTubeHubFragment.this.new AnonymousClass7(this.$ctx, this.$targetChannels, this.$forceRefresh, this.$activeDiscoverChannel, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass7) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String string;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            String string2 = null;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1(this.$targetChannels, this.$forceRefresh, this.$activeDiscoverChannel, null), this);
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
            if (!YouTubeHubFragment.this.isAdded()) {
                return Unit.INSTANCE;
            }
            ProgressBar progressBar = YouTubeHubFragment.this.progressDiscover;
            if (progressBar == null) {
                Intrinsics.throwUninitializedPropertyAccessException("progressDiscover");
                progressBar = null;
            }
            progressBar.setVisibility(8);
            if (list.isEmpty()) {
                TextView textView = YouTubeHubFragment.this.tvDiscoverEmpty;
                if (textView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvDiscoverEmpty");
                    textView = null;
                }
                textView.setText("Bu kategorideki videolar şu anda yüklenemedi. Yenile butonuna basabilirsin.");
                TextView textView2 = YouTubeHubFragment.this.tvDiscoverEmpty;
                if (textView2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvDiscoverEmpty");
                    textView2 = null;
                }
                textView2.setVisibility(0);
                RecyclerView recyclerView = YouTubeHubFragment.this.rvDiscoverVideos;
                if (recyclerView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("rvDiscoverVideos");
                    recyclerView = null;
                }
                recyclerView.setAdapter(null);
            } else {
                TextView textView3 = YouTubeHubFragment.this.tvDiscoverEmpty;
                if (textView3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvDiscoverEmpty");
                    textView3 = null;
                }
                textView3.setVisibility(8);
                List<YouTubeFeedVideo> list2 = list;
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                for (YouTubeFeedVideo youTubeFeedVideo : list2) {
                    arrayList.add(new YouTubeQueueItem(youTubeFeedVideo.getVideoId(), youTubeFeedVideo.getTitle(), youTubeFeedVideo.getChannelName()));
                }
                final ArrayList arrayList2 = arrayList;
                RecyclerView recyclerView2 = YouTubeHubFragment.this.rvDiscoverVideos;
                if (recyclerView2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("rvDiscoverVideos");
                    recyclerView2 = null;
                }
                final YouTubeHubFragment youTubeHubFragment = YouTubeHubFragment.this;
                recyclerView2.setAdapter(new YouTubeFeedCardAdapter(youTubeHubFragment, list, new Function1() { // from class: com.gunes.tv.YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj2) {
                        return YouTubeHubFragment.AnonymousClass7.invokeSuspend$lambda$1(youTubeHubFragment, arrayList2, (YouTubeFeedVideo) obj2);
                    }
                }));
            }
            EditText editText = YouTubeHubFragment.this.etSearch;
            if (editText == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etSearch");
                editText = null;
            }
            Editable text = editText.getText();
            if (text != null && (string = text.toString()) != null) {
                string2 = StringsKt.trim((CharSequence) string).toString();
            }
            if (string2 == null) {
                string2 = "";
            }
            if (string2.length() > 0) {
                YouTubeHubFragment.this.bindSearchVideos(YouTubeLibraryManager.INSTANCE.searchInCatalogAndFeeds(this.$ctx, string2).getMatchingVideos());
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$1(YouTubeHubFragment youTubeHubFragment, List list, YouTubeFeedVideo youTubeFeedVideo) {
            FragmentActivity activity = youTubeHubFragment.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null) {
                mainActivity.openYouTubeVideo(youTubeFeedVideo.getVideoId(), youTubeFeedVideo.getTitle(), youTubeFeedVideo.getChannelName(), list, false);
            }
            return Unit.INSTANCE;
        }
    }

    private final void refreshLocalSections() {
        RecyclerView recyclerView;
        Context context = getContext();
        if (context == null) {
            return;
        }
        List<YouTubeHistoryEntry> continueWatching = YouTubeLibraryManager.INSTANCE.getContinueWatching(context);
        View view = null;
        RecyclerView recyclerView2 = null;
        if (!continueWatching.isEmpty()) {
            View view2 = this.layoutContinueSection;
            if (view2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutContinueSection");
                view2 = null;
            }
            view2.setVisibility(0);
            List<YouTubeHistoryEntry> list = continueWatching;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            for (YouTubeHistoryEntry youTubeHistoryEntry : list) {
                arrayList.add(new YouTubeQueueItem(youTubeHistoryEntry.getVideoId(), youTubeHistoryEntry.getTitle(), youTubeHistoryEntry.getChannelName()));
            }
            final ArrayList arrayList2 = arrayList;
            RecyclerView recyclerView3 = this.rvContinue;
            if (recyclerView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rvContinue");
                recyclerView = null;
            } else {
                recyclerView = recyclerView3;
            }
            recyclerView.setAdapter(new YouTubeHistoryCardAdapter(this, continueWatching, true, new Function1() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda18
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return YouTubeHubFragment.refreshLocalSections$lambda$1(this.f$0, arrayList2, (YouTubeHistoryEntry) obj);
                }
            }, new Function1() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda19
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return YouTubeHubFragment.refreshLocalSections$lambda$2(this.f$0, (YouTubeHistoryEntry) obj);
                }
            }));
        } else {
            View view3 = this.layoutContinueSection;
            if (view3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutContinueSection");
                view3 = null;
            }
            view3.setVisibility(8);
        }
        List<YouTubeHistoryEntry> recentHistory = YouTubeLibraryManager.INSTANCE.getRecentHistory(context);
        if (!recentHistory.isEmpty()) {
            View view4 = this.layoutHistorySection;
            if (view4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutHistorySection");
                view4 = null;
            }
            view4.setVisibility(0);
            List<YouTubeHistoryEntry> list2 = recentHistory;
            ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
            for (YouTubeHistoryEntry youTubeHistoryEntry2 : list2) {
                arrayList3.add(new YouTubeQueueItem(youTubeHistoryEntry2.getVideoId(), youTubeHistoryEntry2.getTitle(), youTubeHistoryEntry2.getChannelName()));
            }
            final ArrayList arrayList4 = arrayList3;
            RecyclerView recyclerView4 = this.rvHistory;
            if (recyclerView4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rvHistory");
            } else {
                recyclerView2 = recyclerView4;
            }
            recyclerView2.setAdapter(new YouTubeHistoryCardAdapter(this, recentHistory, false, new Function1() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda20
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return YouTubeHubFragment.refreshLocalSections$lambda$4(this.f$0, arrayList4, (YouTubeHistoryEntry) obj);
                }
            }, new Function1() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda21
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return YouTubeHubFragment.refreshLocalSections$lambda$5(this.f$0, (YouTubeHistoryEntry) obj);
                }
            }));
            return;
        }
        View view5 = this.layoutHistorySection;
        if (view5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutHistorySection");
        } else {
            view = view5;
        }
        view.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit refreshLocalSections$lambda$1(YouTubeHubFragment youTubeHubFragment, List list, YouTubeHistoryEntry item) {
        Intrinsics.checkNotNullParameter(item, "item");
        FragmentActivity activity = youTubeHubFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            mainActivity.openYouTubeVideo(item.getVideoId(), item.getTitle(), item.getChannelName(), list, false);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit refreshLocalSections$lambda$2(YouTubeHubFragment youTubeHubFragment, YouTubeHistoryEntry item) {
        Intrinsics.checkNotNullParameter(item, "item");
        youTubeHubFragment.confirmRemoveHistoryItem(item);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit refreshLocalSections$lambda$4(YouTubeHubFragment youTubeHubFragment, List list, YouTubeHistoryEntry item) {
        Intrinsics.checkNotNullParameter(item, "item");
        FragmentActivity activity = youTubeHubFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            mainActivity.openYouTubeVideo(item.getVideoId(), item.getTitle(), item.getChannelName(), list, false);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit refreshLocalSections$lambda$5(YouTubeHubFragment youTubeHubFragment, YouTubeHistoryEntry item) {
        Intrinsics.checkNotNullParameter(item, "item");
        youTubeHubFragment.confirmRemoveHistoryItem(item);
        return Unit.INSTANCE;
    }

    private final void confirmRemoveHistoryItem(final YouTubeHistoryEntry item) {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        new AlertDialog.Builder(context).setTitle(item.getTitle()).setMessage("Bu video geçmişten kaldırılsın mı?").setPositiveButton("Kaldır", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda33
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                YouTubeHubFragment.confirmRemoveHistoryItem$lambda$0(context, item, this, dialogInterface, i);
            }
        }).setNegativeButton(getString(R.string.common_cancel), (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void confirmRemoveHistoryItem$lambda$0(Context context, YouTubeHistoryEntry youTubeHistoryEntry, YouTubeHubFragment youTubeHubFragment, DialogInterface dialogInterface, int i) {
        YouTubeLibraryManager.INSTANCE.removeHistoryItem(context, youTubeHistoryEntry.getVideoId());
        youTubeHubFragment.refreshLocalSections();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void renderChannelChipsAndLoadFeed(boolean forceRefresh) {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        ArrayList savedChannels = YouTubeLibraryManager.INSTANCE.getSavedChannels(context);
        LinearLayout linearLayout = this.layoutChannelChips;
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutChannelChips");
            linearLayout = null;
        }
        linearLayout.removeAllViews();
        if (savedChannels.isEmpty()) {
            this.selectedChannelId = null;
            TextView textView = this.tvChannelsEmpty;
            if (textView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvChannelsEmpty");
                textView = null;
            }
            textView.setVisibility(0);
            ProgressBar progressBar = this.progressFeed;
            if (progressBar == null) {
                Intrinsics.throwUninitializedPropertyAccessException("progressFeed");
                progressBar = null;
            }
            progressBar.setVisibility(8);
            RecyclerView recyclerView = this.rvChannelVideos;
            if (recyclerView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("rvChannelVideos");
                recyclerView = null;
            }
            recyclerView.setAdapter(null);
            return;
        }
        TextView textView2 = this.tvChannelsEmpty;
        if (textView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvChannelsEmpty");
            textView2 = null;
        }
        textView2.setVisibility(8);
        if (this.selectedChannelId != null) {
            List<YouTubeSavedChannel> list = savedChannels;
            if ((list instanceof Collection) && list.isEmpty()) {
                this.selectedChannelId = null;
                break;
            }
            Iterator<T> it = list.iterator();
            do {
                if (!it.hasNext()) {
                    this.selectedChannelId = null;
                    break;
                }
            } while (!Intrinsics.areEqual(((YouTubeSavedChannel) it.next()).getChannelId(), this.selectedChannelId));
        }
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        int i = R.layout.item_youtube_channel_chip;
        LinearLayout linearLayout2 = this.layoutChannelChips;
        if (linearLayout2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutChannelChips");
            linearLayout2 = null;
        }
        View viewInflate = layoutInflaterFrom.inflate(i, (ViewGroup) linearLayout2, false);
        Intrinsics.checkNotNull(viewInflate, "null cannot be cast to non-null type android.widget.TextView");
        TextView textView3 = (TextView) viewInflate;
        textView3.setText("Tümü (" + savedChannels.size() + ")");
        textView3.setTextColor(this.selectedChannelId == null ? Color.parseColor("#FF9100") : -1);
        textView3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubeHubFragment.renderChannelChipsAndLoadFeed$lambda$1(this.f$0, view);
            }
        });
        LinearLayout linearLayout3 = this.layoutChannelChips;
        if (linearLayout3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("layoutChannelChips");
            linearLayout3 = null;
        }
        linearLayout3.addView(textView3);
        for (final YouTubeSavedChannel youTubeSavedChannel : savedChannels) {
            int i2 = R.layout.item_youtube_channel_chip;
            LinearLayout linearLayout4 = this.layoutChannelChips;
            if (linearLayout4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutChannelChips");
                linearLayout4 = null;
            }
            View viewInflate2 = layoutInflaterFrom.inflate(i2, (ViewGroup) linearLayout4, false);
            Intrinsics.checkNotNull(viewInflate2, "null cannot be cast to non-null type android.widget.TextView");
            TextView textView4 = (TextView) viewInflate2;
            textView4.setText(youTubeSavedChannel.getName());
            textView4.setTextColor(Intrinsics.areEqual(this.selectedChannelId, youTubeSavedChannel.getChannelId()) ? Color.parseColor("#FF9100") : -1);
            textView4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda31
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    YouTubeHubFragment.renderChannelChipsAndLoadFeed$lambda$2(this.f$0, youTubeSavedChannel, view);
                }
            });
            textView4.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda32
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return YouTubeHubFragment.renderChannelChipsAndLoadFeed$lambda$3(context, youTubeSavedChannel, this, view);
                }
            });
            LinearLayout linearLayout5 = this.layoutChannelChips;
            if (linearLayout5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("layoutChannelChips");
                linearLayout5 = null;
            }
            linearLayout5.addView(textView4);
        }
        if (this.selectedChannelId != null) {
            ArrayList arrayList = new ArrayList();
            for (Object obj : savedChannels) {
                if (Intrinsics.areEqual(((YouTubeSavedChannel) obj).getChannelId(), this.selectedChannelId)) {
                    arrayList.add(obj);
                }
            }
            savedChannels = arrayList;
        }
        Job job = this.subscriptionsFetchJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        ProgressBar progressBar2 = this.progressFeed;
        if (progressBar2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("progressFeed");
            progressBar2 = null;
        }
        progressBar2.setVisibility(0);
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        this.subscriptionsFetchJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass5(savedChannels, forceRefresh, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderChannelChipsAndLoadFeed$lambda$1(YouTubeHubFragment youTubeHubFragment, View view) {
        youTubeHubFragment.selectedChannelId = null;
        youTubeHubFragment.renderChannelChipsAndLoadFeed(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderChannelChipsAndLoadFeed$lambda$2(YouTubeHubFragment youTubeHubFragment, YouTubeSavedChannel youTubeSavedChannel, View view) {
        youTubeHubFragment.selectedChannelId = youTubeSavedChannel.getChannelId();
        youTubeHubFragment.renderChannelChipsAndLoadFeed(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean renderChannelChipsAndLoadFeed$lambda$3(final Context context, final YouTubeSavedChannel youTubeSavedChannel, final YouTubeHubFragment youTubeHubFragment, View view) {
        new AlertDialog.Builder(context).setTitle(youTubeSavedChannel.getName()).setMessage("Bu kanal aboneliklerinizden kaldırılsın mı?").setPositiveButton("Kaldır", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                YouTubeHubFragment.renderChannelChipsAndLoadFeed$lambda$3$0(context, youTubeSavedChannel, youTubeHubFragment, dialogInterface, i);
            }
        }).setNegativeButton(youTubeHubFragment.getString(R.string.common_cancel), (DialogInterface.OnClickListener) null).show();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderChannelChipsAndLoadFeed$lambda$3$0(Context context, YouTubeSavedChannel youTubeSavedChannel, YouTubeHubFragment youTubeHubFragment, DialogInterface dialogInterface, int i) {
        YouTubeLibraryManager.INSTANCE.removeChannel(context, youTubeSavedChannel.getChannelId());
        youTubeHubFragment.renderChannelChipsAndLoadFeed(false);
        youTubeHubFragment.renderDiscoverSectionAndLoadFeed(false);
    }

    /* JADX INFO: renamed from: com.gunes.tv.YouTubeHubFragment$renderChannelChipsAndLoadFeed$5, reason: invalid class name */
    /* JADX INFO: compiled from: YouTubeHubFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.YouTubeHubFragment$renderChannelChipsAndLoadFeed$5", f = "YouTubeHubFragment.kt", i = {}, l = {680}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $forceRefresh;
        final /* synthetic */ List<YouTubeSavedChannel> $targetChannels;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass5(List<YouTubeSavedChannel> list, boolean z, Continuation<? super AnonymousClass5> continuation) {
            super(2, continuation);
            this.$targetChannels = list;
            this.$forceRefresh = z;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return YouTubeHubFragment.this.new AnonymousClass5(this.$targetChannels, this.$forceRefresh, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            RecyclerView recyclerView = null;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1(this.$targetChannels, this.$forceRefresh, null), this);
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
            if (!YouTubeHubFragment.this.isAdded()) {
                return Unit.INSTANCE;
            }
            ProgressBar progressBar = YouTubeHubFragment.this.progressFeed;
            if (progressBar == null) {
                Intrinsics.throwUninitializedPropertyAccessException("progressFeed");
                progressBar = null;
            }
            progressBar.setVisibility(8);
            if (list.isEmpty()) {
                TextView textView = YouTubeHubFragment.this.tvChannelsEmpty;
                if (textView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvChannelsEmpty");
                    textView = null;
                }
                textView.setText("Kanallardan henüz video alınamadı. Yenile butonuna basabilirsin.");
                TextView textView2 = YouTubeHubFragment.this.tvChannelsEmpty;
                if (textView2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvChannelsEmpty");
                    textView2 = null;
                }
                textView2.setVisibility(0);
                RecyclerView recyclerView2 = YouTubeHubFragment.this.rvChannelVideos;
                if (recyclerView2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("rvChannelVideos");
                    recyclerView2 = null;
                }
                recyclerView2.setAdapter(null);
            } else {
                TextView textView3 = YouTubeHubFragment.this.tvChannelsEmpty;
                if (textView3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvChannelsEmpty");
                    textView3 = null;
                }
                textView3.setVisibility(8);
                List<YouTubeFeedVideo> list2 = list;
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                for (YouTubeFeedVideo youTubeFeedVideo : list2) {
                    arrayList.add(new YouTubeQueueItem(youTubeFeedVideo.getVideoId(), youTubeFeedVideo.getTitle(), youTubeFeedVideo.getChannelName()));
                }
                final ArrayList arrayList2 = arrayList;
                RecyclerView recyclerView3 = YouTubeHubFragment.this.rvChannelVideos;
                if (recyclerView3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("rvChannelVideos");
                } else {
                    recyclerView = recyclerView3;
                }
                final YouTubeHubFragment youTubeHubFragment = YouTubeHubFragment.this;
                recyclerView.setAdapter(new YouTubeFeedCardAdapter(youTubeHubFragment, list, new Function1() { // from class: com.gunes.tv.YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj2) {
                        return YouTubeHubFragment.AnonymousClass5.invokeSuspend$lambda$1(youTubeHubFragment, arrayList2, (YouTubeFeedVideo) obj2);
                    }
                }));
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$1(YouTubeHubFragment youTubeHubFragment, List list, YouTubeFeedVideo youTubeFeedVideo) {
            FragmentActivity activity = youTubeHubFragment.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null) {
                mainActivity.openYouTubeVideo(youTubeFeedVideo.getVideoId(), youTubeFeedVideo.getTitle(), youTubeFeedVideo.getChannelName(), list, false);
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showExploreChannelCatalogDialog() {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        float f = getResources().getDisplayMetrics().density;
        int i = (int) (16 * f);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(i, i, i, i);
        TextView textView = new TextView(context);
        textView.setText("Abone olduğun kanallar '⭐ Aboneliklerim' vitrinine eklenir ve yeni videoları reklamsız, kota sınırsız resmi RSS üzerinden otomatik listelenir.");
        textView.setTextColor(Color.parseColor("#94A3B8"));
        textView.setTextSize(12.0f);
        textView.setPadding(0, 0, 0, (int) (12 * f));
        linearLayout.addView(textView);
        Button button = new Button(context);
        button.setText("⚡ Önerilen Popüler Başlangıç Paketini Aboneliklerime Ekle");
        button.setAllCaps(false);
        button.setTextColor(-1);
        button.setBackgroundResource(R.drawable.bg_osd_btn_accent);
        button.setFocusable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, (int) (42 * f));
        layoutParams.bottomMargin = (int) (14 * f);
        button.setLayoutParams(layoutParams);
        linearLayout.addView(button);
        final ArrayList arrayList = new ArrayList();
        List<YouTubeCatalogCategory> discover_categories = YouTubeLibraryManager.INSTANCE.getDISCOVER_CATEGORIES();
        ArrayList<YouTubeCatalogCategory> arrayList2 = new ArrayList();
        for (Object obj : discover_categories) {
            if (!Intrinsics.areEqual(((YouTubeCatalogCategory) obj).getId(), YouTubeLibraryManager.CATEGORY_TRENDING)) {
                arrayList2.add(obj);
            }
        }
        for (YouTubeCatalogCategory youTubeCatalogCategory : arrayList2) {
            TextView textView2 = new TextView(context);
            textView2.setText(youTubeCatalogCategory.getTitle());
            textView2.setTextColor(Color.parseColor("#FFD54F"));
            textView2.setTextSize(13.0f);
            int i2 = (int) (6 * f);
            textView2.setPadding(0, (int) (10 * f), 0, i2);
            linearLayout.addView(textView2);
            List<YouTubeCatalogChannel> catalog_channels = YouTubeLibraryManager.INSTANCE.getCATALOG_CHANNELS();
            ArrayList<YouTubeCatalogChannel> arrayList3 = new ArrayList();
            for (Object obj2 : catalog_channels) {
                if (Intrinsics.areEqual(((YouTubeCatalogChannel) obj2).getCategoryId(), youTubeCatalogCategory.getId())) {
                    arrayList3.add(obj2);
                }
            }
            for (final YouTubeCatalogChannel youTubeCatalogChannel : arrayList3) {
                final Button button2 = new Button(context);
                button2.setAllCaps(false);
                button2.setBackgroundResource(R.drawable.bg_osd_btn_glass);
                button2.setFocusable(true);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, (int) (40 * f));
                layoutParams2.bottomMargin = i2;
                button2.setLayoutParams(layoutParams2);
                button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda34
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        YouTubeHubFragment.showExploreChannelCatalogDialog$lambda$6$1(context, youTubeCatalogChannel, button2, this, view);
                    }
                });
                showExploreChannelCatalogDialog$updateButtonStyle(context, youTubeCatalogChannel, button2);
                arrayList.add(TuplesKt.to(youTubeCatalogChannel, button2));
                linearLayout.addView(button2);
            }
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                YouTubeHubFragment.showExploreChannelCatalogDialog$lambda$7(context, arrayList, this, view);
            }
        });
        AlertDialog.Builder title = new AlertDialog.Builder(context).setTitle("🧭 YouTube Kanal Kataloğu");
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        title.setView(scrollView).setPositiveButton("Tamam", (DialogInterface.OnClickListener) null).setNeutralButton("＋ Özel @Kanal Ekle", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda36
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                this.f$0.showAddChannelDialog();
            }
        }).show();
    }

    private static final void showExploreChannelCatalogDialog$updateButtonStyle(Context context, YouTubeCatalogChannel youTubeCatalogChannel, Button button) {
        StringBuilder sb;
        String str;
        boolean zIsChannelSaved = YouTubeLibraryManager.INSTANCE.isChannelSaved(context, youTubeCatalogChannel.getChannelId());
        String name = youTubeCatalogChannel.getName();
        String handle = youTubeCatalogChannel.getHandle();
        if (zIsChannelSaved) {
            sb = new StringBuilder("✓ ");
            sb.append(name);
            sb.append(" (");
            sb.append(handle);
            str = ") — Abone Olundu";
        } else {
            sb = new StringBuilder("＋ ");
            sb.append(name);
            sb.append(" (");
            sb.append(handle);
            str = ")";
        }
        sb.append(str);
        button.setText(sb.toString());
        button.setTextColor(zIsChannelSaved ? Color.parseColor("#4ADE80") : -1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showExploreChannelCatalogDialog$lambda$6$1(Context context, YouTubeCatalogChannel youTubeCatalogChannel, Button button, YouTubeHubFragment youTubeHubFragment, View view) {
        YouTubeLibraryManager.INSTANCE.toggleChannelSubscription(context, youTubeCatalogChannel.getChannelId(), youTubeCatalogChannel.getName());
        showExploreChannelCatalogDialog$updateButtonStyle(context, youTubeCatalogChannel, button);
        youTubeHubFragment.renderChannelChipsAndLoadFeed(false);
        youTubeHubFragment.renderDiscoverSectionAndLoadFeed(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showExploreChannelCatalogDialog$lambda$7(Context context, List list, YouTubeHubFragment youTubeHubFragment, View view) {
        List<YouTubeCatalogChannel> catalog_channels = YouTubeLibraryManager.INSTANCE.getCATALOG_CHANNELS();
        ArrayList arrayList = new ArrayList();
        for (Object obj : catalog_channels) {
            if (((YouTubeCatalogChannel) obj).isTrendingHighlight()) {
                arrayList.add(obj);
            }
        }
        ArrayList<YouTubeCatalogChannel> arrayList2 = arrayList;
        for (YouTubeCatalogChannel youTubeCatalogChannel : arrayList2) {
            if (!YouTubeLibraryManager.INSTANCE.isChannelSaved(context, youTubeCatalogChannel.getChannelId())) {
                YouTubeLibraryManager.INSTANCE.addChannel(context, new YouTubeSavedChannel(youTubeCatalogChannel.getChannelId(), youTubeCatalogChannel.getName(), 0L, 4, null));
            }
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            Pair pair = (Pair) it.next();
            showExploreChannelCatalogDialog$updateButtonStyle(context, (YouTubeCatalogChannel) pair.component1(), (Button) pair.component2());
        }
        Toast.makeText(context, arrayList2.size() + " popüler kanal aboneliklerine eklendi", 0).show();
        youTubeHubFragment.renderChannelChipsAndLoadFeed(false);
        youTubeHubFragment.renderDiscoverSectionAndLoadFeed(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showAddChannelDialog() {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        float f = getResources().getDisplayMetrics().density;
        int i = (int) (16 * f);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(i, i, i, i);
        final EditText editText = new EditText(context);
        editText.setHint("@kanaladi, kanal adı veya YouTube kanal bağlantısı");
        editText.setSingleLine(true);
        editText.setTextColor(-1);
        editText.setHintTextColor(Color.parseColor("#94A3B8"));
        linearLayout.addView(editText);
        TextView textView = new TextView(context);
        textView.setText("Hızlı Ekle (Önerilen Kanallar):");
        textView.setTextColor(Color.parseColor("#FFD54F"));
        textView.setTextSize(12.0f);
        int i2 = (int) (6 * f);
        textView.setPadding(0, (int) (14 * f), 0, i2);
        linearLayout.addView(textView);
        AlertDialog.Builder title = new AlertDialog.Builder(context).setTitle("⭐ Özel YouTube Kanalı Ekle");
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        final AlertDialog alertDialogCreate = title.setView(scrollView).setPositiveButton("Ekle", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                YouTubeHubFragment.showAddChannelDialog$lambda$4(editText, this, dialogInterface, i3);
            }
        }).setNegativeButton(getString(R.string.common_cancel), (DialogInterface.OnClickListener) null).create();
        for (final YouTubeCatalogChannel youTubeCatalogChannel : CollectionsKt.take(YouTubeLibraryManager.INSTANCE.getCATALOG_CHANNELS(), 12)) {
            boolean zIsChannelSaved = YouTubeLibraryManager.INSTANCE.isChannelSaved(context, youTubeCatalogChannel.getChannelId());
            Button button = new Button(context);
            button.setText(zIsChannelSaved ? "✓ " + youTubeCatalogChannel.getName() + " (" + youTubeCatalogChannel.getHandle() + ")" : "＋ " + youTubeCatalogChannel.getName() + " (" + youTubeCatalogChannel.getHandle() + ")");
            button.setAllCaps(false);
            button.setTextColor(zIsChannelSaved ? Color.parseColor("#4ADE80") : -1);
            button.setBackgroundResource(R.drawable.bg_osd_btn_glass);
            button.setFocusable(true);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, (int) (40 * f));
            layoutParams.bottomMargin = i2;
            button.setLayoutParams(layoutParams);
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$$ExternalSyntheticLambda22
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    YouTubeHubFragment.showAddChannelDialog$lambda$5$1(alertDialogCreate, context, youTubeCatalogChannel, this, view);
                }
            });
            linearLayout.addView(button);
        }
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAddChannelDialog$lambda$4(EditText editText, YouTubeHubFragment youTubeHubFragment, DialogInterface dialogInterface, int i) {
        String string;
        Editable text = editText.getText();
        String string2 = (text == null || (string = text.toString()) == null) ? null : StringsKt.trim((CharSequence) string).toString();
        if (string2 == null) {
            string2 = "";
        }
        if (StringsKt.isBlank(string2)) {
            return;
        }
        youTubeHubFragment.resolveAndSaveChannel(string2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAddChannelDialog$lambda$5$1(AlertDialog alertDialog, Context context, YouTubeCatalogChannel youTubeCatalogChannel, YouTubeHubFragment youTubeHubFragment, View view) {
        alertDialog.dismiss();
        YouTubeLibraryManager.INSTANCE.addChannel(context, new YouTubeSavedChannel(youTubeCatalogChannel.getChannelId(), youTubeCatalogChannel.getName(), 0L, 4, null));
        youTubeHubFragment.selectedChannelId = youTubeCatalogChannel.getChannelId();
        Toast.makeText(context, "\"" + youTubeCatalogChannel.getName() + "\" aboneliklerine eklendi", 0).show();
        youTubeHubFragment.renderChannelChipsAndLoadFeed(false);
        youTubeHubFragment.renderDiscoverSectionAndLoadFeed(false);
    }

    private final void resolveAndSaveChannel(String rawInput) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        Toast.makeText(context, "Kanal doğrulanıyor...", 0).show();
        ProgressBar progressBar = this.progressFeed;
        if (progressBar == null) {
            Intrinsics.throwUninitializedPropertyAccessException("progressFeed");
            progressBar = null;
        }
        progressBar.setVisibility(0);
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass1(context, rawInput, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.YouTubeHubFragment$resolveAndSaveChannel$1, reason: invalid class name */
    /* JADX INFO: compiled from: YouTubeHubFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.YouTubeHubFragment$resolveAndSaveChannel$1", f = "YouTubeHubFragment.kt", i = {}, l = {890}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $ctx;
        final /* synthetic */ String $rawInput;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, String str, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$ctx = context;
            this.$rawInput = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return YouTubeHubFragment.this.new AnonymousClass1(this.$ctx, this.$rawInput, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            ProgressBar progressBar = null;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new YouTubeHubFragment$resolveAndSaveChannel$1$resolved$1(this.$rawInput, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            YouTubeSavedChannel youTubeSavedChannel = (YouTubeSavedChannel) obj;
            if (!YouTubeHubFragment.this.isAdded()) {
                return Unit.INSTANCE;
            }
            ProgressBar progressBar2 = YouTubeHubFragment.this.progressFeed;
            if (progressBar2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("progressFeed");
            } else {
                progressBar = progressBar2;
            }
            progressBar.setVisibility(8);
            if (youTubeSavedChannel != null) {
                YouTubeLibraryManager.INSTANCE.addChannel(this.$ctx, youTubeSavedChannel);
                YouTubeHubFragment.this.selectedChannelId = youTubeSavedChannel.getChannelId();
                Toast.makeText(this.$ctx, "\"" + youTubeSavedChannel.getName() + "\" eklendi", 0).show();
                YouTubeHubFragment.this.renderChannelChipsAndLoadFeed(true);
                YouTubeHubFragment.this.renderDiscoverSectionAndLoadFeed(false);
            } else {
                Toast.makeText(this.$ctx, "Kanal bulunamadı. Örnek: @BarisOzcan veya kanal bağlantısı", 1).show();
            }
            return Unit.INSTANCE;
        }
    }

    private final void hideKeyboard() {
        Context context = getContext();
        EditText editText = null;
        Object systemService = context != null ? context.getSystemService("input_method") : null;
        InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
        if (inputMethodManager != null) {
            EditText editText2 = this.etSearch;
            if (editText2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("etSearch");
            } else {
                editText = editText2;
            }
            inputMethodManager.hideSoftInputFromWindow(editText.getWindowToken(), 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String formatShortTime(float sec) {
        int iCoerceAtLeast = RangesKt.coerceAtLeast((int) sec, 0);
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.US, "%d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(iCoerceAtLeast / 60), Integer.valueOf(iCoerceAtLeast % 60)}, 2));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: YouTubeHubFragment.kt */
    @Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\b\u0082\u0004\u0018\u00002\u0010\u0012\f\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u0018BE\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\n\u0012\u0012\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\n¢\u0006\u0004\b\r\u0010\u000eJ \u0010\u000f\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J \u0010\u0014\u001a\u00020\u000b2\u000e\u0010\u0015\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u0013H\u0016J\b\u0010\u0017\u001a\u00020\u0013H\u0016R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;", "Lcom/gunes/tv/YouTubeHubFragment;", FirebaseAnalytics.Param.ITEMS, "", "Lcom/gunes/tv/YouTubeHistoryEntry;", "showProgress", "", "onClick", "Lkotlin/Function1;", "", "onLongClick", "<init>", "(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "holder", "position", "getItemCount", "VH", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    final class YouTubeHistoryCardAdapter extends RecyclerView.Adapter<VH> {
        private final List<YouTubeHistoryEntry> items;
        private final Function1<YouTubeHistoryEntry, Unit> onClick;
        private final Function1<YouTubeHistoryEntry, Unit> onLongClick;
        private final boolean showProgress;
        final /* synthetic */ YouTubeHubFragment this$0;

        /* JADX WARN: Multi-variable type inference failed */
        public YouTubeHistoryCardAdapter(YouTubeHubFragment youTubeHubFragment, List<YouTubeHistoryEntry> items, boolean z, Function1<? super YouTubeHistoryEntry, Unit> onClick, Function1<? super YouTubeHistoryEntry, Unit> onLongClick) {
            Intrinsics.checkNotNullParameter(items, "items");
            Intrinsics.checkNotNullParameter(onClick, "onClick");
            Intrinsics.checkNotNullParameter(onLongClick, "onLongClick");
            this.this$0 = youTubeHubFragment;
            this.items = items;
            this.showProgress = z;
            this.onClick = onClick;
            this.onLongClick = onLongClick;
        }

        /* JADX INFO: compiled from: YouTubeHubFragment.kt */
        @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u000e\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0012\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\rR\u0011\u0010\u0014\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\r¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "view", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Landroid/view/View;)V", "thumb", "Landroid/widget/ImageView;", "getThumb", "()Landroid/widget/ImageView;", "badge", "Landroid/widget/TextView;", "getBadge", "()Landroid/widget/TextView;", "progress", "Landroid/widget/ProgressBar;", "getProgress", "()Landroid/widget/ProgressBar;", TvContractCompat.ProgramColumns.COLUMN_TITLE, "getTitle", MediaTrack.ROLE_SUBTITLE, "getSubtitle", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public final class VH extends RecyclerView.ViewHolder {
            private final TextView badge;
            private final ProgressBar progress;
            private final TextView subtitle;
            final /* synthetic */ YouTubeHistoryCardAdapter this$0;
            private final ImageView thumb;
            private final TextView title;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public VH(YouTubeHistoryCardAdapter youTubeHistoryCardAdapter, View view) {
                super(view);
                Intrinsics.checkNotNullParameter(view, "view");
                this.this$0 = youTubeHistoryCardAdapter;
                View viewFindViewById = view.findViewById(R.id.iv_yt_card_thumb);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
                this.thumb = (ImageView) viewFindViewById;
                View viewFindViewById2 = view.findViewById(R.id.tv_yt_card_badge);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
                this.badge = (TextView) viewFindViewById2;
                View viewFindViewById3 = view.findViewById(R.id.progress_yt_card);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
                this.progress = (ProgressBar) viewFindViewById3;
                View viewFindViewById4 = view.findViewById(R.id.tv_yt_card_title);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
                this.title = (TextView) viewFindViewById4;
                View viewFindViewById5 = view.findViewById(R.id.tv_yt_card_subtitle);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
                this.subtitle = (TextView) viewFindViewById5;
            }

            public final ImageView getThumb() {
                return this.thumb;
            }

            public final TextView getBadge() {
                return this.badge;
            }

            public final ProgressBar getProgress() {
                return this.progress;
            }

            public final TextView getTitle() {
                return this.title;
            }

            public final TextView getSubtitle() {
                return this.subtitle;
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public VH onCreateViewHolder(ViewGroup parent, int viewType) {
            Intrinsics.checkNotNullParameter(parent, "parent");
            View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_youtube_video_card, parent, false);
            Intrinsics.checkNotNull(viewInflate);
            return new VH(this, viewInflate);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public void onBindViewHolder(VH holder, int position) {
            String shortTime;
            Intrinsics.checkNotNullParameter(holder, "holder");
            final YouTubeHistoryEntry youTubeHistoryEntry = this.items.get(position);
            holder.getTitle().setText(youTubeHistoryEntry.getTitle());
            TextView subtitle = holder.getSubtitle();
            String channelName = youTubeHistoryEntry.getChannelName();
            if (StringsKt.isBlank(channelName)) {
                channelName = "YouTube";
            }
            subtitle.setText(channelName);
            Glide.with(holder.getThumb()).load(youTubeHistoryEntry.getThumbnailUrl()).centerCrop().into(holder.getThumb());
            if (this.showProgress && youTubeHistoryEntry.getLastPositionSec() >= 5.0f) {
                holder.getProgress().setVisibility(0);
                holder.getProgress().setProgress(RangesKt.coerceAtLeast(youTubeHistoryEntry.getProgressPercent(), 6));
                holder.getBadge().setVisibility(0);
                TextView badge = holder.getBadge();
                if (youTubeHistoryEntry.getDurationSec() > 1.0f) {
                    shortTime = this.this$0.formatShortTime(youTubeHistoryEntry.getLastPositionSec()) + " / " + this.this$0.formatShortTime(youTubeHistoryEntry.getDurationSec());
                } else {
                    shortTime = this.this$0.formatShortTime(youTubeHistoryEntry.getLastPositionSec());
                }
                badge.setText(shortTime);
            } else {
                holder.getProgress().setVisibility(8);
                if (youTubeHistoryEntry.getDurationSec() > 1.0f) {
                    holder.getBadge().setVisibility(0);
                    holder.getBadge().setText(this.this$0.formatShortTime(youTubeHistoryEntry.getDurationSec()));
                } else {
                    String relativePublishTime = YouTubeLibraryManager.INSTANCE.formatRelativePublishTime(youTubeHistoryEntry.getUpdatedAt());
                    if (relativePublishTime.length() > 0) {
                        holder.getBadge().setVisibility(0);
                        holder.getBadge().setText(relativePublishTime);
                    } else {
                        holder.getBadge().setVisibility(8);
                    }
                }
            }
            holder.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    YouTubeHubFragment.YouTubeHistoryCardAdapter.onBindViewHolder$lambda$1(this.f$0, youTubeHistoryEntry, view);
                }
            });
            holder.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda1
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return YouTubeHubFragment.YouTubeHistoryCardAdapter.onBindViewHolder$lambda$2(this.f$0, youTubeHistoryEntry, view);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onBindViewHolder$lambda$1(YouTubeHistoryCardAdapter youTubeHistoryCardAdapter, YouTubeHistoryEntry youTubeHistoryEntry, View view) {
            youTubeHistoryCardAdapter.onClick.invoke(youTubeHistoryEntry);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean onBindViewHolder$lambda$2(YouTubeHistoryCardAdapter youTubeHistoryCardAdapter, YouTubeHistoryEntry youTubeHistoryEntry, View view) {
            youTubeHistoryCardAdapter.onLongClick.invoke(youTubeHistoryEntry);
            return true;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public int getItemCount() {
            return this.items.size();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: YouTubeHubFragment.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\b\u0082\u0004\u0018\u00002\u0010\u0012\f\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u0015B)\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\b¢\u0006\u0004\b\n\u0010\u000bJ \u0010\f\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0016J \u0010\u0011\u001a\u00020\t2\u000e\u0010\u0012\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0010H\u0016J\b\u0010\u0014\u001a\u00020\u0010H\u0016R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;", "Lcom/gunes/tv/YouTubeHubFragment;", FirebaseAnalytics.Param.ITEMS, "", "Lcom/gunes/tv/YouTubeFeedVideo;", "onClick", "Lkotlin/Function1;", "", "<init>", "(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "holder", "position", "getItemCount", "VH", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    final class YouTubeFeedCardAdapter extends RecyclerView.Adapter<VH> {
        private final List<YouTubeFeedVideo> items;
        private final Function1<YouTubeFeedVideo, Unit> onClick;
        final /* synthetic */ YouTubeHubFragment this$0;

        /* JADX WARN: Multi-variable type inference failed */
        public YouTubeFeedCardAdapter(YouTubeHubFragment youTubeHubFragment, List<YouTubeFeedVideo> items, Function1<? super YouTubeFeedVideo, Unit> onClick) {
            Intrinsics.checkNotNullParameter(items, "items");
            Intrinsics.checkNotNullParameter(onClick, "onClick");
            this.this$0 = youTubeHubFragment;
            this.items = items;
            this.onClick = onClick;
        }

        /* JADX INFO: compiled from: YouTubeHubFragment.kt */
        @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u000e\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0012\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\rR\u0011\u0010\u0014\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\r¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "view", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;Landroid/view/View;)V", "thumb", "Landroid/widget/ImageView;", "getThumb", "()Landroid/widget/ImageView;", "badge", "Landroid/widget/TextView;", "getBadge", "()Landroid/widget/TextView;", "progress", "Landroid/widget/ProgressBar;", "getProgress", "()Landroid/widget/ProgressBar;", TvContractCompat.ProgramColumns.COLUMN_TITLE, "getTitle", MediaTrack.ROLE_SUBTITLE, "getSubtitle", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public final class VH extends RecyclerView.ViewHolder {
            private final TextView badge;
            private final ProgressBar progress;
            private final TextView subtitle;
            final /* synthetic */ YouTubeFeedCardAdapter this$0;
            private final ImageView thumb;
            private final TextView title;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public VH(YouTubeFeedCardAdapter youTubeFeedCardAdapter, View view) {
                super(view);
                Intrinsics.checkNotNullParameter(view, "view");
                this.this$0 = youTubeFeedCardAdapter;
                View viewFindViewById = view.findViewById(R.id.iv_yt_card_thumb);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
                this.thumb = (ImageView) viewFindViewById;
                View viewFindViewById2 = view.findViewById(R.id.tv_yt_card_badge);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
                this.badge = (TextView) viewFindViewById2;
                View viewFindViewById3 = view.findViewById(R.id.progress_yt_card);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
                this.progress = (ProgressBar) viewFindViewById3;
                View viewFindViewById4 = view.findViewById(R.id.tv_yt_card_title);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
                this.title = (TextView) viewFindViewById4;
                View viewFindViewById5 = view.findViewById(R.id.tv_yt_card_subtitle);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
                this.subtitle = (TextView) viewFindViewById5;
            }

            public final ImageView getThumb() {
                return this.thumb;
            }

            public final TextView getBadge() {
                return this.badge;
            }

            public final ProgressBar getProgress() {
                return this.progress;
            }

            public final TextView getTitle() {
                return this.title;
            }

            public final TextView getSubtitle() {
                return this.subtitle;
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public VH onCreateViewHolder(ViewGroup parent, int viewType) {
            Intrinsics.checkNotNullParameter(parent, "parent");
            View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_youtube_video_card, parent, false);
            Intrinsics.checkNotNull(viewInflate);
            return new VH(this, viewInflate);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public void onBindViewHolder(VH holder, int position) {
            Intrinsics.checkNotNullParameter(holder, "holder");
            final YouTubeFeedVideo youTubeFeedVideo = this.items.get(position);
            holder.getTitle().setText(youTubeFeedVideo.getTitle());
            TextView subtitle = holder.getSubtitle();
            String channelName = youTubeFeedVideo.getChannelName();
            if (StringsKt.isBlank(channelName)) {
                channelName = "YouTube";
            }
            subtitle.setText(channelName);
            holder.getProgress().setVisibility(8);
            String relativeTimeLabel = youTubeFeedVideo.getRelativeTimeLabel();
            if (relativeTimeLabel.length() > 0) {
                holder.getBadge().setVisibility(0);
                holder.getBadge().setText(relativeTimeLabel);
            } else {
                holder.getBadge().setVisibility(8);
            }
            Glide.with(holder.getThumb()).load(youTubeFeedVideo.getThumbnailUrl()).centerCrop().into(holder.getThumb());
            holder.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$YouTubeFeedCardAdapter$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    YouTubeHubFragment.YouTubeFeedCardAdapter.onBindViewHolder$lambda$1(this.f$0, youTubeFeedVideo, view);
                }
            });
            View view = holder.itemView;
            final YouTubeHubFragment youTubeHubFragment = this.this$0;
            view.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$YouTubeFeedCardAdapter$$ExternalSyntheticLambda2
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view2) {
                    return YouTubeHubFragment.YouTubeFeedCardAdapter.onBindViewHolder$lambda$2(youTubeHubFragment, youTubeFeedVideo, view2);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onBindViewHolder$lambda$1(YouTubeFeedCardAdapter youTubeFeedCardAdapter, YouTubeFeedVideo youTubeFeedVideo, View view) {
            youTubeFeedCardAdapter.onClick.invoke(youTubeFeedVideo);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean onBindViewHolder$lambda$2(final YouTubeHubFragment youTubeHubFragment, final YouTubeFeedVideo youTubeFeedVideo, View view) {
            String str;
            final Context context = youTubeHubFragment.getContext();
            if (context != null && StringsKt.startsWith$default(youTubeFeedVideo.getChannelId(), "UC", false, 2, (Object) null)) {
                boolean zIsChannelSaved = YouTubeLibraryManager.INSTANCE.isChannelSaved(context, youTubeFeedVideo.getChannelId());
                AlertDialog.Builder builder = new AlertDialog.Builder(context);
                String channelName = youTubeFeedVideo.getChannelName();
                if (StringsKt.isBlank(channelName)) {
                    channelName = "YouTube Kanalı";
                }
                AlertDialog.Builder title = builder.setTitle(channelName);
                if (zIsChannelSaved) {
                    str = "Bu kanal aboneliklerinizden çıkarılsın mı?";
                } else {
                    str = "\"" + youTubeFeedVideo.getChannelName() + "\" kanalına abone olmak ister misiniz?";
                }
                title.setMessage(str).setPositiveButton(zIsChannelSaved ? "Abonelikten Çık" : "＋ Abone Ol", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.YouTubeHubFragment$YouTubeFeedCardAdapter$$ExternalSyntheticLambda0
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        YouTubeHubFragment.YouTubeFeedCardAdapter.onBindViewHolder$lambda$2$1(context, youTubeFeedVideo, youTubeHubFragment, dialogInterface, i);
                    }
                }).setNegativeButton(youTubeHubFragment.getString(R.string.common_cancel), (DialogInterface.OnClickListener) null).show();
            }
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onBindViewHolder$lambda$2$1(Context context, YouTubeFeedVideo youTubeFeedVideo, YouTubeHubFragment youTubeHubFragment, DialogInterface dialogInterface, int i) {
            YouTubeLibraryManager.INSTANCE.toggleChannelSubscription(context, youTubeFeedVideo.getChannelId(), youTubeFeedVideo.getChannelName());
            youTubeHubFragment.renderChannelChipsAndLoadFeed(false);
            youTubeHubFragment.renderDiscoverSectionAndLoadFeed(false);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public int getItemCount() {
            return this.items.size();
        }
    }
}
