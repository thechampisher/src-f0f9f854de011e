package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcpf implements zzduv {
    private final zzcoc zza;
    private zzfhf zzb;
    private zzfgj zzc;
    private zzdhw zzd;
    private zzdbg zze;

    /* synthetic */ zzcpf(zzcoc zzcocVar, byte[] bArr) {
        this.zza = zzcocVar;
    }

    @Override // com.google.android.gms.internal.ads.zzduv, com.google.android.gms.internal.ads.zzdbd
    /* JADX INFO: renamed from: zza */
    public final zzduw zzh() {
        zzimc.zzc(this.zzd, zzdhw.class);
        zzimc.zzc(this.zze, zzdbg.class);
        return new zzcpg(this.zza, new zzcye(), new zzflj(), new zzdaf(), new zzdzf(), this.zzd, this.zze, zzeot.zza(), null, this.zzb, this.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzduv
    public final /* synthetic */ zzduv zzb(zzfgj zzfgjVar) {
        this.zzc = zzfgjVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzduv
    public final /* synthetic */ zzduv zzc(zzfhf zzfhfVar) {
        this.zzb = zzfhfVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzduv
    public final /* bridge */ /* synthetic */ zzduv zzd(zzdbg zzdbgVar) {
        this.zze = zzdbgVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzduv
    public final /* bridge */ /* synthetic */ zzduv zze(zzdhw zzdhwVar) {
        this.zzd = zzdhwVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzduv, com.google.android.gms.internal.ads.zzdbd
    public final /* synthetic */ zzdbd zzi(zzfgj zzfgjVar) {
        this.zzc = zzfgjVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzduv, com.google.android.gms.internal.ads.zzdbd
    public final /* synthetic */ zzdbd zzj(zzfhf zzfhfVar) {
        this.zzb = zzfhfVar;
        return this;
    }
}
