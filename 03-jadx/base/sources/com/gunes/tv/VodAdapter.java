package com.gunes.tv;

import android.content.Context;
import android.content.res.ColorStateList;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.cardview.widget.CardView;
import androidx.core.app.NotificationCompat;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.recyclerview.widget.DiffUtil;
import androidx.recyclerview.widget.ListAdapter;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import com.google.firebase.crashlytics.internal.common.IdManager;
import com.gunes.tv.databinding.ItemVodCardBinding;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function5;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: VodAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000t\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010!\n\u0002\u0010\u0000\n\u0002\b\u000e\b\u0007\u0018\u0000 72\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001:\u0004789:BÎ\u0001\u0012\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\b\u0012\u0014\b\u0002\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\b\u0012\u0010\b\u0002\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\f\u0012y\b\u0002\u0010\r\u001as\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00110\u0013¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0014\u0012\u0013\u0012\u00110\u0013¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0013\u0012\u00110\u0013¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0016\u0012\u0013\u0012\u00110\u0017¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0018\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u000e¢\u0006\u0004\b\u001a\u0010\u001bJ\u0010\u0010#\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0013H\u0016J\u0018\u0010$\u001a\u00020\u00032\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u0013H\u0016J\u0010\u0010(\u001a\u00020\t2\u0006\u0010)\u001a\u00020\u0003H\u0016J\u0018\u0010*\u001a\u00020\t2\u0006\u0010)\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u0013H\u0016J&\u0010*\u001a\u00020\t2\u0006\u0010)\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u00132\f\u0010+\u001a\b\u0012\u0004\u0012\u00020-0,H\u0016J&\u0010.\u001a\u00020\t2\f\u0010/\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u0010\b\u0002\u00100\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\fJ\u0014\u00101\u001a\u00020\t2\f\u0010/\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005J\u001a\u00102\u001a\u00020\t2\u0012\u00103\u001a\u000e\u0012\u0004\u0012\u00020\u001e\u0012\u0004\u0012\u00020\u00130\u001dJ\u000e\u00104\u001a\u00020\u00132\u0006\u00105\u001a\u00020\u001eJ\f\u00106\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u007f\u0010\r\u001as\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00110\u0013¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0014\u0012\u0013\u0012\u00110\u0013¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0013\u0012\u00110\u0013¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0016\u0012\u0013\u0012\u00110\u0017¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0018\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u001e\u0012\u0004\u0012\u00020\u00130\u001dX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001f\u0010 \"\u0004\b!\u0010\"¨\u0006;"}, d2 = {"Lcom/gunes/tv/VodAdapter;", "Landroidx/recyclerview/widget/ListAdapter;", "Lcom/gunes/tv/VodListItem;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "initialItems", "", "Lcom/gunes/tv/VodListSummary;", "onItemClick", "Lkotlin/Function1;", "", "onItemLongClick", "onSeeAllClick", "Lkotlin/Function0;", "onItemKeyDown", "Lkotlin/Function5;", "Landroid/view/View;", "Lkotlin/ParameterName;", "name", "itemView", "", "position", "itemCount", "keyCode", "Landroid/view/KeyEvent;", NotificationCompat.CATEGORY_EVENT, "", "<init>", "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function5;)V", "progressMap", "", "", "getProgressMap", "()Ljava/util/Map;", "setProgressMap", "(Ljava/util/Map;)V", "getItemViewType", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onViewRecycled", "holder", "onBindViewHolder", "payloads", "", "", "updateItems", "newItems", "onCommit", "addItems", "updateProgressMap", "newProgressMap", "indexOfStreamId", "streamId", "getItems", "Companion", "SeeAllViewHolder", "VodViewHolder", "VodListItemDiffCallback", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodAdapter extends ListAdapter<VodListItem, RecyclerView.ViewHolder> {
    public static final int PREVIEW_LIMIT = 60;
    private static final int VIEW_TYPE_ITEM = 0;
    private static final int VIEW_TYPE_SEE_ALL = 1;
    private final Function1<VodListSummary, Unit> onItemClick;
    private final Function5<View, Integer, Integer, Integer, KeyEvent, Boolean> onItemKeyDown;
    private final Function1<VodListSummary, Unit> onItemLongClick;
    private final Function0<Unit> onSeeAllClick;
    private Map<String, Integer> progressMap;
    public static final int $stable = 8;
    private static final Object PAYLOAD_PROGRESS = new Object();

    public /* synthetic */ VodAdapter(List list, Function1 function1, Function1 function2, Function0 function0, Function5 function5, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? CollectionsKt.emptyList() : list, function1, (i & 4) != 0 ? new Function1() { // from class: com.gunes.tv.VodAdapter$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodAdapter._init_$lambda$0((VodListSummary) obj);
            }
        } : function2, (i & 8) != 0 ? null : function0, (i & 16) != 0 ? null : function5);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$0(VodListSummary it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Unit.INSTANCE;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public VodAdapter(List<VodListSummary> initialItems, Function1<? super VodListSummary, Unit> onItemClick, Function1<? super VodListSummary, Unit> onItemLongClick, Function0<Unit> function0, Function5<? super View, ? super Integer, ? super Integer, ? super Integer, ? super KeyEvent, Boolean> function5) {
        super(new VodListItemDiffCallback());
        Intrinsics.checkNotNullParameter(initialItems, "initialItems");
        Intrinsics.checkNotNullParameter(onItemClick, "onItemClick");
        Intrinsics.checkNotNullParameter(onItemLongClick, "onItemLongClick");
        this.onItemClick = onItemClick;
        this.onItemLongClick = onItemLongClick;
        this.onSeeAllClick = function0;
        this.onItemKeyDown = function5;
        if (!initialItems.isEmpty()) {
            updateItems$default(this, initialItems, null, 2, null);
        }
        this.progressMap = MapsKt.emptyMap();
    }

    public final Map<String, Integer> getProgressMap() {
        return this.progressMap;
    }

    public final void setProgressMap(Map<String, Integer> map) {
        Intrinsics.checkNotNullParameter(map, "<set-?>");
        this.progressMap = map;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemViewType(int position) {
        VodListItem item = getItem(position);
        if (item instanceof VodListItem.Content) {
            return 0;
        }
        if (item instanceof VodListItem.SeeAll) {
            return 1;
        }
        throw new NoWhenBranchMatchedException();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        ItemVodCardBinding itemVodCardBindingInflate = ItemVodCardBinding.inflate(LayoutInflater.from(parent.getContext()), parent, false);
        Intrinsics.checkNotNullExpressionValue(itemVodCardBindingInflate, "inflate(...)");
        if (viewType == 1) {
            return new SeeAllViewHolder(this, itemVodCardBindingInflate);
        }
        return new VodViewHolder(this, itemVodCardBindingInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(RecyclerView.ViewHolder holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        if (holder instanceof VodViewHolder) {
            ((VodViewHolder) holder).getRemoteLongPressHandler().cancel();
        }
        super.onViewRecycled(holder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(RecyclerView.ViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        VodListItem item = getItem(position);
        if (item instanceof VodListItem.Content) {
            VodViewHolder vodViewHolder = holder instanceof VodViewHolder ? (VodViewHolder) holder : null;
            if (vodViewHolder != null) {
                vodViewHolder.bind(((VodListItem.Content) item).getSummary());
                return;
            }
            return;
        }
        if (!(item instanceof VodListItem.SeeAll)) {
            throw new NoWhenBranchMatchedException();
        }
        SeeAllViewHolder seeAllViewHolder = holder instanceof SeeAllViewHolder ? (SeeAllViewHolder) holder : null;
        if (seeAllViewHolder != null) {
            seeAllViewHolder.bind();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(RecyclerView.ViewHolder holder, int position, List<Object> payloads) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        Intrinsics.checkNotNullParameter(payloads, "payloads");
        List<Object> list = payloads;
        if (!(list instanceof Collection) || !list.isEmpty()) {
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                if (it.next() == PAYLOAD_PROGRESS) {
                    if (!(holder instanceof VodViewHolder)) {
                        break;
                    }
                    VodListItem item = getItem(position);
                    if (!(item instanceof VodListItem.Content)) {
                        break;
                    }
                    ((VodViewHolder) holder).bindProgress(((VodListItem.Content) item).getSummary());
                    return;
                }
            }
        }
        super.onBindViewHolder(holder, position, payloads);
    }

    /* JADX INFO: compiled from: VodAdapter.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0006\u0010\u0006\u001a\u00020\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\b"}, d2 = {"Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "binding", "Lcom/gunes/tv/databinding/ItemVodCardBinding;", "<init>", "(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/databinding/ItemVodCardBinding;)V", "bind", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class SeeAllViewHolder extends RecyclerView.ViewHolder {
        private final ItemVodCardBinding binding;
        final /* synthetic */ VodAdapter this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public SeeAllViewHolder(VodAdapter vodAdapter, ItemVodCardBinding binding) {
            super(binding.getRoot());
            Intrinsics.checkNotNullParameter(binding, "binding");
            this.this$0 = vodAdapter;
            this.binding = binding;
        }

        public final void bind() {
            Context context = this.binding.getRoot().getContext();
            AppColors appColors = AppColors.INSTANCE;
            Intrinsics.checkNotNull(context);
            int iResolve = appColors.resolve(context, R.attr.backgroundColor, AppColors.INSTANCE.background(context));
            int iResolve2 = AppColors.INSTANCE.resolve(context, R.attr.textColor, AppColors.INSTANCE.text(context));
            this.binding.getRoot().setForeground(context.getDrawable(R.drawable.vod_card_selector));
            this.binding.getRoot().setCardBackgroundColor(iResolve);
            this.binding.vodPoster.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            this.binding.vodPoster.setImageResource(R.drawable.ic_arrow_forward_24);
            this.binding.vodPoster.setImageTintList(ColorStateList.valueOf(AppColors.INSTANCE.accent(context)));
            this.binding.vodImdbBadge.setVisibility(8);
            this.binding.vodYearBadge.setVisibility(8);
            this.binding.vodProgressBar.setVisibility(8);
            this.binding.vodWatchedBadge.setVisibility(8);
            this.binding.vodEpisodeBadge.setVisibility(8);
            this.binding.vodEpisodeTitle.setVisibility(8);
            this.binding.vodTitle.setBackgroundColor(iResolve);
            this.binding.vodTitle.setTextColor(iResolve2);
            this.binding.vodTitle.setText(context.getString(R.string.ui_show_all));
            CardView root = this.binding.getRoot();
            final VodAdapter vodAdapter = this.this$0;
            root.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    VodAdapter.SeeAllViewHolder.bind$lambda$0(vodAdapter, view);
                }
            });
            CardView root2 = this.binding.getRoot();
            final VodAdapter vodAdapter2 = this.this$0;
            root2.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda1
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                    return VodAdapter.SeeAllViewHolder.bind$lambda$1(this.f$0, vodAdapter2, view, i, keyEvent);
                }
            });
            CardView root3 = this.binding.getRoot();
            Intrinsics.checkNotNullExpressionValue(root3, "getRoot(...)");
            ViewExtensionsKt.setupCardFocusPulse$default(root3, null, null, null, 0.0f, 0.0f, null, 63, null);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$0(VodAdapter vodAdapter, View view) {
            Function0 function0 = vodAdapter.onSeeAllClick;
            if (function0 != null) {
                function0.invoke();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$1(SeeAllViewHolder seeAllViewHolder, VodAdapter vodAdapter, View view, int i, KeyEvent keyEvent) {
            int bindingAdapterPosition = seeAllViewHolder.getBindingAdapterPosition();
            if (bindingAdapterPosition == -1 || vodAdapter.onItemKeyDown == null) {
                return false;
            }
            Function5 function5 = vodAdapter.onItemKeyDown;
            CardView root = seeAllViewHolder.binding.getRoot();
            Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
            Integer numValueOf = Integer.valueOf(bindingAdapterPosition);
            Integer numValueOf2 = Integer.valueOf(vodAdapter.getItemCount());
            Integer numValueOf3 = Integer.valueOf(i);
            Intrinsics.checkNotNull(keyEvent);
            return ((Boolean) function5.invoke(root, numValueOf, numValueOf2, numValueOf3, keyEvent)).booleanValue();
        }
    }

    /* JADX INFO: compiled from: VodAdapter.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rJ\u000e\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\t¨\u0006\u000f"}, d2 = {"Lcom/gunes/tv/VodAdapter$VodViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "binding", "Lcom/gunes/tv/databinding/ItemVodCardBinding;", "<init>", "(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/databinding/ItemVodCardBinding;)V", "remoteLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "getRemoteLongPressHandler$app_release", "()Lcom/gunes/tv/RemoteLongPressHandler;", "bind", "", "item", "Lcom/gunes/tv/VodListSummary;", "bindProgress", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class VodViewHolder extends RecyclerView.ViewHolder {
        private final ItemVodCardBinding binding;
        private final RemoteLongPressHandler remoteLongPressHandler;
        final /* synthetic */ VodAdapter this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public VodViewHolder(VodAdapter vodAdapter, ItemVodCardBinding binding) {
            super(binding.getRoot());
            Intrinsics.checkNotNullParameter(binding, "binding");
            this.this$0 = vodAdapter;
            this.binding = binding;
            CardView root = binding.getRoot();
            Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
            this.remoteLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler$default(root, null, null, 3, null);
        }

        /* JADX INFO: renamed from: getRemoteLongPressHandler$app_release, reason: from getter */
        public final RemoteLongPressHandler getRemoteLongPressHandler() {
            return this.remoteLongPressHandler;
        }

        public final void bind(final VodListSummary item) {
            Intrinsics.checkNotNullParameter(item, "item");
            this.remoteLongPressHandler.cancel();
            Context context = this.binding.getRoot().getContext();
            AppColorCustomizationPrefs appColorCustomizationPrefs = AppColorCustomizationPrefs.INSTANCE;
            Intrinsics.checkNotNull(context);
            if (appColorCustomizationPrefs.hasColor(context, AppColorCustomizationCatalog.LIST_CARD_BG) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.LIST_CARD_BORDER) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.LIST_CARD_TEXT)) {
                int iListCardBackground = AppColors.INSTANCE.listCardBackground(context);
                int iListCardBorder = AppColors.INSTANCE.listCardBorder(context);
                int iListCardText = AppColors.INSTANCE.listCardText(context);
                this.binding.getRoot().setCardBackgroundColor(iListCardBackground);
                this.binding.getRoot().setForeground(UiColorDrawables.buildCardOverlaySelector$default(UiColorDrawables.INSTANCE, context, iListCardBorder, 0.0f, 2, 3, 4, null));
                this.binding.vodTitle.setBackgroundColor(iListCardBackground);
                this.binding.vodTitle.setTextColor(iListCardText);
                this.binding.vodEpisodeTitle.setBackgroundColor(iListCardBackground);
                this.binding.vodEpisodeTitle.setTextColor(iListCardText);
                this.binding.vodEpisodeBadge.setTextColor(iListCardText);
                this.binding.vodImdbBadge.setTextColor(iListCardText);
                this.binding.vodYearBadge.setTextColor(iListCardText);
                this.binding.vodProgressBar.setProgressTintList(ColorStateList.valueOf(iListCardBorder));
            } else {
                int iResolve = AppColors.INSTANCE.resolve(context, R.attr.backgroundColor, AppColors.INSTANCE.background(context));
                int iResolve2 = AppColors.INSTANCE.resolve(context, R.attr.textColor, AppColors.INSTANCE.text(context));
                this.binding.getRoot().setForeground(context.getDrawable(R.drawable.vod_card_selector));
                this.binding.vodTitle.setBackgroundColor(iResolve);
                this.binding.vodTitle.setTextColor(iResolve2);
                this.binding.vodEpisodeTitle.setBackgroundColor(iResolve);
                this.binding.vodEpisodeTitle.setTextColor(iResolve2);
                this.binding.vodEpisodeBadge.setTextColor(AppColors.INSTANCE.text(context));
                this.binding.vodImdbBadge.setTextColor(AppColors.INSTANCE.text(context));
                this.binding.vodYearBadge.setTextColor(AppColors.INSTANCE.text(context));
                this.binding.vodProgressBar.setProgressTintList(ColorStateList.valueOf(AppColors.INSTANCE.accent(context)));
            }
            this.binding.getRoot().setTag(item.getStreamId());
            this.binding.vodTitle.setText(item.getName());
            this.binding.vodPoster.setScaleType(ImageView.ScaleType.CENTER_CROP);
            this.binding.vodPoster.setImageTintList(null);
            String containerExtension = Intrinsics.areEqual(item.getType(), "series") ? item.getContainerExtension() : null;
            if (containerExtension != null && !StringsKt.isBlank(containerExtension)) {
                this.binding.vodEpisodeBadge.setText(containerExtension);
                this.binding.vodEpisodeBadge.setVisibility(0);
                this.binding.vodEpisodeTitle.setText(containerExtension);
                this.binding.vodEpisodeTitle.setVisibility(0);
            } else {
                this.binding.vodEpisodeBadge.setVisibility(8);
                this.binding.vodEpisodeTitle.setVisibility(8);
            }
            Glide.with(this.binding.vodPoster.getContext()).load(item.getPosterUrl()).placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo).into(this.binding.vodPoster);
            String imdb = item.getImdb();
            String string = imdb != null ? StringsKt.trim((CharSequence) imdb).toString() : null;
            String str = string;
            if (str != null && !StringsKt.isBlank(str) && !StringsKt.startsWith(string, "tt", true) && !Intrinsics.areEqual(string, SessionDescription.SUPPORTED_SDP_VERSION) && !Intrinsics.areEqual(string, IdManager.DEFAULT_VERSION_NAME) && !Intrinsics.areEqual(string, AbstractJsonLexerKt.NULL)) {
                this.binding.vodImdbBadge.setText("★ " + string);
                this.binding.vodImdbBadge.setVisibility(0);
            } else {
                this.binding.vodImdbBadge.setVisibility(8);
            }
            String year = item.getYear();
            if (year != null && !StringsKt.isBlank(year)) {
                this.binding.vodYearBadge.setText(item.getYear());
                this.binding.vodYearBadge.setVisibility(0);
            } else {
                this.binding.vodYearBadge.setVisibility(8);
            }
            bindProgress(item);
            CardView root = this.binding.getRoot();
            final VodAdapter vodAdapter = this.this$0;
            root.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodAdapter$VodViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    VodAdapter.VodViewHolder.bind$lambda$0(vodAdapter, item, view);
                }
            });
            CardView root2 = this.binding.getRoot();
            Intrinsics.checkNotNullExpressionValue(root2, "getRoot(...)");
            final VodAdapter vodAdapter2 = this.this$0;
            RemoteLongPressHandlerKt.setConsistentLongClickListener(root2, new Function1() { // from class: com.gunes.tv.VodAdapter$VodViewHolder$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(VodAdapter.VodViewHolder.bind$lambda$1(vodAdapter2, item, (View) obj));
                }
            });
            CardView root3 = this.binding.getRoot();
            final VodAdapter vodAdapter3 = this.this$0;
            root3.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodAdapter$VodViewHolder$$ExternalSyntheticLambda2
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                    return VodAdapter.VodViewHolder.bind$lambda$2(this.f$0, vodAdapter3, view, i, keyEvent);
                }
            });
            CardView root4 = this.binding.getRoot();
            Intrinsics.checkNotNullExpressionValue(root4, "getRoot(...)");
            ViewExtensionsKt.setupCardFocusPulse$default(root4, null, null, null, 0.0f, 0.0f, null, 63, null);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$0(VodAdapter vodAdapter, VodListSummary vodListSummary, View view) {
            vodAdapter.onItemClick.invoke(vodListSummary);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$1(VodAdapter vodAdapter, VodListSummary vodListSummary, View it) {
            Intrinsics.checkNotNullParameter(it, "it");
            vodAdapter.onItemLongClick.invoke(vodListSummary);
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$2(VodViewHolder vodViewHolder, VodAdapter vodAdapter, View view, int i, KeyEvent keyEvent) {
            KeyEvent keyEvent2;
            boolean zBooleanValue;
            int bindingAdapterPosition = vodViewHolder.getBindingAdapterPosition();
            if (bindingAdapterPosition == -1 || vodAdapter.onItemKeyDown == null) {
                keyEvent2 = keyEvent;
                zBooleanValue = false;
            } else {
                Function5 function5 = vodAdapter.onItemKeyDown;
                CardView root = vodViewHolder.binding.getRoot();
                Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
                Integer numValueOf = Integer.valueOf(bindingAdapterPosition);
                Integer numValueOf2 = Integer.valueOf(vodAdapter.getItemCount());
                Integer numValueOf3 = Integer.valueOf(i);
                Intrinsics.checkNotNull(keyEvent);
                keyEvent2 = keyEvent;
                zBooleanValue = ((Boolean) function5.invoke(root, numValueOf, numValueOf2, numValueOf3, keyEvent2)).booleanValue();
            }
            if (zBooleanValue) {
                return true;
            }
            RemoteLongPressHandler remoteLongPressHandler = vodViewHolder.remoteLongPressHandler;
            Intrinsics.checkNotNull(keyEvent2);
            return remoteLongPressHandler.handle(i, keyEvent2);
        }

        public final void bindProgress(VodListSummary item) {
            Intrinsics.checkNotNullParameter(item, "item");
            Integer numResolveProgressForStream = VodProgressLookupKt.resolveProgressForStream(this.this$0.getProgressMap(), item.getStreamId());
            if (numResolveProgressForStream != null && numResolveProgressForStream.intValue() >= 98) {
                this.binding.vodProgressBar.setVisibility(8);
                this.binding.vodWatchedBadge.setVisibility(0);
            } else {
                if (numResolveProgressForStream != null && numResolveProgressForStream.intValue() > 0) {
                    this.binding.vodProgressBar.setMax(100);
                    this.binding.vodProgressBar.setProgress(numResolveProgressForStream.intValue());
                    this.binding.vodProgressBar.setVisibility(0);
                    this.binding.vodWatchedBadge.setVisibility(8);
                    return;
                }
                this.binding.vodProgressBar.setVisibility(8);
                this.binding.vodWatchedBadge.setVisibility(8);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void updateItems$default(VodAdapter vodAdapter, List list, Function0 function0, int i, Object obj) {
        if ((i & 2) != 0) {
            function0 = null;
        }
        vodAdapter.updateItems(list, function0);
    }

    public final void updateItems(List<VodListSummary> newItems, final Function0<Unit> onCommit) {
        Intrinsics.checkNotNullParameter(newItems, "newItems");
        ArrayList arrayList = new ArrayList(newItems.size() + 1);
        Iterator<VodListSummary> it = newItems.iterator();
        while (it.hasNext()) {
            arrayList.add(new VodListItem.Content(it.next()));
        }
        if (this.onSeeAllClick != null && newItems.size() >= 60) {
            arrayList.add(VodListItem.SeeAll.INSTANCE);
        }
        submitList(arrayList, onCommit != null ? new Runnable() { // from class: com.gunes.tv.VodAdapter$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                onCommit.invoke();
            }
        } : null);
    }

    public final void addItems(List<VodListSummary> newItems) {
        Intrinsics.checkNotNullParameter(newItems, "newItems");
        if (newItems.isEmpty()) {
            return;
        }
        updateItems$default(this, CollectionsKt.plus((Collection) getItems(), (Iterable) newItems), null, 2, null);
    }

    public final void updateProgressMap(Map<String, Integer> newProgressMap) {
        Intrinsics.checkNotNullParameter(newProgressMap, "newProgressMap");
        if (Intrinsics.areEqual(this.progressMap, newProgressMap)) {
            return;
        }
        Map<String, Integer> map = this.progressMap;
        this.progressMap = newProgressMap;
        List<VodListItem> currentList = getCurrentList();
        Intrinsics.checkNotNullExpressionValue(currentList, "getCurrentList(...)");
        int i = 0;
        for (Object obj : currentList) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            VodListItem vodListItem = (VodListItem) obj;
            if (vodListItem instanceof VodListItem.Content) {
                VodListItem.Content content = (VodListItem.Content) vodListItem;
                if (!Intrinsics.areEqual(VodProgressLookupKt.resolveProgressForStream(map, content.getSummary().getStreamId()), VodProgressLookupKt.resolveProgressForStream(newProgressMap, content.getSummary().getStreamId()))) {
                    notifyItemChanged(i, PAYLOAD_PROGRESS);
                }
            }
            i = i2;
        }
    }

    public final int indexOfStreamId(String streamId) {
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        List<VodListItem> currentList = getCurrentList();
        Intrinsics.checkNotNullExpressionValue(currentList, "getCurrentList(...)");
        int i = 0;
        for (VodListItem vodListItem : currentList) {
            if ((vodListItem instanceof VodListItem.Content) && Intrinsics.areEqual(((VodListItem.Content) vodListItem).getSummary().getStreamId(), streamId)) {
                return i;
            }
            i++;
        }
        return -1;
    }

    public final List<VodListSummary> getItems() {
        List<VodListItem> currentList = getCurrentList();
        Intrinsics.checkNotNullExpressionValue(currentList, "getCurrentList(...)");
        ArrayList arrayList = new ArrayList();
        for (VodListItem vodListItem : currentList) {
            VodListItem.Content content = vodListItem instanceof VodListItem.Content ? (VodListItem.Content) vodListItem : null;
            VodListSummary summary = content != null ? content.getSummary() : null;
            if (summary != null) {
                arrayList.add(summary);
            }
        }
        return arrayList;
    }

    /* JADX INFO: compiled from: VodAdapter.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0007\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0007¢\u0006\u0004\b\u0003\u0010\u0004J\u0018\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00022\u0006\u0010\b\u001a\u00020\u0002H\u0016J\u0018\u0010\t\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00022\u0006\u0010\b\u001a\u00020\u0002H\u0016¨\u0006\n"}, d2 = {"Lcom/gunes/tv/VodAdapter$VodListItemDiffCallback;", "Landroidx/recyclerview/widget/DiffUtil$ItemCallback;", "Lcom/gunes/tv/VodListItem;", "<init>", "()V", "areItemsTheSame", "", "oldItem", "newItem", "areContentsTheSame", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class VodListItemDiffCallback extends DiffUtil.ItemCallback<VodListItem> {
        public static final int $stable = 8;

        @Override // androidx.recyclerview.widget.DiffUtil.ItemCallback
        public boolean areItemsTheSame(VodListItem oldItem, VodListItem newItem) {
            Intrinsics.checkNotNullParameter(oldItem, "oldItem");
            Intrinsics.checkNotNullParameter(newItem, "newItem");
            if ((oldItem instanceof VodListItem.Content) && (newItem instanceof VodListItem.Content)) {
                return Intrinsics.areEqual(((VodListItem.Content) oldItem).getSummary().getStreamId(), ((VodListItem.Content) newItem).getSummary().getStreamId());
            }
            return (oldItem instanceof VodListItem.SeeAll) && (newItem instanceof VodListItem.SeeAll);
        }

        @Override // androidx.recyclerview.widget.DiffUtil.ItemCallback
        public boolean areContentsTheSame(VodListItem oldItem, VodListItem newItem) {
            Intrinsics.checkNotNullParameter(oldItem, "oldItem");
            Intrinsics.checkNotNullParameter(newItem, "newItem");
            return Intrinsics.areEqual(oldItem, newItem);
        }
    }
}
