package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzduh {
    private final zzdbu zza;
    private final zzddd zzb;
    private final zzddq zzc;
    private final zzdeh zzd;
    private final zzdha zze;
    private final zzdkb zzf;
    private final zzdyq zzg;
    private final zzfrf zzh;
    private final zzejl zzi;
    private final zzcso zzj;

    zzduh(zzdbu zzdbuVar, zzddd zzdddVar, zzddq zzddqVar, zzdeh zzdehVar, zzdha zzdhaVar, zzdkb zzdkbVar, zzdyq zzdyqVar, zzfrf zzfrfVar, zzejl zzejlVar, zzcso zzcsoVar) {
        this.zza = zzdbuVar;
        this.zzb = zzdddVar;
        this.zzc = zzddqVar;
        this.zzd = zzdehVar;
        this.zze = zzdhaVar;
        this.zzf = zzdkbVar;
        this.zzg = zzdyqVar;
        this.zzh = zzfrfVar;
        this.zzi = zzejlVar;
        this.zzj = zzcsoVar;
    }

    public final void zza(zzdui zzduiVar, zzcjz zzcjzVar) throws Throwable {
        zzduf zzdufVarZzb = zzduiVar.zzb();
        final zzddd zzdddVar = this.zzb;
        Objects.requireNonNull(zzdddVar);
        zzdufVarZzb.zzn(this.zza, this.zzc, this.zzd, this.zze, new com.google.android.gms.ads.internal.overlay.zzad() { // from class: com.google.android.gms.internal.ads.zzdug
            @Override // com.google.android.gms.ads.internal.overlay.zzad
            public final /* synthetic */ void zzl() {
                zzdddVar.zzb();
            }
        }, this.zzf);
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlA)).booleanValue() || zzcjzVar == null || zzcjzVar.zzP() == null) {
            return;
        }
        zzclx zzclxVarZzP = zzcjzVar.zzP();
        zzcso zzcsoVar = this.zzj;
        zzejl zzejlVar = this.zzi;
        zzclxVarZzP.zzd(zzcsoVar, zzejlVar, this.zzh);
        zzclxVarZzP.zze(zzcsoVar, zzejlVar, this.zzg);
    }
}
