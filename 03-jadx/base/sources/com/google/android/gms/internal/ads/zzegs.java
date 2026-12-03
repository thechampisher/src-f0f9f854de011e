package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import androidx.media3.exoplayer.upstream.CmcdData;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzegs {
    private final Context zza;
    private final zzhbf zzb;
    private final zzhbf zzc;
    private final zzilo zzd;
    private final VersionInfoParcel zze;
    private final zzego zzf;
    private final zzdyq zzg;

    zzegs(Context context, zzhbf zzhbfVar, zzhbf zzhbfVar2, zzilo zziloVar, VersionInfoParcel versionInfoParcel, zzego zzegoVar, zzdyq zzdyqVar) {
        this.zza = context;
        this.zzb = zzhbfVar;
        this.zzc = zzhbfVar2;
        this.zzd = zziloVar;
        this.zze = versionInfoParcel;
        this.zzf = zzegoVar;
        this.zzg = zzdyqVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zze, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public final void zzc() {
        try {
            ((zzehn) this.zzd.zzb()).zzi(this.zze.afmaVersion);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpA)).booleanValue()) {
                zzdyp zzdypVarZza = this.zzg.zza();
                zzdypVarZza.zzc("action", "ptard");
                zzdypVarZza.zzc("ptard", CmcdData.STREAM_TYPE_LIVE);
                zzdypVarZza.zzd();
            }
        } catch (RemoteException | NullPointerException e) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpB)).booleanValue()) {
                com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "Preconnect Local");
            }
        }
    }

    public final void zza() {
        com.google.android.gms.ads.internal.zzt.zzc();
        if (com.google.android.gms.ads.internal.util.zzs.zzF(this.zza.getPackageName())) {
            this.zzc.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzegq
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzb();
                }
            });
            return;
        }
        zzegp zzegpVar = new zzegp(this);
        zzegu zzeguVarZzb = this.zzf.zzb();
        zzeguVarZzb.zzb(zzegpVar);
        final zzefc zzefcVarZza = zzeguVarZzb.zza().zza();
        zzhbf zzhbfVar = this.zzb;
        Objects.requireNonNull(zzefcVarZza);
        zzhbfVar.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzegr
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                zzefcVarZza.zza();
            }
        });
    }

    final /* synthetic */ zzdyq zzd() {
        return this.zzg;
    }
}
