package com.google.android.gms.internal.ads;

import android.database.sqlite.SQLiteDatabase;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeiu implements zzfoq {
    private final zzeii zza;
    private final zzeim zzb;

    zzeiu(zzeii zzeiiVar, zzeim zzeimVar) {
        this.zza = zzeiiVar;
        this.zzb = zzeimVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdL(zzfoj zzfojVar, String str) {
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdM(zzfoj zzfojVar, String str) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhh)).booleanValue()) {
            if (zzfoj.RENDERER == zzfojVar) {
                this.zza.zzg(com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime());
                return;
            }
            if (zzfoj.PRELOADED_LOADER == zzfojVar || zzfoj.SERVER_TRANSACTION == zzfojVar) {
                zzeii zzeiiVar = this.zza;
                zzeiiVar.zza(com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime());
                final zzeim zzeimVar = this.zzb;
                final long jZzb = zzeiiVar.zzb();
                zzeimVar.zza.zza(new zzfnp() { // from class: com.google.android.gms.internal.ads.zzeil
                    @Override // com.google.android.gms.internal.ads.zzfnp
                    public final /* synthetic */ Object zza(Object obj) {
                        SQLiteDatabase sQLiteDatabase = (SQLiteDatabase) obj;
                        if (zzeimVar.zzf()) {
                            return null;
                        }
                        long j = jZzb;
                        zzbha.zzaf.zza.C0107zza c0107zzaZzz = zzbha.zzaf.zza.zzz();
                        c0107zzaZzz.zzad(j);
                        byte[] bArrZzaN = c0107zzaZzz.zzbu().zzaN();
                        zzeit.zzf(sQLiteDatabase, false, false);
                        zzeit.zze(sQLiteDatabase, j, bArrZzaN);
                        return null;
                    }
                });
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdN(zzfoj zzfojVar, String str, Throwable th) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhh)).booleanValue() && zzfoj.RENDERER == zzfojVar) {
            zzeii zzeiiVar = this.zza;
            if (zzeiiVar.zzh() != 0) {
                zzeiiVar.zzi(com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - zzeiiVar.zzh());
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdO(zzfoj zzfojVar, String str) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhh)).booleanValue() && zzfoj.RENDERER == zzfojVar) {
            zzeii zzeiiVar = this.zza;
            if (zzeiiVar.zzh() != 0) {
                zzeiiVar.zzi(com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - zzeiiVar.zzh());
            }
        }
    }
}
