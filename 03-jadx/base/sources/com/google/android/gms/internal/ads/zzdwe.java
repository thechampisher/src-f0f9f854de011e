package com.google.android.gms.internal.ads;

import java.util.HashMap;
import java.util.Map;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdwe {
    private final Map zza = new HashMap();

    zzdwe() {
    }

    final synchronized void zza(String str, @Nullable zzflb zzflbVar) {
        zzbwv zzbwvVarZzB;
        if (this.zza.containsKey(str)) {
            return;
        }
        zzbwv zzbwvVarZzC = null;
        if (zzflbVar == null) {
            zzbwvVarZzB = null;
        } else {
            try {
                zzbwvVarZzB = zzflbVar.zzB();
            } catch (zzfkk unused) {
                zzbwvVarZzB = null;
            }
        }
        if (zzflbVar != null) {
            try {
                zzbwvVarZzC = zzflbVar.zzC();
            } catch (zzfkk unused2) {
            }
        }
        boolean z = true;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkJ)).booleanValue()) {
            if (zzflbVar == null) {
                z = false;
            } else {
                try {
                    zzflbVar.zzn();
                } catch (zzfkk unused3) {
                    z = false;
                }
            }
        }
        this.zza.put(str, new zzdwd(str, zzbwvVarZzB, zzbwvVarZzC, z));
    }

    final synchronized void zzb(String str, zzbwg zzbwgVar) {
        if (this.zza.containsKey(str)) {
            return;
        }
        try {
            this.zza.put(str, new zzdwd(str, zzbwgVar.zzf(), zzbwgVar.zzg(), true));
        } catch (Throwable unused) {
        }
    }

    @Nullable
    public final synchronized zzdwd zzc(String str) {
        return (zzdwd) this.zza.get(str);
    }

    public final String zzd(String str) {
        zzbwv zzbwvVar;
        zzdwd zzdwdVarZzc = zzc(str);
        return (zzdwdVarZzc == null || (zzbwvVar = zzdwdVarZzc.zzb) == null) ? "" : zzbwvVar.toString();
    }
}
