package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzffl extends zzfes {
    public zzffl(Context context, Executor executor, zzcmo zzcmoVar, zzfhb zzfhbVar, zzffj zzffjVar, zzfkc zzfkcVar, VersionInfoParcel versionInfoParcel) {
        super(context, executor, zzcmoVar, zzfhbVar, zzffjVar, zzfkcVar, versionInfoParcel);
    }

    @Override // com.google.android.gms.internal.ads.zzfes
    protected final /* bridge */ /* synthetic */ zzdbd zzc(zzcun zzcunVar, zzdbg zzdbgVar, zzdhw zzdhwVar) {
        zzcud zzcudVarZzk = this.zza.zzk();
        zzcudVarZzk.zzd(zzdbgVar);
        zzcudVarZzk.zze(zzdhwVar);
        return zzcudVarZzk;
    }
}
