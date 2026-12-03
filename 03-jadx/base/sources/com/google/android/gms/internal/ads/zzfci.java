package com.google.android.gms.internal.ads;

import android.util.Base64;
import androidx.privacysandbox.ads.adservices.topics.GetTopicsResponse;
import androidx.privacysandbox.ads.adservices.topics.Topic;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzfci implements zzhad {
    static final /* synthetic */ zzfci zza = new zzfci();

    private /* synthetic */ zzfci() {
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final /* synthetic */ ListenableFuture zza(Object obj) {
        GetTopicsResponse getTopicsResponse = (GetTopicsResponse) obj;
        if (getTopicsResponse == null) {
            return zzhav.zza(new zzfck("", 1, null));
        }
        zzigy zzigyVarZzc = zzigz.zzc();
        for (Topic topic : getTopicsResponse.getTopics()) {
            zzigw zzigwVarZzc = zzigx.zzc();
            zzigwVarZzc.zza(topic.getTopicId());
            zzigwVarZzc.zzb(topic.getModelVersion());
            zzigwVarZzc.zzc(topic.getTaxonomyVersion());
            zzigyVarZzc.zza((zzigx) zzigwVarZzc.zzbu());
        }
        return zzhav.zza(new zzfck(Base64.encodeToString(((zzigz) zzigyVarZzc.zzbu()).zzaN(), 1), 1, null));
    }
}
