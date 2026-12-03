package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzsx {
    private final Context zza;
    private final zzqa zzb;
    private boolean zzc;
    private zzsw zzd;
    private zzqu zze;
    private zzsz zzf;
    private zzsu zzg;

    @Deprecated
    public zzsx() {
        this.zza = null;
        this.zzb = zzqa.zza;
    }

    public final zzte zza() {
        zzgsj.zzi(!this.zzc);
        this.zzc = true;
        if (this.zzf == null) {
            this.zzf = new zzsz(new zzco[0]);
        }
        if (this.zze == null) {
            if (this.zzg == null) {
                this.zzg = new zzsu(this.zza);
            }
            if (this.zzd == null) {
                this.zzd = zzsw.zza;
            }
            Context context = this.zza;
            zzso zzsoVar = new zzso(context);
            zzsoVar.zzb(context != null ? null : this.zzb);
            zzsoVar.zzf(this.zzg);
            zzsoVar.zza(this.zzd);
            this.zze = zzsoVar.zzc();
        } else {
            zzgsj.zzi(this.zzg == null);
            zzgsj.zzi(this.zzd == null);
        }
        return new zzte(this, null);
    }

    final /* synthetic */ Context zzb() {
        return this.zza;
    }

    final /* synthetic */ zzqu zzc() {
        return this.zze;
    }

    final /* synthetic */ zzsz zzd() {
        return this.zzf;
    }

    public zzsx(Context context) {
        this.zza = context;
        this.zzb = zzqa.zza;
    }
}
