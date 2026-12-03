package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;
import java.lang.ref.WeakReference;
import java.util.Map;
import java.util.concurrent.Executor;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzduc {
    private final com.google.android.gms.ads.internal.zza zzb;
    private final Context zzc;
    private final zzdyq zzd;
    private final Executor zze;
    private final zzazz zzf;
    private final VersionInfoParcel zzg;
    private final zzejl zzi;
    private final zzfrf zzj;
    private final zzejw zzk;
    private final zzfkh zzl;
    private ListenableFuture zzm;
    private final zzdtq zza = new zzdtq();
    private final zzbpm zzh = new zzbpm();

    zzduc(zzdua zzduaVar) {
        this.zzc = zzduaVar.zzb();
        this.zze = zzduaVar.zze();
        this.zzf = zzduaVar.zzf();
        this.zzg = zzduaVar.zzg();
        this.zzb = zzduaVar.zza();
        this.zzi = zzduaVar.zzd();
        this.zzj = zzduaVar.zzh();
        this.zzd = zzduaVar.zzc();
        this.zzk = zzduaVar.zzi();
        this.zzl = zzduaVar.zzj();
    }

    public final synchronized void zza() {
        String str = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeF);
        zzazz zzazzVar = this.zzf;
        com.google.android.gms.ads.internal.zza zzaVar = this.zzb;
        zzejw zzejwVar = this.zzk;
        ListenableFuture listenableFutureZzk = zzhav.zzk(zzckp.zzb(this.zzc, this.zzg, str, zzazzVar, zzaVar, zzejwVar, this.zzl, this.zzd), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzdtz
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                zzcjz zzcjzVar = (zzcjz) obj;
                this.zza.zzi(zzcjzVar);
                return zzcjzVar;
            }
        }, this.zze);
        this.zzm = listenableFutureZzk;
        zzcez.zza(listenableFutureZzk, "NativeJavascriptExecutor.initializeEngine", zzcew.zzh);
    }

    public final synchronized void zzb() {
        ListenableFuture listenableFuture = this.zzm;
        if (listenableFuture == null) {
            return;
        }
        zzhav.zzr(listenableFuture, new zzdtr(this), this.zze);
        this.zzm = null;
    }

    public final synchronized ListenableFuture zzc(final String str, final JSONObject jSONObject) {
        ListenableFuture listenableFuture = this.zzm;
        if (listenableFuture == null) {
            return zzhav.zza(null);
        }
        return zzhav.zzj(listenableFuture, new zzhad() { // from class: com.google.android.gms.internal.ads.zzdty
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzj(str, jSONObject, (zzcjz) obj);
            }
        }, this.zze);
    }

    public final synchronized void zzd(String str, zzbov zzbovVar) {
        ListenableFuture listenableFuture = this.zzm;
        if (listenableFuture == null) {
            return;
        }
        zzhav.zzr(listenableFuture, new zzdts(this, str, zzbovVar), this.zze);
    }

    public final synchronized void zze(String str, zzbov zzbovVar) {
        ListenableFuture listenableFuture = this.zzm;
        if (listenableFuture == null) {
            return;
        }
        zzhav.zzr(listenableFuture, new zzdtt(this, str, zzbovVar), this.zze);
    }

    public final synchronized void zzf(String str, Map map) {
        ListenableFuture listenableFuture = this.zzm;
        if (listenableFuture == null) {
            return;
        }
        zzhav.zzr(listenableFuture, new zzdtu(this, "sendMessageToNativeJs", map), this.zze);
    }

    public final synchronized void zzg(zzfjk zzfjkVar, zzfjn zzfjnVar, zzcso zzcsoVar) {
        ListenableFuture listenableFuture = this.zzm;
        if (listenableFuture == null) {
            return;
        }
        zzhav.zzr(listenableFuture, new zzdtv(this, zzfjkVar, zzfjnVar, zzcsoVar), this.zze);
    }

    public final void zzh(WeakReference weakReference, String str, zzbov zzbovVar) {
        zzd(str, new zzdub(this, weakReference, str, zzbovVar, null));
    }

    final /* synthetic */ zzcjz zzi(zzcjz zzcjzVar) {
        zzcjzVar.zzab("/result", this.zzh);
        zzclx zzclxVarZzP = zzcjzVar.zzP();
        com.google.android.gms.ads.internal.zzb zzbVar = new com.google.android.gms.ads.internal.zzb(this.zzc, null, null);
        zzejl zzejlVar = this.zzi;
        zzfrf zzfrfVar = this.zzj;
        zzdyq zzdyqVar = this.zzd;
        zzdtq zzdtqVar = this.zza;
        zzclxVarZzP.zzab(null, zzdtqVar, zzdtqVar, zzdtqVar, zzdtqVar, false, null, zzbVar, null, null, zzejlVar, zzfrfVar, zzdyqVar, null, null, null, null, null, null, null, null, null);
        return zzcjzVar;
    }

    final /* synthetic */ ListenableFuture zzj(String str, JSONObject jSONObject, zzcjz zzcjzVar) {
        return this.zzh.zzc(zzcjzVar, str, jSONObject);
    }

    final /* synthetic */ zzdtq zzk() {
        return this.zza;
    }

    final /* synthetic */ zzdyq zzl() {
        return this.zzd;
    }

    final /* synthetic */ zzejl zzm() {
        return this.zzi;
    }

    final /* synthetic */ zzfrf zzn() {
        return this.zzj;
    }
}
