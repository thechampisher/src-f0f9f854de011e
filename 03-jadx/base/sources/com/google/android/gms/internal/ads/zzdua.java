package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdua implements Callable {
    private final com.google.android.gms.ads.internal.zza zza;
    private final Context zzb;
    private final zzdyq zzc;
    private final zzejl zzd;
    private final Executor zze;
    private final zzazz zzf;
    private final VersionInfoParcel zzg;
    private final zzfrf zzh;
    private final zzejw zzi;
    private final zzfkh zzj;

    public zzdua(Context context, Executor executor, zzazz zzazzVar, VersionInfoParcel versionInfoParcel, com.google.android.gms.ads.internal.zza zzaVar, zzckp zzckpVar, zzejl zzejlVar, zzfrf zzfrfVar, zzdyq zzdyqVar, zzejw zzejwVar, zzfkh zzfkhVar) {
        this.zzb = context;
        this.zze = executor;
        this.zzf = zzazzVar;
        this.zzg = versionInfoParcel;
        this.zza = zzaVar;
        this.zzd = zzejlVar;
        this.zzh = zzfrfVar;
        this.zzc = zzdyqVar;
        this.zzi = zzejwVar;
        this.zzj = zzfkhVar;
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() throws Exception {
        zzduc zzducVar = new zzduc(this);
        zzducVar.zza();
        return zzducVar;
    }

    final /* synthetic */ com.google.android.gms.ads.internal.zza zza() {
        return this.zza;
    }

    final /* synthetic */ Context zzb() {
        return this.zzb;
    }

    final /* synthetic */ zzdyq zzc() {
        return this.zzc;
    }

    final /* synthetic */ zzejl zzd() {
        return this.zzd;
    }

    final /* synthetic */ Executor zze() {
        return this.zze;
    }

    final /* synthetic */ zzazz zzf() {
        return this.zzf;
    }

    final /* synthetic */ VersionInfoParcel zzg() {
        return this.zzg;
    }

    final /* synthetic */ zzfrf zzh() {
        return this.zzh;
    }

    final /* synthetic */ zzejw zzi() {
        return this.zzi;
    }

    final /* synthetic */ zzfkh zzj() {
        return this.zzj;
    }
}
