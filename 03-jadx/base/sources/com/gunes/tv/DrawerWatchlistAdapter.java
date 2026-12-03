package com.gunes.tv;

import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.BaseRequestOptions;
import com.bumptech.glide.request.RequestOptions;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DrawerWatchlistAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0007\b\u0007\u0018\u00002\f\u0012\b\u0012\u00060\u0002R\u00020\u00000\u0001:\u0001\u0018B1\u0012\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u0012\u0014\b\u0002\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004¢\u0006\u0004\b\b\u0010\tJ\u0014\u0010\f\u001a\u00020\u00062\f\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00050\u000bJ\u001c\u0010\u000e\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0016J\u001c\u0010\u0013\u001a\u00020\u00062\n\u0010\u0014\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u0015\u001a\u00020\u0012H\u0016J\u0014\u0010\u0016\u001a\u00020\u00062\n\u0010\u0014\u001a\u00060\u0002R\u00020\u0000H\u0016J\b\u0010\u0017\u001a\u00020\u0012H\u0016R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u00050\u000bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/DrawerWatchlistAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;", "onItemClick", "Lkotlin/Function1;", "Lcom/gunes/tv/WatchlistItem;", "", "onItemLongClick", "<init>", "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", FirebaseAnalytics.Param.ITEMS, "", "submitList", "newList", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "holder", "position", "onViewRecycled", "getItemCount", "ViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DrawerWatchlistAdapter extends RecyclerView.Adapter<ViewHolder> {
    public static final int $stable = 8;
    private List<WatchlistItem> items;
    private final Function1<WatchlistItem, Unit> onItemClick;
    private final Function1<WatchlistItem, Unit> onItemLongClick;

    /* JADX WARN: Multi-variable type inference failed */
    public DrawerWatchlistAdapter(Function1<? super WatchlistItem, Unit> onItemClick, Function1<? super WatchlistItem, Unit> onItemLongClick) {
        Intrinsics.checkNotNullParameter(onItemClick, "onItemClick");
        Intrinsics.checkNotNullParameter(onItemLongClick, "onItemLongClick");
        this.onItemClick = onItemClick;
        this.onItemLongClick = onItemLongClick;
        this.items = CollectionsKt.emptyList();
    }

    public /* synthetic */ DrawerWatchlistAdapter(Function1 function1, Function1 function2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(function1, (i & 2) != 0 ? new Function1() { // from class: com.gunes.tv.DrawerWatchlistAdapter$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return DrawerWatchlistAdapter._init_$lambda$0((WatchlistItem) obj);
            }
        } : function2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$0(WatchlistItem it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Unit.INSTANCE;
    }

    public final void submitList(List<WatchlistItem> newList) {
        Intrinsics.checkNotNullParameter(newList, "newList");
        this.items = newList;
        notifyDataSetChanged();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_drawer_watchlist, parent, false);
        Intrinsics.checkNotNull(viewInflate);
        return new ViewHolder(this, viewInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.bind(this.items.get(position));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(ViewHolder holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.getRemoteLongPressHandler().cancel();
        super.onViewRecycled(holder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.items.size();
    }

    /* JADX INFO: compiled from: DrawerWatchlistAdapter.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u00020\fX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000e¨\u0006\u0013"}, d2 = {"Lcom/gunes/tv/DrawerWatchlistAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/DrawerWatchlistAdapter;Landroid/view/View;)V", "poster", "Landroid/widget/ImageView;", "name", "Landroid/widget/TextView;", "typeBadge", "remoteLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "getRemoteLongPressHandler$app_release", "()Lcom/gunes/tv/RemoteLongPressHandler;", "bind", "", "item", "Lcom/gunes/tv/WatchlistItem;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class ViewHolder extends RecyclerView.ViewHolder {
        private final TextView name;
        private final ImageView poster;
        private final RemoteLongPressHandler remoteLongPressHandler;
        final /* synthetic */ DrawerWatchlistAdapter this$0;
        private final TextView typeBadge;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(DrawerWatchlistAdapter drawerWatchlistAdapter, View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
            this.this$0 = drawerWatchlistAdapter;
            View viewFindViewById = itemView.findViewById(R.id.iv_drawer_watchlist_poster);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            this.poster = (ImageView) viewFindViewById;
            View viewFindViewById2 = itemView.findViewById(R.id.tv_drawer_watchlist_name);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
            this.name = (TextView) viewFindViewById2;
            View viewFindViewById3 = itemView.findViewById(R.id.tv_drawer_watchlist_type);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
            this.typeBadge = (TextView) viewFindViewById3;
            this.remoteLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler$default(itemView, null, null, 3, null);
        }

        /* JADX INFO: renamed from: getRemoteLongPressHandler$app_release, reason: from getter */
        public final RemoteLongPressHandler getRemoteLongPressHandler() {
            return this.remoteLongPressHandler;
        }

        public final void bind(final WatchlistItem item) {
            Intrinsics.checkNotNullParameter(item, "item");
            this.remoteLongPressHandler.cancel();
            this.name.setText(item.getName());
            this.typeBadge.setText(Intrinsics.areEqual(item.getType(), "movie") ? "Film" : "Dizi");
            RequestOptions requestOptionsError = new RequestOptions().placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo);
            Intrinsics.checkNotNullExpressionValue(requestOptionsError, "error(...)");
            Glide.with(this.itemView.getContext()).load(item.getPosterUrl()).apply((BaseRequestOptions<?>) requestOptionsError).into(this.poster);
            View view = this.itemView;
            final DrawerWatchlistAdapter drawerWatchlistAdapter = this.this$0;
            view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.DrawerWatchlistAdapter$ViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    DrawerWatchlistAdapter.ViewHolder.bind$lambda$0(drawerWatchlistAdapter, item, view2);
                }
            });
            View itemView = this.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView, "itemView");
            final DrawerWatchlistAdapter drawerWatchlistAdapter2 = this.this$0;
            RemoteLongPressHandlerKt.setConsistentLongClickListener(itemView, new Function1() { // from class: com.gunes.tv.DrawerWatchlistAdapter$ViewHolder$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(DrawerWatchlistAdapter.ViewHolder.bind$lambda$1(drawerWatchlistAdapter2, item, (View) obj));
                }
            });
            this.itemView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.DrawerWatchlistAdapter$ViewHolder$$ExternalSyntheticLambda2
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return DrawerWatchlistAdapter.ViewHolder.bind$lambda$2(this.f$0, view2, i, keyEvent);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$0(DrawerWatchlistAdapter drawerWatchlistAdapter, WatchlistItem watchlistItem, View view) {
            drawerWatchlistAdapter.onItemClick.invoke(watchlistItem);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$1(DrawerWatchlistAdapter drawerWatchlistAdapter, WatchlistItem watchlistItem, View it) {
            Intrinsics.checkNotNullParameter(it, "it");
            drawerWatchlistAdapter.onItemLongClick.invoke(watchlistItem);
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$2(ViewHolder viewHolder, View view, int i, KeyEvent keyEvent) {
            RemoteLongPressHandler remoteLongPressHandler = viewHolder.remoteLongPressHandler;
            Intrinsics.checkNotNull(keyEvent);
            return remoteLongPressHandler.handle(i, keyEvent);
        }
    }
}
