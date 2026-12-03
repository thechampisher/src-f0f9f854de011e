package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import android.view.View;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdmy implements zzdbw, zzdji {
    private final zzcdb zza;
    private final Context zzb;
    private final zzcde zzc;
    private final View zzd;
    private String zze;
    private final zzbha.zza.EnumC0105zza zzf;
    private final zzfjk zzg;

    public zzdmy(zzcdb zzcdbVar, Context context, zzcde zzcdeVar, View view, zzbha.zza.EnumC0105zza enumC0105zza, zzfjk zzfjkVar) {
        this.zza = zzcdbVar;
        this.zzb = context;
        this.zzc = zzcdeVar;
        this.zzd = view;
        this.zzf = enumC0105zza;
        this.zzg = zzfjkVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    @ParametersAreNonnullByDefault
    public final void zzd(zzcau zzcauVar, String str, String str2) {
        zzcde zzcdeVar = this.zzc;
        Context context = this.zzb;
        if (zzcdeVar.zza(context) && this.zzg.zzaG) {
            try {
                zzcdeVar.zzo(context, zzcdeVar.zzj(context), this.zza.zzb(), zzcauVar.zzb(), zzcauVar.zzc());
            } catch (RemoteException e) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzj("Remote Exception to get reward item.", e);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdK() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzds() {
        if (this.zzg.zzaG) {
            this.zza.zza(false);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdt() {
        if (this.zzg.zzaG) {
            View view = this.zzd;
            if (view != null && this.zze != null) {
                this.zzc.zzg(view.getContext(), this.zze);
            }
            this.zza.zza(true);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zze() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzf() {
    }

    @Override // com.google.android.gms.internal.ads.zzdji
    public final void zzg() {
    }

    @Override // com.google.android.gms.internal.ads.zzdji
    public final void zzh() {
        zzbha.zza.EnumC0105zza enumC0105zza = this.zzf;
        if (enumC0105zza != zzbha.zza.EnumC0105zza.APP_OPEN && this.zzg.zzaG) {
            String strZzf = this.zzc.zzf(this.zzb);
            this.zze = strZzf;
            zzbha.zza.EnumC0105zza enumC0105zza2 = zzbha.zza.EnumC0105zza.REWARD_BASED_VIDEO_AD;
            String.valueOf(strZzf);
            this.zze = String.valueOf(strZzf).concat(enumC0105zza == enumC0105zza2 ? "/Rewarded" : "/Interstitial");
        }
    }
}
