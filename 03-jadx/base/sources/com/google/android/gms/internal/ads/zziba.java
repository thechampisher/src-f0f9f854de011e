package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zziba extends zzial {
    public static final zziba zza = new zziba();

    private zziba() {
    }

    public final void zza(zzibe zzibeVar, zziaf zziafVar) throws IOException {
        if (zziafVar == null || (zziafVar instanceof zziag)) {
            zzibeVar.zzj();
            return;
        }
        if (zziafVar instanceof zziaj) {
            zziaj zziajVarZzg = zziafVar.zzg();
            if (zziajVarZzg.zzc()) {
                zzibeVar.zzi(zziajVarZzg.zzh());
                return;
            } else if (zziajVarZzg.zza()) {
                zzibeVar.zzh(zziajVarZzg.zzb());
                return;
            } else {
                zzibeVar.zzg(zziajVarZzg.zzd());
                return;
            }
        }
        if (zziafVar instanceof zziae) {
            zzibeVar.zzb();
            Iterator it = zziafVar.zzf().iterator();
            while (it.hasNext()) {
                zza(zzibeVar, (zziaf) it.next());
            }
            zzibeVar.zzc();
            return;
        }
        if (!(zziafVar instanceof zziah)) {
            String strValueOf = String.valueOf(zziafVar.getClass());
            String.valueOf(strValueOf);
            throw new IllegalArgumentException("Couldn't write ".concat(String.valueOf(strValueOf)));
        }
        zzibeVar.zzd();
        for (Map.Entry entry : zziafVar.zze().zzb()) {
            zzibeVar.zzf((String) entry.getKey());
            zza(zzibeVar, (zziaf) entry.getValue());
        }
        zzibeVar.zze();
    }
}
