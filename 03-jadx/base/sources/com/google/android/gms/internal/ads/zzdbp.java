package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.text.TextUtils;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.util.List;
import org.json.JSONException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdbp extends com.google.android.gms.ads.internal.client.zzdw {
    private final String zza;
    private final String zzb;
    private final String zzc;
    private final String zzd;
    private final List zze;
    private final long zzf;
    private final String zzg;
    private final zzelc zzh;
    private final Bundle zzi;
    private final double zzj;
    private final int zzk;

    public zzdbp(zzfjk zzfjkVar, String str, zzelc zzelcVar, zzfjn zzfjnVar, String str2) {
        String string = null;
        this.zzb = zzfjkVar == null ? null : zzfjkVar.zzab;
        this.zzc = str2;
        this.zzd = zzfjnVar == null ? null : zzfjnVar.zzb;
        if (("com.google.android.gms.ads.mediation.customevent.CustomEventAdapter".equals(str) || "com.google.ads.mediation.customevent.CustomEventAdapter".equals(str)) && zzfjkVar != null) {
            try {
                string = zzfjkVar.zzv.getString("class_name");
            } catch (JSONException unused) {
            }
        }
        this.zza = string != null ? string : str;
        this.zze = zzelcVar.zzh();
        this.zzh = zzelcVar;
        this.zzj = zzfjkVar == null ? FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE : zzfjkVar.zzaz;
        this.zzk = zzfjkVar == null ? 2 : zzfjkVar.zzaH;
        this.zzf = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis() / 1000;
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhK)).booleanValue() || zzfjnVar == null) {
            this.zzi = new Bundle();
        } else {
            this.zzi = zzfjnVar.zzk;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhL)).booleanValue() && zzfjkVar != null) {
            Bundle bundle = zzfjkVar.zzaF;
            Bundle bundle2 = this.zzi;
            if (bundle2 != null) {
                bundle2.putAll(bundle);
            }
        }
        this.zzg = (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkD)).booleanValue() || zzfjnVar == null || TextUtils.isEmpty(zzfjnVar.zzi)) ? "" : zzfjnVar.zzi;
    }

    public final long zzc() {
        return this.zzf;
    }

    public final String zzd() {
        return this.zzg;
    }

    @Override // com.google.android.gms.ads.internal.client.zzdx
    public final String zze() {
        return this.zza;
    }

    @Override // com.google.android.gms.ads.internal.client.zzdx
    public final String zzf() {
        return this.zzb;
    }

    @Override // com.google.android.gms.ads.internal.client.zzdx
    public final List zzg() {
        return this.zze;
    }

    @Override // com.google.android.gms.ads.internal.client.zzdx
    public final com.google.android.gms.ads.internal.client.zzv zzh() {
        zzelc zzelcVar = this.zzh;
        if (zzelcVar != null) {
            return zzelcVar.zzg();
        }
        return null;
    }

    @Override // com.google.android.gms.ads.internal.client.zzdx
    public final Bundle zzi() {
        return this.zzi;
    }

    @Override // com.google.android.gms.ads.internal.client.zzdx
    public final String zzj() {
        return this.zzc;
    }

    public final String zzk() {
        return this.zzd;
    }

    public final double zzl() {
        return this.zzj;
    }

    public final int zzm() {
        return this.zzk;
    }
}
