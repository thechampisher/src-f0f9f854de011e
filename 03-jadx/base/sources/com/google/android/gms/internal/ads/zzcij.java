package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcij extends zzcif {
    public zzcij(zzcgs zzcgsVar) {
        super(zzcgsVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcif
    public final boolean zze(String str) {
        String strZzg = com.google.android.gms.ads.internal.util.client.zzf.zzg(str);
        zzcgs zzcgsVar = (zzcgs) this.zzc.get();
        if (zzcgsVar != null && strZzg != null) {
            zzcgsVar.zzt(strZzg, this);
        }
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzi("VideoStreamNoopCache is doing nothing.");
        zzq(str, strZzg, "noop", "Noop cache is a noop.");
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzcif
    public final void zzl() {
    }
}
