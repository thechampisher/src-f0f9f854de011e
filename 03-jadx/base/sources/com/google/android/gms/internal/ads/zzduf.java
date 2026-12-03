package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzduf extends zzdtq implements zzdkd {
    private zzdkd zza;

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final synchronized void zzdR() {
        zzdkd zzdkdVar = this.zza;
        if (zzdkdVar != null) {
            zzdkdVar.zzdR();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final synchronized void zzdu() {
        zzdkd zzdkdVar = this.zza;
        if (zzdkdVar != null) {
            zzdkdVar.zzdu();
        }
    }

    protected final synchronized void zzn(com.google.android.gms.ads.internal.client.zza zzaVar, zzbnl zzbnlVar, com.google.android.gms.ads.internal.overlay.zzr zzrVar, zzbnn zzbnnVar, com.google.android.gms.ads.internal.overlay.zzad zzadVar, zzdkd zzdkdVar) throws Throwable {
        try {
            try {
                super.zzm(zzaVar, zzbnlVar, zzrVar, zzbnnVar, zzadVar);
                this.zza = zzdkdVar;
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            throw th;
        }
    }
}
