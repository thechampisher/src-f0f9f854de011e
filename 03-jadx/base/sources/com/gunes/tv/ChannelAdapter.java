package com.gunes.tv;

import android.content.Context;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.Toast;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.graphics.ColorUtils;
import androidx.recyclerview.widget.DiffUtil;
import androidx.recyclerview.widget.RecyclerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.BaseRequestOptions;
import com.bumptech.glide.request.RequestOptions;
import com.google.android.material.card.MaterialCardView;
import com.gunes.tv.databinding.ItemChannelCardBinding;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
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
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ChannelAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u000b\b\u0007\u0018\u0000 =2\f\u0012\b\u0012\u00060\u0002R\u00020\u00000\u0001:\u0003=>?B¡\u0001\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007\u0012\u001a\b\u0002\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\b0\n\u0012\u0014\b\u0002\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007\u0012\b\b\u0002\u0010\r\u001a\u00020\u000b\u0012\"\b\u0002\u0010\u000e\u001a\u001c\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000b\u0018\u00010\u000f\u0012\u0016\b\u0002\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007¢\u0006\u0004\b\u0013\u0010\u0014J\u001c\u0010%\u001a\u00060\u0002R\u00020\u00002\u0006\u0010&\u001a\u00020'2\u0006\u0010(\u001a\u00020\u0010H\u0016J\u0014\u0010)\u001a\u00020\b2\n\u0010*\u001a\u00060\u0002R\u00020\u0000H\u0016J\u001c\u0010+\u001a\u00020\b2\n\u0010*\u001a\u00060\u0002R\u00020\u00002\u0006\u0010,\u001a\u00020\u0010H\u0016J*\u0010+\u001a\u00020\b2\n\u0010*\u001a\u00060\u0002R\u00020\u00002\u0006\u0010,\u001a\u00020\u00102\f\u0010-\u001a\b\u0012\u0004\u0012\u00020.0\u0004H\u0016J\u0010\u0010/\u001a\u00020\u00102\u0006\u00100\u001a\u000201H\u0002J\b\u00102\u001a\u00020\u0010H\u0016J$\u00103\u001a\u00020\b2\f\u00104\u001a\b\u0012\u0004\u0012\u00020\u0005052\u000e\b\u0002\u00106\u001a\b\u0012\u0004\u0012\u00020\u001b0\u001aJ\u0014\u00107\u001a\u00020\b2\f\u00108\u001a\b\u0012\u0004\u0012\u00020\u001b0\u001aJ\u0014\u00109\u001a\u00020\b2\f\u00104\u001a\b\u0012\u0004\u0012\u00020\u000505J\u0016\u0010:\u001a\u00020\b2\u0006\u0010;\u001a\u00020\u00102\u0006\u0010<\u001a\u00020\u0010R \u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u0016\"\u0004\b\u0017\u0010\u0018R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\b0\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R(\u0010\u000e\u001a\u001c\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000b\u0018\u00010\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u001b0\u001aX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001c\u0010\u001d\"\u0004\b\u001e\u0010\u001fR\u001a\u0010 \u001a\u00020\u0010X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b!\u0010\"\"\u0004\b#\u0010$¨\u0006@"}, d2 = {"Lcom/gunes/tv/ChannelAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;", "channels", "", "Lcom/gunes/tv/Channel;", "onChannelClick", "Lkotlin/Function1;", "", "onFavoriteToggle", "Lkotlin/Function2;", "", "onChannelLongClick", "isFavoriteAdapter", "onKeyListener", "Lkotlin/Function3;", "", "Landroid/view/KeyEvent;", "onChannelFocus", "<init>", "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;)V", "getChannels$app_release", "()Ljava/util/List;", "setChannels$app_release", "(Ljava/util/List;)V", "favoriteChannelIds", "", "", "getFavoriteChannelIds$app_release", "()Ljava/util/Set;", "setFavoriteChannelIds$app_release", "(Ljava/util/Set;)V", "dragPosition", "getDragPosition", "()I", "setDragPosition", "(I)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onViewRecycled", "holder", "onBindViewHolder", "position", "payloads", "", "defaultEpgTextColor", "context", "Landroid/content/Context;", "getItemCount", "updateChannels", "newChannels", "", "favoriteIds", "updateFavoriteIds", "newFavoriteIds", "addChannels", "moveItem", "fromPosition", "toPosition", "Companion", "ChannelViewHolder", "ChannelDiffCallback", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ChannelAdapter extends RecyclerView.Adapter<ChannelViewHolder> {
    private static final String PAYLOAD_EPG_UPDATE = "PAYLOAD_EPG_UPDATE";
    private static final String PAYLOAD_FAVORITE_UPDATE = "PAYLOAD_FAVORITE_UPDATE";
    private List<Channel> channels;
    private int dragPosition;
    private Set<String> favoriteChannelIds;
    private final boolean isFavoriteAdapter;
    private final Function1<Channel, Unit> onChannelClick;
    private final Function1<Channel, Unit> onChannelFocus;
    private final Function1<Channel, Unit> onChannelLongClick;
    private final Function2<Channel, Boolean, Unit> onFavoriteToggle;
    private final Function3<Integer, Integer, KeyEvent, Boolean> onKeyListener;
    public static final int $stable = 8;

    /* JADX WARN: Multi-variable type inference failed */
    public ChannelAdapter(List<Channel> channels, Function1<? super Channel, Unit> onChannelClick, Function2<? super Channel, ? super Boolean, Unit> onFavoriteToggle, Function1<? super Channel, Unit> onChannelLongClick, boolean z, Function3<? super Integer, ? super Integer, ? super KeyEvent, Boolean> function3, Function1<? super Channel, Unit> function1) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        Intrinsics.checkNotNullParameter(onChannelClick, "onChannelClick");
        Intrinsics.checkNotNullParameter(onFavoriteToggle, "onFavoriteToggle");
        Intrinsics.checkNotNullParameter(onChannelLongClick, "onChannelLongClick");
        this.channels = channels;
        this.onChannelClick = onChannelClick;
        this.onFavoriteToggle = onFavoriteToggle;
        this.onChannelLongClick = onChannelLongClick;
        this.isFavoriteAdapter = z;
        this.onKeyListener = function3;
        this.onChannelFocus = function1;
        this.favoriteChannelIds = SetsKt.emptySet();
        this.dragPosition = -1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public /* bridge */ /* synthetic */ void onBindViewHolder(RecyclerView.ViewHolder viewHolder, int i, List list) {
        onBindViewHolder((ChannelViewHolder) viewHolder, i, (List<Object>) list);
    }

    public final List<Channel> getChannels$app_release() {
        return this.channels;
    }

    public final void setChannels$app_release(List<Channel> list) {
        Intrinsics.checkNotNullParameter(list, "<set-?>");
        this.channels = list;
    }

    public /* synthetic */ ChannelAdapter(List list, Function1 function1, Function2 function2, Function1 function3, boolean z, Function3 function4, Function1 function5, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(list, function1, (i & 4) != 0 ? new Function2() { // from class: com.gunes.tv.ChannelAdapter$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return ChannelAdapter._init_$lambda$0((Channel) obj, ((Boolean) obj2).booleanValue());
            }
        } : function2, (i & 8) != 0 ? new Function1() { // from class: com.gunes.tv.ChannelAdapter$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelAdapter._init_$lambda$1((Channel) obj);
            }
        } : function3, (i & 16) != 0 ? false : z, (i & 32) != 0 ? null : function4, (i & 64) != 0 ? null : function5);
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

    public final Set<String> getFavoriteChannelIds$app_release() {
        return this.favoriteChannelIds;
    }

    public final void setFavoriteChannelIds$app_release(Set<String> set) {
        Intrinsics.checkNotNullParameter(set, "<set-?>");
        this.favoriteChannelIds = set;
    }

    public final int getDragPosition() {
        return this.dragPosition;
    }

    public final void setDragPosition(int i) {
        this.dragPosition = i;
    }

    /* JADX INFO: compiled from: ChannelAdapter.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0016\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\u000e\u0010\u0012\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\u000e\u0010\u0013\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0014\u0010\b\u001a\u00020\tX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "binding", "Lcom/gunes/tv/databinding/ItemChannelCardBinding;", "<init>", "(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/databinding/ItemChannelCardBinding;)V", "getBinding", "()Lcom/gunes/tv/databinding/ItemChannelCardBinding;", "remoteLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "getRemoteLongPressHandler$app_release", "()Lcom/gunes/tv/RemoteLongPressHandler;", "bind", "", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "position", "", "updateFavoriteIcon", "updateEpgText", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class ChannelViewHolder extends RecyclerView.ViewHolder {
        private final ItemChannelCardBinding binding;
        private final RemoteLongPressHandler remoteLongPressHandler;
        final /* synthetic */ ChannelAdapter this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ChannelViewHolder(ChannelAdapter channelAdapter, ItemChannelCardBinding binding) {
            super(binding.getRoot());
            Intrinsics.checkNotNullParameter(binding, "binding");
            this.this$0 = channelAdapter;
            this.binding = binding;
            LinearLayout root = binding.getRoot();
            Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
            this.remoteLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler$default(root, null, null, 3, null);
        }

        public final ItemChannelCardBinding getBinding() {
            return this.binding;
        }

        /* JADX INFO: renamed from: getRemoteLongPressHandler$app_release, reason: from getter */
        public final RemoteLongPressHandler getRemoteLongPressHandler() {
            return this.remoteLongPressHandler;
        }

        public final void bind(final Channel channel, int position) {
            int iAccent;
            Intrinsics.checkNotNullParameter(channel, "channel");
            if (position == -1) {
                return;
            }
            this.remoteLongPressHandler.cancel();
            boolean zContains = this.this$0.getFavoriteChannelIds$app_release().contains(channel.getId());
            this.binding.channelName.setText(channel.getName());
            Context context = this.binding.getRoot().getContext();
            AppColorCustomizationPrefs appColorCustomizationPrefs = AppColorCustomizationPrefs.INSTANCE;
            Intrinsics.checkNotNull(context);
            boolean z = appColorCustomizationPrefs.hasColor(context, AppColorCustomizationCatalog.CHANNEL_CARD_BG) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.CHANNEL_CARD_BORDER) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.CHANNEL_CARD_TEXT);
            if (z) {
                iAccent = AppColors.INSTANCE.channelCardBorder(context);
            } else {
                iAccent = AppColors.INSTANCE.accent(context);
            }
            int i = iAccent;
            if (z) {
                this.binding.channelCardContent.setBackground(UiColorDrawables.buildCardBackgroundSelector$default(UiColorDrawables.INSTANCE, context, AppColors.INSTANCE.channelCardBackground(context), AppColors.INSTANCE.channelCardBorder(context), 0.0f, 2, 2, 8, null));
                int iChannelCardText = AppColors.INSTANCE.channelCardText(context);
                this.binding.channelName.setTextColor(iChannelCardText);
                this.binding.tvEpgCurrent.setTextColor(iChannelCardText);
                this.binding.favoriteIcon.setColorFilter(iChannelCardText);
            } else {
                this.binding.channelCardContent.setBackgroundResource(R.drawable.channel_card_selector);
                this.binding.channelName.setTextColor(AppColors.INSTANCE.text(context));
                this.binding.tvEpgCurrent.setTextColor(this.this$0.defaultEpgTextColor(context));
                this.binding.favoriteIcon.clearColorFilter();
            }
            MaterialCardView channelCard = this.binding.channelCard;
            Intrinsics.checkNotNullExpressionValue(channelCard, "channelCard");
            updateEpgText(channel);
            if (position == this.this$0.getDragPosition()) {
                channelCard.setAlpha(0.9f);
                channelCard.setScaleX(1.15f);
                channelCard.setScaleY(1.15f);
                channelCard.setElevation(10.0f);
                channelCard.setStrokeWidth(6);
                channelCard.setStrokeColor(i);
            } else {
                channelCard.setAlpha(1.0f);
                channelCard.setScaleX(1.0f);
                channelCard.setScaleY(1.0f);
                channelCard.setElevation(2.0f);
                channelCard.setStrokeWidth(0);
            }
            RequestOptions requestOptionsError = new RequestOptions().placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo);
            Intrinsics.checkNotNullExpressionValue(requestOptionsError, "error(...)");
            Glide.with(this.binding.channelLogo.getContext()).load(channel.getLogo()).apply((BaseRequestOptions<?>) requestOptionsError).dontAnimate().into(this.binding.channelLogo);
            this.binding.favoriteIcon.setImageResource(zContains ? R.drawable.ic_heart_filled : R.drawable.ic_heart_empty);
            ImageView imageView = this.binding.favoriteIcon;
            final ChannelAdapter channelAdapter = this.this$0;
            imageView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ChannelAdapter.ChannelViewHolder.bind$lambda$0(channelAdapter, channel, this, view);
                }
            });
            LinearLayout root = this.binding.getRoot();
            final ChannelAdapter channelAdapter2 = this.this$0;
            root.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ChannelAdapter.ChannelViewHolder.bind$lambda$1(channelAdapter2, channel, view);
                }
            });
            LinearLayout root2 = this.binding.getRoot();
            Intrinsics.checkNotNullExpressionValue(root2, "getRoot(...)");
            final ChannelAdapter channelAdapter3 = this.this$0;
            RemoteLongPressHandlerKt.setConsistentLongClickListener(root2, new Function1() { // from class: com.gunes.tv.ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(ChannelAdapter.ChannelViewHolder.bind$lambda$2(channelAdapter3, channel, (View) obj));
                }
            });
            LinearLayout root3 = this.binding.getRoot();
            final ChannelAdapter channelAdapter4 = this.this$0;
            root3.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda3
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i2, KeyEvent keyEvent) {
                    return ChannelAdapter.ChannelViewHolder.bind$lambda$3(this.f$0, channelAdapter4, channel, view, i2, keyEvent);
                }
            });
            LinearLayout root4 = this.binding.getRoot();
            Intrinsics.checkNotNullExpressionValue(root4, "getRoot(...)");
            LinearLayout linearLayout = root4;
            LinearLayout root5 = this.binding.getRoot();
            Intrinsics.checkNotNullExpressionValue(root5, "getRoot(...)");
            LinearLayout linearLayout2 = root5;
            ConstraintLayout channelCardContent = this.binding.channelCardContent;
            Intrinsics.checkNotNullExpressionValue(channelCardContent, "channelCardContent");
            ConstraintLayout constraintLayout = channelCardContent;
            MaterialCardView channelCard2 = this.binding.channelCard;
            Intrinsics.checkNotNullExpressionValue(channelCard2, "channelCard");
            MaterialCardView materialCardView = channelCard2;
            final ChannelAdapter channelAdapter5 = this.this$0;
            ViewExtensionsKt.setupCardFocusPulse(linearLayout, linearLayout2, constraintLayout, materialCardView, 1.03f, 14.0f, new Function1() { // from class: com.gunes.tv.ChannelAdapter$ChannelViewHolder$$ExternalSyntheticLambda4
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return ChannelAdapter.ChannelViewHolder.bind$lambda$4(channelAdapter5, channel, ((Boolean) obj).booleanValue());
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$0(ChannelAdapter channelAdapter, Channel channel, ChannelViewHolder channelViewHolder, View view) {
            boolean zContains = channelAdapter.getFavoriteChannelIds$app_release().contains(channel.getId());
            channelAdapter.onFavoriteToggle.invoke(channel, Boolean.valueOf(!zContains));
            channelViewHolder.binding.favoriteIcon.setImageResource(!zContains ? R.drawable.ic_heart_filled : R.drawable.ic_heart_empty);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$1(ChannelAdapter channelAdapter, Channel channel, View view) {
            if (channelAdapter.getDragPosition() == -1) {
                channelAdapter.onChannelClick.invoke(channel);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$2(ChannelAdapter channelAdapter, Channel channel, View it) {
            Intrinsics.checkNotNullParameter(it, "it");
            channelAdapter.onChannelLongClick.invoke(channel);
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$3(ChannelViewHolder channelViewHolder, ChannelAdapter channelAdapter, Channel channel, View view, int i, KeyEvent keyEvent) {
            String string;
            RemoteLongPressHandler remoteLongPressHandler = channelViewHolder.remoteLongPressHandler;
            Intrinsics.checkNotNull(keyEvent);
            if (remoteLongPressHandler.handle(i, keyEvent)) {
                return true;
            }
            int bindingAdapterPosition = channelViewHolder.getBindingAdapterPosition();
            if (bindingAdapterPosition == -1) {
                return false;
            }
            if (channelAdapter.onKeyListener != null && ((Boolean) channelAdapter.onKeyListener.invoke(Integer.valueOf(bindingAdapterPosition), Integer.valueOf(i), keyEvent)).booleanValue()) {
                return true;
            }
            if (keyEvent.getAction() != 0 || (i != 82 && i != 183)) {
                return false;
            }
            boolean zContains = channelAdapter.getFavoriteChannelIds$app_release().contains(channel.getId());
            channelAdapter.onFavoriteToggle.invoke(channel, Boolean.valueOf(!zContains));
            if (!zContains) {
                string = channelViewHolder.binding.getRoot().getContext().getString(R.string.toast_favorites_added);
            } else {
                string = channelViewHolder.binding.getRoot().getContext().getString(R.string.toast_favorites_removed);
            }
            Intrinsics.checkNotNull(string);
            Toast.makeText(channelViewHolder.binding.getRoot().getContext(), string, 0).show();
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit bind$lambda$4(ChannelAdapter channelAdapter, Channel channel, boolean z) {
            Function1 function1;
            if (z && (function1 = channelAdapter.onChannelFocus) != null) {
                function1.invoke(channel);
            }
            return Unit.INSTANCE;
        }

        public final void updateFavoriteIcon(Channel channel) {
            Intrinsics.checkNotNullParameter(channel, "channel");
            this.binding.favoriteIcon.setImageResource(this.this$0.getFavoriteChannelIds$app_release().contains(channel.getId()) ? R.drawable.ic_heart_filled : R.drawable.ic_heart_empty);
        }

        public final void updateEpgText(Channel channel) {
            Intrinsics.checkNotNullParameter(channel, "channel");
            String currentEpg = channel.getCurrentEpg();
            String string = currentEpg != null ? StringsKt.trim((CharSequence) currentEpg).toString() : null;
            if (string == null) {
                string = "";
            }
            String str = string;
            if (str.length() > 0) {
                this.binding.tvEpgCurrent.setText(str);
                this.binding.tvEpgCurrent.setVisibility(0);
            } else {
                this.binding.tvEpgCurrent.setText("");
                this.binding.tvEpgCurrent.setVisibility(8);
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ChannelViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        ItemChannelCardBinding itemChannelCardBindingInflate = ItemChannelCardBinding.inflate(LayoutInflater.from(parent.getContext()), parent, false);
        Intrinsics.checkNotNullExpressionValue(itemChannelCardBindingInflate, "inflate(...)");
        return new ChannelViewHolder(this, itemChannelCardBindingInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(ChannelViewHolder holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.getRemoteLongPressHandler().cancel();
        super.onViewRecycled(holder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ChannelViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.bind(this.channels.get(position), position);
    }

    public void onBindViewHolder(ChannelViewHolder holder, int position, List<Object> payloads) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        Intrinsics.checkNotNullParameter(payloads, "payloads");
        if (payloads.isEmpty()) {
            super.onBindViewHolder(holder, position, payloads);
            return;
        }
        if (payloads.contains(PAYLOAD_EPG_UPDATE)) {
            holder.updateEpgText(this.channels.get(position));
        }
        if (payloads.contains(PAYLOAD_FAVORITE_UPDATE)) {
            holder.updateFavoriteIcon(this.channels.get(position));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int defaultEpgTextColor(Context context) {
        return ColorUtils.calculateLuminance(AppColors.INSTANCE.background(context)) >= 0.5d ? -16777216 : -1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.channels.size();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void updateChannels$default(ChannelAdapter channelAdapter, List list, Set set, int i, Object obj) {
        if ((i & 2) != 0) {
            set = SetsKt.emptySet();
        }
        channelAdapter.updateChannels(list, set);
    }

    public final void updateChannels(List<Channel> newChannels, Set<String> favoriteIds) {
        Intrinsics.checkNotNullParameter(newChannels, "newChannels");
        Intrinsics.checkNotNullParameter(favoriteIds, "favoriteIds");
        Set<String> set = this.favoriteChannelIds;
        ArrayList arrayList = new ArrayList(this.channels);
        ArrayList arrayList2 = new ArrayList(newChannels);
        this.favoriteChannelIds = favoriteIds;
        DiffUtil.DiffResult diffResultCalculateDiff = DiffUtil.calculateDiff(new ChannelDiffCallback(arrayList, arrayList2));
        Intrinsics.checkNotNullExpressionValue(diffResultCalculateDiff, "calculateDiff(...)");
        this.channels.clear();
        this.channels.addAll(arrayList2);
        diffResultCalculateDiff.dispatchUpdatesTo(this);
        if (Intrinsics.areEqual(set, favoriteIds)) {
            return;
        }
        int i = 0;
        for (Object obj : this.channels) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Channel channel = (Channel) obj;
            if (set.contains(channel.getId()) != favoriteIds.contains(channel.getId())) {
                notifyItemChanged(i, PAYLOAD_FAVORITE_UPDATE);
            }
            i = i2;
        }
    }

    public final void updateFavoriteIds(Set<String> newFavoriteIds) {
        Intrinsics.checkNotNullParameter(newFavoriteIds, "newFavoriteIds");
        Set<String> set = this.favoriteChannelIds;
        if (Intrinsics.areEqual(set, newFavoriteIds)) {
            return;
        }
        this.favoriteChannelIds = newFavoriteIds;
        int i = 0;
        for (Object obj : this.channels) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Channel channel = (Channel) obj;
            if (set.contains(channel.getId()) != newFavoriteIds.contains(channel.getId())) {
                notifyItemChanged(i, PAYLOAD_FAVORITE_UPDATE);
            }
            i = i2;
        }
    }

    public final void addChannels(List<Channel> newChannels) {
        Intrinsics.checkNotNullParameter(newChannels, "newChannels");
        if (newChannels.isEmpty()) {
            return;
        }
        int size = this.channels.size();
        this.channels.addAll(newChannels);
        notifyItemRangeInserted(size, newChannels.size());
    }

    public final void moveItem(int fromPosition, int toPosition) {
        if (fromPosition >= toPosition) {
            int i = toPosition + 1;
            if (i <= fromPosition) {
                int i2 = fromPosition;
                while (true) {
                    Collections.swap(this.channels, i2, i2 - 1);
                    if (i2 == i) {
                        break;
                    } else {
                        i2--;
                    }
                }
            }
        } else {
            int i3 = fromPosition;
            while (i3 < toPosition) {
                int i4 = i3 + 1;
                Collections.swap(this.channels, i3, i4);
                i3 = i4;
            }
        }
        notifyItemMoved(fromPosition, toPosition);
        this.dragPosition = toPosition;
    }

    /* JADX INFO: compiled from: ChannelAdapter.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\u0000\n\u0000\b\u0002\u0018\u00002\u00020\u0001B#\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\b\u0010\b\u001a\u00020\tH\u0016J\b\u0010\n\u001a\u00020\tH\u0016J\u0018\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\tH\u0016J\u0018\u0010\u000f\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\tH\u0016J\u001a\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\tH\u0016R\u0014\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0012"}, d2 = {"Lcom/gunes/tv/ChannelAdapter$ChannelDiffCallback;", "Landroidx/recyclerview/widget/DiffUtil$Callback;", "oldList", "", "Lcom/gunes/tv/Channel;", "newList", "<init>", "(Ljava/util/List;Ljava/util/List;)V", "getOldListSize", "", "getNewListSize", "areItemsTheSame", "", "oldItemPosition", "newItemPosition", "areContentsTheSame", "getChangePayload", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final class ChannelDiffCallback extends DiffUtil.Callback {
        private final List<Channel> newList;
        private final List<Channel> oldList;

        public ChannelDiffCallback(List<Channel> oldList, List<Channel> newList) {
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
            return Intrinsics.areEqual(this.oldList.get(oldItemPosition).getId(), this.newList.get(newItemPosition).getId());
        }

        @Override // androidx.recyclerview.widget.DiffUtil.Callback
        public boolean areContentsTheSame(int oldItemPosition, int newItemPosition) {
            Channel channel = this.oldList.get(oldItemPosition);
            Channel channel2 = this.newList.get(newItemPosition);
            return Intrinsics.areEqual(channel.getName(), channel2.getName()) && Intrinsics.areEqual(channel.getLogo(), channel2.getLogo()) && Intrinsics.areEqual(channel.getUrl(), channel2.getUrl()) && Intrinsics.areEqual(channel.getCurrentEpg(), channel2.getCurrentEpg());
        }

        @Override // androidx.recyclerview.widget.DiffUtil.Callback
        public Object getChangePayload(int oldItemPosition, int newItemPosition) {
            if (Intrinsics.areEqual(this.oldList.get(oldItemPosition).getCurrentEpg(), this.newList.get(newItemPosition).getCurrentEpg())) {
                return null;
            }
            return ChannelAdapter.PAYLOAD_EPG_UPDATE;
        }
    }
}
