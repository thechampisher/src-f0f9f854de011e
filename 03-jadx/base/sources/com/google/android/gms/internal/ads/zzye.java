package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzye implements zzaav {
    public long zza;
    public long zzb;
    public zzaau zzc;
    public zzye zzd;

    public zzye(long j, int i) {
        zza(j, 65536);
    }

    public final void zza(long j, int i) {
        zzgsj.zzi(this.zzc == null);
        this.zza = j;
        this.zzb = j + 65536;
    }

    public final int zzb(long j) {
        long j2 = j - this.zza;
        int i = this.zzc.zzb;
        return (int) j2;
    }

    public final zzye zzc() {
        this.zzc = null;
        zzye zzyeVar = this.zzd;
        this.zzd = null;
        return zzyeVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaav
    public final zzaav zze() {
        zzye zzyeVar = this.zzd;
        if (zzyeVar == null || zzyeVar.zzc == null) {
            return null;
        }
        return zzyeVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaav
    public final zzaau zzd() {
        zzaau zzaauVar = this.zzc;
        zzaauVar.getClass();
        return zzaauVar;
    }
}
