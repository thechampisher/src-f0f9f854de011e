package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdtx {
    private final zzdbu zza;
    private final zzddd zzb;
    private final zzddq zzc;
    private final zzdeh zzd;
    private final zzdha zze;
    private final zzfjk zzf;
    private final zzfjn zzg;
    private final zzcso zzh;

    public zzdtx(zzdbu zzdbuVar, zzddd zzdddVar, zzddq zzddqVar, zzdeh zzdehVar, zzdha zzdhaVar, zzfjk zzfjkVar, zzfjn zzfjnVar, zzcso zzcsoVar) {
        this.zza = zzdbuVar;
        this.zzb = zzdddVar;
        this.zzc = zzddqVar;
        this.zzd = zzdehVar;
        this.zze = zzdhaVar;
        this.zzf = zzfjkVar;
        this.zzg = zzfjnVar;
        this.zzh = zzcsoVar;
    }

    public final void zza(zzduc zzducVar) {
        final zzddd zzdddVar = this.zzb;
        zzdtq zzdtqVarZzk = zzducVar.zzk();
        Objects.requireNonNull(zzdddVar);
        zzdtqVarZzk.zzm(this.zza, this.zzc, this.zzd, this.zze, new com.google.android.gms.ads.internal.overlay.zzad() { // from class: com.google.android.gms.internal.ads.zzdtw
            @Override // com.google.android.gms.ads.internal.overlay.zzad
            public final /* synthetic */ void zzl() {
                zzdddVar.zzb();
            }
        });
        zzducVar.zzg(this.zzf, this.zzg, this.zzh);
    }
}
