package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.formats.AdManagerAdViewOptions;
import com.google.android.gms.ads.formats.PublisherAdViewOptions;
import java.util.ArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeri extends com.google.android.gms.ads.internal.client.zzbp {
    final zzfkc zza;
    final zzdph zzb;
    private final Context zzc;
    private final zzcmo zzd;
    private com.google.android.gms.ads.internal.client.zzbh zze;

    public zzeri(zzcmo zzcmoVar, Context context, String str) {
        zzfkc zzfkcVar = new zzfkc();
        this.zza = zzfkcVar;
        this.zzb = new zzdph();
        this.zzd = zzcmoVar;
        zzfkcVar.zzg(str);
        this.zzc = context;
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final com.google.android.gms.ads.internal.client.zzbn zze() {
        zzdpi zzdpiVarZzg = this.zzb.zzg();
        ArrayList arrayListZzh = zzdpiVarZzg.zzh();
        zzfkc zzfkcVar = this.zza;
        zzfkcVar.zzm(arrayListZzh);
        zzfkcVar.zzn(zzdpiVarZzg.zzi());
        if (zzfkcVar.zzf() == null) {
            zzfkcVar.zzc(com.google.android.gms.ads.internal.client.zzr.zzb());
        }
        return new zzerj(this.zzc, this.zzd, zzfkcVar, zzdpiVarZzg, this.zze);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzf(com.google.android.gms.ads.internal.client.zzbh zzbhVar) {
        this.zze = zzbhVar;
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzg(zzbme zzbmeVar) {
        this.zzb.zzb(zzbmeVar);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzh(zzbmh zzbmhVar) {
        this.zzb.zza(zzbmhVar);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzi(String str, zzbmn zzbmnVar, zzbmk zzbmkVar) {
        this.zzb.zzf(str, zzbmnVar, zzbmkVar);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzj(zzbky zzbkyVar) {
        this.zza.zzo(zzbkyVar);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzk(zzbmr zzbmrVar, com.google.android.gms.ads.internal.client.zzr zzrVar) {
        this.zzb.zzd(zzbmrVar);
        this.zza.zzc(zzrVar);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzl(PublisherAdViewOptions publisherAdViewOptions) {
        this.zza.zzr(publisherAdViewOptions);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzm(zzbmu zzbmuVar) {
        this.zzb.zzc(zzbmuVar);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzn(zzbrg zzbrgVar) {
        this.zza.zzq(zzbrgVar);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzo(zzbrp zzbrpVar) {
        this.zzb.zze(zzbrpVar);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzp(AdManagerAdViewOptions adManagerAdViewOptions) {
        this.zza.zzs(adManagerAdViewOptions);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbq
    public final void zzq(com.google.android.gms.ads.internal.client.zzcp zzcpVar) {
        this.zza.zzZ(zzcpVar);
    }
}
