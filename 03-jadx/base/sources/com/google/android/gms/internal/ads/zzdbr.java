package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdbr {
    public static final zzccs zza(Context context, VersionInfoParcel versionInfoParcel, zzfjk zzfjkVar, zzcco zzccoVar) {
        zzccp zzccpVar = zzfjkVar.zzA;
        if (zzccpVar == null) {
            return null;
        }
        zzfjp zzfjpVar = zzfjkVar.zzs;
        return new zzccn(context, versionInfoParcel, zzccpVar, zzfjpVar != null ? zzfjpVar.zzb : null, zzccoVar);
    }
}
