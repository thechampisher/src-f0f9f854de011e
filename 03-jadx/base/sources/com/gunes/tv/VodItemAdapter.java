package com.gunes.tv;

import android.content.Context;
import android.content.res.ColorStateList;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.recyclerview.widget.DiffUtil;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: HomeFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\n\b\u0007\u0018\u00002\f\u0012\b\u0012\u00060\u0002R\u00020\u00000\u0001:\u0001\u0019B/\u0012\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004¢\u0006\u0004\b\b\u0010\tJ\u001c\u0010\f\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0016J\u001c\u0010\u0011\u001a\u00020\u00062\n\u0010\u0012\u001a\u00060\u0002R\u00020\u00002\u0006\u0010\u0013\u001a\u00020\u0010H\u0016J\u0014\u0010\u0014\u001a\u00020\u00062\n\u0010\u0012\u001a\u00060\u0002R\u00020\u0000H\u0016J\b\u0010\u0015\u001a\u00020\u0010H\u0016J\u0014\u0010\u0016\u001a\u00020\u00062\f\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00050\u000bJ\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u00050\u000bR\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u00050\u000bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/VodItemAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;", "onVodItemClick", "Lkotlin/Function1;", "Lcom/gunes/tv/VodItemWithProgress;", "", "onVodItemLongClick", "<init>", "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "vodItemsWithProgress", "", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "holder", "position", "onViewRecycled", "getItemCount", "submitList", "newList", "getItems", "VodItemViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodItemAdapter extends RecyclerView.Adapter<VodItemViewHolder> {
    public static final int $stable = 8;
    private final Function1<VodItemWithProgress, Unit> onVodItemClick;
    private final Function1<VodItemWithProgress, Unit> onVodItemLongClick;
    private List<VodItemWithProgress> vodItemsWithProgress;

    /* JADX WARN: Multi-variable type inference failed */
    public VodItemAdapter(Function1<? super VodItemWithProgress, Unit> onVodItemClick, Function1<? super VodItemWithProgress, Unit> onVodItemLongClick) {
        Intrinsics.checkNotNullParameter(onVodItemClick, "onVodItemClick");
        Intrinsics.checkNotNullParameter(onVodItemLongClick, "onVodItemLongClick");
        this.onVodItemClick = onVodItemClick;
        this.onVodItemLongClick = onVodItemLongClick;
        this.vodItemsWithProgress = CollectionsKt.emptyList();
    }

    /* JADX INFO: compiled from: HomeFragment.kt */
    @Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u000e\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\rR\u0011\u0010\u0010\u001a\u00020\u0011¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\rR\u0014\u0010\u0016\u001a\u00020\u0017X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/VodItemAdapter;Landroid/view/View;)V", "posterImageView", "Landroid/widget/ImageView;", "getPosterImageView", "()Landroid/widget/ImageView;", "titleTextView", "Landroid/widget/TextView;", "getTitleTextView", "()Landroid/widget/TextView;", "episodeTitleTextView", "getEpisodeTitleTextView", "progressBar", "Landroid/widget/ProgressBar;", "getProgressBar", "()Landroid/widget/ProgressBar;", "watchedBadge", "getWatchedBadge", "remoteLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "getRemoteLongPressHandler$app_release", "()Lcom/gunes/tv/RemoteLongPressHandler;", "bind", "", "vodItemWithProgress", "Lcom/gunes/tv/VodItemWithProgress;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class VodItemViewHolder extends RecyclerView.ViewHolder {
        private final TextView episodeTitleTextView;
        private final ImageView posterImageView;
        private final ProgressBar progressBar;
        private final RemoteLongPressHandler remoteLongPressHandler;
        final /* synthetic */ VodItemAdapter this$0;
        private final TextView titleTextView;
        private final TextView watchedBadge;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public VodItemViewHolder(VodItemAdapter vodItemAdapter, View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
            this.this$0 = vodItemAdapter;
            View viewFindViewById = itemView.findViewById(R.id.vod_poster);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            this.posterImageView = (ImageView) viewFindViewById;
            View viewFindViewById2 = itemView.findViewById(R.id.vod_title);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
            this.titleTextView = (TextView) viewFindViewById2;
            View viewFindViewById3 = itemView.findViewById(R.id.vod_episode_title);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
            this.episodeTitleTextView = (TextView) viewFindViewById3;
            View viewFindViewById4 = itemView.findViewById(R.id.vod_progress_bar);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
            this.progressBar = (ProgressBar) viewFindViewById4;
            this.watchedBadge = (TextView) itemView.findViewById(R.id.vod_watched_badge);
            this.remoteLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler$default(itemView, null, null, 3, null);
        }

        public final ImageView getPosterImageView() {
            return this.posterImageView;
        }

        public final TextView getTitleTextView() {
            return this.titleTextView;
        }

        public final TextView getEpisodeTitleTextView() {
            return this.episodeTitleTextView;
        }

        public final ProgressBar getProgressBar() {
            return this.progressBar;
        }

        public final TextView getWatchedBadge() {
            return this.watchedBadge;
        }

        /* JADX INFO: renamed from: getRemoteLongPressHandler$app_release, reason: from getter */
        public final RemoteLongPressHandler getRemoteLongPressHandler() {
            return this.remoteLongPressHandler;
        }

        public final void bind(final VodItemWithProgress vodItemWithProgress) {
            String string;
            Intrinsics.checkNotNullParameter(vodItemWithProgress, "vodItemWithProgress");
            this.remoteLongPressHandler.cancel();
            Context context = this.itemView.getContext();
            AppColorCustomizationPrefs appColorCustomizationPrefs = AppColorCustomizationPrefs.INSTANCE;
            Intrinsics.checkNotNull(context);
            String str = null;
            if (appColorCustomizationPrefs.hasColor(context, AppColorCustomizationCatalog.LIST_CARD_BG) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.LIST_CARD_BORDER) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.LIST_CARD_TEXT)) {
                int iListCardBackground = AppColors.INSTANCE.listCardBackground(context);
                int iListCardBorder = AppColors.INSTANCE.listCardBorder(context);
                int iListCardText = AppColors.INSTANCE.listCardText(context);
                View view = this.itemView;
                CardView cardView = view instanceof CardView ? (CardView) view : null;
                if (cardView != null) {
                    cardView.setCardBackgroundColor(iListCardBackground);
                    cardView.setForeground(UiColorDrawables.buildCardOverlaySelector$default(UiColorDrawables.INSTANCE, context, iListCardBorder, 0.0f, 2, 3, 4, null));
                }
                this.titleTextView.setBackgroundColor(iListCardBackground);
                this.titleTextView.setTextColor(iListCardText);
                this.episodeTitleTextView.setBackgroundColor(iListCardBackground);
                this.episodeTitleTextView.setTextColor(iListCardText);
                this.progressBar.setProgressTintList(ColorStateList.valueOf(iListCardBorder));
            } else {
                int iResolve = AppColors.INSTANCE.resolve(context, R.attr.backgroundColor, AppColors.INSTANCE.background(context));
                int iResolve2 = AppColors.INSTANCE.resolve(context, R.attr.textColor, AppColors.INSTANCE.text(context));
                View view2 = this.itemView;
                CardView cardView2 = view2 instanceof CardView ? (CardView) view2 : null;
                if (cardView2 != null) {
                    cardView2.setForeground(context.getDrawable(R.drawable.vod_card_selector));
                }
                this.titleTextView.setBackgroundColor(iResolve);
                this.titleTextView.setTextColor(iResolve2);
                this.episodeTitleTextView.setBackgroundColor(iResolve);
                this.episodeTitleTextView.setTextColor(iResolve2);
                this.progressBar.setProgressTintList(ColorStateList.valueOf(AppColors.INSTANCE.accent(context)));
            }
            VodItem vodItem = vodItemWithProgress.getVodItem();
            this.titleTextView.setText(vodItem.getName());
            if (Intrinsics.areEqual(vodItem.getType(), "series") && StringsKt.contains$default((CharSequence) vodItemWithProgress.getPlaybackStreamId(), (CharSequence) "_e_", false, 2, (Object) null)) {
                String episodeTitle = vodItemWithProgress.getEpisodeTitle();
                if (episodeTitle != null && episodeTitle.length() != 0) {
                    string = vodItemWithProgress.getEpisodeTitle();
                } else if (vodItemWithProgress.getEpisodeNumber() != null) {
                    string = this.itemView.getContext().getString(R.string.home_episode_number_format, vodItemWithProgress.getEpisodeNumber());
                    Intrinsics.checkNotNull(string);
                } else {
                    string = this.itemView.getContext().getString(R.string.home_unknown_episode);
                    Intrinsics.checkNotNull(string);
                }
                this.episodeTitleTextView.setText(string);
                this.episodeTitleTextView.setVisibility(0);
            } else {
                this.episodeTitleTextView.setVisibility(8);
            }
            String posterUrl = vodItem.getPosterUrl();
            if (posterUrl != null && !StringsKt.isBlank(posterUrl)) {
                str = posterUrl;
            }
            Glide.with(this.itemView.getContext()).load(str).placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo).into(this.posterImageView);
            if (vodItemWithProgress.getDurationMs() > 0) {
                int progressPercentage = vodItemWithProgress.getProgressPercentage();
                if (progressPercentage >= 98) {
                    this.progressBar.setVisibility(8);
                    TextView textView = this.watchedBadge;
                    if (textView != null) {
                        textView.setVisibility(0);
                    }
                } else if (progressPercentage > 0) {
                    this.progressBar.setMax(100);
                    this.progressBar.setProgress(progressPercentage);
                    this.progressBar.setVisibility(0);
                    TextView textView2 = this.watchedBadge;
                    if (textView2 != null) {
                        textView2.setVisibility(8);
                    }
                } else {
                    this.progressBar.setVisibility(8);
                    TextView textView3 = this.watchedBadge;
                    if (textView3 != null) {
                        textView3.setVisibility(8);
                    }
                }
            } else {
                this.progressBar.setVisibility(8);
                TextView textView4 = this.watchedBadge;
                if (textView4 != null) {
                    textView4.setVisibility(8);
                }
            }
            View view3 = this.itemView;
            final VodItemAdapter vodItemAdapter = this.this$0;
            view3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view4) {
                    VodItemAdapter.VodItemViewHolder.bind$lambda$3(vodItemAdapter, vodItemWithProgress, view4);
                }
            });
            View itemView = this.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView, "itemView");
            final VodItemAdapter vodItemAdapter2 = this.this$0;
            RemoteLongPressHandlerKt.setConsistentLongClickListener(itemView, new Function1() { // from class: com.gunes.tv.VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(VodItemAdapter.VodItemViewHolder.bind$lambda$4(vodItemAdapter2, vodItemWithProgress, (View) obj));
                }
            });
            this.itemView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda2
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view4, int i, KeyEvent keyEvent) {
                    return VodItemAdapter.VodItemViewHolder.bind$lambda$5(this.f$0, view4, i, keyEvent);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$3(VodItemAdapter vodItemAdapter, VodItemWithProgress vodItemWithProgress, View view) {
            vodItemAdapter.onVodItemClick.invoke(vodItemWithProgress);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$4(VodItemAdapter vodItemAdapter, VodItemWithProgress vodItemWithProgress, View it) {
            Intrinsics.checkNotNullParameter(it, "it");
            vodItemAdapter.onVodItemLongClick.invoke(vodItemWithProgress);
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$5(VodItemViewHolder vodItemViewHolder, View view, int i, KeyEvent keyEvent) {
            RemoteLongPressHandler remoteLongPressHandler = vodItemViewHolder.remoteLongPressHandler;
            Intrinsics.checkNotNull(keyEvent);
            return remoteLongPressHandler.handle(i, keyEvent);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public VodItemViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_vod_card, parent, false);
        Intrinsics.checkNotNull(viewInflate);
        return new VodItemViewHolder(this, viewInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(VodItemViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.bind(this.vodItemsWithProgress.get(position));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(VodItemViewHolder holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.getRemoteLongPressHandler().cancel();
        super.onViewRecycled(holder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.vodItemsWithProgress.size();
    }

    public final void submitList(List<VodItemWithProgress> newList) {
        Intrinsics.checkNotNullParameter(newList, "newList");
        DiffUtil.DiffResult diffResultCalculateDiff = DiffUtil.calculateDiff(new VodItemDiffCallback(this.vodItemsWithProgress, newList));
        Intrinsics.checkNotNullExpressionValue(diffResultCalculateDiff, "calculateDiff(...)");
        this.vodItemsWithProgress = newList;
        diffResultCalculateDiff.dispatchUpdatesTo(this);
    }

    public final List<VodItemWithProgress> getItems() {
        return this.vodItemsWithProgress;
    }
}
