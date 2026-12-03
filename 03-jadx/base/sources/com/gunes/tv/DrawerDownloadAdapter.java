package com.gunes.tv;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.bumptech.glide.Glide;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: DrawerDownloadAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010!\n\u0002\u0010\u0000\n\u0002\b\u0007\b\u0007\u0018\u0000 )2\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0004)*+,Ba\u0012\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u0012\u0014\b\u0002\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u0012\u001a\b\u0002\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\u00060\n¢\u0006\u0004\b\r\u0010\u000eJ\u0006\u0010\u0013\u001a\u00020\u0014J\u0014\u0010\u0015\u001a\u00020\u00062\f\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00050\u0010J\u001a\u0010\u0017\u001a\u00020\u00062\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\f0\u0019J\u000e\u0010\u001a\u001a\u00020\u00062\u0006\u0010\u001b\u001a\u00020\u001cJ\u0010\u0010\u001d\u001a\u00020\u001c2\u0006\u0010\u001b\u001a\u00020\u001cH\u0016J\u0018\u0010\u001e\u001a\u00020\u00022\u0006\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u001cH\u0016J\u0018\u0010\"\u001a\u00020\u00062\u0006\u0010#\u001a\u00020\u00022\u0006\u0010\u001b\u001a\u00020\u001cH\u0016J&\u0010\"\u001a\u00020\u00062\u0006\u0010#\u001a\u00020\u00022\u0006\u0010\u001b\u001a\u00020\u001c2\f\u0010$\u001a\b\u0012\u0004\u0012\u00020&0%H\u0016J\u0010\u0010'\u001a\u00020\u00062\u0006\u0010#\u001a\u00020\u0002H\u0016J\b\u0010(\u001a\u00020\u001cH\u0016R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\u00060\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00110\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00050\u0010X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006-"}, d2 = {"Lcom/gunes/tv/DrawerDownloadAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "onItemClick", "Lkotlin/Function1;", "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;", "", "onDeleteClick", "onItemLongClick", "onCancelActiveClick", "Lkotlin/Function2;", "", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", "<init>", "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V", "activeRows", "", "Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;", "completedItems", "hasAnyItems", "", "submitList", "newList", "updateActiveDownloads", "stateMap", "", "removeAt", "position", "", "getItemViewType", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onBindViewHolder", "holder", "payloads", "", "", "onViewRecycled", "getItemCount", "Companion", "ActiveRow", "ActiveViewHolder", "CompletedViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DrawerDownloadAdapter extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
    private static final String PAYLOAD_ACTIVE_PROGRESS = "payload_active_progress";
    private static final int VIEW_TYPE_ACTIVE = 0;
    private static final int VIEW_TYPE_COMPLETED = 1;
    private List<ActiveRow> activeRows;
    private List<VideoDownloadManager.DownloadedMediaItem> completedItems;
    private final Function2<String, VideoDownloadManager.DownloadStatus, Unit> onCancelActiveClick;
    private final Function1<VideoDownloadManager.DownloadedMediaItem, Unit> onDeleteClick;
    private final Function1<VideoDownloadManager.DownloadedMediaItem, Unit> onItemClick;
    private final Function1<VideoDownloadManager.DownloadedMediaItem, Unit> onItemLongClick;
    public static final int $stable = 8;

    /* JADX WARN: Multi-variable type inference failed */
    public DrawerDownloadAdapter(Function1<? super VideoDownloadManager.DownloadedMediaItem, Unit> onItemClick, Function1<? super VideoDownloadManager.DownloadedMediaItem, Unit> onDeleteClick, Function1<? super VideoDownloadManager.DownloadedMediaItem, Unit> onItemLongClick, Function2<? super String, ? super VideoDownloadManager.DownloadStatus, Unit> onCancelActiveClick) {
        Intrinsics.checkNotNullParameter(onItemClick, "onItemClick");
        Intrinsics.checkNotNullParameter(onDeleteClick, "onDeleteClick");
        Intrinsics.checkNotNullParameter(onItemLongClick, "onItemLongClick");
        Intrinsics.checkNotNullParameter(onCancelActiveClick, "onCancelActiveClick");
        this.onItemClick = onItemClick;
        this.onDeleteClick = onDeleteClick;
        this.onItemLongClick = onItemLongClick;
        this.onCancelActiveClick = onCancelActiveClick;
        this.activeRows = CollectionsKt.emptyList();
        this.completedItems = CollectionsKt.emptyList();
    }

    public /* synthetic */ DrawerDownloadAdapter(Function1 function1, Function1 function2, Function1 function3, Function2 function4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(function1, function2, (i & 4) != 0 ? new Function1() { // from class: com.gunes.tv.DrawerDownloadAdapter$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return DrawerDownloadAdapter._init_$lambda$0((VideoDownloadManager.DownloadedMediaItem) obj);
            }
        } : function3, (i & 8) != 0 ? new Function2() { // from class: com.gunes.tv.DrawerDownloadAdapter$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return DrawerDownloadAdapter._init_$lambda$1((String) obj, (VideoDownloadManager.DownloadStatus) obj2);
            }
        } : function4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$0(VideoDownloadManager.DownloadedMediaItem it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$1(String str, VideoDownloadManager.DownloadStatus downloadStatus) {
        Intrinsics.checkNotNullParameter(str, "<unused var>");
        Intrinsics.checkNotNullParameter(downloadStatus, "<unused var>");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: DrawerDownloadAdapter.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", NotificationCompat.CATEGORY_STATUS, "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", "<init>", "(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)V", "getTitle", "()Ljava/lang/String;", "getStatus", "()Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class ActiveRow {
        private final VideoDownloadManager.DownloadStatus status;
        private final String title;

        public static /* synthetic */ ActiveRow copy$default(ActiveRow activeRow, String str, VideoDownloadManager.DownloadStatus downloadStatus, int i, Object obj) {
            if ((i & 1) != 0) {
                str = activeRow.title;
            }
            if ((i & 2) != 0) {
                downloadStatus = activeRow.status;
            }
            return activeRow.copy(str, downloadStatus);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final VideoDownloadManager.DownloadStatus getStatus() {
            return this.status;
        }

        public final ActiveRow copy(String title, VideoDownloadManager.DownloadStatus status) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(status, "status");
            return new ActiveRow(title, status);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ActiveRow)) {
                return false;
            }
            ActiveRow activeRow = (ActiveRow) other;
            return Intrinsics.areEqual(this.title, activeRow.title) && Intrinsics.areEqual(this.status, activeRow.status);
        }

        public int hashCode() {
            return (this.title.hashCode() * 31) + this.status.hashCode();
        }

        public String toString() {
            return "ActiveRow(title=" + this.title + ", status=" + this.status + ")";
        }

        public ActiveRow(String title, VideoDownloadManager.DownloadStatus status) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(status, "status");
            this.title = title;
            this.status = status;
        }

        public final String getTitle() {
            return this.title;
        }

        public final VideoDownloadManager.DownloadStatus getStatus() {
            return this.status;
        }
    }

    public final boolean hasAnyItems() {
        return (this.activeRows.isEmpty() && this.completedItems.isEmpty()) ? false : true;
    }

    public final void submitList(List<VideoDownloadManager.DownloadedMediaItem> newList) {
        Intrinsics.checkNotNullParameter(newList, "newList");
        this.completedItems = newList;
        notifyDataSetChanged();
    }

    public final void updateActiveDownloads(Map<String, ? extends VideoDownloadManager.DownloadStatus> stateMap) {
        boolean z;
        Intrinsics.checkNotNullParameter(stateMap, "stateMap");
        Set<Map.Entry<String, ? extends VideoDownloadManager.DownloadStatus>> setEntrySet = stateMap.entrySet();
        ArrayList arrayList = new ArrayList();
        for (Object obj : setEntrySet) {
            Map.Entry entry = (Map.Entry) obj;
            if ((entry.getValue() instanceof VideoDownloadManager.DownloadStatus.Downloading) || (entry.getValue() instanceof VideoDownloadManager.DownloadStatus.Connecting) || (entry.getValue() instanceof VideoDownloadManager.DownloadStatus.Failed)) {
                arrayList.add(obj);
            }
        }
        List<Map.Entry> listSortedWith = CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.DrawerDownloadAdapter$updateActiveDownloads$$inlined$sortedBy$1
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int i;
                VideoDownloadManager.DownloadStatus downloadStatus = (VideoDownloadManager.DownloadStatus) ((Map.Entry) t).getValue();
                int i2 = 1;
                if (downloadStatus instanceof VideoDownloadManager.DownloadStatus.Downloading) {
                    i = 0;
                } else {
                    i = downloadStatus instanceof VideoDownloadManager.DownloadStatus.Connecting ? 1 : 2;
                }
                Integer numValueOf = Integer.valueOf(i);
                VideoDownloadManager.DownloadStatus downloadStatus2 = (VideoDownloadManager.DownloadStatus) ((Map.Entry) t2).getValue();
                if (downloadStatus2 instanceof VideoDownloadManager.DownloadStatus.Downloading) {
                    i2 = 0;
                } else if (!(downloadStatus2 instanceof VideoDownloadManager.DownloadStatus.Connecting)) {
                    i2 = 2;
                }
                return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(i2));
            }
        });
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith, 10));
        for (Map.Entry entry2 : listSortedWith) {
            arrayList2.add(new ActiveRow((String) entry2.getKey(), (VideoDownloadManager.DownloadStatus) entry2.getValue()));
        }
        ArrayList arrayList3 = arrayList2;
        if (this.activeRows.size() == arrayList3.size()) {
            Iterable indices = CollectionsKt.getIndices(this.activeRows);
            if (!(indices instanceof Collection) || !((Collection) indices).isEmpty()) {
                Iterator it = indices.iterator();
                while (true) {
                    if (it.hasNext()) {
                        int iNextInt = ((IntIterator) it).nextInt();
                        if (!Intrinsics.areEqual(this.activeRows.get(iNextInt).getTitle(), ((ActiveRow) arrayList3.get(iNextInt)).getTitle())) {
                            z = false;
                        }
                    }
                }
            }
            z = true;
        } else {
            z = false;
        }
        this.activeRows = arrayList3;
        if (z) {
            int size = arrayList3.size();
            for (int i = 0; i < size; i++) {
                notifyItemChanged(i, PAYLOAD_ACTIVE_PROGRESS);
            }
            return;
        }
        notifyDataSetChanged();
    }

    public final void removeAt(int position) {
        int size = position - this.activeRows.size();
        if (size < 0 || size >= this.completedItems.size()) {
            return;
        }
        List<VideoDownloadManager.DownloadedMediaItem> mutableList = CollectionsKt.toMutableList((Collection) this.completedItems);
        mutableList.remove(size);
        this.completedItems = mutableList;
        notifyItemRemoved(position);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemViewType(int position) {
        return position < this.activeRows.size() ? 0 : 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(parent.getContext());
        if (viewType == 0) {
            View viewInflate = layoutInflaterFrom.inflate(R.layout.item_drawer_download_active, parent, false);
            Intrinsics.checkNotNullExpressionValue(viewInflate, "inflate(...)");
            return new ActiveViewHolder(this, viewInflate);
        }
        View viewInflate2 = layoutInflaterFrom.inflate(R.layout.item_drawer_download, parent, false);
        Intrinsics.checkNotNullExpressionValue(viewInflate2, "inflate(...)");
        return new CompletedViewHolder(this, viewInflate2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(RecyclerView.ViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        if (holder instanceof ActiveViewHolder) {
            ((ActiveViewHolder) holder).bind(this.activeRows.get(position));
        } else if (holder instanceof CompletedViewHolder) {
            ((CompletedViewHolder) holder).bind(this.completedItems.get(position - this.activeRows.size()));
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(RecyclerView.ViewHolder holder, int position, List<Object> payloads) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        Intrinsics.checkNotNullParameter(payloads, "payloads");
        if ((holder instanceof ActiveViewHolder) && payloads.contains(PAYLOAD_ACTIVE_PROGRESS) && position < this.activeRows.size()) {
            ((ActiveViewHolder) holder).bindProgressOnly(this.activeRows.get(position));
        } else {
            super.onBindViewHolder(holder, position, payloads);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(RecyclerView.ViewHolder holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        if (holder instanceof CompletedViewHolder) {
            ((CompletedViewHolder) holder).getRemoteLongPressHandler().cancel();
        }
        super.onViewRecycled(holder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.activeRows.size() + this.completedItems.size();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: DrawerDownloadAdapter.kt */
    @Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0082\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010\u0013\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/DrawerDownloadAdapter$ActiveViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/DrawerDownloadAdapter;Landroid/view/View;)V", "icon", "Landroid/widget/ImageView;", "titleView", "Landroid/widget/TextView;", "statusView", "progressBar", "Landroid/widget/ProgressBar;", "btnCancel", "Landroid/widget/ImageButton;", "bind", "", "row", "Lcom/gunes/tv/DrawerDownloadAdapter$ActiveRow;", "bindProgressOnly", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    final class ActiveViewHolder extends RecyclerView.ViewHolder {
        private final ImageButton btnCancel;
        private final ImageView icon;
        private final ProgressBar progressBar;
        private final TextView statusView;
        final /* synthetic */ DrawerDownloadAdapter this$0;
        private final TextView titleView;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ActiveViewHolder(DrawerDownloadAdapter drawerDownloadAdapter, View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
            this.this$0 = drawerDownloadAdapter;
            View viewFindViewById = itemView.findViewById(R.id.iv_drawer_active_icon);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            this.icon = (ImageView) viewFindViewById;
            View viewFindViewById2 = itemView.findViewById(R.id.tv_drawer_active_title);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
            this.titleView = (TextView) viewFindViewById2;
            View viewFindViewById3 = itemView.findViewById(R.id.tv_drawer_active_status);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
            this.statusView = (TextView) viewFindViewById3;
            View viewFindViewById4 = itemView.findViewById(R.id.pb_drawer_active_progress);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
            this.progressBar = (ProgressBar) viewFindViewById4;
            View viewFindViewById5 = itemView.findViewById(R.id.btn_drawer_active_cancel);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
            this.btnCancel = (ImageButton) viewFindViewById5;
        }

        public final void bind(final ActiveRow row) {
            Intrinsics.checkNotNullParameter(row, "row");
            this.titleView.setText(row.getTitle());
            bindProgressOnly(row);
            View view = this.itemView;
            final DrawerDownloadAdapter drawerDownloadAdapter = this.this$0;
            view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.DrawerDownloadAdapter$ActiveViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    DrawerDownloadAdapter.ActiveViewHolder.bind$lambda$0(drawerDownloadAdapter, row, view2);
                }
            });
            ImageButton imageButton = this.btnCancel;
            final DrawerDownloadAdapter drawerDownloadAdapter2 = this.this$0;
            imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.DrawerDownloadAdapter$ActiveViewHolder$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    DrawerDownloadAdapter.ActiveViewHolder.bind$lambda$1(drawerDownloadAdapter2, row, view2);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$0(DrawerDownloadAdapter drawerDownloadAdapter, ActiveRow activeRow, View view) {
            drawerDownloadAdapter.onCancelActiveClick.invoke(activeRow.getTitle(), activeRow.getStatus());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$1(DrawerDownloadAdapter drawerDownloadAdapter, ActiveRow activeRow, View view) {
            drawerDownloadAdapter.onCancelActiveClick.invoke(activeRow.getTitle(), activeRow.getStatus());
        }

        public final void bindProgressOnly(final ActiveRow row) {
            Intrinsics.checkNotNullParameter(row, "row");
            AppColors appColors = AppColors.INSTANCE;
            Context context = this.itemView.getContext();
            Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
            int iAccent = appColors.accent(context);
            VideoDownloadManager.DownloadStatus status = row.getStatus();
            if (status instanceof VideoDownloadManager.DownloadStatus.Connecting) {
                this.icon.setImageResource(R.drawable.ic_file_download);
                this.icon.setImageTintList(ColorStateList.valueOf(iAccent));
                this.statusView.setTextColor(iAccent);
                this.statusView.setText("Bağlanılıyor...");
                this.progressBar.setVisibility(0);
                this.progressBar.setIndeterminate(true);
                this.progressBar.setProgressTintList(ColorStateList.valueOf(iAccent));
                this.progressBar.setIndeterminateTintList(ColorStateList.valueOf(iAccent));
            } else if (status instanceof VideoDownloadManager.DownloadStatus.Downloading) {
                this.icon.setImageResource(R.drawable.ic_file_download);
                this.icon.setImageTintList(ColorStateList.valueOf(iAccent));
                this.statusView.setTextColor(iAccent);
                VideoDownloadManager.DownloadStatus.Downloading downloading = (VideoDownloadManager.DownloadStatus.Downloading) status;
                String speedText = downloading.getSpeedText();
                String str = null;
                if (StringsKt.isBlank(speedText)) {
                    speedText = null;
                }
                if (speedText != null) {
                    str = " · " + speedText;
                }
                if (str == null) {
                    str = "";
                }
                this.statusView.setText("%" + downloading.getPercent() + str);
                this.progressBar.setVisibility(0);
                this.progressBar.setIndeterminate(downloading.getPercent() <= 0);
                this.progressBar.setProgress(RangesKt.coerceIn(downloading.getPercent(), 0, 100));
                this.progressBar.setProgressTintList(ColorStateList.valueOf(iAccent));
            } else if (status instanceof VideoDownloadManager.DownloadStatus.Failed) {
                int color = Color.parseColor("#FF6B6B");
                this.icon.setImageResource(R.drawable.ic_close);
                this.icon.setImageTintList(ColorStateList.valueOf(color));
                this.statusView.setTextColor(color);
                this.statusView.setText("Başarısız: " + ((VideoDownloadManager.DownloadStatus.Failed) status).getError());
                this.progressBar.setVisibility(8);
            } else {
                this.progressBar.setVisibility(8);
            }
            View view = this.itemView;
            final DrawerDownloadAdapter drawerDownloadAdapter = this.this$0;
            view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.DrawerDownloadAdapter$ActiveViewHolder$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    DrawerDownloadAdapter.ActiveViewHolder.bindProgressOnly$lambda$2(drawerDownloadAdapter, row, view2);
                }
            });
            ImageButton imageButton = this.btnCancel;
            final DrawerDownloadAdapter drawerDownloadAdapter2 = this.this$0;
            imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.DrawerDownloadAdapter$ActiveViewHolder$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    DrawerDownloadAdapter.ActiveViewHolder.bindProgressOnly$lambda$3(drawerDownloadAdapter2, row, view2);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bindProgressOnly$lambda$2(DrawerDownloadAdapter drawerDownloadAdapter, ActiveRow activeRow, View view) {
            drawerDownloadAdapter.onCancelActiveClick.invoke(activeRow.getTitle(), activeRow.getStatus());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bindProgressOnly$lambda$3(DrawerDownloadAdapter drawerDownloadAdapter, ActiveRow activeRow, View view) {
            drawerDownloadAdapter.onCancelActiveClick.invoke(activeRow.getTitle(), activeRow.getStatus());
        }
    }

    /* JADX INFO: compiled from: DrawerDownloadAdapter.kt */
    @Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\u00020\u0011X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/DrawerDownloadAdapter$CompletedViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/DrawerDownloadAdapter;Landroid/view/View;)V", "poster", "Landroid/widget/ImageView;", "playIcon", "name", "Landroid/widget/TextView;", "subTitle", "sizeBadge", "qualityBadge", "btnDelete", "Landroid/widget/ImageButton;", "remoteLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "getRemoteLongPressHandler$app_release", "()Lcom/gunes/tv/RemoteLongPressHandler;", "bind", "", "item", "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class CompletedViewHolder extends RecyclerView.ViewHolder {
        private final ImageButton btnDelete;
        private final TextView name;
        private final ImageView playIcon;
        private final ImageView poster;
        private final TextView qualityBadge;
        private final RemoteLongPressHandler remoteLongPressHandler;
        private final TextView sizeBadge;
        private final TextView subTitle;
        final /* synthetic */ DrawerDownloadAdapter this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public CompletedViewHolder(DrawerDownloadAdapter drawerDownloadAdapter, View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
            this.this$0 = drawerDownloadAdapter;
            View viewFindViewById = itemView.findViewById(R.id.iv_drawer_download_poster);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            this.poster = (ImageView) viewFindViewById;
            View viewFindViewById2 = itemView.findViewById(R.id.iv_drawer_download_icon);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
            this.playIcon = (ImageView) viewFindViewById2;
            View viewFindViewById3 = itemView.findViewById(R.id.tv_drawer_download_name);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
            this.name = (TextView) viewFindViewById3;
            View viewFindViewById4 = itemView.findViewById(R.id.tv_drawer_download_subtitle);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
            this.subTitle = (TextView) viewFindViewById4;
            View viewFindViewById5 = itemView.findViewById(R.id.tv_drawer_download_size);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
            this.sizeBadge = (TextView) viewFindViewById5;
            View viewFindViewById6 = itemView.findViewById(R.id.tv_drawer_download_quality);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById6, "findViewById(...)");
            this.qualityBadge = (TextView) viewFindViewById6;
            View viewFindViewById7 = itemView.findViewById(R.id.btn_drawer_download_delete);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById7, "findViewById(...)");
            this.btnDelete = (ImageButton) viewFindViewById7;
            this.remoteLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler$default(itemView, null, null, 3, null);
        }

        /* JADX INFO: renamed from: getRemoteLongPressHandler$app_release, reason: from getter */
        public final RemoteLongPressHandler getRemoteLongPressHandler() {
            return this.remoteLongPressHandler;
        }

        public final void bind(final VideoDownloadManager.DownloadedMediaItem item) {
            Intrinsics.checkNotNullParameter(item, "item");
            this.remoteLongPressHandler.cancel();
            this.name.setText(item.getDisplayTitle());
            String subTitle = item.getSubTitle();
            if (subTitle != null && !StringsKt.isBlank(subTitle)) {
                this.subTitle.setText(item.getSubTitle());
                this.subTitle.setVisibility(0);
            } else {
                this.subTitle.setVisibility(8);
            }
            this.sizeBadge.setText(item.getFileSizeFormatted());
            TextView textView = this.qualityBadge;
            String quality = item.getQuality();
            if (quality == null) {
                quality = "HD";
            }
            textView.setText(quality);
            String posterUrl = item.getPosterUrl();
            if (posterUrl != null && !StringsKt.isBlank(posterUrl)) {
                this.playIcon.setVisibility(8);
                Intrinsics.checkNotNull(Glide.with(this.itemView.getContext()).load(item.getPosterUrl()).placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo).into(this.poster));
            } else {
                this.poster.setImageResource(R.drawable.bg_zap_banner);
                this.playIcon.setVisibility(0);
            }
            View view = this.itemView;
            final DrawerDownloadAdapter drawerDownloadAdapter = this.this$0;
            view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    DrawerDownloadAdapter.CompletedViewHolder.bind$lambda$0(drawerDownloadAdapter, item, view2);
                }
            });
            ImageButton imageButton = this.btnDelete;
            final DrawerDownloadAdapter drawerDownloadAdapter2 = this.this$0;
            imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    DrawerDownloadAdapter.CompletedViewHolder.bind$lambda$1(drawerDownloadAdapter2, item, view2);
                }
            });
            View itemView = this.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView, "itemView");
            final DrawerDownloadAdapter drawerDownloadAdapter3 = this.this$0;
            RemoteLongPressHandlerKt.setConsistentLongClickListener(itemView, new Function1() { // from class: com.gunes.tv.DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(DrawerDownloadAdapter.CompletedViewHolder.bind$lambda$2(drawerDownloadAdapter3, item, (View) obj));
                }
            });
            this.itemView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.DrawerDownloadAdapter$CompletedViewHolder$$ExternalSyntheticLambda3
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return DrawerDownloadAdapter.CompletedViewHolder.bind$lambda$3(this.f$0, view2, i, keyEvent);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$0(DrawerDownloadAdapter drawerDownloadAdapter, VideoDownloadManager.DownloadedMediaItem downloadedMediaItem, View view) {
            drawerDownloadAdapter.onItemClick.invoke(downloadedMediaItem);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$1(DrawerDownloadAdapter drawerDownloadAdapter, VideoDownloadManager.DownloadedMediaItem downloadedMediaItem, View view) {
            drawerDownloadAdapter.onDeleteClick.invoke(downloadedMediaItem);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$2(DrawerDownloadAdapter drawerDownloadAdapter, VideoDownloadManager.DownloadedMediaItem downloadedMediaItem, View it) {
            Intrinsics.checkNotNullParameter(it, "it");
            drawerDownloadAdapter.onItemLongClick.invoke(downloadedMediaItem);
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$3(CompletedViewHolder completedViewHolder, View view, int i, KeyEvent keyEvent) {
            RemoteLongPressHandler remoteLongPressHandler = completedViewHolder.remoteLongPressHandler;
            Intrinsics.checkNotNull(keyEvent);
            return remoteLongPressHandler.handle(i, keyEvent);
        }
    }
}
