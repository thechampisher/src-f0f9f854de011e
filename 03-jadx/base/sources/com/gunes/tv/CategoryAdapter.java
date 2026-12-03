package com.gunes.tv;

import android.content.Context;
import android.os.Parcelable;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import androidx.recyclerview.widget.DiffUtil;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.gunes.tv.databinding.ItemCategoryBinding;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: CategoryAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\b\t\n\u0002\u0010\"\n\u0002\b\u0006\n\u0002\u0010 \n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0000\n\u0002\b\u0015\b\u0007\u0018\u0000 D2\f\u0012\b\u0012\u00060\u0002R\u00020\u00000\u0001:\u0003DEFB³\u0001\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0014\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\b\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007\u0012\u0012\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b\u0012\u001a\b\u0002\u0010\u000e\u001a\u0014\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\r0\u000f\u0012\u0014\b\u0002\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b\u0012\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\r0\u000b\u0012\u0014\b\u0002\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\r0\u000b\u0012\u0016\b\u0002\u0010\u0014\u001a\u0010\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r\u0018\u00010\u000b¢\u0006\u0004\b\u0015\u0010\u0016J\u0010\u0010'\u001a\u00020#2\u0006\u0010(\u001a\u00020)H\u0002J\u001c\u0010*\u001a\u00060\u0002R\u00020\u00002\u0006\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020#H\u0016J\u001c\u0010.\u001a\u00020\r2\n\u0010/\u001a\u00060\u0002R\u00020\u00002\u0006\u00100\u001a\u00020#H\u0016J*\u0010.\u001a\u00020\r2\n\u0010/\u001a\u00060\u0002R\u00020\u00002\u0006\u00100\u001a\u00020#2\f\u00101\u001a\b\u0012\u0004\u0012\u0002020\u0004H\u0016J\u0014\u00103\u001a\u00020\r2\n\u0010/\u001a\u00060\u0002R\u00020\u0000H\u0016J\b\u00104\u001a\u00020#H\u0016J$\u00105\u001a\u00020\r2\f\u00106\u001a\b\u0012\u0004\u0012\u00020\u00050!2\u000e\b\u0002\u00107\u001a\b\u0012\u0004\u0012\u00020\b0\u001aJ\u0006\u00108\u001a\u00020\u0010J\u0006\u00109\u001a\u00020\u0010J$\u0010:\u001a\u00020\r2\f\u00106\u001a\b\u0012\u0004\u0012\u00020\u00050!2\u000e\b\u0002\u00107\u001a\b\u0012\u0004\u0012\u00020\b0\u001aJ\u0014\u0010;\u001a\u00020\r2\f\u00107\u001a\b\u0012\u0004\u0012\u00020\b0\u001aJ*\u0010<\u001a\u00020\r2\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\b0\u001a2\n\b\u0002\u0010=\u001a\u0004\u0018\u00010\b2\b\b\u0002\u0010>\u001a\u00020\u0010J\u0014\u0010?\u001a\u00020\r2\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\b0\u001aJ\u0014\u0010@\u001a\u00020\r2\f\u0010A\u001a\b\u0012\u0004\u0012\u00020\f0!J\u0016\u0010B\u001a\u00020\r2\f\u00106\u001a\b\u0012\u0004\u0012\u00020\u00050!H\u0002J\u0016\u0010C\u001a\u00020\r2\f\u00106\u001a\b\u0012\u0004\u0012\u00020\u00050!H\u0002R\u001a\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u001c\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\b\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\u000e\u001a\u0014\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\r0\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0014\u001a\u0010\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r\u0018\u00010\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R*\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\b0\u001a2\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\b0\u001a@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001dR*\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\b0\u001a2\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\b0\u001a@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u001dR\u0014\u0010 \u001a\b\u0012\u0004\u0012\u00020\u00050!X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020#X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020#0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006G"}, d2 = {"Lcom/gunes/tv/CategoryAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;", "categories", "", "Lcom/gunes/tv/Category;", "scrollStates", "", "", "Landroid/os/Parcelable;", "onChannelClick", "Lkotlin/Function1;", "Lcom/gunes/tv/Channel;", "", "onFavoriteToggle", "Lkotlin/Function2;", "", "onChannelLongClick", "onCategoryTitleClick", "onCategoryLongClick", "onChannelFocus", "<init>", "(Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "getCategories$app_release", "()Ljava/util/List;", "value", "", "favoriteChannelIds", "getFavoriteChannelIds", "()Ljava/util/Set;", "hiddenCategories", "getHiddenCategories", "allCategoriesSource", "", "categoryPageSize", "", "loadedCategoryCount", "pendingFocusRestoreCategoryName", "loadedChannelCounts", "resolveThemeTextColor", "view", "Landroid/view/View;", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onBindViewHolder", "holder", "position", "payloads", "", "onViewRecycled", "getItemCount", "submitPagedCategories", "newCategories", "favoriteIds", "loadNextCategoryPage", "hasMoreCategoryPages", "updateCategories", "updateFavoriteIds", "updateHiddenCategories", "changedCategoryName", "restoreFocus", "setHiddenCategories", "updateFavoritesCategory", "favorites", "syncCachedCategoryState", "applyCategoryDiff", "Companion", "CategoryDiffCallback", "CategoryViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class CategoryAdapter extends RecyclerView.Adapter<CategoryViewHolder> {
    private static final String PAYLOAD_FAVORITE_IDS_CHANGED = "PAYLOAD_FAVORITE_IDS_CHANGED";
    private static final String PAYLOAD_HIDDEN_STATE_CHANGED = "PAYLOAD_HIDDEN_STATE_CHANGED";
    private List<Category> allCategoriesSource;
    private final List<Category> categories;
    private final int categoryPageSize;
    private Set<String> favoriteChannelIds;
    private Set<String> hiddenCategories;
    private int loadedCategoryCount;
    private final Map<String, Integer> loadedChannelCounts;
    private final Function1<String, Unit> onCategoryLongClick;
    private final Function1<String, Unit> onCategoryTitleClick;
    private final Function1<Channel, Unit> onChannelClick;
    private final Function1<Channel, Unit> onChannelFocus;
    private final Function1<Channel, Unit> onChannelLongClick;
    private final Function2<Channel, Boolean, Unit> onFavoriteToggle;
    private String pendingFocusRestoreCategoryName;
    private final Map<String, Parcelable> scrollStates;
    public static final int $stable = 8;

    /* JADX WARN: Multi-variable type inference failed */
    public CategoryAdapter(List<Category> categories, Map<String, Parcelable> scrollStates, Function1<? super Channel, Unit> onChannelClick, Function2<? super Channel, ? super Boolean, Unit> onFavoriteToggle, Function1<? super Channel, Unit> onChannelLongClick, Function1<? super String, Unit> onCategoryTitleClick, Function1<? super String, Unit> onCategoryLongClick, Function1<? super Channel, Unit> function1) {
        Intrinsics.checkNotNullParameter(categories, "categories");
        Intrinsics.checkNotNullParameter(scrollStates, "scrollStates");
        Intrinsics.checkNotNullParameter(onChannelClick, "onChannelClick");
        Intrinsics.checkNotNullParameter(onFavoriteToggle, "onFavoriteToggle");
        Intrinsics.checkNotNullParameter(onChannelLongClick, "onChannelLongClick");
        Intrinsics.checkNotNullParameter(onCategoryTitleClick, "onCategoryTitleClick");
        Intrinsics.checkNotNullParameter(onCategoryLongClick, "onCategoryLongClick");
        this.categories = categories;
        this.scrollStates = scrollStates;
        this.onChannelClick = onChannelClick;
        this.onFavoriteToggle = onFavoriteToggle;
        this.onChannelLongClick = onChannelLongClick;
        this.onCategoryTitleClick = onCategoryTitleClick;
        this.onCategoryLongClick = onCategoryLongClick;
        this.onChannelFocus = function1;
        this.favoriteChannelIds = SetsKt.emptySet();
        this.hiddenCategories = SetsKt.emptySet();
        this.allCategoriesSource = CollectionsKt.emptyList();
        this.categoryPageSize = 12;
        this.loadedChannelCounts = new LinkedHashMap();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public /* bridge */ /* synthetic */ void onBindViewHolder(RecyclerView.ViewHolder viewHolder, int i, List list) {
        onBindViewHolder((CategoryViewHolder) viewHolder, i, (List<Object>) list);
    }

    public final List<Category> getCategories$app_release() {
        return this.categories;
    }

    public /* synthetic */ CategoryAdapter(List list, Map map, Function1 function1, Function2 function2, Function1 function3, Function1 function4, Function1 function5, Function1 function6, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(list, map, function1, (i & 8) != 0 ? new Function2() { // from class: com.gunes.tv.CategoryAdapter$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return CategoryAdapter._init_$lambda$0((Channel) obj, ((Boolean) obj2).booleanValue());
            }
        } : function2, (i & 16) != 0 ? new Function1() { // from class: com.gunes.tv.CategoryAdapter$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return CategoryAdapter._init_$lambda$1((Channel) obj);
            }
        } : function3, function4, (i & 64) != 0 ? new Function1() { // from class: com.gunes.tv.CategoryAdapter$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return CategoryAdapter._init_$lambda$2((String) obj);
            }
        } : function5, (i & 128) != 0 ? null : function6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$0(Channel channel, boolean z) {
        Intrinsics.checkNotNullParameter(channel, "<unused var>");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$1(Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$2(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Unit.INSTANCE;
    }

    public final Set<String> getFavoriteChannelIds() {
        return this.favoriteChannelIds;
    }

    public final Set<String> getHiddenCategories() {
        return this.hiddenCategories;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int resolveThemeTextColor(View view) {
        AppColors appColors = AppColors.INSTANCE;
        Context context = view.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        return appColors.text(context);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public CategoryViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        ItemCategoryBinding itemCategoryBindingInflate = ItemCategoryBinding.inflate(LayoutInflater.from(parent.getContext()), parent, false);
        Intrinsics.checkNotNullExpressionValue(itemCategoryBindingInflate, "inflate(...)");
        return new CategoryViewHolder(this, itemCategoryBindingInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(CategoryViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.bind(this.categories.get(position));
    }

    public void onBindViewHolder(CategoryViewHolder holder, int position, List<Object> payloads) {
        boolean z;
        Intrinsics.checkNotNullParameter(holder, "holder");
        Intrinsics.checkNotNullParameter(payloads, "payloads");
        if (payloads.isEmpty()) {
            super.onBindViewHolder(holder, position, payloads);
            return;
        }
        Category category = this.categories.get(position);
        boolean z2 = true;
        if (payloads.contains(PAYLOAD_FAVORITE_IDS_CHANGED)) {
            holder.refreshFavoriteState();
            z = true;
        } else {
            z = false;
        }
        if (payloads.contains(PAYLOAD_HIDDEN_STATE_CHANGED)) {
            holder.refreshHiddenState(category);
        } else {
            z2 = z;
        }
        if (z2) {
            return;
        }
        super.onBindViewHolder(holder, position, payloads);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(CategoryViewHolder holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.persistScrollState();
        holder.clearPendingInnerFocus();
        super.onViewRecycled(holder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.categories.size();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void submitPagedCategories$default(CategoryAdapter categoryAdapter, List list, Set set, int i, Object obj) {
        if ((i & 2) != 0) {
            set = SetsKt.emptySet();
        }
        categoryAdapter.submitPagedCategories(list, set);
    }

    public final void submitPagedCategories(List<Category> newCategories, Set<String> favoriteIds) {
        Intrinsics.checkNotNullParameter(newCategories, "newCategories");
        Intrinsics.checkNotNullParameter(favoriteIds, "favoriteIds");
        Set<String> set = this.favoriteChannelIds;
        this.favoriteChannelIds = favoriteIds;
        this.allCategoriesSource = newCategories;
        syncCachedCategoryState(newCategories);
        int iMin = Math.min(this.categoryPageSize, this.allCategoriesSource.size());
        this.loadedCategoryCount = iMin;
        applyCategoryDiff(CollectionsKt.take(this.allCategoriesSource, iMin));
        if (Intrinsics.areEqual(set, favoriteIds) || getItemCount() <= 0) {
            return;
        }
        notifyItemRangeChanged(0, getItemCount(), PAYLOAD_FAVORITE_IDS_CHANGED);
    }

    public final boolean loadNextCategoryPage() {
        if (this.loadedCategoryCount >= this.allCategoriesSource.size()) {
            return false;
        }
        int iMin = Math.min(this.loadedCategoryCount + this.categoryPageSize, this.allCategoriesSource.size());
        this.loadedCategoryCount = iMin;
        applyCategoryDiff(CollectionsKt.take(this.allCategoriesSource, iMin));
        return true;
    }

    public final boolean hasMoreCategoryPages() {
        return this.loadedCategoryCount < this.allCategoriesSource.size();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void updateCategories$default(CategoryAdapter categoryAdapter, List list, Set set, int i, Object obj) {
        if ((i & 2) != 0) {
            set = SetsKt.emptySet();
        }
        categoryAdapter.updateCategories(list, set);
    }

    public final void updateCategories(List<Category> newCategories, Set<String> favoriteIds) {
        Intrinsics.checkNotNullParameter(newCategories, "newCategories");
        Intrinsics.checkNotNullParameter(favoriteIds, "favoriteIds");
        Set<String> set = this.favoriteChannelIds;
        this.favoriteChannelIds = favoriteIds;
        this.allCategoriesSource = newCategories;
        syncCachedCategoryState(newCategories);
        this.loadedCategoryCount = newCategories.size();
        applyCategoryDiff(newCategories);
        if (Intrinsics.areEqual(set, favoriteIds) || getItemCount() <= 0) {
            return;
        }
        notifyItemRangeChanged(0, getItemCount(), PAYLOAD_FAVORITE_IDS_CHANGED);
    }

    public final void updateFavoriteIds(Set<String> favoriteIds) {
        Intrinsics.checkNotNullParameter(favoriteIds, "favoriteIds");
        if (Intrinsics.areEqual(this.favoriteChannelIds, favoriteIds)) {
            return;
        }
        this.favoriteChannelIds = favoriteIds;
        if (getItemCount() > 0) {
            notifyItemRangeChanged(0, getItemCount(), PAYLOAD_FAVORITE_IDS_CHANGED);
        }
    }

    public static /* synthetic */ void updateHiddenCategories$default(CategoryAdapter categoryAdapter, Set set, String str, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            str = null;
        }
        if ((i & 4) != 0) {
            z = false;
        }
        categoryAdapter.updateHiddenCategories(set, str, z);
    }

    public final void updateHiddenCategories(Set<String> hiddenCategories, String changedCategoryName, boolean restoreFocus) {
        Intrinsics.checkNotNullParameter(hiddenCategories, "hiddenCategories");
        this.hiddenCategories = hiddenCategories;
        if (changedCategoryName == null) {
            this.pendingFocusRestoreCategoryName = null;
            notifyDataSetChanged();
            return;
        }
        Iterator<Category> it = this.categories.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(it.next().getName(), changedCategoryName)) {
                break;
            } else {
                i++;
            }
        }
        if (i == -1) {
            this.pendingFocusRestoreCategoryName = null;
            notifyDataSetChanged();
        } else {
            if (!restoreFocus) {
                changedCategoryName = null;
            }
            this.pendingFocusRestoreCategoryName = changedCategoryName;
            notifyItemChanged(i, PAYLOAD_HIDDEN_STATE_CHANGED);
        }
    }

    public final void setHiddenCategories(Set<String> hiddenCategories) {
        Intrinsics.checkNotNullParameter(hiddenCategories, "hiddenCategories");
        this.hiddenCategories = hiddenCategories;
        this.pendingFocusRestoreCategoryName = null;
    }

    public final void updateFavoritesCategory(List<Channel> favorites) {
        String str;
        Object next;
        String name;
        Category category;
        Intrinsics.checkNotNullParameter(favorites, "favorites");
        Iterator<T> it = this.categories.iterator();
        do {
            str = "Favorite Channels";
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            category = (Category) next;
            if (Intrinsics.areEqual(category.getName(), "Favorite Channels") || Intrinsics.areEqual(category.getName(), "Favori Kanallar")) {
                break;
            }
        } while (!Intrinsics.areEqual(category.getName(), "Favoriler"));
        Category category2 = (Category) next;
        if (category2 != null && (name = category2.getName()) != null) {
            str = name;
        }
        Iterator<Category> it2 = this.categories.iterator();
        int i = 0;
        while (true) {
            if (!it2.hasNext()) {
                i = -1;
                break;
            }
            Category next2 = it2.next();
            if (Intrinsics.areEqual(next2.getName(), str) || Intrinsics.areEqual(next2.getName(), "Favoriler")) {
                break;
            } else {
                i++;
            }
        }
        if (!favorites.isEmpty()) {
            Category category3 = new Category(str, CollectionsKt.toList(favorites));
            if (i == -1) {
                this.categories.add(0, category3);
                notifyItemInserted(0);
            } else {
                this.categories.set(i, category3);
                notifyItemChanged(i);
            }
        } else if (i != -1) {
            this.categories.remove(i);
            notifyItemRemoved(i);
        }
        List<Category> list = CollectionsKt.toList(this.categories);
        this.allCategoriesSource = list;
        syncCachedCategoryState(list);
        this.loadedCategoryCount = this.categories.size();
    }

    private final void syncCachedCategoryState(List<Category> newCategories) {
        List<Category> list = newCategories;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((Category) it.next()).getName());
        }
        Set set = CollectionsKt.toSet(arrayList);
        Set set2 = set;
        this.loadedChannelCounts.keySet().retainAll(set2);
        this.scrollStates.keySet().retainAll(set2);
        if (CollectionsKt.contains(set, this.pendingFocusRestoreCategoryName)) {
            return;
        }
        this.pendingFocusRestoreCategoryName = null;
    }

    private final void applyCategoryDiff(List<Category> newCategories) {
        ArrayList arrayList = new ArrayList(this.categories);
        ArrayList arrayList2 = new ArrayList(newCategories);
        DiffUtil.DiffResult diffResultCalculateDiff = DiffUtil.calculateDiff(new CategoryDiffCallback(arrayList, arrayList2));
        Intrinsics.checkNotNullExpressionValue(diffResultCalculateDiff, "calculateDiff(...)");
        this.categories.clear();
        this.categories.addAll(arrayList2);
        diffResultCalculateDiff.dispatchUpdatesTo(this);
    }

    /* JADX INFO: compiled from: CategoryAdapter.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0002\u0018\u00002\u00020\u0001B#\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\b\u0010\b\u001a\u00020\tH\u0016J\b\u0010\n\u001a\u00020\tH\u0016J\u0018\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\tH\u0016J\u0018\u0010\u000f\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\tH\u0016R\u0014\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/CategoryAdapter$CategoryDiffCallback;", "Landroidx/recyclerview/widget/DiffUtil$Callback;", "oldList", "", "Lcom/gunes/tv/Category;", "newList", "<init>", "(Ljava/util/List;Ljava/util/List;)V", "getOldListSize", "", "getNewListSize", "areItemsTheSame", "", "oldItemPosition", "newItemPosition", "areContentsTheSame", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final class CategoryDiffCallback extends DiffUtil.Callback {
        private final List<Category> newList;
        private final List<Category> oldList;

        public CategoryDiffCallback(List<Category> oldList, List<Category> newList) {
            Intrinsics.checkNotNullParameter(oldList, "oldList");
            Intrinsics.checkNotNullParameter(newList, "newList");
            this.oldList = oldList;
            this.newList = newList;
        }

        @Override // androidx.recyclerview.widget.DiffUtil.Callback
        /* JADX INFO: renamed from: getOldListSize */
        public int get$oldSize() {
            return this.oldList.size();
        }

        @Override // androidx.recyclerview.widget.DiffUtil.Callback
        /* JADX INFO: renamed from: getNewListSize */
        public int get$newSize() {
            return this.newList.size();
        }

        @Override // androidx.recyclerview.widget.DiffUtil.Callback
        public boolean areItemsTheSame(int oldItemPosition, int newItemPosition) {
            return Intrinsics.areEqual(this.oldList.get(oldItemPosition).getName(), this.newList.get(newItemPosition).getName());
        }

        @Override // androidx.recyclerview.widget.DiffUtil.Callback
        public boolean areContentsTheSame(int oldItemPosition, int newItemPosition) {
            Category category = this.oldList.get(oldItemPosition);
            Category category2 = this.newList.get(newItemPosition);
            if (category.getChannels().size() != category2.getChannels().size()) {
                return false;
            }
            if (category.getChannels().isEmpty() && category2.getChannels().isEmpty()) {
                return true;
            }
            Channel channel = (Channel) CollectionsKt.firstOrNull((List) category.getChannels());
            String id = channel != null ? channel.getId() : null;
            Channel channel2 = (Channel) CollectionsKt.lastOrNull((List) category.getChannels());
            String id2 = channel2 != null ? channel2.getId() : null;
            Channel channel3 = (Channel) CollectionsKt.firstOrNull((List) category2.getChannels());
            String id3 = channel3 != null ? channel3.getId() : null;
            Channel channel4 = (Channel) CollectionsKt.lastOrNull((List) category2.getChannels());
            return Intrinsics.areEqual(id, id3) && Intrinsics.areEqual(id2, channel4 != null ? channel4.getId() : null);
        }
    }

    /* JADX INFO: compiled from: CategoryAdapter.kt */
    @Metadata(d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\b\u0003\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\t*\u0002\u0016\u0019\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\b\u0010\u001b\u001a\u00020\u0010H\u0002J\u0010\u0010\u001c\u001a\u00020\u00102\u0006\u0010\u001d\u001a\u00020\u000eH\u0002J\u0006\u0010\u001e\u001a\u00020\u001fJ\u0006\u0010 \u001a\u00020\u001fJ\u000e\u0010!\u001a\u00020\u001f2\u0006\u0010\"\u001a\u00020#J\u0010\u0010$\u001a\u00020\u001f2\u0006\u0010%\u001a\u00020\u0014H\u0002J\u0010\u0010&\u001a\u00020\u001f2\u0006\u0010\"\u001a\u00020#H\u0007J\u0006\u0010'\u001a\u00020\u001fJ\u000e\u0010(\u001a\u00020\u00102\u0006\u0010)\u001a\u00020\u0014J\u0010\u0010*\u001a\u00020\u001f2\u0006\u0010%\u001a\u00020\u0014H\u0002J\u0010\u0010+\u001a\u00020\u00102\u0006\u0010\u001d\u001a\u00020\u000eH\u0002R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0010\u0010\b\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\b\u0012\u0004\u0012\u00020\f0\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u00020\u0016X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0017R\u0010\u0010\u0018\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u001a¨\u0006,"}, d2 = {"Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "binding", "Lcom/gunes/tv/databinding/ItemCategoryBinding;", "<init>", "(Lcom/gunes/tv/CategoryAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V", "getBinding", "()Lcom/gunes/tv/databinding/ItemCategoryBinding;", "channelAdapter", "Lcom/gunes/tv/ChannelAdapter;", "allChannelsInCategory", "", "Lcom/gunes/tv/Channel;", "pageSize", "", "isLoading", "", "pendingInnerFocusPosition", "pendingInnerFocusRetryCount", "lastBoundCategoryName", "", "requestPendingInnerFocusRunnable", "com/gunes/tv/CategoryAdapter$CategoryViewHolder$requestPendingInnerFocusRunnable$1", "Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$requestPendingInnerFocusRunnable$1;", "horizontalScrollListener", "com/gunes/tv/CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1", "Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1;", "loadNextPage", "ensureChannelLoaded", "position", "persistScrollState", "", "refreshFavoriteState", "refreshHiddenState", "category", "Lcom/gunes/tv/Category;", "applyHiddenState", "categoryName", "bind", "clearPendingInnerFocus", "focusChannel", "channelId", "restoreScrollState", "requestInnerChannelFocus", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class CategoryViewHolder extends RecyclerView.ViewHolder {
        private List<Channel> allChannelsInCategory;
        private final ItemCategoryBinding binding;
        private ChannelAdapter channelAdapter;
        private final CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1 horizontalScrollListener;
        private boolean isLoading;
        private String lastBoundCategoryName;
        private final int pageSize;
        private int pendingInnerFocusPosition;
        private int pendingInnerFocusRetryCount;
        private final CategoryAdapter$CategoryViewHolder$requestPendingInnerFocusRunnable$1 requestPendingInnerFocusRunnable;
        final /* synthetic */ CategoryAdapter this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Type inference failed for: r2v6, types: [com.gunes.tv.CategoryAdapter$CategoryViewHolder$requestPendingInnerFocusRunnable$1] */
        /* JADX WARN: Type inference failed for: r2v7, types: [com.gunes.tv.CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1] */
        public CategoryViewHolder(CategoryAdapter categoryAdapter, ItemCategoryBinding binding) {
            super(binding.getRoot());
            Intrinsics.checkNotNullParameter(binding, "binding");
            this.this$0 = categoryAdapter;
            this.binding = binding;
            this.allChannelsInCategory = CollectionsKt.emptyList();
            this.pageSize = 20;
            this.pendingInnerFocusPosition = -1;
            this.requestPendingInnerFocusRunnable = new Runnable() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$requestPendingInnerFocusRunnable$1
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
            this.horizontalScrollListener = new RecyclerView.OnScrollListener() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1
                @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
                public void onScrolled(RecyclerView recyclerView, int dx, int dy) {
                    Intrinsics.checkNotNullParameter(recyclerView, "recyclerView");
                    super.onScrolled(recyclerView, dx, dy);
                    if (dx != 0) {
                        this.this$0.persistScrollState();
                    }
                    if (dx <= 0) {
                        return;
                    }
                    RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
                    LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
                    if (linearLayoutManager == null) {
                        return;
                    }
                    int iFindLastVisibleItemPosition = linearLayoutManager.findLastVisibleItemPosition();
                    ChannelAdapter channelAdapter = this.this$0.channelAdapter;
                    int itemCount = channelAdapter != null ? channelAdapter.getItemCount() : 0;
                    if (this.this$0.isLoading || itemCount <= 0 || iFindLastVisibleItemPosition < itemCount - 5 || itemCount >= this.this$0.allChannelsInCategory.size()) {
                        return;
                    }
                    this.this$0.loadNextPage();
                }
            };
        }

        public final ItemCategoryBinding getBinding() {
            return this.binding;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final boolean loadNextPage() {
            ChannelAdapter channelAdapter;
            String str = this.lastBoundCategoryName;
            if (str == null || (channelAdapter = this.channelAdapter) == null) {
                return false;
            }
            int itemCount = channelAdapter.getItemCount();
            if (this.isLoading || itemCount >= this.allChannelsInCategory.size()) {
                return false;
            }
            this.isLoading = true;
            List<Channel> listTake = CollectionsKt.take(CollectionsKt.drop(this.allChannelsInCategory, itemCount), this.pageSize);
            if (listTake.isEmpty()) {
                this.isLoading = false;
                return false;
            }
            channelAdapter.addChannels(listTake);
            this.this$0.loadedChannelCounts.put(str, Integer.valueOf(channelAdapter.getItemCount()));
            this.isLoading = false;
            return true;
        }

        private final boolean ensureChannelLoaded(int position) {
            if (position < 0) {
                return false;
            }
            do {
                ChannelAdapter channelAdapter = this.channelAdapter;
                if ((channelAdapter != null ? channelAdapter.getItemCount() : 0) > position) {
                    return true;
                }
            } while (loadNextPage());
            return false;
        }

        public final void persistScrollState() {
            String str = this.lastBoundCategoryName;
            if (str == null) {
                return;
            }
            Map map = this.this$0.scrollStates;
            RecyclerView.LayoutManager layoutManager = this.binding.channelRecyclerView.getLayoutManager();
            map.put(str, layoutManager != null ? layoutManager.onSaveInstanceState() : null);
            ChannelAdapter channelAdapter = this.channelAdapter;
            if (channelAdapter != null) {
                this.this$0.loadedChannelCounts.put(str, Integer.valueOf(channelAdapter.getItemCount()));
            }
        }

        public final void refreshFavoriteState() {
            ChannelAdapter channelAdapter = this.channelAdapter;
            if (channelAdapter != null) {
                channelAdapter.updateFavoriteIds(this.this$0.getFavoriteChannelIds());
            }
        }

        public final void refreshHiddenState(Category category) {
            Intrinsics.checkNotNullParameter(category, "category");
            applyHiddenState(category.getName());
        }

        private final void applyHiddenState(final String categoryName) {
            String str;
            boolean zContains = this.this$0.getHiddenCategories().contains(categoryName);
            TextView textView = this.binding.tvCategoryName;
            if (zContains) {
                str = "🔒 " + categoryName;
            } else {
                str = categoryName;
            }
            textView.setText(str);
            this.binding.channelRecyclerView.setVisibility(zContains ? 8 : 0);
            if (Intrinsics.areEqual(this.this$0.pendingFocusRestoreCategoryName, categoryName)) {
                TextView textView2 = this.binding.tvCategoryName;
                final CategoryAdapter categoryAdapter = this.this$0;
                textView2.post(new Runnable() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        CategoryAdapter.CategoryViewHolder.applyHiddenState$lambda$0(categoryAdapter, categoryName, this);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void applyHiddenState$lambda$0(CategoryAdapter categoryAdapter, String str, CategoryViewHolder categoryViewHolder) {
            if (Intrinsics.areEqual(categoryAdapter.pendingFocusRestoreCategoryName, str)) {
                categoryAdapter.pendingFocusRestoreCategoryName = null;
                int bindingAdapterPosition = categoryViewHolder.getBindingAdapterPosition();
                if (bindingAdapterPosition != -1) {
                    ViewParent parent = categoryViewHolder.itemView.getParent();
                    RecyclerView recyclerView = parent instanceof RecyclerView ? (RecyclerView) parent : null;
                    if (recyclerView != null) {
                        recyclerView.scrollToPosition(bindingAdapterPosition);
                    }
                }
                categoryViewHolder.binding.tvCategoryName.requestFocus();
            }
        }

        public final void bind(final Category category) {
            Intrinsics.checkNotNullParameter(category, "category");
            clearPendingInnerFocus();
            this.binding.channelRecyclerView.setNestedScrollingEnabled(false);
            applyHiddenState(category.getName());
            this.binding.tvCategoryName.setPivotX(0.0f);
            TextView textView = this.binding.tvCategoryName;
            final CategoryAdapter categoryAdapter = this.this$0;
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda5
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    CategoryAdapter.CategoryViewHolder.bind$lambda$0(categoryAdapter, category, view);
                }
            });
            TextView tvCategoryName = this.binding.tvCategoryName;
            Intrinsics.checkNotNullExpressionValue(tvCategoryName, "tvCategoryName");
            final CategoryAdapter categoryAdapter2 = this.this$0;
            RemoteLongPressHandlerKt.setConsistentLongClickListener(tvCategoryName, new Function1() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda6
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(CategoryAdapter.CategoryViewHolder.bind$lambda$1(categoryAdapter2, category, (View) obj));
                }
            });
            TextView textView2 = this.binding.tvCategoryName;
            final CategoryAdapter categoryAdapter3 = this.this$0;
            textView2.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda7
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    CategoryAdapter.CategoryViewHolder.bind$lambda$2(categoryAdapter3, view, z);
                }
            });
            TextView textView3 = this.binding.tvCategoryName;
            final CategoryAdapter categoryAdapter4 = this.this$0;
            textView3.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda8
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                    return CategoryAdapter.CategoryViewHolder.bind$lambda$3(this.f$0, categoryAdapter4, category, view, i, keyEvent);
                }
            });
            List<Channel> channels = category.getChannels();
            this.allChannelsInCategory = channels;
            this.isLoading = false;
            int iMin = Math.min(this.pageSize, channels.size());
            Integer num = (Integer) this.this$0.loadedChannelCounts.get(category.getName());
            if (num != null) {
                iMin = RangesKt.coerceIn(num.intValue(), iMin, this.allChannelsInCategory.size());
            }
            List<Channel> mutableList = CollectionsKt.toMutableList((Collection) CollectionsKt.take(this.allChannelsInCategory, iMin));
            this.this$0.loadedChannelCounts.put(category.getName(), Integer.valueOf(mutableList.size()));
            this.lastBoundCategoryName = category.getName();
            ChannelAdapter channelAdapter = this.channelAdapter;
            if (channelAdapter == null) {
                final CategoryAdapter categoryAdapter5 = this.this$0;
                Function1 function1 = new Function1() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda9
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return CategoryAdapter.CategoryViewHolder.bind$lambda$4(categoryAdapter5, (Channel) obj);
                    }
                };
                final CategoryAdapter categoryAdapter6 = this.this$0;
                Function2 function2 = new Function2() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda10
                    @Override // kotlin.jvm.functions.Function2
                    public final Object invoke(Object obj, Object obj2) {
                        return CategoryAdapter.CategoryViewHolder.bind$lambda$5(categoryAdapter6, (Channel) obj, ((Boolean) obj2).booleanValue());
                    }
                };
                final CategoryAdapter categoryAdapter7 = this.this$0;
                this.channelAdapter = new ChannelAdapter(mutableList, function1, function2, new Function1() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda11
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return CategoryAdapter.CategoryViewHolder.bind$lambda$6(categoryAdapter7, (Channel) obj);
                    }
                }, false, new Function3() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda12
                    @Override // kotlin.jvm.functions.Function3
                    public final Object invoke(Object obj, Object obj2, Object obj3) {
                        return Boolean.valueOf(CategoryAdapter.CategoryViewHolder.bind$lambda$7(this.f$0, ((Integer) obj).intValue(), ((Integer) obj2).intValue(), (KeyEvent) obj3));
                    }
                }, this.this$0.onChannelFocus);
                RecyclerView recyclerView = this.binding.channelRecyclerView;
                LinearLayoutManager linearLayoutManager = new LinearLayoutManager(this.itemView.getContext(), 0, false);
                linearLayoutManager.setInitialPrefetchItemCount(8);
                recyclerView.setLayoutManager(linearLayoutManager);
                recyclerView.setAdapter(this.channelAdapter);
                recyclerView.setHasFixedSize(true);
                recyclerView.setItemAnimator(null);
                recyclerView.setItemViewCacheSize(16);
                recyclerView.removeOnScrollListener(this.horizontalScrollListener);
                recyclerView.addOnScrollListener(this.horizontalScrollListener);
            } else if (channelAdapter != null) {
                channelAdapter.updateChannels(mutableList, this.this$0.getFavoriteChannelIds());
            }
            ChannelAdapter channelAdapter2 = this.channelAdapter;
            if (channelAdapter2 != null) {
                channelAdapter2.setFavoriteChannelIds$app_release(this.this$0.getFavoriteChannelIds());
            }
            if (this.this$0.getHiddenCategories().contains(category.getName())) {
                return;
            }
            restoreScrollState(category.getName());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$0(CategoryAdapter categoryAdapter, Category category, View view) {
            categoryAdapter.onCategoryTitleClick.invoke(category.getName());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$1(CategoryAdapter categoryAdapter, Category category, View it) {
            Intrinsics.checkNotNullParameter(it, "it");
            categoryAdapter.onCategoryLongClick.invoke(category.getName());
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$2(CategoryAdapter categoryAdapter, View view, boolean z) {
            Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.TextView");
            TextView textView = (TextView) view;
            if (!z) {
                textView.setTextColor(categoryAdapter.resolveThemeTextColor(textView));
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
        public static final boolean bind$lambda$3(final CategoryViewHolder categoryViewHolder, CategoryAdapter categoryAdapter, Category category, View view, int i, KeyEvent keyEvent) {
            final int i2;
            RecyclerView.Adapter adapter;
            int action = keyEvent.getAction();
            int itemCount = 0;
            if (action != 0) {
                return false;
            }
            ViewParent parent = categoryViewHolder.itemView.getParent();
            final RecyclerView recyclerView = parent instanceof RecyclerView ? (RecyclerView) parent : null;
            if (i == 19) {
                int bindingAdapterPosition = categoryViewHolder.getBindingAdapterPosition();
                if (bindingAdapterPosition == -1 || (i2 = bindingAdapterPosition - 1) < 0) {
                    return false;
                }
                final boolean zContains = categoryAdapter.getHiddenCategories().contains(categoryAdapter.getCategories$app_release().get(i2).getName());
                if (recyclerView != null) {
                    recyclerView.scrollToPosition(i2);
                }
                if (recyclerView != null) {
                    recyclerView.post(new Runnable() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda2
                        @Override // java.lang.Runnable
                        public final void run() {
                            CategoryAdapter.CategoryViewHolder.bind$lambda$3$2(recyclerView, i2, zContains);
                        }
                    });
                }
                return true;
            }
            if (i != 20) {
                return false;
            }
            if (categoryAdapter.getHiddenCategories().contains(category.getName())) {
                int bindingAdapterPosition2 = categoryViewHolder.getBindingAdapterPosition();
                if (bindingAdapterPosition2 == -1) {
                    return true;
                }
                final int i3 = bindingAdapterPosition2 + 1;
                if (recyclerView != null && (adapter = recyclerView.getAdapter()) != null) {
                    itemCount = adapter.getItemCount();
                }
                if (i3 < itemCount) {
                    if (recyclerView != null) {
                        recyclerView.scrollToPosition(i3);
                    }
                    if (recyclerView != null) {
                        recyclerView.post(new Runnable() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda13
                            @Override // java.lang.Runnable
                            public final void run() {
                                CategoryAdapter.CategoryViewHolder.bind$lambda$3$0(recyclerView, i3);
                            }
                        });
                    }
                }
                return true;
            }
            categoryViewHolder.binding.channelRecyclerView.scrollToPosition(0);
            categoryViewHolder.binding.channelRecyclerView.post(new Runnable() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    CategoryAdapter.CategoryViewHolder.bind$lambda$3$1(this.f$0);
                }
            });
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$3$0(RecyclerView recyclerView, int i) {
            ItemCategoryBinding itemCategoryBinding;
            TextView textView;
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
            CategoryViewHolder categoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof CategoryViewHolder ? (CategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
            if (categoryViewHolder == null || (itemCategoryBinding = categoryViewHolder.binding) == null || (textView = itemCategoryBinding.tvCategoryName) == null) {
                return;
            }
            textView.requestFocus();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$3$1(CategoryViewHolder categoryViewHolder) {
            View view;
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = categoryViewHolder.binding.channelRecyclerView.findViewHolderForAdapterPosition(0);
            if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
                return;
            }
            view.requestFocus();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$3$2(RecyclerView recyclerView, int i, boolean z) {
            ItemCategoryBinding itemCategoryBinding;
            RecyclerView recyclerView2;
            ItemCategoryBinding itemCategoryBinding2;
            RecyclerView recyclerView3;
            ItemCategoryBinding itemCategoryBinding3;
            TextView textView;
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
            final CategoryViewHolder categoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof CategoryViewHolder ? (CategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
            if (z) {
                if (categoryViewHolder == null || (itemCategoryBinding3 = categoryViewHolder.binding) == null || (textView = itemCategoryBinding3.tvCategoryName) == null) {
                    return;
                }
                textView.requestFocus();
                return;
            }
            if (categoryViewHolder != null && (itemCategoryBinding2 = categoryViewHolder.binding) != null && (recyclerView3 = itemCategoryBinding2.channelRecyclerView) != null) {
                recyclerView3.scrollToPosition(0);
            }
            if (categoryViewHolder == null || (itemCategoryBinding = categoryViewHolder.binding) == null || (recyclerView2 = itemCategoryBinding.channelRecyclerView) == null) {
                return;
            }
            recyclerView2.post(new Runnable() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    CategoryAdapter.CategoryViewHolder.bind$lambda$3$2$0(this.f$0);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$3$2$0(CategoryViewHolder categoryViewHolder) {
            View view;
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = categoryViewHolder.binding.channelRecyclerView.findViewHolderForAdapterPosition(0);
            if (viewHolderFindViewHolderForAdapterPosition == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
                return;
            }
            view.requestFocus();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit bind$lambda$4(CategoryAdapter categoryAdapter, Channel it) {
            Intrinsics.checkNotNullParameter(it, "it");
            categoryAdapter.onChannelClick.invoke(it);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit bind$lambda$5(CategoryAdapter categoryAdapter, Channel ch, boolean z) {
            Intrinsics.checkNotNullParameter(ch, "ch");
            categoryAdapter.onFavoriteToggle.invoke(ch, Boolean.valueOf(z));
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit bind$lambda$6(CategoryAdapter categoryAdapter, Channel ch) {
            Intrinsics.checkNotNullParameter(ch, "ch");
            categoryAdapter.onChannelLongClick.invoke(ch);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$7(CategoryViewHolder categoryViewHolder, int i, int i2, KeyEvent event) {
            RecyclerView.Adapter adapter;
            Intrinsics.checkNotNullParameter(event, "event");
            if (event.getAction() != 0) {
                return false;
            }
            ViewParent parent = categoryViewHolder.itemView.getParent();
            final RecyclerView recyclerView = parent instanceof RecyclerView ? (RecyclerView) parent : null;
            if (i2 == 19) {
                categoryViewHolder.binding.tvCategoryName.requestFocus();
                return true;
            }
            if (i2 != 20) {
                if (i2 != 22 || i == -1) {
                    return false;
                }
                int i3 = i + 1;
                if (!categoryViewHolder.ensureChannelLoaded(i3)) {
                    categoryViewHolder.clearPendingInnerFocus();
                    return true;
                }
                return categoryViewHolder.requestInnerChannelFocus(i3);
            }
            int bindingAdapterPosition = categoryViewHolder.getBindingAdapterPosition();
            if (bindingAdapterPosition == -1) {
                return false;
            }
            final int i4 = bindingAdapterPosition + 1;
            if (i4 >= ((recyclerView == null || (adapter = recyclerView.getAdapter()) == null) ? 0 : adapter.getItemCount())) {
                return false;
            }
            if (recyclerView != null) {
                recyclerView.scrollToPosition(i4);
            }
            if (recyclerView != null) {
                recyclerView.post(new Runnable() { // from class: com.gunes.tv.CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        CategoryAdapter.CategoryViewHolder.bind$lambda$7$0(recyclerView, i4);
                    }
                });
            }
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$7$0(RecyclerView recyclerView, int i) {
            ItemCategoryBinding itemCategoryBinding;
            TextView textView;
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i);
            CategoryViewHolder categoryViewHolder = viewHolderFindViewHolderForAdapterPosition instanceof CategoryViewHolder ? (CategoryViewHolder) viewHolderFindViewHolderForAdapterPosition : null;
            if (categoryViewHolder == null || (itemCategoryBinding = categoryViewHolder.binding) == null || (textView = itemCategoryBinding.tvCategoryName) == null) {
                return;
            }
            textView.requestFocus();
        }

        public final void clearPendingInnerFocus() {
            this.pendingInnerFocusPosition = -1;
            this.pendingInnerFocusRetryCount = 0;
            this.binding.channelRecyclerView.removeCallbacks(this.requestPendingInnerFocusRunnable);
        }

        /* JADX WARN: Code duplicated, block: B:11:0x002b A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:12:0x002c  */
        public final boolean focusChannel(String channelId) {
            Intrinsics.checkNotNullParameter(channelId, "channelId");
            Iterator<Channel> it = this.allChannelsInCategory.iterator();
            int i = 0;
            while (it.hasNext()) {
                if (Intrinsics.areEqual(it.next().getId(), channelId)) {
                    if (i == -1) {
                        return false;
                    }
                    return requestInnerChannelFocus(i);
                }
                i++;
            }
            i = -1;
            if (i == -1) {
                return false;
            }
            return requestInnerChannelFocus(i);
        }

        private final void restoreScrollState(String categoryName) {
            Parcelable parcelable = (Parcelable) this.this$0.scrollStates.get(categoryName);
            if (parcelable != null) {
                RecyclerView.LayoutManager layoutManager = this.binding.channelRecyclerView.getLayoutManager();
                if (layoutManager != null) {
                    layoutManager.onRestoreInstanceState(parcelable);
                    return;
                }
                return;
            }
            this.binding.channelRecyclerView.scrollToPosition(0);
        }

        private final boolean requestInnerChannelFocus(int position) {
            if (!ensureChannelLoaded(position)) {
                return false;
            }
            RecyclerView channelRecyclerView = this.binding.channelRecyclerView;
            Intrinsics.checkNotNullExpressionValue(channelRecyclerView, "channelRecyclerView");
            RecyclerView.Adapter adapter = channelRecyclerView.getAdapter();
            int itemCount = adapter != null ? adapter.getItemCount() : 0;
            if (position < 0 || position >= itemCount) {
                return false;
            }
            clearPendingInnerFocus();
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = channelRecyclerView.findViewHolderForAdapterPosition(position);
            View view = viewHolderFindViewHolderForAdapterPosition != null ? viewHolderFindViewHolderForAdapterPosition.itemView : null;
            if (view != null && view.requestFocus()) {
                return true;
            }
            this.pendingInnerFocusPosition = position;
            channelRecyclerView.scrollToPosition(position);
            channelRecyclerView.post(this.requestPendingInnerFocusRunnable);
            return true;
        }
    }
}
