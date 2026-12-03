package com.gunes.tv;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.recyclerview.widget.DiffUtil;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.gunes.tv.databinding.ItemVodProviderBinding;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: VodSourceAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\n\b\u0001\u0018\u00002\f\u0012\b\u0012\u00060\u0002R\u00020\u00000\u0001:\u0001'BS\u0012\u000e\b\u0002\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0012\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\u0004\b\f\u0010\rJ\u0014\u0010\u0015\u001a\u00020\b2\f\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004J\u0010\u0010\u0017\u001a\u00020\b2\u0006\u0010\u0018\u001a\u00020\u000fH\u0007J\u0010\u0010\u0019\u001a\u00020\b2\u0006\u0010\u0018\u001a\u00020\u000fH\u0007J\u001c\u0010\u001a\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001eH\u0016J\u001c\u0010\u001f\u001a\u00020\b2\n\u0010 \u001a\u00060\u0002R\u00020\u00002\u0006\u0010!\u001a\u00020\u001eH\u0016J\b\u0010\"\u001a\u00020\u001eH\u0016J\u0015\u0010#\u001a\u0004\u0018\u00010\u001e2\u0006\u0010!\u001a\u00020\u001e¢\u0006\u0002\u0010$J\u000e\u0010%\u001a\u00020\u001e2\u0006\u0010&\u001a\u00020\u001eR\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u000e\u001a\u00020\u000fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u000fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0013\u0010\u0010\"\u0004\b\u0014\u0010\u0012¨\u0006("}, d2 = {"Lcom/gunes/tv/VodSourceAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;", FirebaseAnalytics.Param.ITEMS, "", "Lcom/gunes/tv/VodSourceCardUiModel;", "onClickListener", "Lkotlin/Function1;", "", "onRemoveClickListener", "Lcom/gunes/tv/VodSource;", "onEditClickListener", "<init>", "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "isRemoveMode", "", "()Z", "setRemoveMode", "(Z)V", "isEditMode", "setEditMode", "updateSources", "newItems", "toggleRemoveMode", "enabled", "toggleEditMode", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "holder", "position", "getItemCount", "getSourceIdAt", "(I)Ljava/lang/Integer;", "findPositionBySourceId", "sourceId", "VodSourceViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodSourceAdapter extends RecyclerView.Adapter<VodSourceViewHolder> {
    public static final int $stable = 8;
    private boolean isEditMode;
    private boolean isRemoveMode;
    private List<VodSourceCardUiModel> items;
    private final Function1<VodSourceCardUiModel, Unit> onClickListener;
    private final Function1<VodSource, Unit> onEditClickListener;
    private final Function1<VodSource, Unit> onRemoveClickListener;

    /* JADX WARN: Multi-variable type inference failed */
    public VodSourceAdapter(List<VodSourceCardUiModel> items, Function1<? super VodSourceCardUiModel, Unit> onClickListener, Function1<? super VodSource, Unit> onRemoveClickListener, Function1<? super VodSource, Unit> onEditClickListener) {
        Intrinsics.checkNotNullParameter(items, "items");
        Intrinsics.checkNotNullParameter(onClickListener, "onClickListener");
        Intrinsics.checkNotNullParameter(onRemoveClickListener, "onRemoveClickListener");
        Intrinsics.checkNotNullParameter(onEditClickListener, "onEditClickListener");
        this.items = items;
        this.onClickListener = onClickListener;
        this.onRemoveClickListener = onRemoveClickListener;
        this.onEditClickListener = onEditClickListener;
    }

    public /* synthetic */ VodSourceAdapter(List list, Function1 function1, Function1 function2, Function1 function3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? CollectionsKt.emptyList() : list, function1, function2, function3);
    }

    /* JADX INFO: renamed from: isRemoveMode, reason: from getter */
    public final boolean getIsRemoveMode() {
        return this.isRemoveMode;
    }

    public final void setRemoveMode(boolean z) {
        this.isRemoveMode = z;
    }

    /* JADX INFO: renamed from: isEditMode, reason: from getter */
    public final boolean getIsEditMode() {
        return this.isEditMode;
    }

    public final void setEditMode(boolean z) {
        this.isEditMode = z;
    }

    public final void updateSources(final List<VodSourceCardUiModel> newItems) {
        Intrinsics.checkNotNullParameter(newItems, "newItems");
        final List<VodSourceCardUiModel> list = this.items;
        DiffUtil.DiffResult diffResultCalculateDiff = DiffUtil.calculateDiff(new DiffUtil.Callback() { // from class: com.gunes.tv.VodSourceAdapter$updateSources$diffResult$1
            @Override // androidx.recyclerview.widget.DiffUtil.Callback
            /* JADX INFO: renamed from: getOldListSize */
            public int get$oldSize() {
                return list.size();
            }

            @Override // androidx.recyclerview.widget.DiffUtil.Callback
            /* JADX INFO: renamed from: getNewListSize */
            public int get$newSize() {
                return newItems.size();
            }

            @Override // androidx.recyclerview.widget.DiffUtil.Callback
            public boolean areItemsTheSame(int oldItemPosition, int newItemPosition) {
                return list.get(oldItemPosition).getSource().getId() == newItems.get(newItemPosition).getSource().getId();
            }

            @Override // androidx.recyclerview.widget.DiffUtil.Callback
            public boolean areContentsTheSame(int oldItemPosition, int newItemPosition) {
                return Intrinsics.areEqual(list.get(oldItemPosition), newItems.get(newItemPosition));
            }
        });
        Intrinsics.checkNotNullExpressionValue(diffResultCalculateDiff, "calculateDiff(...)");
        this.items = newItems;
        diffResultCalculateDiff.dispatchUpdatesTo(this);
    }

    public final void toggleRemoveMode(boolean enabled) {
        this.isRemoveMode = enabled;
        if (enabled) {
            this.isEditMode = false;
        }
        notifyDataSetChanged();
    }

    public final void toggleEditMode(boolean enabled) {
        this.isEditMode = enabled;
        if (enabled) {
            this.isRemoveMode = false;
        }
        notifyDataSetChanged();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public VodSourceViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        ItemVodProviderBinding itemVodProviderBindingInflate = ItemVodProviderBinding.inflate(LayoutInflater.from(parent.getContext()), parent, false);
        Intrinsics.checkNotNullExpressionValue(itemVodProviderBindingInflate, "inflate(...)");
        return new VodSourceViewHolder(this, itemVodProviderBindingInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(VodSourceViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.bind(this.items.get(position));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.items.size();
    }

    public final Integer getSourceIdAt(int position) {
        VodSource source;
        VodSourceCardUiModel vodSourceCardUiModel = (VodSourceCardUiModel) CollectionsKt.getOrNull(this.items, position);
        if (vodSourceCardUiModel == null || (source = vodSourceCardUiModel.getSource()) == null) {
            return null;
        }
        return Integer.valueOf(source.getId());
    }

    public final int findPositionBySourceId(int sourceId) {
        Iterator<VodSourceCardUiModel> it = this.items.iterator();
        int i = 0;
        while (it.hasNext()) {
            if (it.next().getSource().getId() == sourceId) {
                return i;
            }
            i++;
        }
        return -1;
    }

    /* JADX INFO: compiled from: VodSourceAdapter.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tJ\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\b\u001a\u00020\tH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "binding", "Lcom/gunes/tv/databinding/ItemVodProviderBinding;", "<init>", "(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/databinding/ItemVodProviderBinding;)V", "bind", "", "item", "Lcom/gunes/tv/VodSourceCardUiModel;", "buildMetaLine", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class VodSourceViewHolder extends RecyclerView.ViewHolder {
        private final ItemVodProviderBinding binding;
        final /* synthetic */ VodSourceAdapter this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public VodSourceViewHolder(VodSourceAdapter vodSourceAdapter, ItemVodProviderBinding binding) {
            super(binding.getRoot());
            Intrinsics.checkNotNullParameter(binding, "binding");
            this.this$0 = vodSourceAdapter;
            this.binding = binding;
        }

        public final void bind(final VodSourceCardUiModel item) {
            Intrinsics.checkNotNullParameter(item, "item");
            final VodSource source = item.getSource();
            View childAt = this.binding.getRoot().getChildAt(0);
            this.binding.tvProviderName.setText(source.getName());
            String posterUrl = source.getPosterUrl();
            boolean z = posterUrl == null || StringsKt.isBlank(posterUrl);
            String strBuildMetaLine = buildMetaLine(item);
            if (!z) {
                this.binding.cvProviderPoster.setVisibility(0);
                this.binding.tvProviderName.setVisibility(8);
                String str = strBuildMetaLine;
                this.binding.tvProviderMeta.setText(str);
                this.binding.tvProviderMeta.setVisibility(StringsKt.isBlank(str) ? 8 : 0);
                this.binding.tvProviderMeta.setGravity(17);
                this.binding.tvProviderMeta.setTextAlignment(4);
                Intrinsics.checkNotNull(Glide.with(this.itemView.getContext()).load(source.getPosterUrl()).fitCenter().into(this.binding.ivProviderPoster));
            } else {
                this.binding.cvProviderPoster.setVisibility(8);
                this.binding.tvProviderName.setVisibility(0);
                this.binding.tvProviderName.setGravity(17);
                this.binding.tvProviderName.setTextAlignment(4);
                this.binding.tvProviderName.setMaxLines(2);
                this.binding.tvProviderName.setTextSize(15.0f);
                String str2 = strBuildMetaLine;
                this.binding.tvProviderMeta.setText(str2);
                this.binding.tvProviderMeta.setVisibility(StringsKt.isBlank(str2) ? 8 : 0);
                this.binding.tvProviderMeta.setGravity(17);
                this.binding.tvProviderMeta.setTextAlignment(4);
                Glide.with(this.itemView.getContext()).clear(this.binding.ivProviderPoster);
            }
            String badgeText = item.getBadgeText();
            if (badgeText == null || StringsKt.isBlank(badgeText)) {
                this.binding.tvProviderBadge.setVisibility(8);
                this.binding.tvProviderBadge.setText("");
            } else {
                this.binding.tvProviderBadge.setVisibility(0);
                this.binding.tvProviderBadge.setText(badgeText);
            }
            this.binding.ivRemoveProvider.setVisibility(this.this$0.getIsRemoveMode() ? 0 : 8);
            View view = this.itemView;
            final VodSourceAdapter vodSourceAdapter = this.this$0;
            view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodSourceAdapter$VodSourceViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    VodSourceAdapter.VodSourceViewHolder.bind$lambda$0(vodSourceAdapter, source, item, view2);
                }
            });
            ImageView imageView = this.binding.ivRemoveProvider;
            final VodSourceAdapter vodSourceAdapter2 = this.this$0;
            imageView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodSourceAdapter$VodSourceViewHolder$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    VodSourceAdapter.VodSourceViewHolder.bind$lambda$1(vodSourceAdapter2, source, view2);
                }
            });
            this.itemView.setAlpha(this.this$0.getIsEditMode() ? 0.82f : 1.0f);
            View itemView = this.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView, "itemView");
            View itemView2 = this.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView2, "itemView");
            Intrinsics.checkNotNull(childAt);
            View itemView3 = this.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView3, "itemView");
            ViewExtensionsKt.setupCardFocusPulse$default(itemView, itemView2, childAt, itemView3, 1.03f, 14.0f, null, 32, null);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$0(VodSourceAdapter vodSourceAdapter, VodSource vodSource, VodSourceCardUiModel vodSourceCardUiModel, View view) {
            if (vodSourceAdapter.getIsRemoveMode()) {
                vodSourceAdapter.onRemoveClickListener.invoke(vodSource);
            } else if (vodSourceAdapter.getIsEditMode()) {
                vodSourceAdapter.onEditClickListener.invoke(vodSource);
            } else {
                vodSourceAdapter.onClickListener.invoke(vodSourceCardUiModel);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$1(VodSourceAdapter vodSourceAdapter, VodSource vodSource, View view) {
            vodSourceAdapter.onRemoveClickListener.invoke(vodSource);
        }

        private final String buildMetaLine(VodSourceCardUiModel item) {
            Context context = this.binding.getRoot().getContext();
            int movieCount = item.getMovieCount();
            int seriesCount = item.getSeriesCount();
            if (movieCount > 0 && seriesCount > 0) {
                String string = context.getString(R.string.ui_vod_source_counts_both, Integer.valueOf(movieCount), Integer.valueOf(seriesCount));
                Intrinsics.checkNotNull(string);
                return string;
            }
            if (movieCount > 0) {
                String string2 = context.getString(R.string.ui_vod_source_count_movies, Integer.valueOf(movieCount));
                Intrinsics.checkNotNull(string2);
                return string2;
            }
            if (seriesCount > 0) {
                String string3 = context.getString(R.string.ui_vod_source_count_series, Integer.valueOf(seriesCount));
                Intrinsics.checkNotNull(string3);
                return string3;
            }
            String string4 = context.getString(R.string.ui_vod_source_count_pending);
            Intrinsics.checkNotNull(string4);
            return string4;
        }
    }
}
