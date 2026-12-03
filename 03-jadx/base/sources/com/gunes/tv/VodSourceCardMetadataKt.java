package com.gunes.tv;

import android.content.Context;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: VodSourceCardMetadata.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a \u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00050\u0001H\u0000¨\u0006\u0006"}, d2 = {"buildVodSourceCardUiModels", "", "Lcom/gunes/tv/VodSourceCardUiModel;", "Landroid/content/Context;", "summaries", "Lcom/gunes/tv/VodSourceCardSummary;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class VodSourceCardMetadataKt {
    public static final List<VodSourceCardUiModel> buildVodSourceCardUiModels(Context context, List<VodSourceCardSummary> summaries) {
        Intrinsics.checkNotNullParameter(context, "<this>");
        Intrinsics.checkNotNullParameter(summaries, "summaries");
        List<VodSourceCardSummary> list = summaries;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (VodSourceCardSummary vodSourceCardSummary : list) {
            arrayList.add(new VodSourceCardUiModel(vodSourceCardSummary.getSource(), vodSourceCardSummary.getMovieCount(), vodSourceCardSummary.getSeriesCount(), VodSourceCardMetadataStore.INSTANCE.getBadgeText(context, vodSourceCardSummary.getSource())));
        }
        return arrayList;
    }
}
