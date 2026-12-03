package com.google.android.gms.internal.ads;

import java.io.InputStream;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzibk implements zziew {
    static {
        int i = zzicn.zzb;
        int i2 = zzibm.zza;
    }

    @Override // com.google.android.gms.internal.ads.zziew
    public final /* synthetic */ Object zza(InputStream inputStream, zzicn zzicnVar) throws zzids {
        zzifs zzifsVarZzaU;
        zzicd zzicdVarZzH = zzicd.zzH(inputStream, 4096);
        zzieo zzieoVar = (zzieo) zzb(zzicdVarZzH, zzicnVar);
        zzicdVarZzH.zzb(0);
        if (zzieoVar == null || zzieoVar.zzbi()) {
            return zzieoVar;
        }
        if (zzieoVar instanceof zzibi) {
            zzifsVarZzaU = ((zzibi) zzieoVar).zzaU();
        } else {
            if (zzieoVar instanceof zzibj) {
                throw null;
            }
            zzifsVarZzaU = new zzifs(zzieoVar);
        }
        throw zzifsVarZzaU.zza();
    }
}
