package com.gunes.tv;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.BaseRequestOptions;
import com.bumptech.glide.request.RequestOptions;
import com.google.android.material.card.MaterialCardView;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DrawerFavoriteAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\b\u0005\n\u0002\u0010!\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0013\n\u0002\u0018\u0002\n\u0002\b\b\b\u0007\u0018\u00002\f\u0012\b\u0012\u00060\u0002R\u00020\u00000\u0001:\u00010Bo\u0012\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u0012\u001a\b\u0002\u0010\u0007\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00060\b\u0012\u001a\b\u0002\u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00060\b\u0012\u001a\b\u0002\u0010\f\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\r\u0012\u0004\u0012\u00020\u00060\u0004¢\u0006\u0004\b\u000e\u0010\u000fJ\u0014\u0010\u001e\u001a\u00020\u00062\f\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u00050\rJ\f\u0010 \u001a\b\u0012\u0004\u0012\u00020\u00050\rJ\u000e\u0010!\u001a\u00020\u00062\u0006\u0010\"\u001a\u00020\u000bJ\u0016\u0010#\u001a\u00020\u00062\u0006\u0010$\u001a\u00020\u000b2\u0006\u0010%\u001a\u00020\u000bJ\u0006\u0010&\u001a\u00020\u0006J\u001c\u0010'\u001a\u00060\u0002R\u00020\u00002\u0006\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020\u000bH\u0016J\u001c\u0010+\u001a\u00020\u00062\n\u0010,\u001a\u00060\u0002R\u00020\u00002\u0006\u0010-\u001a\u00020\u000bH\u0016J\u0014\u0010.\u001a\u00020\u00062\n\u0010,\u001a\u00060\u0002R\u00020\u0000H\u0016J\b\u0010/\u001a\u00020\u000bH\u0016R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\u0007\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00060\bX\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00060\bX\u0082\u0004¢\u0006\u0002\n\u0000R#\u0010\f\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\r\u0012\u0004\u0012\u00020\u00060\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00050\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R$\u0010\u0017\u001a\u00020\t2\u0006\u0010\u0016\u001a\u00020\t@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0017\u0010\u0018\"\u0004\b\u0019\u0010\u001aR\u001e\u0010\u001b\u001a\u00020\u000b2\u0006\u0010\u0016\u001a\u00020\u000b@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001d¨\u00061"}, d2 = {"Lcom/gunes/tv/DrawerFavoriteAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;", "onChannelClick", "Lkotlin/Function1;", "Lcom/gunes/tv/Channel;", "", "onFavoriteToggle", "Lkotlin/Function2;", "", "onLongClick", "", "onOrderChanged", "", "<init>", "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V", "getOnOrderChanged", "()Lkotlin/jvm/functions/Function1;", "channels", "", "suppressNextClickChannelId", "", "value", "isEditMode", "()Z", "setEditMode", "(Z)V", "grabbedPosition", "getGrabbedPosition", "()I", "submitList", "newList", "getChannels", "removeAt", "pos", "onItemMoved", "from", TypedValues.TransitionType.S_TO, "onDragComplete", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onBindViewHolder", "holder", "position", "onViewRecycled", "getItemCount", "ViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DrawerFavoriteAdapter extends RecyclerView.Adapter<ViewHolder> {
    public static final int $stable = 8;
    private final List<Channel> channels;
    private int grabbedPosition;
    private boolean isEditMode;
    private final Function1<Channel, Unit> onChannelClick;
    private final Function2<Channel, Boolean, Unit> onFavoriteToggle;
    private final Function2<Channel, Integer, Unit> onLongClick;
    private final Function1<List<Channel>, Unit> onOrderChanged;
    private String suppressNextClickChannelId;

    /* JADX WARN: Multi-variable type inference failed */
    public DrawerFavoriteAdapter(Function1<? super Channel, Unit> onChannelClick, Function2<? super Channel, ? super Boolean, Unit> onFavoriteToggle, Function2<? super Channel, ? super Integer, Unit> onLongClick, Function1<? super List<Channel>, Unit> onOrderChanged) {
        Intrinsics.checkNotNullParameter(onChannelClick, "onChannelClick");
        Intrinsics.checkNotNullParameter(onFavoriteToggle, "onFavoriteToggle");
        Intrinsics.checkNotNullParameter(onLongClick, "onLongClick");
        Intrinsics.checkNotNullParameter(onOrderChanged, "onOrderChanged");
        this.onChannelClick = onChannelClick;
        this.onFavoriteToggle = onFavoriteToggle;
        this.onLongClick = onLongClick;
        this.onOrderChanged = onOrderChanged;
        this.channels = new ArrayList();
        this.grabbedPosition = -1;
    }

    public /* synthetic */ DrawerFavoriteAdapter(Function1 function1, Function2 function2, Function2 function3, Function1 function4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(function1, (i & 2) != 0 ? new Function2() { // from class: com.gunes.tv.DrawerFavoriteAdapter$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return DrawerFavoriteAdapter._init_$lambda$0((Channel) obj, ((Boolean) obj2).booleanValue());
            }
        } : function2, (i & 4) != 0 ? new Function2() { // from class: com.gunes.tv.DrawerFavoriteAdapter$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return DrawerFavoriteAdapter._init_$lambda$1((Channel) obj, ((Integer) obj2).intValue());
            }
        } : function3, (i & 8) != 0 ? new Function1() { // from class: com.gunes.tv.DrawerFavoriteAdapter$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return DrawerFavoriteAdapter._init_$lambda$2((List) obj);
            }
        } : function4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$0(Channel channel, boolean z) {
        Intrinsics.checkNotNullParameter(channel, "<unused var>");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$1(Channel channel, int i) {
        Intrinsics.checkNotNullParameter(channel, "<unused var>");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$2(List it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Unit.INSTANCE;
    }

    public final Function1<List<Channel>, Unit> getOnOrderChanged() {
        return this.onOrderChanged;
    }

    /* JADX INFO: renamed from: isEditMode, reason: from getter */
    public final boolean getIsEditMode() {
        return this.isEditMode;
    }

    public final void setEditMode(boolean z) {
        this.isEditMode = z;
        if (!z) {
            this.grabbedPosition = -1;
        }
        notifyDataSetChanged();
    }

    public final int getGrabbedPosition() {
        return this.grabbedPosition;
    }

    public final void submitList(List<Channel> newList) {
        Intrinsics.checkNotNullParameter(newList, "newList");
        this.channels.clear();
        this.channels.addAll(newList);
        notifyDataSetChanged();
    }

    public final List<Channel> getChannels() {
        return CollectionsKt.toList(this.channels);
    }

    public final void removeAt(int pos) {
        if (pos < 0 || pos >= this.channels.size()) {
            return;
        }
        this.channels.remove(pos);
        notifyItemRemoved(pos);
    }

    public final void onItemMoved(int from, int to) {
        if (from < 0 || from >= this.channels.size() || to < 0 || to >= this.channels.size()) {
            return;
        }
        this.channels.add(to, this.channels.remove(from));
        notifyItemMoved(from, to);
    }

    public final void onDragComplete() {
        this.onOrderChanged.invoke(CollectionsKt.toList(this.channels));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_channel_card, parent, false);
        Intrinsics.checkNotNull(viewInflate);
        return new ViewHolder(this, viewInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.bind(this.channels.get(position));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(ViewHolder holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.getRemoteLongPressHandler().cancel();
        super.onViewRecycled(holder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.channels.size();
    }

    /* JADX INFO: compiled from: DrawerFavoriteAdapter.kt */
    @Metadata(d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0018\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001bH\u0002J\u000e\u0010\u001c\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019J\u0010\u0010\u001d\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\b\u0010\u001e\u001a\u00020\u0017H\u0002J\u0010\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u001bH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\u00020\rX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0014\u0010\u0010\u001a\u00020\u0011X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\""}, d2 = {"Lcom/gunes/tv/DrawerFavoriteAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/DrawerFavoriteAdapter;Landroid/view/View;)V", TvContractCompat.Channels.Logo.CONTENT_DIRECTORY, "Landroid/widget/ImageView;", "name", "Landroid/widget/TextView;", "actionIcon", "epgText", "card", "Lcom/google/android/material/card/MaterialCardView;", "getCard$app_release", "()Lcom/google/android/material/card/MaterialCardView;", "remoteLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "getRemoteLongPressHandler$app_release", "()Lcom/gunes/tv/RemoteLongPressHandler;", "lastLongClickMs", "", "fireLongClick", "", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "pos", "", "bind", "bindNormalMode", "bindEditMode", "isDpad", "", "keyCode", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class ViewHolder extends RecyclerView.ViewHolder {
        private final ImageView actionIcon;
        private final MaterialCardView card;
        private final TextView epgText;
        private long lastLongClickMs;
        private final ImageView logo;
        private final TextView name;
        private final RemoteLongPressHandler remoteLongPressHandler;
        final /* synthetic */ DrawerFavoriteAdapter this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(DrawerFavoriteAdapter drawerFavoriteAdapter, View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
            this.this$0 = drawerFavoriteAdapter;
            View viewFindViewById = itemView.findViewById(R.id.channel_logo);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            this.logo = (ImageView) viewFindViewById;
            View viewFindViewById2 = itemView.findViewById(R.id.channel_name);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
            this.name = (TextView) viewFindViewById2;
            View viewFindViewById3 = itemView.findViewById(R.id.favorite_icon);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
            this.actionIcon = (ImageView) viewFindViewById3;
            View viewFindViewById4 = itemView.findViewById(R.id.tv_epg_current);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
            this.epgText = (TextView) viewFindViewById4;
            View viewFindViewById5 = itemView.findViewById(R.id.channel_card);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
            this.card = (MaterialCardView) viewFindViewById5;
            this.remoteLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler$default(itemView, RemoteLongPressHandler.INSTANCE.getCENTER_KEYS(), null, 2, null);
        }

        /* JADX INFO: renamed from: getCard$app_release, reason: from getter */
        public final MaterialCardView getCard() {
            return this.card;
        }

        /* JADX INFO: renamed from: getRemoteLongPressHandler$app_release, reason: from getter */
        public final RemoteLongPressHandler getRemoteLongPressHandler() {
            return this.remoteLongPressHandler;
        }

        private final void fireLongClick(final Channel channel, int pos) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (jCurrentTimeMillis - this.lastLongClickMs < 500) {
                return;
            }
            this.lastLongClickMs = jCurrentTimeMillis;
            this.this$0.suppressNextClickChannelId = channel.getId();
            View view = this.itemView;
            final DrawerFavoriteAdapter drawerFavoriteAdapter = this.this$0;
            view.postDelayed(new Runnable() { // from class: com.gunes.tv.DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    DrawerFavoriteAdapter.ViewHolder.fireLongClick$lambda$0(drawerFavoriteAdapter, channel);
                }
            }, 350L);
            this.this$0.onLongClick.invoke(channel, Integer.valueOf(pos));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void fireLongClick$lambda$0(DrawerFavoriteAdapter drawerFavoriteAdapter, Channel channel) {
            if (Intrinsics.areEqual(drawerFavoriteAdapter.suppressNextClickChannelId, channel.getId())) {
                drawerFavoriteAdapter.suppressNextClickChannelId = null;
            }
        }

        public final void bind(Channel channel) {
            Intrinsics.checkNotNullParameter(channel, "channel");
            this.remoteLongPressHandler.cancel();
            this.name.setText(channel.getName());
            this.epgText.setVisibility(8);
            Glide.with(this.itemView.getContext()).load(channel.getLogo()).apply((BaseRequestOptions<?>) new RequestOptions().placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo)).into(this.logo);
            if (this.this$0.getIsEditMode()) {
                bindEditMode();
            } else {
                bindNormalMode(channel);
            }
        }

        private final void bindNormalMode(final Channel channel) {
            this.actionIcon.setImageResource(R.drawable.ic_heart_filled);
            this.actionIcon.clearColorFilter();
            ImageView imageView = this.actionIcon;
            final DrawerFavoriteAdapter drawerFavoriteAdapter = this.this$0;
            imageView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    DrawerFavoriteAdapter.ViewHolder.bindNormalMode$lambda$0(this.f$0, drawerFavoriteAdapter, channel, view);
                }
            });
            this.card.setStrokeWidth(0);
            this.itemView.setScaleX(1.0f);
            this.itemView.setScaleY(1.0f);
            View view = this.itemView;
            final DrawerFavoriteAdapter drawerFavoriteAdapter2 = this.this$0;
            view.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    DrawerFavoriteAdapter.ViewHolder.bindNormalMode$lambda$1(drawerFavoriteAdapter2, channel, view2);
                }
            });
            View itemView = this.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView, "itemView");
            RemoteLongPressHandlerKt.setConsistentLongClickListener(itemView, new Function1() { // from class: com.gunes.tv.DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(DrawerFavoriteAdapter.ViewHolder.bindNormalMode$lambda$2(this.f$0, channel, (View) obj));
                }
            });
            this.itemView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda3
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return DrawerFavoriteAdapter.ViewHolder.bindNormalMode$lambda$3(this.f$0, view2, i, keyEvent);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bindNormalMode$lambda$0(ViewHolder viewHolder, DrawerFavoriteAdapter drawerFavoriteAdapter, Channel channel, View view) {
            int bindingAdapterPosition = viewHolder.getBindingAdapterPosition();
            if (bindingAdapterPosition != -1) {
                drawerFavoriteAdapter.onFavoriteToggle.invoke(channel, false);
                drawerFavoriteAdapter.channels.remove(bindingAdapterPosition);
                drawerFavoriteAdapter.notifyItemRemoved(bindingAdapterPosition);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bindNormalMode$lambda$1(DrawerFavoriteAdapter drawerFavoriteAdapter, Channel channel, View view) {
            if (Intrinsics.areEqual(drawerFavoriteAdapter.suppressNextClickChannelId, channel.getId())) {
                drawerFavoriteAdapter.suppressNextClickChannelId = null;
            } else {
                drawerFavoriteAdapter.onChannelClick.invoke(channel);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bindNormalMode$lambda$2(ViewHolder viewHolder, Channel channel, View it) {
            Intrinsics.checkNotNullParameter(it, "it");
            int bindingAdapterPosition = viewHolder.getBindingAdapterPosition();
            if (bindingAdapterPosition == -1) {
                return true;
            }
            viewHolder.fireLongClick(channel, bindingAdapterPosition);
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bindNormalMode$lambda$3(ViewHolder viewHolder, View view, int i, KeyEvent keyEvent) {
            if (!viewHolder.isDpad(i)) {
                return false;
            }
            RemoteLongPressHandler remoteLongPressHandler = viewHolder.remoteLongPressHandler;
            Intrinsics.checkNotNull(keyEvent);
            return remoteLongPressHandler.handle(i, keyEvent);
        }

        private final void bindEditMode() {
            this.remoteLongPressHandler.cancel();
            boolean z = this.this$0.getGrabbedPosition() == getBindingAdapterPosition();
            this.actionIcon.setImageResource(R.drawable.ic_move);
            ImageView imageView = this.actionIcon;
            AppColors appColors = AppColors.INSTANCE;
            Context context = this.itemView.getContext();
            Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
            imageView.setColorFilter(z ? appColors.text(context) : appColors.accent(context), PorterDuff.Mode.SRC_IN);
            this.actionIcon.setOnClickListener(null);
            this.card.setStrokeWidth(z ? 6 : 3);
            MaterialCardView materialCardView = this.card;
            AppColors appColors2 = AppColors.INSTANCE;
            Context context2 = this.itemView.getContext();
            Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
            materialCardView.setStrokeColor(ColorStateList.valueOf(z ? appColors2.text(context2) : appColors2.accent(context2)));
            this.itemView.setScaleX(z ? 1.08f : 1.0f);
            this.itemView.setScaleY(z ? 1.08f : 1.0f);
            this.itemView.setOnClickListener(null);
            View itemView = this.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView, "itemView");
            RemoteLongPressHandlerKt.clearConsistentLongClickListener(itemView);
            View view = this.itemView;
            final DrawerFavoriteAdapter drawerFavoriteAdapter = this.this$0;
            view.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda4
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                    return DrawerFavoriteAdapter.ViewHolder.bindEditMode$lambda$0(this.f$0, drawerFavoriteAdapter, view2, i, keyEvent);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Code duplicated, block: B:34:0x0056 A[PHI: r6
          0x0056: PHI (r6v6 int) = (r6v2 int), (r6v3 int), (r6v5 int), (r6v8 int) binds: [B:33:0x0054, B:30:0x004f, B:27:0x0042, B:22:0x0039] A[DONT_GENERATE, DONT_INLINE]] */
        public static final boolean bindEditMode$lambda$0(final ViewHolder viewHolder, final DrawerFavoriteAdapter drawerFavoriteAdapter, View view, int i, KeyEvent keyEvent) {
            int i2;
            if (keyEvent.getAction() != 0 || keyEvent.getRepeatCount() != 0) {
                return false;
            }
            int bindingAdapterPosition = viewHolder.getBindingAdapterPosition();
            final int i3 = -1;
            if (bindingAdapterPosition == -1) {
                return false;
            }
            if (i != 66) {
                switch (i) {
                    case 19:
                    case 20:
                    case 21:
                    case 22:
                        if (drawerFavoriteAdapter.getGrabbedPosition() != bindingAdapterPosition) {
                            return false;
                        }
                        switch (i) {
                            case 19:
                                i2 = bindingAdapterPosition - 2;
                                if (i2 >= 0) {
                                    i3 = i2;
                                }
                                break;
                            case 20:
                                i2 = bindingAdapterPosition + 2;
                                if (i2 < drawerFavoriteAdapter.channels.size()) {
                                    i3 = i2;
                                }
                                break;
                            case 21:
                                if (bindingAdapterPosition % 2 == 1 && (i2 = bindingAdapterPosition - 1) >= 0) {
                                    i3 = i2;
                                }
                                break;
                            case 22:
                                if (bindingAdapterPosition % 2 == 0 && (i2 = bindingAdapterPosition + 1) < drawerFavoriteAdapter.channels.size()) {
                                    i3 = i2;
                                }
                                break;
                        }
                        if (i3 >= 0) {
                            drawerFavoriteAdapter.onItemMoved(bindingAdapterPosition, i3);
                            drawerFavoriteAdapter.onDragComplete();
                            drawerFavoriteAdapter.grabbedPosition = i3;
                            viewHolder.itemView.post(new Runnable() { // from class: com.gunes.tv.DrawerFavoriteAdapter$ViewHolder$$ExternalSyntheticLambda6
                                @Override // java.lang.Runnable
                                public final void run() {
                                    DrawerFavoriteAdapter.ViewHolder.bindEditMode$lambda$0$0(drawerFavoriteAdapter, i3, viewHolder);
                                }
                            });
                        }
                        return true;
                    case 23:
                        break;
                    default:
                        return false;
                }
            }
            if (drawerFavoriteAdapter.getGrabbedPosition() == bindingAdapterPosition) {
                int grabbedPosition = drawerFavoriteAdapter.getGrabbedPosition();
                drawerFavoriteAdapter.grabbedPosition = -1;
                drawerFavoriteAdapter.notifyItemChanged(grabbedPosition);
            } else {
                int grabbedPosition2 = drawerFavoriteAdapter.getGrabbedPosition();
                drawerFavoriteAdapter.grabbedPosition = bindingAdapterPosition;
                if (grabbedPosition2 >= 0) {
                    drawerFavoriteAdapter.notifyItemChanged(grabbedPosition2);
                }
                drawerFavoriteAdapter.notifyItemChanged(bindingAdapterPosition);
            }
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bindEditMode$lambda$0$0(DrawerFavoriteAdapter drawerFavoriteAdapter, int i, ViewHolder viewHolder) {
            RecyclerView.LayoutManager layoutManager;
            View viewFindViewByPosition;
            drawerFavoriteAdapter.notifyItemChanged(i);
            ViewParent parent = viewHolder.itemView.getParent();
            RecyclerView recyclerView = parent instanceof RecyclerView ? (RecyclerView) parent : null;
            if (recyclerView == null || (layoutManager = recyclerView.getLayoutManager()) == null || (viewFindViewByPosition = layoutManager.findViewByPosition(i)) == null) {
                return;
            }
            viewFindViewByPosition.requestFocus();
        }

        private final boolean isDpad(int keyCode) {
            return SetsKt.setOf((Object[]) new Integer[]{21, 22, 19, 20, 23, 66}).contains(Integer.valueOf(keyCode));
        }
    }
}
