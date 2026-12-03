package com.gunes.tv;

import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: VodProgressLookup.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u001e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\u0003\u001a)\u0010\u0002\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00042\b\b\u0002\u0010\u0006\u001a\u00020\u0004H\u0000¢\u0006\u0002\u0010\u0007\u001a'\u0010\b\u001a\u0004\u0018\u00010\u0001*\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u00010\t2\u0006\u0010\u000b\u001a\u00020\nH\u0000¢\u0006\u0002\u0010\f\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0086T¢\u0006\u0002\n\u0000¨\u0006\r"}, d2 = {"WATCHED_PROGRESS_THRESHOLD", "", "computeVisiblePlaybackProgress", "lastPositionMs", "", "durationMs", "minPositionMs", "(JJJ)Ljava/lang/Integer;", "resolveProgressForStream", "", "", "streamId", "(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/Integer;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class VodProgressLookupKt {
    public static final int WATCHED_PROGRESS_THRESHOLD = 98;

    public static /* synthetic */ Integer computeVisiblePlaybackProgress$default(long j, long j2, long j3, int i, Object obj) {
        if ((i & 4) != 0) {
            j3 = 5000;
        }
        return computeVisiblePlaybackProgress(j, j2, j3);
    }

    public static final Integer computeVisiblePlaybackProgress(long j, long j2, long j3) {
        if (j <= j3 || j2 <= 0) {
            return null;
        }
        return Integer.valueOf(RangesKt.coerceIn((int) ((j * ((long) 100)) / j2), 1, 100));
    }

    public static final Integer resolveProgressForStream(Map<String, Integer> map, String streamId) {
        Intrinsics.checkNotNullParameter(map, "<this>");
        Intrinsics.checkNotNullParameter(streamId, "streamId");
        Integer num = map.get(streamId);
        if (num != null) {
            return Integer.valueOf(num.intValue());
        }
        List<String> listBuildVodStreamLookupPrefixes = VodStreamIdsKt.buildVodStreamLookupPrefixes(streamId);
        Iterator<String> it = listBuildVodStreamLookupPrefixes.iterator();
        while (it.hasNext()) {
            Integer num2 = map.get(it.next());
            if (num2 != null) {
                return Integer.valueOf(num2.intValue());
            }
        }
        if (listBuildVodStreamLookupPrefixes.isEmpty()) {
            return null;
        }
        HashSet hashSet = CollectionsKt.toHashSet(listBuildVodStreamLookupPrefixes);
        for (Map.Entry<String, Integer> entry : map.entrySet()) {
            String key = entry.getKey();
            int iIntValue = entry.getValue().intValue();
            List<String> listBuildVodStreamLookupPrefixes2 = VodStreamIdsKt.buildVodStreamLookupPrefixes(key);
            if (!(listBuildVodStreamLookupPrefixes2 instanceof Collection) || !listBuildVodStreamLookupPrefixes2.isEmpty()) {
                Iterator<T> it2 = listBuildVodStreamLookupPrefixes2.iterator();
                while (it2.hasNext()) {
                    if (hashSet.contains((String) it2.next())) {
                        return Integer.valueOf(iIntValue);
                    }
                }
            }
        }
        return null;
    }
}
