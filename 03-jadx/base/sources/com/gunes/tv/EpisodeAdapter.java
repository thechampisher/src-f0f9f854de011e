package com.gunes.tv;

import android.graphics.Color;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.recyclerview.widget.ListAdapter;
import androidx.recyclerview.widget.RecyclerView;
import com.bumptech.glide.Glide;
import com.gunes.tv.databinding.ItemEpisodeBinding;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: EpisodeAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0007\u0018\u00002\u0012\u0012\u0004\u0012\u00020\u0002\u0012\b\u0012\u00060\u0003R\u00020\u00000\u0001:\u0001\u001cBK\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0016\b\u0002\u0010\u0007\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u0012\u0016\b\u0002\u0010\b\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005¢\u0006\u0004\b\t\u0010\nJ\u001a\u0010\u0011\u001a\u00020\u00062\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\fJ\u001a\u0010\u0013\u001a\u00020\u00062\u0012\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u00100\fJ\u001c\u0010\u0015\u001a\u00060\u0003R\u00020\u00002\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u000eH\u0016J\u001c\u0010\u0019\u001a\u00020\u00062\n\u0010\u001a\u001a\u00060\u0003R\u00020\u00002\u0006\u0010\u001b\u001a\u00020\u000eH\u0016R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0007\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\b\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u00100\fX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/EpisodeAdapter;", "Landroidx/recyclerview/widget/ListAdapter;", "Lcom/gunes/tv/Episode;", "Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;", "onItemClick", "Lkotlin/Function1;", "", "onDownloadClick", "onLongClick", "<init>", "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V", "progressMap", "", "", "", "downloadStatusMap", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", "updateProgress", "newProgressMap", "updateDownloadStates", "newDownloadMap", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onBindViewHolder", "holder", "position", "EpisodeViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class EpisodeAdapter extends ListAdapter<Episode, EpisodeViewHolder> {
    public static final int $stable = 8;
    private Map<String, ? extends VideoDownloadManager.DownloadStatus> downloadStatusMap;
    private final Function1<Episode, Unit> onDownloadClick;
    private final Function1<Episode, Unit> onItemClick;
    private final Function1<Episode, Unit> onLongClick;
    private Map<String, Integer> progressMap;

    public /* synthetic */ EpisodeAdapter(Function1 function1, Function1 function2, Function1 function3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(function1, (i & 2) != 0 ? null : function2, (i & 4) != 0 ? null : function3);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public EpisodeAdapter(Function1<? super Episode, Unit> onItemClick, Function1<? super Episode, Unit> function1, Function1<? super Episode, Unit> function2) {
        super(new EpisodeDiffCallback());
        Intrinsics.checkNotNullParameter(onItemClick, "onItemClick");
        this.onItemClick = onItemClick;
        this.onDownloadClick = function1;
        this.onLongClick = function2;
        this.progressMap = MapsKt.emptyMap();
        this.downloadStatusMap = MapsKt.emptyMap();
    }

    public final void updateProgress(Map<String, Integer> newProgressMap) {
        Intrinsics.checkNotNullParameter(newProgressMap, "newProgressMap");
        this.progressMap = newProgressMap;
        notifyDataSetChanged();
    }

    public final void updateDownloadStates(Map<String, ? extends VideoDownloadManager.DownloadStatus> newDownloadMap) {
        Intrinsics.checkNotNullParameter(newDownloadMap, "newDownloadMap");
        Map<String, ? extends VideoDownloadManager.DownloadStatus> map = this.downloadStatusMap;
        this.downloadStatusMap = newDownloadMap;
        List<Episode> currentList = getCurrentList();
        Intrinsics.checkNotNullExpressionValue(currentList, "getCurrentList(...)");
        if (currentList.isEmpty()) {
            return;
        }
        int size = currentList.size();
        for (int i = 0; i < size; i++) {
            String id = currentList.get(i).getId();
            VideoDownloadManager.DownloadStatus.Idle idle = map.get(id);
            if (idle == null) {
                idle = VideoDownloadManager.DownloadStatus.Idle.INSTANCE;
            }
            VideoDownloadManager.DownloadStatus.Idle idle2 = newDownloadMap.get(id);
            if (idle2 == null) {
                idle2 = VideoDownloadManager.DownloadStatus.Idle.INSTANCE;
            }
            if (!Intrinsics.areEqual(idle, idle2)) {
                notifyItemChanged(i);
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public EpisodeViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        ItemEpisodeBinding itemEpisodeBindingInflate = ItemEpisodeBinding.inflate(LayoutInflater.from(parent.getContext()), parent, false);
        Intrinsics.checkNotNullExpressionValue(itemEpisodeBindingInflate, "inflate(...)");
        return new EpisodeViewHolder(this, itemEpisodeBindingInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(EpisodeViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        Episode item = getItem(position);
        Intrinsics.checkNotNullExpressionValue(item, "getItem(...)");
        holder.bind(item);
    }

    /* JADX INFO: compiled from: EpisodeAdapter.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\n"}, d2 = {"Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "binding", "Lcom/gunes/tv/databinding/ItemEpisodeBinding;", "<init>", "(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/databinding/ItemEpisodeBinding;)V", "bind", "", "item", "Lcom/gunes/tv/Episode;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class EpisodeViewHolder extends RecyclerView.ViewHolder {
        private final ItemEpisodeBinding binding;
        final /* synthetic */ EpisodeAdapter this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public EpisodeViewHolder(EpisodeAdapter episodeAdapter, ItemEpisodeBinding binding) {
            super(binding.getRoot());
            Intrinsics.checkNotNullParameter(binding, "binding");
            this.this$0 = episodeAdapter;
            this.binding = binding;
        }

        public final void bind(final Episode item) {
            Intrinsics.checkNotNullParameter(item, "item");
            this.binding.tvEpisodeTitle.setText(item.getEpisodeNumber() + ". Bölüm (" + item.getTitle() + ")");
            String plot = item.getPlot();
            if (plot != null && plot.length() != 0) {
                this.binding.tvEpisodePlot.setText(item.getPlot());
                this.binding.tvEpisodePlot.setVisibility(0);
            } else {
                this.binding.tvEpisodePlot.setVisibility(8);
            }
            String icon = item.getIcon();
            boolean z = icon == null || icon.length() == 0;
            if (!z) {
                this.binding.flEpisodeImageContainer.setVisibility(0);
                Intrinsics.checkNotNull(Glide.with(this.binding.ivEpisodeIcon.getContext()).load(item.getIcon()).placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo).into(this.binding.ivEpisodeIcon));
            } else {
                this.binding.flEpisodeImageContainer.setVisibility(8);
            }
            Integer num = (Integer) this.this$0.progressMap.get(item.getId());
            if (num == null) {
                num = (Integer) this.this$0.progressMap.get(String.valueOf(item.getStreamIdInternal()));
            }
            if (num != null && num.intValue() >= 98) {
                this.binding.episodeProgressBar.setVisibility(8);
                if (!z) {
                    this.binding.tvEpisodeWatchedBadge.setVisibility(0);
                    this.binding.tvEpisodeWatchedBadgeNoImage.setVisibility(8);
                } else {
                    this.binding.tvEpisodeWatchedBadge.setVisibility(8);
                    this.binding.tvEpisodeWatchedBadgeNoImage.setVisibility(0);
                }
            } else if (num != null && num.intValue() > 0) {
                this.binding.episodeProgressBar.setMax(100);
                this.binding.episodeProgressBar.setProgress(num.intValue());
                this.binding.episodeProgressBar.setVisibility(0);
                this.binding.tvEpisodeWatchedBadge.setVisibility(8);
                this.binding.tvEpisodeWatchedBadgeNoImage.setVisibility(8);
            } else {
                this.binding.episodeProgressBar.setVisibility(8);
                this.binding.tvEpisodeWatchedBadge.setVisibility(8);
                this.binding.tvEpisodeWatchedBadgeNoImage.setVisibility(8);
            }
            VideoDownloadManager.DownloadStatus.Idle idle = (VideoDownloadManager.DownloadStatus) this.this$0.downloadStatusMap.get(item.getId());
            if (idle == null) {
                idle = VideoDownloadManager.DownloadStatus.Idle.INSTANCE;
            }
            if (idle instanceof VideoDownloadManager.DownloadStatus.Completed) {
                this.binding.btnEpisodeDownloadAction.setText("▶ İndirilmiş İçeriği Başlat");
                this.binding.btnEpisodeDownloadAction.setBackgroundResource(R.drawable.bg_btn_download_completed);
                this.binding.btnEpisodeDownloadAction.setTextColor(-1);
                this.binding.btnEpisodeDownload.setBackgroundResource(R.drawable.bg_btn_download_completed);
                this.binding.btnEpisodeDownload.setImageResource(R.drawable.ic_play_arrow_24);
            } else if (idle instanceof VideoDownloadManager.DownloadStatus.Downloading) {
                VideoDownloadManager.DownloadStatus.Downloading downloading = (VideoDownloadManager.DownloadStatus.Downloading) idle;
                this.binding.btnEpisodeDownloadAction.setText("⏳ %" + downloading.getPercent() + " (" + downloading.getSpeedText() + ") • İptal");
                this.binding.btnEpisodeDownloadAction.setBackgroundResource(R.drawable.bg_osd_btn_glass);
                this.binding.btnEpisodeDownloadAction.setTextColor(Color.parseColor("#38BDF8"));
                this.binding.btnEpisodeDownload.setBackgroundResource(R.drawable.bg_osd_btn_glass);
                this.binding.btnEpisodeDownload.setImageResource(R.drawable.ic_close);
            } else if (idle instanceof VideoDownloadManager.DownloadStatus.Connecting) {
                this.binding.btnEpisodeDownloadAction.setText("⏳ Bağlanıyor...");
                this.binding.btnEpisodeDownloadAction.setBackgroundResource(R.drawable.bg_osd_btn_glass);
                this.binding.btnEpisodeDownloadAction.setTextColor(Color.parseColor("#FACC15"));
                this.binding.btnEpisodeDownload.setBackgroundResource(R.drawable.bg_osd_btn_glass);
                this.binding.btnEpisodeDownload.setImageResource(R.drawable.ic_close);
            } else {
                if (!(idle instanceof VideoDownloadManager.DownloadStatus.Idle) && !(idle instanceof VideoDownloadManager.DownloadStatus.Failed)) {
                    throw new NoWhenBranchMatchedException();
                }
                this.binding.btnEpisodeDownloadAction.setText("⬇ Bölümü İndir");
                this.binding.btnEpisodeDownloadAction.setBackgroundResource(R.drawable.bg_osd_btn_glass);
                this.binding.btnEpisodeDownloadAction.setTextColor(-1);
                this.binding.btnEpisodeDownload.setBackgroundResource(R.drawable.bg_osd_btn_glass);
                this.binding.btnEpisodeDownload.setImageResource(R.drawable.ic_file_download);
            }
            CardView root = this.binding.getRoot();
            final EpisodeAdapter episodeAdapter = this.this$0;
            root.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    EpisodeAdapter.EpisodeViewHolder.bind$lambda$0(episodeAdapter, item, view);
                }
            });
            ImageButton imageButton = this.binding.btnEpisodeDownload;
            final EpisodeAdapter episodeAdapter2 = this.this$0;
            imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    EpisodeAdapter.EpisodeViewHolder.bind$lambda$1(episodeAdapter2, item, view);
                }
            });
            TextView textView = this.binding.btnEpisodeDownloadAction;
            final EpisodeAdapter episodeAdapter3 = this.this$0;
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    EpisodeAdapter.EpisodeViewHolder.bind$lambda$2(episodeAdapter3, item, view);
                }
            });
            CardView root2 = this.binding.getRoot();
            final EpisodeAdapter episodeAdapter4 = this.this$0;
            root2.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda3
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return EpisodeAdapter.EpisodeViewHolder.bind$lambda$3(episodeAdapter4, item, view);
                }
            });
            ImageButton imageButton2 = this.binding.btnEpisodeDownload;
            final EpisodeAdapter episodeAdapter5 = this.this$0;
            imageButton2.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda4
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return EpisodeAdapter.EpisodeViewHolder.bind$lambda$4(episodeAdapter5, item, view);
                }
            });
            TextView textView2 = this.binding.btnEpisodeDownloadAction;
            final EpisodeAdapter episodeAdapter6 = this.this$0;
            textView2.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda5
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return EpisodeAdapter.EpisodeViewHolder.bind$lambda$5(episodeAdapter6, item, view);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$0(EpisodeAdapter episodeAdapter, Episode episode, View view) {
            episodeAdapter.onItemClick.invoke(episode);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$1(EpisodeAdapter episodeAdapter, Episode episode, View view) {
            Function1 function1 = episodeAdapter.onDownloadClick;
            if (function1 != null) {
                function1.invoke(episode);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void bind$lambda$2(EpisodeAdapter episodeAdapter, Episode episode, View view) {
            Function1 function1 = episodeAdapter.onDownloadClick;
            if (function1 != null) {
                function1.invoke(episode);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$3(EpisodeAdapter episodeAdapter, Episode episode, View view) {
            if (episodeAdapter.onLongClick != null) {
                episodeAdapter.onLongClick.invoke(episode);
                return true;
            }
            Function1 function1 = episodeAdapter.onDownloadClick;
            if (function1 == null) {
                return true;
            }
            function1.invoke(episode);
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$4(EpisodeAdapter episodeAdapter, Episode episode, View view) {
            if (episodeAdapter.onLongClick != null) {
                episodeAdapter.onLongClick.invoke(episode);
                return true;
            }
            Function1 function1 = episodeAdapter.onDownloadClick;
            if (function1 == null) {
                return true;
            }
            function1.invoke(episode);
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean bind$lambda$5(EpisodeAdapter episodeAdapter, Episode episode, View view) {
            if (episodeAdapter.onLongClick != null) {
                episodeAdapter.onLongClick.invoke(episode);
                return true;
            }
            Function1 function1 = episodeAdapter.onDownloadClick;
            if (function1 == null) {
                return true;
            }
            function1.invoke(episode);
            return true;
        }
    }
}
