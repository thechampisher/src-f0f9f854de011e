package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.Executor;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdsz {
    private final zzfkd zza;
    private final Executor zzb;
    private final zzdvn zzc;
    private final zzdui zzd;
    private final Context zze;
    private final zzdyq zzf;
    private final zzfrf zzg;
    private final zzejl zzh;
    private final zzdyl zzi;
    private final zzdzt zzj;

    public zzdsz(zzfkd zzfkdVar, Executor executor, zzdvn zzdvnVar, Context context, zzdyq zzdyqVar, zzfrf zzfrfVar, zzejl zzejlVar, zzdui zzduiVar, zzdyl zzdylVar, zzdzt zzdztVar) {
        this.zza = zzfkdVar;
        this.zzb = executor;
        this.zzc = zzdvnVar;
        this.zze = context;
        this.zzf = zzdyqVar;
        this.zzg = zzfrfVar;
        this.zzh = zzejlVar;
        this.zzd = zzduiVar;
        this.zzi = zzdylVar;
        this.zzj = zzdztVar;
    }

    private final void zzh(zzcjz zzcjzVar, zzcfa zzcfaVar) {
        com.google.android.gms.ads.internal.client.zzfw zzfwVar = this.zza.zza;
        if (zzfwVar != null && zzcjzVar.zzh() != null) {
            zzcjzVar.zzh().zzc(zzfwVar);
        }
        zzcfaVar.zzb();
    }

    private final void zzi(zzcjz zzcjzVar, com.google.android.gms.ads.internal.zzb zzbVar, zzccs zzccsVar) {
        zzdzt zzdztVar;
        zzj(zzcjzVar);
        zzcjzVar.zzab("/video", zzbou.zzl);
        zzcjzVar.zzab("/videoMeta", zzbou.zzm);
        zzcjzVar.zzab("/precache", new zzcig());
        zzcjzVar.zzab("/delayPageLoaded", zzbou.zzp);
        zzcjzVar.zzab("/instrument", zzbou.zzn);
        zzcjzVar.zzab("/log", zzbou.zzg);
        zzcjzVar.zzab("/click", zzbou.zzb(null, null));
        if (this.zza.zzb != null) {
            zzcjzVar.zzP().zzT(true);
            zzcjzVar.zzab("/open", new zzbpi(true != ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpe)).booleanValue() ? null : zzbVar, null, null, null, null, null));
        } else {
            zzcjzVar.zzP().zzT(false);
        }
        if (com.google.android.gms.ads.internal.zzt.zzD().zza(zzcjzVar.getContext())) {
            Map map = new HashMap();
            if (zzcjzVar.zzC() != null) {
                map = zzcjzVar.zzC().zzaw;
            }
            zzcjzVar.zzab("/logScionEvent", new zzbpb(zzcjzVar.getContext(), map));
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpe)).booleanValue()) {
            zzcjzVar.zzP().zzi(zzbVar);
            zzcjzVar.zzP().zzj(zzccsVar);
        }
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziK)).booleanValue() || (zzdztVar = this.zzj) == null) {
            return;
        }
        zzcjzVar.zzab("/onDeviceStorageEvent", new zzbpd(zzdztVar));
    }

    private static final void zzj(zzcjz zzcjzVar) {
        zzcjzVar.zzab("/videoClicked", zzbou.zzh);
        zzcjzVar.zzP().zzR(true);
        zzcjzVar.zzab("/getNativeAdViewSignals", zzbou.zzs);
        zzcjzVar.zzab("/getNativeClickMeta", zzbou.zzt);
    }

    public final ListenableFuture zza(final JSONObject jSONObject, final com.google.android.gms.ads.internal.zzb zzbVar, final zzccs zzccsVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcU)).booleanValue()) {
            this.zzi.zzf(zzdxz.NATIVE_ASSETS_LOADING_VIDEO_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        ListenableFuture listenableFutureZza = zzhav.zza(null);
        zzhad zzhadVar = new zzhad() { // from class: com.google.android.gms.internal.ads.zzdsu
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zze(zzbVar, zzccsVar, obj);
            }
        };
        Executor executor = this.zzb;
        return zzhav.zzj(zzhav.zzj(listenableFutureZza, zzhadVar, executor), new zzhad() { // from class: com.google.android.gms.internal.ads.zzdsy
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc(jSONObject, (zzcjz) obj);
            }
        }, executor);
    }

    public final ListenableFuture zzb(final String str, final String str2, final zzfjk zzfjkVar, final zzfjn zzfjnVar, final com.google.android.gms.ads.internal.client.zzr zzrVar, final com.google.android.gms.ads.internal.zzb zzbVar, final zzccs zzccsVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcU)).booleanValue()) {
            this.zzi.zzf(zzdxz.NATIVE_ASSETS_LOADING_VIDEO_COMPOSITION_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        return zzhav.zzj(zzhav.zza(null), new zzhad() { // from class: com.google.android.gms.internal.ads.zzdst
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzd(zzrVar, zzfjkVar, zzfjnVar, zzbVar, zzccsVar, str, str2, obj);
            }
        }, this.zzb);
    }

    final /* synthetic */ ListenableFuture zzc(JSONObject jSONObject, final zzcjz zzcjzVar) {
        zzbrg zzbrgVar = this.zza.zzb;
        final zzcfa zzcfaVarZza = zzcfa.zza(zzcjzVar);
        if (zzbrgVar != null) {
            zzcjzVar.zzaf(zzcmj.zze());
        } else {
            zzcjzVar.zzaf(zzcmj.zzd());
        }
        zzcjzVar.zzP().zzG(new zzclv() { // from class: com.google.android.gms.internal.ads.zzdsx
            @Override // com.google.android.gms.internal.ads.zzclv
            public final /* synthetic */ void zza(boolean z, int i, String str, String str2) {
                this.zza.zzg(zzcjzVar, zzcfaVarZza, z, i, str, str2);
            }
        });
        zzcjzVar.zzb("google.afma.nativeAds.renderVideo", jSONObject);
        return zzcfaVarZza;
    }

    final /* synthetic */ ListenableFuture zzd(com.google.android.gms.ads.internal.client.zzr zzrVar, zzfjk zzfjkVar, zzfjn zzfjnVar, com.google.android.gms.ads.internal.zzb zzbVar, zzccs zzccsVar, String str, String str2, Object obj) throws zzcko {
        final zzcjz zzcjzVarZza = this.zzc.zza(zzrVar, zzfjkVar, zzfjnVar);
        final zzcfa zzcfaVarZza = zzcfa.zza(zzcjzVarZza);
        if (this.zza.zzb != null) {
            zzi(zzcjzVarZza, zzbVar, zzccsVar);
            zzcjzVarZza.zzaf(zzcmj.zze());
        } else {
            zzduf zzdufVarZza = this.zzd.zza();
            zzclx zzclxVarZzP = zzcjzVarZza.zzP();
            zzbhm zzbhmVar = zzbhv.zzpe;
            zzclxVarZzP.zzab(zzdufVarZza, zzdufVarZza, zzdufVarZza, zzdufVarZza, zzdufVarZza, false, null, !((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue() ? new com.google.android.gms.ads.internal.zzb(this.zze, null, null) : zzbVar, null, true != ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue() ? null : zzccsVar, this.zzh, this.zzg, this.zzf, null, zzdufVarZza, null, null, null, null, this.zzj, null, null);
            zzj(zzcjzVarZza);
        }
        zzcjzVarZza.zzP().zzG(new zzclv() { // from class: com.google.android.gms.internal.ads.zzdsw
            @Override // com.google.android.gms.internal.ads.zzclv
            public final /* synthetic */ void zza(boolean z, int i, String str3, String str4) {
                this.zza.zzf(zzcjzVarZza, zzcfaVarZza, z, i, str3, str4);
            }
        });
        zzcjzVarZza.zzau(str, str2, null);
        return zzcfaVarZza;
    }

    final /* synthetic */ ListenableFuture zze(com.google.android.gms.ads.internal.zzb zzbVar, zzccs zzccsVar, Object obj) throws zzcko {
        zzcjz zzcjzVarZza = this.zzc.zza(com.google.android.gms.ads.internal.client.zzr.zzb(), null, null);
        final zzcfa zzcfaVarZza = zzcfa.zza(zzcjzVarZza);
        zzi(zzcjzVarZza, zzbVar, zzccsVar);
        zzcjzVarZza.zzP().zzH(new zzclw() { // from class: com.google.android.gms.internal.ads.zzdsv
            @Override // com.google.android.gms.internal.ads.zzclw
            public final /* synthetic */ void zza() {
                zzcfaVarZza.zzb();
            }
        });
        zzcjzVarZza.loadUrl((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeG));
        return zzcfaVarZza;
    }

    final /* synthetic */ void zzf(zzcjz zzcjzVar, zzcfa zzcfaVar, boolean z, int i, String str, String str2) {
        if (z) {
            com.google.android.gms.ads.internal.client.zzfw zzfwVar = this.zza.zza;
            if (zzfwVar != null && zzcjzVar.zzh() != null) {
                zzcjzVar.zzh().zzc(zzfwVar);
            }
            zzcfaVar.zzb();
            return;
        }
        int length = String.valueOf(i).length();
        StringBuilder sb = new StringBuilder(length + 63 + String.valueOf(str).length() + 15 + String.valueOf(str2).length());
        sb.append("Html video Web View failed to load. Error code: ");
        sb.append(i);
        sb.append(", Description: ");
        sb.append(str);
        sb.append(", Failing URL: ");
        sb.append(str2);
        zzcfaVar.zzd(new zzeom(1, sb.toString()));
    }

    final /* synthetic */ void zzg(zzcjz zzcjzVar, zzcfa zzcfaVar, boolean z, int i, String str, String str2) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeO)).booleanValue()) {
            zzh(zzcjzVar, zzcfaVar);
            return;
        }
        if (z) {
            zzh(zzcjzVar, zzcfaVar);
            return;
        }
        int length = String.valueOf(i).length();
        StringBuilder sb = new StringBuilder(length + 64 + String.valueOf(str).length() + 15 + String.valueOf(str2).length());
        sb.append("Native Video WebView failed to load. Error code: ");
        sb.append(i);
        sb.append(", Description: ");
        sb.append(str);
        sb.append(", Failing URL: ");
        sb.append(str2);
        zzcfaVar.zzd(new zzeom(1, sb.toString()));
    }
}
