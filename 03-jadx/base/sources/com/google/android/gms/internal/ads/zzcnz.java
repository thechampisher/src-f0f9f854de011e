package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcnz implements zzdng {
    private final zzcoc zza;
    private zzfhf zzb;
    private zzfgj zzc;
    private zzdhw zzd;
    private zzdbg zze;
    private zzdnc zzf;
    private zzcun zzg;

    /* synthetic */ zzcnz(zzcoc zzcocVar, byte[] bArr) {
        this.zza = zzcocVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdng, com.google.android.gms.internal.ads.zzdbd
    /* JADX INFO: renamed from: zza */
    public final zzdnh zzh() {
        zzimc.zzc(this.zzd, zzdhw.class);
        zzimc.zzc(this.zze, zzdbg.class);
        zzimc.zzc(this.zzf, zzdnc.class);
        zzimc.zzc(this.zzg, zzcun.class);
        return new zzcoa(this.zza, this.zzg, this.zzf, new zzcye(), new zzflj(), new zzdaf(), new zzdzf(), this.zzd, this.zze, zzeot.zza(), null, this.zzb, this.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzdng
    public final /* synthetic */ zzdng zzb(zzfgj zzfgjVar) {
        this.zzc = zzfgjVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzdng
    public final /* synthetic */ zzdng zzc(zzfhf zzfhfVar) {
        this.zzb = zzfhfVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzdng
    public final /* bridge */ /* synthetic */ zzdng zzd(zzcun zzcunVar) {
        this.zzg = zzcunVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzdng
    public final /* bridge */ /* synthetic */ zzdng zze(zzdnc zzdncVar) {
        this.zzf = zzdncVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzdng
    public final /* bridge */ /* synthetic */ zzdng zzf(zzdbg zzdbgVar) {
        this.zze = zzdbgVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzdng
    public final /* bridge */ /* synthetic */ zzdng zzg(zzdhw zzdhwVar) {
        this.zzd = zzdhwVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzdng, com.google.android.gms.internal.ads.zzdbd
    public final /* synthetic */ zzdbd zzi(zzfgj zzfgjVar) {
        this.zzc = zzfgjVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzdng, com.google.android.gms.internal.ads.zzdbd
    public final /* synthetic */ zzdbd zzj(zzfhf zzfhfVar) {
        this.zzb = zzfhfVar;
        return this;
    }
}
