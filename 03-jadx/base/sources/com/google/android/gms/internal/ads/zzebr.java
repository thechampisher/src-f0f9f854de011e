package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzebr {
    private final zzebb zza;
    private final zzdwe zzb;
    private final Object zzc = new Object();
    private final List zzd = new ArrayList();
    private boolean zze;

    zzebr(zzebb zzebbVar, zzdwe zzdweVar) {
        this.zza = zzebbVar;
        this.zzb = zzdweVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzd, reason: merged with bridge method [inline-methods] */
    public final void zzc(List list) {
        zzdwd zzdwdVarZzc;
        zzdwd zzdwdVarZzc2;
        zzbwv zzbwvVar;
        synchronized (this.zzc) {
            if (this.zze) {
                return;
            }
            Iterator it = list.iterator();
            while (it.hasNext()) {
                zzbqu zzbquVar = (zzbqu) it.next();
                String string = (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkI)).booleanValue() || (zzdwdVarZzc2 = this.zzb.zzc(zzbquVar.zza)) == null || (zzbwvVar = zzdwdVarZzc2.zzc) == null) ? "" : zzbwvVar.toString();
                String str = string;
                boolean z = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkJ)).booleanValue() && (zzdwdVarZzc = this.zzb.zzc(zzbquVar.zza)) != null && zzdwdVarZzc.zzd;
                List list2 = this.zzd;
                String str2 = zzbquVar.zza;
                list2.add(new zzebq(str2, str, this.zzb.zzd(str2), zzbquVar.zzb ? 1 : 0, zzbquVar.zzd, zzbquVar.zzc, z));
            }
            this.zze = true;
        }
    }

    public final void zza() {
        this.zza.zzb(new zzebp(this));
    }

    public final JSONArray zzb() throws JSONException {
        JSONArray jSONArray = new JSONArray();
        synchronized (this.zzc) {
            if (!this.zze) {
                zzebb zzebbVar = this.zza;
                if (!zzebbVar.zze()) {
                    zza();
                    return jSONArray;
                }
                zzc(zzebbVar.zzd());
            }
            Iterator it = this.zzd.iterator();
            while (it.hasNext()) {
                jSONArray.put(((zzebq) it.next()).zza());
            }
            return jSONArray;
        }
    }
}
