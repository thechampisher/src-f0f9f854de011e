package com.gunes.tv;

import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ChannelListFragmentEpg.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\"\n\u0000\n\u0002\u0010\b\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001BI\u0012\u0014\u0010\u0002\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u0003\u0012\u0014\u0010\u0005\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u0003\u0012\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00040\u0007\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\u0017\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u0003HÆ\u0003J\u0017\u0010\u0014\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u0003HÆ\u0003J\u000f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00040\u0007HÆ\u0003J\t\u0010\u0016\u001a\u00020\tHÆ\u0003JS\u0010\u0017\u001a\u00020\u00002\u0016\b\u0002\u0010\u0002\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u00032\u0016\b\u0002\u0010\u0005\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u00032\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00040\u00072\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\tHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0004HÖ\u0001R\u001f\u0010\u0002\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u001f\u0010\u0005\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0017\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00040\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/EpgUpdateResult;", "", "summaryUpdates", "", "", "fullUpdates", "changedChannelIds", "", "matched", "", "<init>", "(Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;I)V", "getSummaryUpdates", "()Ljava/util/Map;", "getFullUpdates", "getChangedChannelIds", "()Ljava/util/Set;", "getMatched", "()I", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class EpgUpdateResult {
    public static final int $stable = 8;
    private final Set<String> changedChannelIds;
    private final Map<String, String> fullUpdates;
    private final int matched;
    private final Map<String, String> summaryUpdates;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ EpgUpdateResult copy$default(EpgUpdateResult epgUpdateResult, Map map, Map map2, Set set, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            map = epgUpdateResult.summaryUpdates;
        }
        if ((i2 & 2) != 0) {
            map2 = epgUpdateResult.fullUpdates;
        }
        if ((i2 & 4) != 0) {
            set = epgUpdateResult.changedChannelIds;
        }
        if ((i2 & 8) != 0) {
            i = epgUpdateResult.matched;
        }
        return epgUpdateResult.copy(map, map2, set, i);
    }

    public final Map<String, String> component1() {
        return this.summaryUpdates;
    }

    public final Map<String, String> component2() {
        return this.fullUpdates;
    }

    public final Set<String> component3() {
        return this.changedChannelIds;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final int getMatched() {
        return this.matched;
    }

    public final EpgUpdateResult copy(Map<String, String> summaryUpdates, Map<String, String> fullUpdates, Set<String> changedChannelIds, int matched) {
        Intrinsics.checkNotNullParameter(summaryUpdates, "summaryUpdates");
        Intrinsics.checkNotNullParameter(fullUpdates, "fullUpdates");
        Intrinsics.checkNotNullParameter(changedChannelIds, "changedChannelIds");
        return new EpgUpdateResult(summaryUpdates, fullUpdates, changedChannelIds, matched);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof EpgUpdateResult)) {
            return false;
        }
        EpgUpdateResult epgUpdateResult = (EpgUpdateResult) other;
        return Intrinsics.areEqual(this.summaryUpdates, epgUpdateResult.summaryUpdates) && Intrinsics.areEqual(this.fullUpdates, epgUpdateResult.fullUpdates) && Intrinsics.areEqual(this.changedChannelIds, epgUpdateResult.changedChannelIds) && this.matched == epgUpdateResult.matched;
    }

    public int hashCode() {
        return (((((this.summaryUpdates.hashCode() * 31) + this.fullUpdates.hashCode()) * 31) + this.changedChannelIds.hashCode()) * 31) + Integer.hashCode(this.matched);
    }

    public String toString() {
        return "EpgUpdateResult(summaryUpdates=" + this.summaryUpdates + ", fullUpdates=" + this.fullUpdates + ", changedChannelIds=" + this.changedChannelIds + ", matched=" + this.matched + ")";
    }

    public EpgUpdateResult(Map<String, String> summaryUpdates, Map<String, String> fullUpdates, Set<String> changedChannelIds, int i) {
        Intrinsics.checkNotNullParameter(summaryUpdates, "summaryUpdates");
        Intrinsics.checkNotNullParameter(fullUpdates, "fullUpdates");
        Intrinsics.checkNotNullParameter(changedChannelIds, "changedChannelIds");
        this.summaryUpdates = summaryUpdates;
        this.fullUpdates = fullUpdates;
        this.changedChannelIds = changedChannelIds;
        this.matched = i;
    }

    public final Map<String, String> getSummaryUpdates() {
        return this.summaryUpdates;
    }

    public final Map<String, String> getFullUpdates() {
        return this.fullUpdates;
    }

    public final Set<String> getChangedChannelIds() {
        return this.changedChannelIds;
    }

    public final int getMatched() {
        return this.matched;
    }
}
