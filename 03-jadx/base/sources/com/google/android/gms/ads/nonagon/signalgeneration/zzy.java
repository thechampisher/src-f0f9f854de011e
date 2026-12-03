package com.google.android.gms.ads.nonagon.signalgeneration;

import android.os.Bundle;
import android.os.RemoteException;
import android.text.TextUtils;
import com.google.android.gms.internal.ads.zzbhv;
import com.google.android.gms.internal.ads.zzbjo;
import com.google.android.gms.internal.ads.zzcdo;
import com.google.android.gms.internal.ads.zzcdv;
import com.google.android.gms.internal.ads.zzfoz;
import com.google.android.gms.internal.ads.zzfpj;
import com.google.android.gms.internal.ads.zzhas;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzy implements zzhas {
    final /* synthetic */ ListenableFuture zza;
    final /* synthetic */ zzcdv zzb;
    final /* synthetic */ zzcdo zzc;
    final /* synthetic */ zzfoz zzd;
    final /* synthetic */ zzap zze;

    zzy(zzap zzapVar, ListenableFuture listenableFuture, zzcdv zzcdvVar, zzcdo zzcdoVar, zzfoz zzfozVar) {
        this.zza = listenableFuture;
        this.zzb = zzcdvVar;
        this.zzc = zzcdoVar;
        this.zzd = zzfozVar;
        Objects.requireNonNull(zzapVar);
        this.zze = zzapVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        String message = th.getMessage();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziG)).booleanValue()) {
            com.google.android.gms.ads.internal.zzt.zzh().zzh(th, "SignalGeneratorImpl.generateSignals");
        } else {
            com.google.android.gms.ads.internal.zzt.zzh().zzg(th, "SignalGeneratorImpl.generateSignals");
        }
        zzfpj zzfpjVarZzy = zzap.zzy(this.zza, this.zzb);
        if (((Boolean) zzbjo.zze.zze()).booleanValue() && zzfpjVarZzy != null) {
            zzfoz zzfozVar = this.zzd;
            zzfozVar.zzj(th);
            zzfozVar.zzd(false);
            zzfpjVarZzy.zza(zzfozVar);
            zzfpjVarZzy.zzh();
        }
        zzcdo zzcdoVar = this.zzc;
        if (zzcdoVar == null) {
            return;
        }
        try {
            if (!"Unknown format is no longer supported.".equals(message)) {
                StringBuilder sb = new StringBuilder(String.valueOf(message).length() + 16);
                sb.append("Internal error. ");
                sb.append(message);
                message = sb.toString();
            }
            zzcdoVar.zzb(message);
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzg("", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        ListenableFuture listenableFuture = this.zza;
        AtomicBoolean atomicBooleanZzN = this.zze.zzN();
        zzbc zzbcVar = (zzbc) obj;
        zzfpj zzfpjVarZzy = zzap.zzy(listenableFuture, this.zzb);
        atomicBooleanZzN.set(true);
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziA)).booleanValue()) {
            try {
                zzcdo zzcdoVar = this.zzc;
                if (zzcdoVar != null) {
                    zzcdoVar.zzb("QueryInfo generation has been disabled.");
                }
            } catch (RemoteException e) {
                String strConcat = "QueryInfo generation has been disabled.".concat(e.toString());
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzf(strConcat);
            }
            if (!((Boolean) zzbjo.zze.zze()).booleanValue() || zzfpjVarZzy == null) {
                return;
            }
            zzfoz zzfozVar = this.zzd;
            zzfozVar.zzk("QueryInfo generation has been disabled.");
            zzfozVar.zzd(false);
            zzfpjVarZzy.zza(zzfozVar);
            zzfpjVarZzy.zzh();
            return;
        }
        try {
            if (zzbcVar == null) {
                zzcdo zzcdoVar2 = this.zzc;
                if (zzcdoVar2 != null) {
                    zzcdoVar2.zzc(null, null, null);
                }
                zzfoz zzfozVar2 = this.zzd;
                zzfozVar2.zzd(true);
                if (!((Boolean) zzbjo.zze.zze()).booleanValue() || zzfpjVarZzy == null) {
                    return;
                }
                zzfpjVarZzy.zza(zzfozVar2);
                zzfpjVarZzy.zzh();
                return;
            }
            try {
                if (TextUtils.isEmpty(new JSONObject(zzbcVar.zzb).optString("request_id", ""))) {
                    int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("The request ID is empty in request JSON.");
                    zzcdo zzcdoVar3 = this.zzc;
                    if (zzcdoVar3 != null) {
                        zzcdoVar3.zzb("Internal error: request ID is empty in request JSON.");
                    }
                    zzfoz zzfozVar3 = this.zzd;
                    zzfozVar3.zzk("Request ID empty");
                    zzfozVar3.zzd(false);
                    if (!((Boolean) zzbjo.zze.zze()).booleanValue() || zzfpjVarZzy == null) {
                        return;
                    }
                    zzfpjVarZzy.zza(zzfozVar3);
                    zzfpjVarZzy.zzh();
                    return;
                }
                Bundle bundle = zzbcVar.zzd;
                zzap zzapVar = this.zze;
                if (zzapVar.zzF() && bundle != null && bundle.getInt(zzapVar.zzH(), -1) == -1) {
                    bundle.putInt(zzapVar.zzH(), zzapVar.zzI().get());
                }
                if (zzapVar.zzE() && bundle != null && TextUtils.isEmpty(bundle.getString(zzapVar.zzG()))) {
                    if (TextUtils.isEmpty(zzapVar.zzK())) {
                        zzapVar.zzL(com.google.android.gms.ads.internal.zzt.zzc().zze(zzapVar.zzz(), zzapVar.zzJ().afmaVersion));
                    }
                    bundle.putString(zzapVar.zzG(), zzapVar.zzK());
                }
                zzcdo zzcdoVar4 = this.zzc;
                if (zzcdoVar4 != null) {
                    zzcdoVar4.zzc(zzbcVar.zza, zzbcVar.zzb, bundle);
                }
                this.zzd.zzd(true);
                if (!((Boolean) zzbjo.zze.zze()).booleanValue() || zzfpjVarZzy == null) {
                    return;
                }
                zzfpjVarZzy.zza(this.zzd);
                zzfpjVarZzy.zzh();
            } catch (JSONException e2) {
                int i3 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Failed to create JSON object from the request string.");
                zzcdo zzcdoVar5 = this.zzc;
                if (zzcdoVar5 != null) {
                    String string = e2.toString();
                    StringBuilder sb = new StringBuilder(string.length() + 33);
                    sb.append("Internal error for request JSON: ");
                    sb.append(string);
                    zzcdoVar5.zzb(sb.toString());
                }
                zzfoz zzfozVar4 = this.zzd;
                zzfozVar4.zzj(e2);
                zzfozVar4.zzd(false);
                com.google.android.gms.ads.internal.zzt.zzh().zzg(e2, "SignalGeneratorImpl.generateSignals.onSuccess");
                if (!((Boolean) zzbjo.zze.zze()).booleanValue() || zzfpjVarZzy == null) {
                    return;
                }
                zzfpjVarZzy.zza(zzfozVar4);
                zzfpjVarZzy.zzh();
            }
        } catch (RemoteException e3) {
            zzfoz zzfozVar5 = this.zzd;
            zzfozVar5.zzj(e3);
            zzfozVar5.zzd(false);
            int i4 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzg("", e3);
            com.google.android.gms.ads.internal.zzt.zzh().zzg(e3, "SignalGeneratorImpl.generateSignals.onSuccess");
        } finally {
            if (((Boolean) zzbjo.zze.zze()).booleanValue() && zzfpjVarZzy != null) {
                zzfpjVarZzy.zza(this.zzd);
                zzfpjVarZzy.zzh();
            }
        }
    }
}
