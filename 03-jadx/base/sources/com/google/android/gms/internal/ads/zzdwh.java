package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import com.google.ads.mediation.admob.AdMobAdapter;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdwh {
    private final zzfkz zza;
    private final zzdwe zzb;

    zzdwh(zzfkz zzfkzVar, zzdwe zzdweVar) {
        this.zza = zzfkzVar;
        this.zzb = zzdweVar;
    }

    public final zzflb zza(String str, JSONObject jSONObject) throws zzfkk {
        zzbuk zzbukVarZzb;
        try {
            if ("com.google.ads.mediation.admob.AdMobAdapter".equals(str)) {
                zzbukVarZzb = new zzbvi(new AdMobAdapter());
            } else if ("com.google.ads.mediation.admob.AdMobCustomTabsAdapter".equals(str)) {
                zzbukVarZzb = new zzbvi(new zzbwz());
            } else {
                zzbuh zzbuhVarZzd = zzd();
                if ("com.google.android.gms.ads.mediation.customevent.CustomEventAdapter".equals(str) || "com.google.ads.mediation.customevent.CustomEventAdapter".equals(str)) {
                    try {
                        String string = jSONObject.getString("class_name");
                        if (zzbuhVarZzd.zzc(string)) {
                            zzbukVarZzb = zzbuhVarZzd.zzb("com.google.android.gms.ads.mediation.customevent.CustomEventAdapter");
                        } else {
                            zzbukVarZzb = zzbuhVarZzd.zzd(string) ? zzbuhVarZzd.zzb(string) : zzbuhVarZzd.zzb("com.google.ads.mediation.customevent.CustomEventAdapter");
                        }
                    } catch (JSONException e) {
                        int i = com.google.android.gms.ads.internal.util.zze.zza;
                        com.google.android.gms.ads.internal.util.client.zzo.zzg("Invalid custom event.", e);
                        zzbukVarZzb = zzbuhVarZzd.zzb(str);
                    }
                } else {
                    zzbukVarZzb = zzbuhVarZzd.zzb(str);
                }
            }
            zzflb zzflbVar = new zzflb(zzbukVarZzb);
            this.zzb.zza(str, zzflbVar);
            return zzflbVar;
        } catch (Throwable th) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkJ)).booleanValue()) {
                this.zzb.zza(str, null);
            }
            throw new zzfkk(th);
        }
    }

    public final zzbwg zzb(String str) throws RemoteException {
        zzbwg zzbwgVarZze = zzd().zze(str);
        this.zzb.zzb(str, zzbwgVarZze);
        return zzbwgVarZze;
    }

    public final boolean zzc() {
        return this.zza.zzd() != null;
    }

    final zzbuh zzd() throws RemoteException {
        zzbuh zzbuhVarZzd = this.zza.zzd();
        if (zzbuhVarZzd != null) {
            return zzbuhVarZzd;
        }
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzi("Unexpected call to adapter creator.");
        throw new RemoteException();
    }
}
