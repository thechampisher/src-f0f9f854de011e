package androidx.media3.exoplayer.hls;

import android.net.Uri;
import androidx.media3.common.util.Clock;
import androidx.media3.common.util.HandlerWrapper;
import androidx.media3.common.util.Util;
import androidx.media3.datasource.DataSource;
import androidx.media3.exoplayer.hls.playlist.HlsPlaylistTracker;
import androidx.media3.exoplayer.hls.playlist.HlsRedundantGroup;
import androidx.media3.exoplayer.source.MediaSourceEventListener;
import androidx.media3.exoplayer.upstream.BandwidthMeter;
import androidx.media3.exoplayer.upstream.contentsteering.ContentSteeringTracker;
import androidx.media3.exoplayer.upstream.contentsteering.SteeringManifest;
import androidx.media3.exoplayer.upstream.contentsteering.SteeringManifestTracker;
import androidx.media3.exoplayer.util.ReleasableExecutor;
import com.google.common.base.Preconditions;
import com.google.common.base.Supplier;
import com.google.common.collect.ImmutableList;
import com.google.common.collect.ImmutableMap;
import com.google.common.collect.UnmodifiableIterator;
import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: loaded from: classes6.dex */
public final class HlsContentSteeringTracker implements ContentSteeringTracker {
    private static final String PATHWAY_PARAM = "_HLS_pathway";
    private static final String THROUGHPUT_PARAM = "_HLS_throughput";
    private final List<HlsRedundantGroup> audioRenditionRedundantGroups;
    private final Set<String> availablePathwayIds;
    private final BandwidthMeter bandwidthMeter;
    private final Callback callback;
    private String currentPathwayId;
    private ImmutableList<String> currentPathwayPriority;
    private final Set<String> excludedPathwayIds;
    private final HandlerWrapper handler;
    private boolean isActive;
    private final SteeringManifestTracker steeringManifestTracker;
    private final List<HlsRedundantGroup> subtitleRenditionRedundantGroups;
    private final List<HlsRedundantGroup> variantRedundantGroups;
    private final List<HlsRedundantGroup> videoRenditionRedundantGroups;

    public interface Callback {
        void onCurrentPathwayUpdated(String str, String str2, long j);

        void onNewPathwayAvailable(String str, String str2, ImmutableList<Uri> immutableList, ImmutableList<Uri> immutableList2);
    }

    public HlsContentSteeringTracker(final HlsDataSourceFactory hlsDataSourceFactory, Supplier<ReleasableExecutor> supplier, HlsPlaylistTracker hlsPlaylistTracker, Callback callback, BandwidthMeter bandwidthMeter, Clock clock) {
        this.steeringManifestTracker = new SteeringManifestTracker(new DataSource.Factory() { // from class: androidx.media3.exoplayer.hls.HlsContentSteeringTracker$$ExternalSyntheticLambda1
            @Override // androidx.media3.datasource.DataSource.Factory
            public final DataSource createDataSource() {
                return hlsDataSourceFactory.createDataSource(8);
            }
        }, supplier);
        this.callback = callback;
        this.bandwidthMeter = bandwidthMeter;
        List<HlsRedundantGroup> list = (List) Preconditions.checkNotNull(hlsPlaylistTracker.getRedundantGroups(0));
        this.variantRedundantGroups = list;
        this.videoRenditionRedundantGroups = (List) Preconditions.checkNotNull(hlsPlaylistTracker.getRedundantGroups(1));
        this.audioRenditionRedundantGroups = (List) Preconditions.checkNotNull(hlsPlaylistTracker.getRedundantGroups(2));
        this.subtitleRenditionRedundantGroups = (List) Preconditions.checkNotNull(hlsPlaylistTracker.getRedundantGroups(3));
        Preconditions.checkState(!list.isEmpty());
        this.availablePathwayIds = new HashSet(((HlsRedundantGroup) Preconditions.checkNotNull(list.get(0))).getAllPathwayIds());
        this.excludedPathwayIds = new HashSet();
        this.handler = clock.createHandler(Util.getCurrentOrMainLooper(), null);
        this.currentPathwayId = list.get(0).getCurrentPathwayId();
    }

    @Override // androidx.media3.exoplayer.upstream.contentsteering.ContentSteeringTracker
    public void start(Uri uri, String str, MediaSourceEventListener.EventDispatcher eventDispatcher) {
        if (str != null) {
            Preconditions.checkState(this.availablePathwayIds.contains(str));
            this.currentPathwayId = str;
        }
        this.isActive = true;
        notifyOnCurrentPathwayUpdated(null, -9223372036854775807L);
        this.steeringManifestTracker.start(uri, new SteeringManifestTrackerCallback(), eventDispatcher);
    }

    @Override // androidx.media3.exoplayer.upstream.contentsteering.ContentSteeringTracker
    public boolean excludeCurrentPathway(long j) {
        if (!this.isActive || this.currentPathwayPriority == null) {
            return false;
        }
        final String str = this.currentPathwayId;
        performPathwayEvaluationAndUpdate(j);
        if (this.currentPathwayId.equals(str)) {
            return false;
        }
        this.excludedPathwayIds.add(str);
        this.handler.postDelayed(new Runnable() { // from class: androidx.media3.exoplayer.hls.HlsContentSteeringTracker$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m9686x600ab36c(str);
            }
        }, j);
        return true;
    }

    @Override // androidx.media3.exoplayer.upstream.contentsteering.ContentSteeringTracker
    public boolean isActive() {
        return this.isActive;
    }

    @Override // androidx.media3.exoplayer.upstream.contentsteering.ContentSteeringTracker
    public void stop() {
        stopInternal();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: expireExclusion, reason: merged with bridge method [inline-methods] */
    public void m9686x600ab36c(String str) {
        Preconditions.checkState(this.isActive);
        this.excludedPathwayIds.remove(str);
        if (this.currentPathwayPriority != null) {
            performPathwayEvaluationAndUpdate(-9223372036854775807L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopInternal() {
        this.steeringManifestTracker.stop();
        this.handler.removeCallbacksAndMessages(null);
        this.isActive = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    @RequiresNonNull({"currentPathwayPriority"})
    public void performPathwayEvaluationAndUpdate(long j) {
        String str = this.currentPathwayId;
        UnmodifiableIterator<String> it = this.currentPathwayPriority.iterator();
        while (it.hasNext()) {
            String next = it.next();
            if (j == -9223372036854775807L || !next.equals(str)) {
                if (this.availablePathwayIds.contains(next) && !this.excludedPathwayIds.contains(next)) {
                    this.currentPathwayId = next;
                    break;
                }
            }
        }
        if (this.currentPathwayId.equals(str)) {
            return;
        }
        notifyOnCurrentPathwayUpdated(str, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void performPathwayClones(ImmutableList<SteeringManifest.PathwayClone> immutableList) {
        UnmodifiableIterator<SteeringManifest.PathwayClone> it = immutableList.iterator();
        while (it.hasNext()) {
            SteeringManifest.PathwayClone next = it.next();
            if (this.availablePathwayIds.contains(next.baseId) && !this.availablePathwayIds.contains(next.id)) {
                ImmutableList.Builder<Uri> builder = new ImmutableList.Builder<>();
                ImmutableList.Builder<Uri> builder2 = new ImmutableList.Builder<>();
                performPathwayClonesForVariants(next, this.variantRedundantGroups, builder, builder2);
                performPathwayClonesForRenditions(next, this.videoRenditionRedundantGroups, builder, builder2);
                performPathwayClonesForRenditions(next, this.audioRenditionRedundantGroups, builder, builder2);
                performPathwayClonesForRenditions(next, this.subtitleRenditionRedundantGroups, builder, builder2);
                this.availablePathwayIds.add(next.id);
                Callback callback = this.callback;
                if (callback != null) {
                    callback.onNewPathwayAvailable(next.id, next.baseId, builder.build(), builder2.build());
                }
            }
        }
    }

    private void performPathwayClonesForVariants(SteeringManifest.PathwayClone pathwayClone, List<HlsRedundantGroup> list, ImmutableList.Builder<Uri> builder, ImmutableList.Builder<Uri> builder2) {
        Uri uriBuild;
        ImmutableMap<String, Uri> immutableMap = pathwayClone.uriReplacement.perVariantUris;
        for (HlsRedundantGroup hlsRedundantGroup : list) {
            Uri uri = (Uri) Preconditions.checkNotNull(hlsRedundantGroup.getPlaylistUrl(pathwayClone.baseId));
            if (immutableMap.containsKey(hlsRedundantGroup.groupKey.stableId)) {
                uriBuild = (Uri) Preconditions.checkNotNull(immutableMap.get(hlsRedundantGroup.groupKey.stableId));
            } else {
                uriBuild = getUriBuilder(uri, pathwayClone.uriReplacement).build();
            }
            if (uriBuild != null) {
                builder.add(uriBuild);
                builder2.add(uri);
            }
        }
    }

    private void performPathwayClonesForRenditions(SteeringManifest.PathwayClone pathwayClone, List<HlsRedundantGroup> list, ImmutableList.Builder<Uri> builder, ImmutableList.Builder<Uri> builder2) {
        Uri uriBuild;
        ImmutableMap<String, Uri> immutableMap = pathwayClone.uriReplacement.perRenditionUris;
        for (HlsRedundantGroup hlsRedundantGroup : list) {
            Uri uri = (Uri) Preconditions.checkNotNull(hlsRedundantGroup.getPlaylistUrl(pathwayClone.baseId));
            if (immutableMap.containsKey(hlsRedundantGroup.groupKey.stableId)) {
                uriBuild = (Uri) Preconditions.checkNotNull(immutableMap.get(hlsRedundantGroup.groupKey.stableId));
            } else {
                uriBuild = getUriBuilder(uri, pathwayClone.uriReplacement).build();
            }
            if (uriBuild != null) {
                builder.add(uriBuild);
                builder2.add(uri);
            }
        }
    }

    private Uri.Builder getUriBuilder(Uri uri, SteeringManifest.UriReplacement uriReplacement) {
        Uri.Builder builderClearQuery = uri.buildUpon().clearQuery();
        if (uriReplacement.host != null) {
            builderClearQuery.authority(uriReplacement.host);
        }
        TreeMap treeMap = new TreeMap();
        for (String str : uri.getQueryParameterNames()) {
            treeMap.put(str, (String) Preconditions.checkNotNull(uri.getQueryParameter(str)));
        }
        treeMap.putAll(uriReplacement.params);
        for (Map.Entry entry : treeMap.entrySet()) {
            builderClearQuery.appendQueryParameter((String) entry.getKey(), (String) entry.getValue());
        }
        return builderClearQuery;
    }

    private void notifyOnCurrentPathwayUpdated(String str, long j) {
        Callback callback = this.callback;
        if (callback != null) {
            callback.onCurrentPathwayUpdated(this.currentPathwayId, str, j);
        }
    }

    private class SteeringManifestTrackerCallback implements SteeringManifestTracker.Callback {
        private SteeringManifestTrackerCallback() {
        }

        @Override // androidx.media3.exoplayer.upstream.contentsteering.SteeringManifestTracker.Callback
        public ImmutableMap<String, String> getSteeringQueryParameters() {
            Preconditions.checkState(HlsContentSteeringTracker.this.isActive);
            return ImmutableMap.of(HlsContentSteeringTracker.PATHWAY_PARAM, HlsContentSteeringTracker.this.currentPathwayId, HlsContentSteeringTracker.THROUGHPUT_PARAM, String.valueOf(HlsContentSteeringTracker.this.bandwidthMeter.getBitrateEstimate()));
        }

        @Override // androidx.media3.exoplayer.upstream.contentsteering.SteeringManifestTracker.Callback
        public void onSteeringManifestUpdated(SteeringManifest steeringManifest) {
            Preconditions.checkState(HlsContentSteeringTracker.this.isActive);
            HlsContentSteeringTracker.this.performPathwayClones(steeringManifest.pathwayClones);
            HlsContentSteeringTracker.this.currentPathwayPriority = steeringManifest.pathwayPriority;
            HlsContentSteeringTracker.this.performPathwayEvaluationAndUpdate(-9223372036854775807L);
        }

        @Override // androidx.media3.exoplayer.upstream.contentsteering.SteeringManifestTracker.Callback
        public void onSteeringManifestLoadError(IOException iOException, boolean z) {
            Preconditions.checkState(HlsContentSteeringTracker.this.isActive);
            if (z && HlsContentSteeringTracker.this.currentPathwayPriority == null) {
                HlsContentSteeringTracker.this.stopInternal();
            }
        }
    }
}
