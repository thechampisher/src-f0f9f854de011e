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
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.recyclerview.widget.DiffUtil;
import androidx.recyclerview.widget.ListAdapter;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.BaseRequestOptions;
import com.bumptech.glide.request.RequestOptions;
import com.google.firebase.crashlytics.internal.common.IdManager;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: VodListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\b\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010!\n\u0002\u0010\u0000\n\u0002\b\u0007\b\u0007\u0018\u0000 \"2\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001:\u0003\"#$B1\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0014\b\u0002\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0004\b\b\u0010\tJ\u0018\u0010\u0015\u001a\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\rH\u0016J\u0018\u0010\u0019\u001a\u00020\u00062\u0006\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u001b\u001a\u00020\rH\u0016J&\u0010\u0019\u001a\u00020\u00062\u0006\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u001b\u001a\u00020\r2\f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u001e0\u001dH\u0016J\u0010\u0010\u001f\u001a\u00020\u00062\u0006\u0010\u001a\u001a\u00020\u0003H\u0016J\u001a\u0010 \u001a\u00020\u00062\u0012\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000bR\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R(\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\f\u0018\u00010\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0013\u0010\u000f\"\u0004\b\u0014\u0010\u0011¨\u0006%"}, d2 = {"Lcom/gunes/tv/VodGridAdapter;", "Landroidx/recyclerview/widget/ListAdapter;", "Lcom/gunes/tv/VodListSummary;", "Lcom/gunes/tv/VodGridAdapter$GridViewHolder;", "onItemClick", "Lkotlin/Function1;", "", "onItemLongClick", "<init>", "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "progressMap", "", "", "", "getProgressMap", "()Ljava/util/Map;", "setProgressMap", "(Ljava/util/Map;)V", "sourceNameMap", "getSourceNameMap", "setSourceNameMap", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onBindViewHolder", "holder", "position", "payloads", "", "", "onViewRecycled", "updateProgressMap", "newProgressMap", "Companion", "GridViewHolder", "GridDiffCallback", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodGridAdapter extends ListAdapter<VodListSummary, GridViewHolder> {
    private final Function1<VodListSummary, Unit> onItemClick;
    private final Function1<VodListSummary, Unit> onItemLongClick;
    private Map<String, Integer> progressMap;
    private Map<Integer, String> sourceNameMap;
    public static final int $stable = 8;
    private static final Object PAYLOAD_PROGRESS = new Object();

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public /* bridge */ /* synthetic */ void onBindViewHolder(RecyclerView.ViewHolder viewHolder, int i, List list) {
        onBindViewHolder((GridViewHolder) viewHolder, i, (List<Object>) list);
    }

    public /* synthetic */ VodGridAdapter(Function1 function1, Function1 function2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(function1, (i & 2) != 0 ? new Function1() { // from class: com.gunes.tv.VodGridAdapter$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodGridAdapter._init_$lambda$0((VodListSummary) obj);
            }
        } : function2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit _init_$lambda$0(VodListSummary it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Unit.INSTANCE;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public VodGridAdapter(Function1<? super VodListSummary, Unit> onItemClick, Function1<? super VodListSummary, Unit> onItemLongClick) {
        super(new GridDiffCallback());
        Intrinsics.checkNotNullParameter(onItemClick, "onItemClick");
        Intrinsics.checkNotNullParameter(onItemLongClick, "onItemLongClick");
        this.onItemClick = onItemClick;
        this.onItemLongClick = onItemLongClick;
        this.progressMap = MapsKt.emptyMap();
    }

    public final Map<String, Integer> getProgressMap() {
        return this.progressMap;
    }

    public final void setProgressMap(Map<String, Integer> map) {
        Intrinsics.checkNotNullParameter(map, "<set-?>");
        this.progressMap = map;
    }

    public final Map<Integer, String> getSourceNameMap() {
        return this.sourceNameMap;
    }

    public final void setSourceNameMap(Map<Integer, String> map) {
        this.sourceNameMap = map;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public GridViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_vod_card, parent, false);
        Intrinsics.checkNotNull(viewInflate);
        return new GridViewHolder(viewInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(GridViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        VodListSummary item = getItem(position);
        Intrinsics.checkNotNull(item);
        holder.bind(item, this.onItemClick, this.onItemLongClick, this.progressMap, this.sourceNameMap);
    }

    public void onBindViewHolder(GridViewHolder holder, int position, List<Object> payloads) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        Intrinsics.checkNotNullParameter(payloads, "payloads");
        VodListSummary item = getItem(position);
        List<Object> list = payloads;
        if (!(list instanceof Collection) || !list.isEmpty()) {
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                if (it.next() == PAYLOAD_PROGRESS) {
                    Intrinsics.checkNotNull(item);
                    holder.bindProgress(item, this.progressMap);
                    return;
                }
            }
        }
        Intrinsics.checkNotNull(item);
        holder.bind(item, this.onItemClick, this.onItemLongClick, this.progressMap, this.sourceNameMap);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(GridViewHolder holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.getRemoteLongPressHandler().cancel();
        super.onViewRecycled(holder);
    }

    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\b\n\u0002\b\u0003\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005Jb\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0012\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u00020\u0019\u0012\u0004\u0012\u00020\u00170\u001b2\u0012\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0019\u0012\u0004\u0012\u00020\u00170\u001b2\u0012\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001e2\u0016\b\u0002\u0010!\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\u001f\u0018\u00010\u001eJ\"\u0010\"\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0012\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001eR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\f\u001a\u0004\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u00020\u0013X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015¨\u0006#"}, d2 = {"Lcom/gunes/tv/VodGridAdapter$GridViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "<init>", "(Landroid/view/View;)V", "imageView", "Landroid/widget/ImageView;", "nameView", "Landroid/widget/TextView;", "episodeTitle", "episodeBadge", "imdbBadge", "yearBadge", "watchedBadge", "sourceBadge", "progressBar", "Landroid/widget/ProgressBar;", "remoteLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "getRemoteLongPressHandler$app_release", "()Lcom/gunes/tv/RemoteLongPressHandler;", "bind", "", "item", "Lcom/gunes/tv/VodListSummary;", "clickListener", "Lkotlin/Function1;", "longClickListener", "progressMap", "", "", "", "sourceNameMap", "bindProgress", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class GridViewHolder extends RecyclerView.ViewHolder {
        public static final int $stable = 8;
        private final TextView episodeBadge;
        private final TextView episodeTitle;
        private final ImageView imageView;
        private final TextView imdbBadge;
        private final TextView nameView;
        private final ProgressBar progressBar;
        private final RemoteLongPressHandler remoteLongPressHandler;
        private final TextView sourceBadge;
        private final TextView watchedBadge;
        private final TextView yearBadge;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public GridViewHolder(View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
            View viewFindViewById = itemView.findViewById(R.id.vod_poster);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
            this.imageView = (ImageView) viewFindViewById;
            View viewFindViewById2 = itemView.findViewById(R.id.vod_title);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
            this.nameView = (TextView) viewFindViewById2;
            this.episodeTitle = (TextView) itemView.findViewById(R.id.vod_episode_title);
            this.episodeBadge = (TextView) itemView.findViewById(R.id.vod_episode_badge);
            this.imdbBadge = (TextView) itemView.findViewById(R.id.vod_imdb_badge);
            this.yearBadge = (TextView) itemView.findViewById(R.id.vod_year_badge);
            this.watchedBadge = (TextView) itemView.findViewById(R.id.vod_watched_badge);
            this.sourceBadge = (TextView) itemView.findViewById(R.id.vod_source_badge);
            this.progressBar = (ProgressBar) itemView.findViewById(R.id.vod_progress_bar);
            this.remoteLongPressHandler = RemoteLongPressHandlerKt.createRemoteLongPressHandler$default(itemView, null, null, 3, null);
        }

        /* JADX INFO: renamed from: getRemoteLongPressHandler$app_release, reason: from getter */
        public final RemoteLongPressHandler getRemoteLongPressHandler() {
            return this.remoteLongPressHandler;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ void bind$default(GridViewHolder gridViewHolder, VodListSummary vodListSummary, Function1 function1, Function1 function2, Map map, Map map2, int i, Object obj) {
            if ((i & 16) != 0) {
                map2 = null;
            }
            gridViewHolder.bind(vodListSummary, function1, function2, map, map2);
        }

        public final void bind(final VodListSummary item, final Function1<? super VodListSummary, Unit> clickListener, final Function1<? super VodListSummary, Unit> longClickListener, Map<String, Integer> progressMap, Map<Integer, String> sourceNameMap) {
            int i;
            Intrinsics.checkNotNullParameter(item, "item");
            Intrinsics.checkNotNullParameter(clickListener, "clickListener");
            Intrinsics.checkNotNullParameter(longClickListener, "longClickListener");
            Intrinsics.checkNotNullParameter(progressMap, "progressMap");
            this.remoteLongPressHandler.cancel();
            Context context = this.itemView.getContext();
            AppColorCustomizationPrefs appColorCustomizationPrefs = AppColorCustomizationPrefs.INSTANCE;
            Intrinsics.checkNotNull(context);
            if (appColorCustomizationPrefs.hasColor(context, AppColorCustomizationCatalog.LIST_CARD_BG) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.LIST_CARD_BORDER) || AppColorCustomizationPrefs.INSTANCE.hasColor(context, AppColorCustomizationCatalog.LIST_CARD_TEXT)) {
                int iListCardBackground = AppColors.INSTANCE.listCardBackground(context);
                int iListCardBorder = AppColors.INSTANCE.listCardBorder(context);
                int iListCardText = AppColors.INSTANCE.listCardText(context);
                View view = this.itemView;
                CardView cardView = view instanceof CardView ? (CardView) view : null;
                if (cardView != null) {
                    cardView.setCardBackgroundColor(iListCardBackground);
                    i = iListCardText;
                    cardView.setForeground(UiColorDrawables.buildCardOverlaySelector$default(UiColorDrawables.INSTANCE, context, iListCardBorder, 0.0f, 2, 3, 4, null));
                } else {
                    i = iListCardText;
                }
                this.nameView.setBackgroundColor(iListCardBackground);
                this.nameView.setTextColor(i);
                TextView textView = this.episodeTitle;
                if (textView != null) {
                    textView.setBackgroundColor(iListCardBackground);
                }
                TextView textView2 = this.episodeTitle;
                if (textView2 != null) {
                    textView2.setTextColor(i);
                }
                TextView textView3 = this.episodeBadge;
                if (textView3 != null) {
                    textView3.setTextColor(i);
                }
                TextView textView4 = this.imdbBadge;
                if (textView4 != null) {
                    textView4.setTextColor(i);
                }
                TextView textView5 = this.yearBadge;
                if (textView5 != null) {
                    textView5.setTextColor(i);
                }
                ProgressBar progressBar = this.progressBar;
                if (progressBar != null) {
                    progressBar.setProgressTintList(ColorStateList.valueOf(iListCardBorder));
                }
            } else {
                int iResolve = AppColors.INSTANCE.resolve(context, R.attr.backgroundColor, AppColors.INSTANCE.background(context));
                int iResolve2 = AppColors.INSTANCE.resolve(context, R.attr.textColor, AppColors.INSTANCE.text(context));
                View view2 = this.itemView;
                CardView cardView2 = view2 instanceof CardView ? (CardView) view2 : null;
                if (cardView2 != null) {
                    cardView2.setForeground(context.getDrawable(R.drawable.vod_card_selector));
                }
                this.nameView.setBackgroundColor(iResolve);
                this.nameView.setTextColor(iResolve2);
                TextView textView6 = this.episodeTitle;
                if (textView6 != null) {
                    textView6.setBackgroundColor(iResolve);
                }
                TextView textView7 = this.episodeTitle;
                if (textView7 != null) {
                    textView7.setTextColor(iResolve2);
                }
                TextView textView8 = this.episodeBadge;
                if (textView8 != null) {
                    textView8.setTextColor(AppColors.INSTANCE.text(context));
                }
                TextView textView9 = this.imdbBadge;
                if (textView9 != null) {
                    textView9.setTextColor(AppColors.INSTANCE.text(context));
                }
                TextView textView10 = this.yearBadge;
                if (textView10 != null) {
                    textView10.setTextColor(AppColors.INSTANCE.text(context));
                }
                ProgressBar progressBar2 = this.progressBar;
                if (progressBar2 != null) {
                    progressBar2.setProgressTintList(ColorStateList.valueOf(AppColors.INSTANCE.accent(context)));
                }
            }
            this.itemView.setTag(item.getStreamId());
            this.nameView.setText(item.getName());
            String containerExtension = Intrinsics.areEqual(item.getType(), "series") ? item.getContainerExtension() : null;
            if (containerExtension != null && !StringsKt.isBlank(containerExtension)) {
                TextView textView11 = this.episodeBadge;
                if (textView11 != null) {
                    textView11.setText(containerExtension);
                }
                TextView textView12 = this.episodeBadge;
                if (textView12 != null) {
                    textView12.setVisibility(0);
                }
                TextView textView13 = this.episodeTitle;
                if (textView13 != null) {
                    textView13.setText(containerExtension);
                }
                TextView textView14 = this.episodeTitle;
                if (textView14 != null) {
                    textView14.setVisibility(0);
                }
            } else {
                TextView textView15 = this.episodeBadge;
                if (textView15 != null) {
                    textView15.setVisibility(8);
                }
                TextView textView16 = this.episodeTitle;
                if (textView16 != null) {
                    textView16.setVisibility(8);
                }
            }
            try {
                Intrinsics.checkNotNull(Glide.with(this.itemView.getContext()).asBitmap().load(item.getPosterUrl()).apply((BaseRequestOptions<?>) new RequestOptions().placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo)).into(this.imageView));
            } catch (Exception unused) {
                this.imageView.setImageResource(R.drawable.ic_default_logo);
            }
            String imdb = item.getImdb();
            String string = imdb != null ? StringsKt.trim((CharSequence) imdb).toString() : null;
            String str = string;
            if (str != null && !StringsKt.isBlank(str) && !StringsKt.startsWith(string, "tt", true) && !Intrinsics.areEqual(string, SessionDescription.SUPPORTED_SDP_VERSION) && !Intrinsics.areEqual(string, IdManager.DEFAULT_VERSION_NAME) && !Intrinsics.areEqual(string, AbstractJsonLexerKt.NULL)) {
                TextView textView17 = this.imdbBadge;
                if (textView17 != null) {
                    textView17.setText("★ " + string);
                }
                TextView textView18 = this.imdbBadge;
                if (textView18 != null) {
                    textView18.setVisibility(0);
                }
            } else {
                TextView textView19 = this.imdbBadge;
                if (textView19 != null) {
                    textView19.setVisibility(8);
                }
            }
            String year = item.getYear();
            if (year != null && !StringsKt.isBlank(year)) {
                TextView textView20 = this.yearBadge;
                if (textView20 != null) {
                    textView20.setText(item.getYear());
                }
                TextView textView21 = this.yearBadge;
                if (textView21 != null) {
                    textView21.setVisibility(0);
                }
            } else {
                TextView textView22 = this.yearBadge;
                if (textView22 != null) {
                    textView22.setVisibility(8);
                }
            }
            String str2 = sourceNameMap != null ? sourceNameMap.get(Integer.valueOf(item.getSourceId())) : null;
            if (str2 != null && !StringsKt.isBlank(str2)) {
                TextView textView23 = this.sourceBadge;
                if (textView23 != null) {
                    textView23.setText(str2);
                }
                TextView textView24 = this.sourceBadge;
                if (textView24 != null) {
                    textView24.setVisibility(0);
                }
            } else {
                TextView textView25 = this.sourceBadge;
                if (textView25 != null) {
                    textView25.setVisibility(8);
                }
            }
            bindProgress(item, progressMap);
            this.itemView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    clickListener.invoke(item);
                }
            });
            View itemView = this.itemView;
            Intrinsics.checkNotNullExpressionValue(itemView, "itemView");
            RemoteLongPressHandlerKt.setConsistentLongClickListener(itemView, new Function1() { // from class: com.gunes.tv.VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(VodGridAdapter.GridViewHolder.bind$lambda$3(longClickListener, item, (View) obj));
                }
            });
            this.itemView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda2
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view3, int i2, KeyEvent keyEvent) {
                    return VodGridAdapter.GridViewHolder.bind$lambda$4(this.f$0, view3, i2, keyEvent);
                }
            });
            this.itemView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda3
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view3, boolean z) {
                    VodGridAdapter.GridViewHolder.bind$lambda$5(view3, z);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$3(Function1 function1, VodListSummary vodListSummary, View it) {
            Intrinsics.checkNotNullParameter(it, "it");
            function1.invoke(vodListSummary);
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$4(GridViewHolder gridViewHolder, View view, int i, KeyEvent keyEvent) {
            RemoteLongPressHandler remoteLongPressHandler = gridViewHolder.remoteLongPressHandler;
            Intrinsics.checkNotNull(keyEvent);
            return remoteLongPressHandler.handle(i, keyEvent);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$5(View view, boolean z) {
            if (z) {
                view.animate().scaleX(1.1f).scaleY(1.1f).setDuration(150L).start();
            } else {
                view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
            }
        }

        public final void bindProgress(VodListSummary item, Map<String, Integer> progressMap) {
            Intrinsics.checkNotNullParameter(item, "item");
            Intrinsics.checkNotNullParameter(progressMap, "progressMap");
            Integer numResolveProgressForStream = VodProgressLookupKt.resolveProgressForStream(progressMap, item.getStreamId());
            if (numResolveProgressForStream != null && numResolveProgressForStream.intValue() >= 98) {
                ProgressBar progressBar = this.progressBar;
                if (progressBar != null) {
                    progressBar.setVisibility(8);
                }
                TextView textView = this.watchedBadge;
                if (textView != null) {
                    textView.setVisibility(0);
                    return;
                }
                return;
            }
            if (numResolveProgressForStream != null && numResolveProgressForStream.intValue() > 0) {
                ProgressBar progressBar2 = this.progressBar;
                if (progressBar2 != null) {
                    progressBar2.setMax(100);
                }
                ProgressBar progressBar3 = this.progressBar;
                if (progressBar3 != null) {
                    progressBar3.setProgress(numResolveProgressForStream.intValue());
                }
                ProgressBar progressBar4 = this.progressBar;
                if (progressBar4 != null) {
                    progressBar4.setVisibility(0);
                }
                TextView textView2 = this.watchedBadge;
                if (textView2 != null) {
                    textView2.setVisibility(8);
                    return;
                }
                return;
            }
            ProgressBar progressBar5 = this.progressBar;
            if (progressBar5 != null) {
                progressBar5.setVisibility(8);
            }
            TextView textView3 = this.watchedBadge;
            if (textView3 != null) {
                textView3.setVisibility(8);
            }
        }
    }

    public final void updateProgressMap(Map<String, Integer> newProgressMap) {
        Intrinsics.checkNotNullParameter(newProgressMap, "newProgressMap");
        if (Intrinsics.areEqual(this.progressMap, newProgressMap)) {
            return;
        }
        Map<String, Integer> map = this.progressMap;
        this.progressMap = newProgressMap;
        List<VodListSummary> currentList = getCurrentList();
        Intrinsics.checkNotNullExpressionValue(currentList, "getCurrentList(...)");
        int i = 0;
        for (Object obj : currentList) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            VodListSummary vodListSummary = (VodListSummary) obj;
            if (!Intrinsics.areEqual(VodProgressLookupKt.resolveProgressForStream(map, vodListSummary.getStreamId()), VodProgressLookupKt.resolveProgressForStream(newProgressMap, vodListSummary.getStreamId()))) {
                notifyItemChanged(i, PAYLOAD_PROGRESS);
            }
            i = i2;
        }
    }

    /* JADX INFO: compiled from: VodListFragment.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0007\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0007¢\u0006\u0004\b\u0003\u0010\u0004J\u0018\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00022\u0006\u0010\b\u001a\u00020\u0002H\u0016J\u0018\u0010\t\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00022\u0006\u0010\b\u001a\u00020\u0002H\u0016¨\u0006\n"}, d2 = {"Lcom/gunes/tv/VodGridAdapter$GridDiffCallback;", "Landroidx/recyclerview/widget/DiffUtil$ItemCallback;", "Lcom/gunes/tv/VodListSummary;", "<init>", "()V", "areItemsTheSame", "", "oldItem", "newItem", "areContentsTheSame", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class GridDiffCallback extends DiffUtil.ItemCallback<VodListSummary> {
        public static final int $stable = 8;

        @Override // androidx.recyclerview.widget.DiffUtil.ItemCallback
        public boolean areItemsTheSame(VodListSummary oldItem, VodListSummary newItem) {
            Intrinsics.checkNotNullParameter(oldItem, "oldItem");
            Intrinsics.checkNotNullParameter(newItem, "newItem");
            return Intrinsics.areEqual(oldItem.getStreamId(), newItem.getStreamId());
        }

        @Override // androidx.recyclerview.widget.DiffUtil.ItemCallback
        public boolean areContentsTheSame(VodListSummary oldItem, VodListSummary newItem) {
            Intrinsics.checkNotNullParameter(oldItem, "oldItem");
            Intrinsics.checkNotNullParameter(newItem, "newItem");
            return Intrinsics.areEqual(oldItem, newItem);
        }
    }
}
