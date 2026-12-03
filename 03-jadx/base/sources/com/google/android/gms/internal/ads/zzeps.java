package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeps implements zzekz {
    private final zzeqw zza;
    private final zzdwh zzb;

    zzeps(zzeqw zzeqwVar, zzdwh zzdwhVar) {
        this.zza = zzeqwVar;
        this.zzb = zzdwhVar;
    }

    @Override // com.google.android.gms.internal.ads.zzekz
    public final zzela zza(String str, JSONObject jSONObject) throws zzfkk {
        zzbwg zzbwgVarZzb;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcp)).booleanValue()) {
            try {
                zzbwgVarZzb = this.zzb.zzb(str);
            } catch (RemoteException e) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzg("Coundn't create RTB adapter: ", e);
                zzbwgVarZzb = null;
            }
        } else {
            zzbwgVarZzb = this.zza.zzb(str);
        }
        if (zzbwgVarZzb == null) {
            return null;
        }
        return new zzela(zzbwgVarZzb, new zzemm(), str);
    }
}
