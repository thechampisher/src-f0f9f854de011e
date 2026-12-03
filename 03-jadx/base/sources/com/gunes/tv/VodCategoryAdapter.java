package com.gunes.tv;

import android.content.Context;
import android.os.Parcelable;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.ListAdapter;
import androidx.recyclerview.widget.RecyclerView;
import com.gunes.tv.databinding.ItemCategoryBinding;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.coroutines.Continuation;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function5;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: VodCategoryAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000|\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\"\n\u0002\b\u0005\n\u0002\u0010$\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0007\u0018\u00002\u0012\u0012\u0004\u0012\u00020\u0002\u0012\b\u0012\u00060\u0003R\u00020\u00000\u0001:\u00018BÃ\u0001\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0014\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\b\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007\u0012(\u0010\n\u001a$\b\u0001\u0012\u0004\u0012\u00020\b\u0012\u0010\u0012\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\r0\f\u0012\u0006\u0012\u0004\u0018\u00010\u000f0\u000b\u0012\u001e\u0010\u0010\u001a\u001a\u0012\u0004\u0012\u00020\b\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\r\u0012\u0004\u0012\u00020\u00110\u000b\u0012\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\u0013\u0012\u0012\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\u00110\u0013\u0012\u0014\b\u0002\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\u00110\u0013\u0012\u0014\b\u0002\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\u0013¢\u0006\u0004\b\u0017\u0010\u0018J\u0010\u0010'\u001a\u00020\"2\u0006\u0010(\u001a\u00020)H\u0002J\u001c\u0010*\u001a\u00060\u0003R\u00020\u00002\u0006\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\"H\u0016J\u0014\u0010.\u001a\u00020\u00112\n\u0010/\u001a\u00060\u0003R\u00020\u0000H\u0016J\u001c\u00100\u001a\u00020\u00112\n\u0010/\u001a\u00060\u0003R\u00020\u00002\u0006\u00101\u001a\u00020\"H\u0016J \u00102\u001a\u0002032\u0006\u00104\u001a\u0002052\b\u00106\u001a\u0004\u0018\u00010\b2\u0006\u00107\u001a\u00020\bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\b\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R2\u0010\n\u001a$\b\u0001\u0012\u0004\u0012\u00020\b\u0012\u0010\u0012\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\r0\f\u0012\u0006\u0012\u0004\u0018\u00010\u000f0\u000bX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0019R&\u0010\u0010\u001a\u001a\u0012\u0004\u0012\u00020\b\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\r\u0012\u0004\u0012\u00020\u00110\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\u00110\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\u00110\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\b0\u001bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001c\u0010\u001d\"\u0004\b\u001e\u0010\u001fR&\u0010 \u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\"0!X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b#\u0010$\"\u0004\b%\u0010&¨\u00069"}, d2 = {"Lcom/gunes/tv/VodCategoryAdapter;", "Landroidx/recyclerview/widget/ListAdapter;", "Lcom/gunes/tv/VodCategory;", "Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;", "scope", "Lkotlinx/coroutines/CoroutineScope;", "scrollStates", "", "", "Landroid/os/Parcelable;", "onLoadItems", "Lkotlin/Function2;", "Lkotlin/coroutines/Continuation;", "", "Lcom/gunes/tv/VodListSummary;", "", "onDataLoaded", "", "onVodItemClick", "Lkotlin/Function1;", "onCategoryTitleClick", "onCategoryLongClick", "onVodItemLongClick", "<init>", "(Lkotlinx/coroutines/CoroutineScope;Ljava/util/Map;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "Lkotlin/jvm/functions/Function2;", "hiddenCategories", "", "getHiddenCategories", "()Ljava/util/Set;", "setHiddenCategories", "(Ljava/util/Set;)V", "progressMap", "", "", "getProgressMap", "()Ljava/util/Map;", "setProgressMap", "(Ljava/util/Map;)V", "resolveThemeTextColor", "view", "Landroid/view/View;", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onViewRecycled", "holder", "onBindViewHolder", "position", "focusItem", "", "parentRecyclerView", "Landroidx/recyclerview/widget/RecyclerView;", "categoryName", "streamId", "VodCategoryViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodCategoryAdapter extends ListAdapter<VodCategory, VodCategoryViewHolder> {
    public static final int $stable = 8;
    private Set<String> hiddenCategories;
    private final Function1<String, Unit> onCategoryLongClick;
    private final Function1<String, Unit> onCategoryTitleClick;
    private final Function2<String, List<VodListSummary>, Unit> onDataLoaded;
    private final Function2<String, Continuation<? super List<VodListSummary>>, Object> onLoadItems;
    private final Function1<VodListSummary, Unit> onVodItemClick;
    private final Function1<VodListSummary, Unit> onVodItemLongClick;
    private Map<String, Integer> progressMap;
    private final CoroutineScope scope;
    private final Map<String, Parcelable> scrollStates;

    public static final /* synthetic */ VodCategory access$getItem(VodCategoryAdapter vodCategoryAdapter, int i) {
        return vodCategoryAdapter.getItem(i);
    }

    public /* synthetic */ VodCategoryAdapter(CoroutineScope coroutineScope, Map map, Function2 function2, Function2 function3, Function1 function1, Function1 function4, Function1 function5, Function1 function6, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(coroutineScope, map, function2, function3, function1, function4, (i & 64) != 0 ? new Function1() { // from class: com.gunes.tv.VodCategoryAdapter$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodCategoryAdapter._init_$lambda$0((String) obj);
            }
        } : function5, (i & 128) != 0 ? new Function1() { // from class: com.gunes.tv.VodCategoryAdapter$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodCategoryAdapter._init_$lambda$1((VodListSummary) obj);
            }
        } : function6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$0(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$1(VodListSummary it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Unit.INSTANCE;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public VodCategoryAdapter(CoroutineScope scope, Map<String, Parcelable> scrollStates, Function2<? super String, ? super Continuation<? super List<VodListSummary>>, ? extends Object> onLoadItems, Function2<? super String, ? super List<VodListSummary>, Unit> onDataLoaded, Function1<? super VodListSummary, Unit> onVodItemClick, Function1<? super String, Unit> onCategoryTitleClick, Function1<? super String, Unit> onCategoryLongClick, Function1<? super VodListSummary, Unit> onVodItemLongClick) {
        super(new VodCategoryDiffCallback());
        Intrinsics.checkNotNullParameter(scope, "scope");
        Intrinsics.checkNotNullParameter(scrollStates, "scrollStates");
        Intrinsics.checkNotNullParameter(onLoadItems, "onLoadItems");
        Intrinsics.checkNotNullParameter(onDataLoaded, "onDataLoaded");
        Intrinsics.checkNotNullParameter(onVodItemClick, "onVodItemClick");
        Intrinsics.checkNotNullParameter(onCategoryTitleClick, "onCategoryTitleClick");
        Intrinsics.checkNotNullParameter(onCategoryLongClick, "onCategoryLongClick");
        Intrinsics.checkNotNullParameter(onVodItemLongClick, "onVodItemLongClick");
        this.scope = scope;
        this.scrollStates = scrollStates;
        this.onLoadItems = onLoadItems;
        this.onDataLoaded = onDataLoaded;
        this.onVodItemClick = onVodItemClick;
        this.onCategoryTitleClick = onCategoryTitleClick;
        this.onCategoryLongClick = onCategoryLongClick;
        this.onVodItemLongClick = onVodItemLongClick;
        this.hiddenCategories = SetsKt.emptySet();
        this.progressMap = MapsKt.emptyMap();
    }

    public final Set<String> getHiddenCategories() {
        return this.hiddenCategories;
    }

    public final void setHiddenCategories(Set<String> set) {
        Intrinsics.checkNotNullParameter(set, "<set-?>");
        this.hiddenCategories = set;
    }

    public final Map<String, Integer> getProgressMap() {
        return this.progressMap;
    }

    public final void setProgressMap(Map<String, Integer> map) {
        Intrinsics.checkNotNullParameter(map, "<set-?>");
        this.progressMap = map;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int resolveThemeTextColor(View view) {
        AppColors appColors = AppColors.INSTANCE;
        Context context = view.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        return appColors.text(context);
    }

    /* JADX INFO: compiled from: VodCategoryAdapter.kt */
    @Metadata(d1 = {"\u0000I\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b*\u0001\u0016\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001cJ\u000e\u0010\u001d\u001a\u00020\u000b2\u0006\u0010\u001e\u001a\u00020\u0014J\u0010\u0010\u001f\u001a\u00020\u001a2\u0006\u0010 \u001a\u00020\u0014H\u0002J\u0006\u0010!\u001a\u00020\u001aJ\u0010\u0010\"\u001a\u00020\u000b2\u0006\u0010#\u001a\u00020\u0011H\u0002R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0010\u0010\b\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\u00020\rX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u00020\u0016X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0017R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0014X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006$"}, d2 = {"Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "binding", "Lcom/gunes/tv/databinding/ItemCategoryBinding;", "<init>", "(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V", "getBinding", "()Lcom/gunes/tv/databinding/ItemCategoryBinding;", "innerVodAdapter", "Lcom/gunes/tv/VodAdapter;", "isLoaded", "", "categoryTitleLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "getCategoryTitleLongPressHandler$app_release", "()Lcom/gunes/tv/RemoteLongPressHandler;", "pendingInnerFocusPosition", "", "pendingInnerFocusRetryCount", "lastBoundKey", "", "requestPendingInnerFocusRunnable", "com/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1", "Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;", "lastBoundCategoryName", "bind", "", "vodCategory", "Lcom/gunes/tv/VodCategory;", "focusStream", "streamId", "restoreScrollState", "key", "clearPendingInnerFocus", "requestInnerItemFocus", "position", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class VodCategoryViewHolder extends RecyclerView.ViewHolder {
        private final ItemCategoryBinding binding;
        private final RemoteLongPressHandler categoryTitleLongPressHandler;
        private VodAdapter innerVodAdapter;
        private boolean isLoaded;
        private String lastBoundCategoryName;
        private String lastBoundKey;
        private int pendingInnerFocusPosition;
        private int pendingInnerFocusRetryCount;
        private final VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1 requestPendingInnerFocusRunnable;
        final /* synthetic */ VodCategoryAdapter this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Type inference failed for: r2v7, types: [com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1] */
        public VodCategoryViewHolder(VodCategoryAdapter vodCategoryAdapter, ItemCategoryBinding binding) {
            super(binding.getRoot());
            Intrinsics.checkNotNullParameter(binding, "binding");
            this.this$0 = vodCategoryAdapter;
            this.binding = binding;
            TextView tvCategoryName = binding.tvCategoryName;
            Intrinsics.checkNotNullExpressionValue(tvCategoryName, "tvCategoryName");
            this.categoryTitleLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler$default(tvCategoryName, null, null, 3, null);
            this.pendingInnerFocusPosition = -1;
            this.requestPendingInnerFocusRunnable = new Runnable() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1
                @Override // java.lang.Runnable
                public void run() {
                    int i = this.this$0.pendingInnerFocusPosition;
                    RecyclerView channelRecyclerView = this.this$0.getBinding().channelRecyclerView;
                    Intrinsics.checkNotNullExpressionValue(channelRecyclerView, "channelRecyclerView");
                    RecyclerView.Adapter adapter = channelRecyclerView.getAdapter();
                    int itemCount = adapter != null ? adapter.getItemCount() : 0;
                    if (i == -1 || i < 0 || i >= itemCount) {
                        this.this$0.clearPendingInnerFocus();
                        return;
                    }
                    RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelRecyclerView.findViewHolderForAdapterPosition(i);
                    View view = viewHolderFindViewHolderForAdapterPosition != null ? viewHolderFindViewHolderForAdapterPosition.itemView : null;
                    if (view == null || !view.requestFocus()) {
                        if (this.this$0.pendingInnerFocusRetryCount < 6) {
                            this.this$0.pendingInnerFocusRetryCount++;
                            channelRecyclerView.post(this);
                            return;
                        } else {
                            this.this$0.clearPendingInnerFocus();
                            return;
                        }
                    }
                    this.this$0.clearPendingInnerFocus();
                }
            };
        }

        public final ItemCategoryBinding getBinding() {
            return this.binding;
        }

        /* JADX INFO: renamed from: getCategoryTitleLongPressHandler$app_release, reason: from getter */
        public final RemoteLongPressHandler getCategoryTitleLongPressHandler() {
            return this.categoryTitleLongPressHandler;
        }

        public final void bind(final VodCategory vodCategory) {
            StringBuilder sb;
            Intrinsics.checkNotNullParameter(vodCategory, "vodCategory");
            this.categoryTitleLongPressHandler.cancel();
            clearPendingInnerFocus();
            final boolean zContains = this.this$0.getHiddenCategories().contains(vodCategory.getName());
            TextView textView = this.binding.tvCategoryName;
            String name = vodCategory.getName();
            if (zContains) {
                sb = new StringBuilder("🔒 ");
            } else {
                sb = new StringBuilder();
                sb.append(name);
                name = " ›";
            }
            sb.append(name);
            textView.setText(sb.toString());
            this.binding.channelRecyclerView.setVisibility(zContains ? 8 : 0);
            this.binding.tvCategoryName.setPivotX(0.0f);
            TextView textView2 = this.binding.tvCategoryName;
            final VodCategoryAdapter vodCategoryAdapter = this.this$0;
            textView2.setFocusable(true);
            textView2.setClickable(true);
            textView2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$0$0(vodCategoryAdapter, vodCategory, view);
                }
            });
            Intrinsics.checkNotNull(textView2);
            RemoteLongPressHandlerKt.setConsistentLongClickListener(textView2, new Function1() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda4
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$0$1(vodCategoryAdapter, vodCategory, (View) obj));
                }
            });
            TextView textView3 = this.binding.tvCategoryName;
            final VodCategoryAdapter vodCategoryAdapter2 = this.this$0;
            textView3.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda5
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$1(vodCategoryAdapter2, view, z);
                }
            });
            TextView textView4 = this.binding.tvCategoryName;
            final VodCategoryAdapter vodCategoryAdapter3 = this.this$0;
            textView4.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda6
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                    return VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$2(this.f$0, zContains, vodCategoryAdapter3, view, i, keyEvent);
                }
            });
            final String cacheKey = vodCategory.getCacheKey();
            boolean zAreEqual = Intrinsics.areEqual(this.lastBoundCategoryName, vodCategory.getName());
            if (this.innerVodAdapter == null) {
                List listEmptyList = CollectionsKt.emptyList();
                Function1 function1 = this.this$0.onVodItemClick;
                Function1 function2 = this.this$0.onVodItemLongClick;
                final VodCategoryAdapter vodCategoryAdapter4 = this.this$0;
                VodAdapter vodAdapter = new VodAdapter(listEmptyList, function1, function2, new Function0() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda7
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$3(vodCategoryAdapter4, vodCategory);
                    }
                }, new Function5() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda8
                    @Override // kotlin.jvm.functions.Function5
                    public final Object invoke(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
                        return Boolean.valueOf(VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$4(this.f$0, (View) obj, ((Integer) obj2).intValue(), ((Integer) obj3).intValue(), ((Integer) obj4).intValue(), (KeyEvent) obj5));
                    }
                });
                vodAdapter.setProgressMap(this.this$0.getProgressMap());
                this.innerVodAdapter = vodAdapter;
                RecyclerView recyclerView = this.binding.channelRecyclerView;
                final VodCategoryAdapter vodCategoryAdapter5 = this.this$0;
                recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext(), 0, false));
                recyclerView.setAdapter(this.innerVodAdapter);
                recyclerView.setItemAnimator(null);
                recyclerView.setHasFixedSize(false);
                recyclerView.setClipChildren(false);
                recyclerView.setClipToPadding(false);
                recyclerView.setItemViewCacheSize(10);
                recyclerView.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$7$1
                    @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
                    public void onScrolled(RecyclerView recyclerView2, int dx, int dy) {
                        String str;
                        Intrinsics.checkNotNullParameter(recyclerView2, "recyclerView");
                        super.onScrolled(recyclerView2, dx, dy);
                        if (dx == 0 || (str = this.this$0.lastBoundKey) == null) {
                            return;
                        }
                        Map map = vodCategoryAdapter5.scrollStates;
                        RecyclerView.LayoutManager layoutManager = recyclerView2.getLayoutManager();
                        map.put(str, layoutManager != null ? layoutManager.onSaveInstanceState() : null);
                    }
                });
            }
            VodAdapter vodAdapter2 = this.innerVodAdapter;
            if (vodAdapter2 != null) {
                vodAdapter2.updateProgressMap(this.this$0.getProgressMap());
            }
            if (!zAreEqual) {
                this.isLoaded = false;
            }
            this.lastBoundCategoryName = vodCategory.getName();
            this.lastBoundKey = cacheKey;
            if (zContains) {
                return;
            }
            if (!vodCategory.getItems().isEmpty()) {
                VodAdapter vodAdapter3 = this.innerVodAdapter;
                if (vodAdapter3 != null) {
                    vodAdapter3.updateProgressMap(this.this$0.getProgressMap());
                }
                VodAdapter vodAdapter4 = this.innerVodAdapter;
                if (vodAdapter4 != null) {
                    vodAdapter4.updateItems(vodCategory.getItems(), new Function0() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda9
                        @Override // kotlin.jvm.functions.Function0
                        public final Object invoke() {
                            return VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$7(this.f$0, cacheKey);
                        }
                    });
                }
                this.isLoaded = true;
                return;
            }
            if (!this.isLoaded) {
                BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getIO(), null, new VodCategoryAdapter$VodCategoryViewHolder$bind$9(this.this$0, vodCategory, this, cacheKey, null), 2, null);
                return;
            }
            VodAdapter vodAdapter5 = this.innerVodAdapter;
            if (vodAdapter5 != null) {
                vodAdapter5.updateProgressMap(this.this$0.getProgressMap());
            }
            restoreScrollState(cacheKey);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$0$0(VodCategoryAdapter vodCategoryAdapter, VodCategory vodCategory, View view) {
            vodCategoryAdapter.onCategoryTitleClick.invoke(vodCategory.getName());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$0$1(VodCategoryAdapter vodCategoryAdapter, VodCategory vodCategory, View it) {
            Intrinsics.checkNotNullParameter(it, "it");
            vodCategoryAdapter.onCategoryLongClick.invoke(vodCategory.getName());
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$1(VodCategoryAdapter vodCategoryAdapter, View view, boolean z) {
            Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.TextView");
            TextView textView = (TextView) view;
            if (!z) {
                textView.setTextColor(vodCategoryAdapter.resolveThemeTextColor(textView));
                textView.animate().scaleX(1.0f).scaleY(1.0f).translationX(0.0f).setDuration(200L).start();
                return;
            }
            AppColors appColors = AppColors.INSTANCE;
            Context context = textView.getContext();
            Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
            textView.setTextColor(appColors.accent(context));
            textView.animate().scaleX(1.15f).scaleY(1.15f).translationX(15.0f).setDuration(200L).start();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$2(final VodCategoryViewHolder vodCategoryViewHolder, boolean z, VodCategoryAdapter vodCategoryAdapter, View view, int i, KeyEvent keyEvent) {
            RecyclerView.Adapter adapter;
            RemoteLongPressHandler remoteLongPressHandler = vodCategoryViewHolder.categoryTitleLongPressHandler;
            Intrinsics.checkNotNull(keyEvent);
            if (remoteLongPressHandler.handle(i, keyEvent)) {
                return true;
            }
            int action = keyEvent.getAction();
            int itemCount = 0;
            if (action != 0) {
                return false;
            }
            ViewParent parent = vodCategoryViewHolder.itemView.getParent();
            final RecyclerView recyclerView = parent instanceof RecyclerView ? (RecyclerView) parent : null;
            if (i == 19) {
                final int bindingAdapterPosition = vodCategoryViewHolder.getBindingAdapterPosition() - 1;
                if (bindingAdapterPosition < 0) {
                    return false;
                }
                final boolean zContains = vodCategoryAdapter.getHiddenCategories().contains(VodCategoryAdapter.access$getItem(vodCategoryAdapter, bindingAdapterPosition).getName());
                if (recyclerView != null) {
                    recyclerView.scrollToPosition(bindingAdapterPosition);
                }
                if (recyclerView != null) {
                    recyclerView.post(new Runnable() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda3
                        @Override // java.lang.Runnable
                        public final void run() {
                            VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$2$2(recyclerView, bindingAdapterPosition, zContains);
                        }
                    });
                }
                return true;
            }
            if (i != 20) {
                return false;
            }
            if (z) {
                final int bindingAdapterPosition2 = vodCategoryViewHolder.getBindingAdapterPosition() + 1;
                if (recyclerView != null && (adapter = recyclerView.getAdapter()) != null) {
                    itemCount = adapter.getItemCount();
                }
                if (bindingAdapterPosition2 < itemCount) {
                    if (recyclerView != null) {
                        recyclerView.scrollToPosition(bindingAdapterPosition2);
                    }
                    if (recyclerView != null) {
                        recyclerView.post(new Runnable() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda1
                            @Override // java.lang.Runnable
                            public final void run() {
                                VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$2$0(recyclerView, bindingAdapterPosition2);
                            }
                        });
                    }
                }
                return true;
            }
            vodCategoryViewHolder.binding.channelRecyclerView.scrollToPosition(0);
            vodCategoryViewHolder.binding.channelRecyclerView.post(new Runnable() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$2$1(this.f$0);
                }
            });
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$2$0(RecyclerView recyclerView, int i) {
            ItemCategoryBinding itemCategoryBinding;
            TextView textView;
            if (recyclerView == null) {
                return;
            }
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
            VodCategoryViewHolder vodCategoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof VodCategoryViewHolder ? (VodCategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
            if (vodCategoryViewHolder == null || (itemCategoryBinding = vodCategoryViewHolder.binding) == null || (textView = itemCategoryBinding.tvCategoryName) == null) {
                return;
            }
            textView.requestFocus();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$2$1(VodCategoryViewHolder vodCategoryViewHolder) {
            View view;
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = vodCategoryViewHolder.binding.channelRecyclerView.findViewHolderForAdapterPosition(0);
            if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
                return;
            }
            view.requestFocus();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$2$2(RecyclerView recyclerView, int i, boolean z) {
            ItemCategoryBinding itemCategoryBinding;
            RecyclerView recyclerView2;
            ItemCategoryBinding itemCategoryBinding2;
            RecyclerView recyclerView3;
            ItemCategoryBinding itemCategoryBinding3;
            TextView textView;
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
            final VodCategoryViewHolder vodCategoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof VodCategoryViewHolder ? (VodCategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
            if (z) {
                if (vodCategoryViewHolder == null || (itemCategoryBinding3 = vodCategoryViewHolder.binding) == null || (textView = itemCategoryBinding3.tvCategoryName) == null) {
                    return;
                }
                textView.requestFocus();
                return;
            }
            if (vodCategoryViewHolder != null && (itemCategoryBinding2 = vodCategoryViewHolder.binding) != null && (recyclerView3 = itemCategoryBinding2.channelRecyclerView) != null) {
                recyclerView3.scrollToPosition(0);
            }
            if (vodCategoryViewHolder == null || (itemCategoryBinding = vodCategoryViewHolder.binding) == null || (recyclerView2 = itemCategoryBinding.channelRecyclerView) == null) {
                return;
            }
            recyclerView2.post(new Runnable() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$2$2$0(this.f$0);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$2$2$0(VodCategoryViewHolder vodCategoryViewHolder) {
            View view;
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = vodCategoryViewHolder.binding.channelRecyclerView.findViewHolderForAdapterPosition(0);
            if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
                return;
            }
            view.requestFocus();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit bind$lambda$3(VodCategoryAdapter vodCategoryAdapter, VodCategory vodCategory) {
            vodCategoryAdapter.onCategoryTitleClick.invoke(vodCategory.getName());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$4(VodCategoryViewHolder vodCategoryViewHolder, View view, int i, int i2, int i3, KeyEvent event) {
            RecyclerView.Adapter adapter;
            Intrinsics.checkNotNullParameter(view, "<unused var>");
            Intrinsics.checkNotNullParameter(event, "event");
            if (event.getAction() != 0) {
                return false;
            }
            ViewParent parent = vodCategoryViewHolder.itemView.getParent();
            final RecyclerView recyclerView = parent instanceof RecyclerView ? (RecyclerView) parent : null;
            if (i3 == 19) {
                vodCategoryViewHolder.binding.tvCategoryName.requestFocus();
                return true;
            }
            if (i3 == 20) {
                final int bindingAdapterPosition = vodCategoryViewHolder.getBindingAdapterPosition() + 1;
                if (bindingAdapterPosition >= ((recyclerView == null || (adapter = recyclerView.getAdapter()) == null) ? 0 : adapter.getItemCount())) {
                    return false;
                }
                if (recyclerView != null) {
                    recyclerView.scrollToPosition(bindingAdapterPosition);
                }
                if (recyclerView != null) {
                    recyclerView.post(new Runnable() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda10
                        @Override // java.lang.Runnable
                        public final void run() {
                            VodCategoryAdapter.VodCategoryViewHolder.bind$lambda$4$0(recyclerView, bindingAdapterPosition);
                        }
                    });
                }
                return true;
            }
            if (i3 != 22 || i == -1 || i2 == 0) {
                return false;
            }
            int i4 = i + 1;
            if (i4 >= i2) {
                vodCategoryViewHolder.clearPendingInnerFocus();
                return true;
            }
            return vodCategoryViewHolder.requestInnerItemFocus(i4);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$4$0(RecyclerView recyclerView, int i) {
            ItemCategoryBinding itemCategoryBinding;
            TextView textView;
            if (recyclerView == null) {
                return;
            }
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
            VodCategoryViewHolder vodCategoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof VodCategoryViewHolder ? (VodCategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
            if (vodCategoryViewHolder == null || (itemCategoryBinding = vodCategoryViewHolder.binding) == null || (textView = itemCategoryBinding.tvCategoryName) == null) {
                return;
            }
            textView.requestFocus();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit bind$lambda$7(VodCategoryViewHolder vodCategoryViewHolder, String str) {
            vodCategoryViewHolder.restoreScrollState(str);
            return Unit.INSTANCE;
        }

        public final boolean focusStream(String streamId) {
            final int iIndexOfStreamId;
            Intrinsics.checkNotNullParameter(streamId, "streamId");
            VodAdapter vodAdapter = this.innerVodAdapter;
            if (vodAdapter == null || (iIndexOfStreamId = vodAdapter.indexOfStreamId(streamId)) == -1) {
                return false;
            }
            this.binding.channelRecyclerView.scrollToPosition(iIndexOfStreamId);
            this.binding.channelRecyclerView.post(new Runnable() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    VodCategoryAdapter.VodCategoryViewHolder.focusStream$lambda$0(this.f$0, iIndexOfStreamId);
                }
            });
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void focusStream$lambda$0(VodCategoryViewHolder vodCategoryViewHolder, int i) {
            View view;
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = vodCategoryViewHolder.binding.channelRecyclerView.findViewHolderForAdapterPosition(i);
            if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
                return;
            }
            view.requestFocus();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void restoreScrollState(String key) {
            Parcelable parcelable = (Parcelable) this.this$0.scrollStates.get(key);
            VodAdapter vodAdapter = this.innerVodAdapter;
            int itemCount = vodAdapter != null ? vodAdapter.getItemCount() : 0;
            if (parcelable != null && itemCount > 0) {
                try {
                    RecyclerView.LayoutManager layoutManager = this.binding.channelRecyclerView.getLayoutManager();
                    if (layoutManager != null) {
                        layoutManager.onRestoreInstanceState(parcelable);
                        Unit unit = Unit.INSTANCE;
                        return;
                    }
                    return;
                } catch (Exception unused) {
                    this.binding.channelRecyclerView.scrollToPosition(0);
                    Unit unit2 = Unit.INSTANCE;
                    return;
                }
            }
            this.binding.channelRecyclerView.scrollToPosition(0);
        }

        public final void clearPendingInnerFocus() {
            this.pendingInnerFocusPosition = -1;
            this.pendingInnerFocusRetryCount = 0;
            this.binding.channelRecyclerView.removeCallbacks(this.requestPendingInnerFocusRunnable);
        }

        private final boolean requestInnerItemFocus(int position) {
            RecyclerView channelRecyclerView = this.binding.channelRecyclerView;
            Intrinsics.checkNotNullExpressionValue(channelRecyclerView, "channelRecyclerView");
            RecyclerView.Adapter adapter = channelRecyclerView.getAdapter();
            boolean z = false;
            int itemCount = adapter != null ? adapter.getItemCount() : 0;
            if (position >= 0 && position < itemCount) {
                clearPendingInnerFocus();
                RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelRecyclerView.findViewHolderForAdapterPosition(position);
                View view = viewHolderFindViewHolderForAdapterPosition != null ? viewHolderFindViewHolderForAdapterPosition.itemView : null;
                z = true;
                if (view != null && view.requestFocus()) {
                    return true;
                }
                this.pendingInnerFocusPosition = position;
                channelRecyclerView.scrollToPosition(position);
                channelRecyclerView.post(this.requestPendingInnerFocusRunnable);
            }
            return z;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public VodCategoryViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        ItemCategoryBinding itemCategoryBindingInflate = ItemCategoryBinding.inflate(LayoutInflater.from(parent.getContext()), parent, false);
        Intrinsics.checkNotNullExpressionValue(itemCategoryBindingInflate, "inflate(...)");
        return new VodCategoryViewHolder(this, itemCategoryBindingInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(VodCategoryViewHolder holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.getCategoryTitleLongPressHandler().cancel();
        holder.clearPendingInnerFocus();
        super.onViewRecycled(holder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(VodCategoryViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        VodCategory item = getItem(position);
        Intrinsics.checkNotNullExpressionValue(item, "getItem(...)");
        holder.bind(item);
    }

    public final boolean focusItem(final RecyclerView parentRecyclerView, String categoryName, final String streamId) {
        final int i;
        Intrinsics.checkNotNullParameter(parentRecyclerView, "parentRecyclerView");
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        if (getCurrentList().isEmpty()) {
            return false;
        }
        String str = categoryName;
        if (str != null && !StringsKt.isBlank(str)) {
            List<VodCategory> currentList = getCurrentList();
            Intrinsics.checkNotNullExpressionValue(currentList, "getCurrentList(...)");
            Iterator<VodCategory> it = currentList.iterator();
            i = 0;
            while (true) {
                if (!it.hasNext()) {
                    i = -1;
                    break;
                }
                if (Intrinsics.areEqual(it.next().getName(), categoryName)) {
                    break;
                }
                i++;
            }
        } else {
            List<VodCategory> currentList2 = getCurrentList();
            Intrinsics.checkNotNullExpressionValue(currentList2, "getCurrentList(...)");
            Iterator<VodCategory> it2 = currentList2.iterator();
            i = 0;
            loop1: while (true) {
                if (!it2.hasNext()) {
                    i = -1;
                    break;
                }
                List<VodListSummary> items = it2.next().getItems();
                if (!(items instanceof Collection) || !items.isEmpty()) {
                    Iterator<T> it3 = items.iterator();
                    while (it3.hasNext()) {
                        if (Intrinsics.areEqual(((VodListSummary) it3.next()).getStreamId(), streamId)) {
                            break loop1;
                        }
                    }
                }
                i++;
            }
        }
        if (i == -1) {
            return false;
        }
        parentRecyclerView.scrollToPosition(i);
        parentRecyclerView.post(new Runnable() { // from class: com.gunes.tv.VodCategoryAdapter$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                VodCategoryAdapter.focusItem$lambda$2(parentRecyclerView, i, streamId);
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void focusItem$lambda$2(RecyclerView recyclerView, int i, String str) {
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
        VodCategoryViewHolder vodCategoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof VodCategoryViewHolder ? (VodCategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
        if (vodCategoryViewHolder == null || vodCategoryViewHolder.focusStream(str)) {
            return;
        }
        vodCategoryViewHolder.getBinding().tvCategoryName.requestFocus();
    }
}
