package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcoj implements zzcvu {
    private final zzcoc zza;
    private zzfhf zzb;
    private zzfgj zzc;
    private zzdhw zzd;
    private zzdbg zze;
    private zzeqn zzf;
    private zzcwq zzg;
    private zzeor zzh;
    private zzcun zzi;
    private zzdnc zzj;

    /* synthetic */ zzcoj(zzcoc zzcocVar, byte[] bArr) {
        this.zza = zzcocVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu, com.google.android.gms.internal.ads.zzdbd
    /* JADX INFO: renamed from: zza */
    public final zzcvv zzh() {
        zzimc.zzc(this.zzd, zzdhw.class);
        zzimc.zzc(this.zze, zzdbg.class);
        zzimc.zzc(this.zzf, zzeqn.class);
        zzimc.zzc(this.zzg, zzcwq.class);
        if (this.zzh == null) {
            this.zzh = zzeot.zza();
        }
        zzimc.zzc(this.zzi, zzcun.class);
        zzimc.zzc(this.zzj, zzdnc.class);
        return new zzcok(this.zza, this.zzi, this.zzj, new zzcye(), new zzflj(), new zzdaf(), new zzdzf(), this.zzd, this.zze, this.zzh, this.zzf, this.zzg, null, this.zzb, this.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzcvu
    public final /* synthetic */ zzcvu zzb(zzfgj zzfgjVar) {
        this.zzc = zzfgjVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu
    public final /* synthetic */ zzcvu zzc(zzfhf zzfhfVar) {
        this.zzb = zzfhfVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu
    public final /* bridge */ /* synthetic */ zzcvu zzd(zzdnc zzdncVar) {
        this.zzj = zzdncVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu
    public final /* bridge */ /* synthetic */ zzcvu zze(zzcun zzcunVar) {
        this.zzi = zzcunVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu
    public final /* bridge */ /* synthetic */ zzcvu zzf(zzeor zzeorVar) {
        this.zzh = zzeorVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu
    public final /* bridge */ /* synthetic */ zzcvu zzg(zzcwq zzcwqVar) {
        this.zzg = zzcwqVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu, com.google.android.gms.internal.ads.zzdbd
    public final /* synthetic */ zzdbd zzi(zzfgj zzfgjVar) {
        this.zzc = zzfgjVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu, com.google.android.gms.internal.ads.zzdbd
    public final /* synthetic */ zzdbd zzj(zzfhf zzfhfVar) {
        this.zzb = zzfhfVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu
    public final /* bridge */ /* synthetic */ zzcvu zzk(zzeqn zzeqnVar) {
        this.zzf = zzeqnVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu
    public final /* bridge */ /* synthetic */ zzcvu zzl(zzdbg zzdbgVar) {
        this.zze = zzdbgVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzcvu
    public final /* bridge */ /* synthetic */ zzcvu zzm(zzdhw zzdhwVar) {
        this.zzd = zzdhwVar;
        return this;
    }
}
