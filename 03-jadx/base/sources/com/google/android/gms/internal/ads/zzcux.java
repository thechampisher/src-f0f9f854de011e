package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzcux {
    private final zzcww zza;
    private final View zzb;
    private final zzfjl zzc;
    private final zzcjz zzd;

    public zzcux(View view, zzcjz zzcjzVar, zzcww zzcwwVar, zzfjl zzfjlVar) {
        this.zzb = view;
        this.zzd = zzcjzVar;
        this.zza = zzcwwVar;
        this.zzc = zzfjlVar;
    }

    public final zzcjz zza() {
        return this.zzd;
    }

    public final View zzb() {
        return this.zzb;
    }

    public final zzcww zzc() {
        return this.zza;
    }

    public final zzfjl zzd() {
        return this.zzc;
    }

    public zzddi zze(Set set) {
        return new zzddi(set);
    }
}
