package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.Collections;
import java.util.Set;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzdli {
    private final zzdmt zza;
    private final zzcjz zzb;

    public zzdli(zzdmt zzdmtVar, zzcjz zzcjzVar) {
        this.zza = zzdmtVar;
        this.zzb = zzcjzVar;
    }

    public final zzdmt zza() {
        return this.zza;
    }

    public final zzcjz zzb() {
        return this.zzb;
    }

    public final View zzc() {
        zzcjz zzcjzVar = this.zzb;
        if (zzcjzVar != null) {
            return zzcjzVar.zzD();
        }
        return null;
    }

    public final View zzd() {
        zzcjz zzcjzVar = this.zzb;
        if (zzcjzVar == null) {
            return null;
        }
        return zzcjzVar.zzD();
    }

    public Set zze(zzdap zzdapVar) {
        return Collections.singleton(new zzdjv(zzdapVar, zzcew.zzh));
    }

    public Set zzf(zzdap zzdapVar) {
        return Collections.singleton(new zzdjv(zzdapVar, zzcew.zzh));
    }

    public final zzdjv zzg(Executor executor) {
        final zzcjz zzcjzVar = this.zzb;
        return new zzdjv(new zzdgt() { // from class: com.google.android.gms.internal.ads.zzdlg
            @Override // com.google.android.gms.internal.ads.zzdgt
            public final /* synthetic */ void zza() {
                com.google.android.gms.ads.internal.overlay.zzm zzmVarZzL;
                zzcjz zzcjzVar2 = zzcjzVar;
                if (zzcjzVar2 == null || (zzmVarZzL = zzcjzVar2.zzL()) == null) {
                    return;
                }
                zzmVarZzL.zzb();
            }
        }, executor);
    }
}
