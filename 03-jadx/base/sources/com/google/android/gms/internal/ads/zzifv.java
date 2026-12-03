package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzifv extends zzift {
    zzifv() {
    }

    @Override // com.google.android.gms.internal.ads.zzift
    final /* bridge */ /* synthetic */ void zza(Object obj, int i, long j) {
        ((zzifu) obj).zzk(i << 3, Long.valueOf(j));
    }

    @Override // com.google.android.gms.internal.ads.zzift
    final /* bridge */ /* synthetic */ void zzb(Object obj, int i, int i2) {
        ((zzifu) obj).zzk((i << 3) | 5, Integer.valueOf(i2));
    }

    @Override // com.google.android.gms.internal.ads.zzift
    final /* bridge */ /* synthetic */ void zzc(Object obj, int i, long j) {
        ((zzifu) obj).zzk((i << 3) | 1, Long.valueOf(j));
    }

    @Override // com.google.android.gms.internal.ads.zzift
    final /* bridge */ /* synthetic */ void zzd(Object obj, int i, zzibz zzibzVar) {
        ((zzifu) obj).zzk((i << 3) | 2, zzibzVar);
    }

    @Override // com.google.android.gms.internal.ads.zzift
    final /* bridge */ /* synthetic */ void zze(Object obj, int i, Object obj2) {
        ((zzifu) obj).zzk((i << 3) | 3, (zzifu) obj2);
    }

    @Override // com.google.android.gms.internal.ads.zzift
    final /* synthetic */ Object zzf() {
        return zzifu.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzift
    final /* synthetic */ Object zzg(Object obj) {
        zzifu zzifuVar = (zzifu) obj;
        zzifuVar.zzd();
        return zzifuVar;
    }

    @Override // com.google.android.gms.internal.ads.zzift
    final /* bridge */ /* synthetic */ Object zzh(Object obj) {
        zzidd zziddVar = (zzidd) obj;
        zzifu zzifuVar = zziddVar.zzt;
        if (zzifuVar != zzifu.zza()) {
            return zzifuVar;
        }
        zzifu zzifuVarZzb = zzifu.zzb();
        zziddVar.zzt = zzifuVarZzb;
        return zzifuVarZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzift
    final /* synthetic */ void zzi(Object obj, Object obj2) {
        ((zzidd) obj).zzt = (zzifu) obj2;
    }

    @Override // com.google.android.gms.internal.ads.zzift
    final void zzj(Object obj) {
        ((zzidd) obj).zzt.zzd();
    }
}
