package com.gunes.tv;

import android.view.LayoutInflater;
import android.view.ViewGroup;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.ListAdapter;
import androidx.recyclerview.widget.RecyclerView;
import com.gunes.tv.databinding.ItemCategoryBinding;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SeasonAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010#\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0007\u0018\u00002\u0012\u0012\u0004\u0012\u00020\u0002\u0012\b\u0012\u00060\u0003R\u00020\u00000\u0001:\u0001#BK\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u0012\u0016\b\u0002\u0010\b\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0005\u0012\u0016\b\u0002\u0010\t\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0005¢\u0006\u0004\b\n\u0010\u000bJ\u001a\u0010\u0019\u001a\u00020\u00072\u0012\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\rJ\u001a\u0010\u001b\u001a\u00020\u00072\u0012\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\rJ\u001c\u0010\u001c\u001a\u00060\u0003R\u00020\u00002\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u000fH\u0016J\u001c\u0010 \u001a\u00020\u00072\n\u0010!\u001a\u00060\u0003R\u00020\u00002\u0006\u0010\"\u001a\u00020\u000fH\u0016R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\b\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\t\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\rX\u0082\u000e¢\u0006\u0002\n\u0000R2\u0010\u0012\u001a&\u0012\f\u0012\n \u0015*\u0004\u0018\u00010\u00140\u0014 \u0015*\u0012\u0012\f\u0012\n \u0015*\u0004\u0018\u00010\u00140\u0014\u0018\u00010\u00160\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006$"}, d2 = {"Lcom/gunes/tv/SeasonAdapter;", "Landroidx/recyclerview/widget/ListAdapter;", "Lcom/gunes/tv/Season;", "Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;", "onEpisodeClick", "Lkotlin/Function1;", "Lcom/gunes/tv/Episode;", "", "onEpisodeDownloadClick", "onEpisodeLongClick", "<init>", "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "allEpisodeProgressMap", "", "", "", "allEpisodeDownloadMap", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", "activeEpisodeAdapters", "", "Lcom/gunes/tv/EpisodeAdapter;", "kotlin.jvm.PlatformType", "", "viewPool", "Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;", "updatePlaybackStates", "newMap", "updateDownloadStates", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onBindViewHolder", "holder", "position", "SeasonViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SeasonAdapter extends ListAdapter<Season, SeasonViewHolder> {
    public static final int $stable = 8;
    private final Set<EpisodeAdapter> activeEpisodeAdapters;
    private Map<String, ? extends VideoDownloadManager.DownloadStatus> allEpisodeDownloadMap;
    private Map<String, Integer> allEpisodeProgressMap;
    private final Function1<Episode, Unit> onEpisodeClick;
    private final Function1<Episode, Unit> onEpisodeDownloadClick;
    private final Function1<Episode, Unit> onEpisodeLongClick;
    private final RecyclerView.RecycledViewPool viewPool;

    public /* synthetic */ SeasonAdapter(Function1 function1, Function1 function2, Function1 function3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(function1, (i & 2) != 0 ? null : function2, (i & 4) != 0 ? null : function3);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public SeasonAdapter(Function1<? super Episode, Unit> onEpisodeClick, Function1<? super Episode, Unit> function1, Function1<? super Episode, Unit> function2) {
        super(new SeasonDiffCallback());
        Intrinsics.checkNotNullParameter(onEpisodeClick, "onEpisodeClick");
        this.onEpisodeClick = onEpisodeClick;
        this.onEpisodeDownloadClick = function1;
        this.onEpisodeLongClick = function2;
        this.allEpisodeProgressMap = MapsKt.emptyMap();
        this.allEpisodeDownloadMap = MapsKt.emptyMap();
        this.activeEpisodeAdapters = Collections.newSetFromMap(new WeakHashMap());
        this.viewPool = new RecyclerView.RecycledViewPool();
    }

    public final void updatePlaybackStates(Map<String, Integer> newMap) {
        Intrinsics.checkNotNullParameter(newMap, "newMap");
        this.allEpisodeProgressMap = newMap;
        Iterator<EpisodeAdapter> it = this.activeEpisodeAdapters.iterator();
        while (it.hasNext()) {
            it.next().updateProgress(newMap);
        }
    }

    public final void updateDownloadStates(Map<String, ? extends VideoDownloadManager.DownloadStatus> newMap) {
        Intrinsics.checkNotNullParameter(newMap, "newMap");
        this.allEpisodeDownloadMap = newMap;
        Iterator<EpisodeAdapter> it = this.activeEpisodeAdapters.iterator();
        while (it.hasNext()) {
            it.next().updateDownloadStates(newMap);
        }
    }

    /* JADX INFO: compiled from: SeasonAdapter.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0010\u0010\b\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "binding", "Lcom/gunes/tv/databinding/ItemCategoryBinding;", "<init>", "(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V", "getBinding", "()Lcom/gunes/tv/databinding/ItemCategoryBinding;", "innerEpisodeAdapter", "Lcom/gunes/tv/EpisodeAdapter;", "bind", "", "season", "Lcom/gunes/tv/Season;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class SeasonViewHolder extends RecyclerView.ViewHolder {
        private final ItemCategoryBinding binding;
        private EpisodeAdapter innerEpisodeAdapter;
        final /* synthetic */ SeasonAdapter this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public SeasonViewHolder(SeasonAdapter seasonAdapter, ItemCategoryBinding binding) {
            super(binding.getRoot());
            Intrinsics.checkNotNullParameter(binding, "binding");
            this.this$0 = seasonAdapter;
            this.binding = binding;
        }

        public final ItemCategoryBinding getBinding() {
            return this.binding;
        }

        public final void bind(Season season) {
            List<Episode> currentList;
            Intrinsics.checkNotNullParameter(season, "season");
            this.binding.tvCategoryName.setText(season.getName());
            final boolean z = false;
            if (this.innerEpisodeAdapter == null) {
                final SeasonAdapter seasonAdapter = this.this$0;
                Function1 function1 = new Function1() { // from class: com.gunes.tv.SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return SeasonAdapter.SeasonViewHolder.bind$lambda$0(seasonAdapter, (Episode) obj);
                    }
                };
                final SeasonAdapter seasonAdapter2 = this.this$0;
                Function1 function2 = new Function1() { // from class: com.gunes.tv.SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda1
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return SeasonAdapter.SeasonViewHolder.bind$lambda$1(seasonAdapter2, (Episode) obj);
                    }
                };
                final SeasonAdapter seasonAdapter3 = this.this$0;
                EpisodeAdapter episodeAdapter = new EpisodeAdapter(function1, function2, new Function1() { // from class: com.gunes.tv.SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda2
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return SeasonAdapter.SeasonViewHolder.bind$lambda$2(seasonAdapter3, (Episode) obj);
                    }
                });
                this.innerEpisodeAdapter = episodeAdapter;
                this.this$0.activeEpisodeAdapters.add(episodeAdapter);
                RecyclerView recyclerView = this.binding.channelRecyclerView;
                SeasonAdapter seasonAdapter4 = this.this$0;
                recyclerView.setLayoutManager(new LinearLayoutManager(this.itemView.getContext(), 0, false));
                recyclerView.setAdapter(this.innerEpisodeAdapter);
                recyclerView.setRecycledViewPool(seasonAdapter4.viewPool);
                recyclerView.setHasFixedSize(false);
                recyclerView.setClipChildren(false);
                recyclerView.setClipToPadding(false);
                recyclerView.setFocusable(false);
                recyclerView.setFocusableInTouchMode(false);
                recyclerView.setDescendantFocusability(262144);
            }
            EpisodeAdapter episodeAdapter2 = this.innerEpisodeAdapter;
            if (episodeAdapter2 != null) {
                episodeAdapter2.updateProgress(this.this$0.allEpisodeProgressMap);
            }
            EpisodeAdapter episodeAdapter3 = this.innerEpisodeAdapter;
            if (episodeAdapter3 != null) {
                episodeAdapter3.updateDownloadStates(this.this$0.allEpisodeDownloadMap);
            }
            EpisodeAdapter episodeAdapter4 = this.innerEpisodeAdapter;
            if (episodeAdapter4 != null && (currentList = episodeAdapter4.getCurrentList()) != null && currentList.isEmpty()) {
                z = true;
            }
            EpisodeAdapter episodeAdapter5 = this.innerEpisodeAdapter;
            if (episodeAdapter5 != null) {
                episodeAdapter5.submitList(season.getEpisodes(), new Runnable() { // from class: com.gunes.tv.SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        SeasonAdapter.SeasonViewHolder.bind$lambda$4(z, this);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit bind$lambda$0(SeasonAdapter seasonAdapter, Episode episode) {
            Intrinsics.checkNotNullParameter(episode, "episode");
            seasonAdapter.onEpisodeClick.invoke(episode);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit bind$lambda$1(SeasonAdapter seasonAdapter, Episode episode) {
            Intrinsics.checkNotNullParameter(episode, "episode");
            Function1 function1 = seasonAdapter.onEpisodeDownloadClick;
            if (function1 != null) {
                function1.invoke(episode);
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit bind$lambda$2(SeasonAdapter seasonAdapter, Episode episode) {
            Intrinsics.checkNotNullParameter(episode, "episode");
            if (seasonAdapter.onEpisodeLongClick != null) {
                seasonAdapter.onEpisodeLongClick.invoke(episode);
            } else {
                Function1 function1 = seasonAdapter.onEpisodeDownloadClick;
                if (function1 != null) {
                    function1.invoke(episode);
                }
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$4(boolean z, SeasonViewHolder seasonViewHolder) {
            if (z) {
                seasonViewHolder.binding.channelRecyclerView.scrollToPosition(0);
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public SeasonViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        ItemCategoryBinding itemCategoryBindingInflate = ItemCategoryBinding.inflate(LayoutInflater.from(parent.getContext()), parent, false);
        Intrinsics.checkNotNullExpressionValue(itemCategoryBindingInflate, "inflate(...)");
        return new SeasonViewHolder(this, itemCategoryBindingInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(SeasonViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        Season item = getItem(position);
        Intrinsics.checkNotNullExpressionValue(item, "getItem(...)");
        holder.bind(item);
    }
}
