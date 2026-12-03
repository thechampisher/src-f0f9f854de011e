package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.HashSet;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfeb implements zzilu {
    public static zzfbs zza(Context context, zzcdx zzcdxVar, zzcdy zzcdyVar, Object obj, zzfcu zzfcuVar, zzfdo zzfdoVar, zzilo zziloVar, zzilo zziloVar2, zzilo zziloVar3, zzilo zziloVar4, zzilo zziloVar5, zzilo zziloVar6, zzilo zziloVar7, Executor executor, zzfpj zzfpjVar) {
        HashSet hashSet = new HashSet();
        hashSet.add((zzfdh) obj);
        hashSet.add(zzfcuVar);
        hashSet.add(zzfdoVar);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgM)).booleanValue()) {
            hashSet.add((zzfbp) zziloVar.zzb());
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgN)).booleanValue()) {
            hashSet.add((zzfbp) zziloVar2.zzb());
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgP)).booleanValue()) {
            hashSet.add((zzfbp) zziloVar4.zzb());
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgQ)).booleanValue()) {
            hashSet.add((zzfbp) zziloVar5.zzb());
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdV)).booleanValue()) {
            hashSet.add((zzfbp) zziloVar7.zzb());
        }
        return new zzfbs(context, executor, hashSet, zzfpjVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        throw null;
    }
}
