package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Database.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002¨\u0006\u0003"}, d2 = {"toListSummary", "Lcom/gunes/tv/VodListSummary;", "Lcom/gunes/tv/VodItem;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class DatabaseKt {
    public static final VodListSummary toListSummary(VodItem vodItem) {
        Intrinsics.checkNotNullParameter(vodItem, "<this>");
        return new VodListSummary(vodItem.getId(), vodItem.getSourceId(), vodItem.getStreamId(), vodItem.getName(), vodItem.getPosterUrl(), vodItem.getType(), vodItem.getCategory(), vodItem.getContainerExtension(), vodItem.getYear(), vodItem.getImdb(), vodItem.getImdbId());
    }
}
