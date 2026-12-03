package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.ArrayDeque;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhkn extends zzial {
    public static final zziaf zza(zzibc zzibcVar) throws IOException {
        String strZzh;
        int iZzm = zzibcVar.zzm();
        zziaf zziafVarZzc = zzc(zzibcVar, iZzm);
        if (zziafVarZzc == null) {
            return zzb(zzibcVar, iZzm);
        }
        ArrayDeque arrayDeque = new ArrayDeque();
        while (true) {
            if (zzibcVar.zzf()) {
                if (zziafVarZzc instanceof zziah) {
                    strZzh = zzibcVar.zzh();
                    if (!zzhkp.zza(strZzh)) {
                        throw new IOException("illegal characters in string");
                    }
                } else {
                    strZzh = null;
                }
                int iZzm2 = zzibcVar.zzm();
                zziaf zziafVarZzc2 = zzc(zzibcVar, iZzm2);
                zziaf zziafVarZzb = zziafVarZzc2 == null ? zzb(zzibcVar, iZzm2) : zziafVarZzc2;
                if (zziafVarZzc instanceof zziae) {
                    ((zziae) zziafVarZzc).zza(zziafVarZzb);
                } else {
                    zziah zziahVar = (zziah) zziafVarZzc;
                    if (zziahVar.zzc(strZzh)) {
                        String.valueOf(strZzh);
                        throw new IOException("duplicate key: ".concat(String.valueOf(strZzh)));
                    }
                    zziahVar.zza(strZzh, zziafVarZzb);
                }
                if (zziafVarZzc2 != null) {
                    arrayDeque.addLast(zziafVarZzc);
                    if (arrayDeque.size() > 100) {
                        throw new IOException("too many recursions");
                    }
                    zziafVarZzc = zziafVarZzb;
                } else {
                    continue;
                }
            } else {
                if (zziafVarZzc instanceof zziae) {
                    zzibcVar.zzc();
                } else {
                    zzibcVar.zze();
                }
                if (arrayDeque.isEmpty()) {
                    return zziafVarZzc;
                }
                zziafVarZzc = (zziaf) arrayDeque.removeLast();
            }
        }
    }

    private static final zziaf zzb(zzibc zzibcVar, int i) throws IOException {
        int i2 = i - 1;
        if (i2 == 5) {
            String strZzi = zzibcVar.zzi();
            if (zzhkp.zza(strZzi)) {
                return new zziaj(strZzi);
            }
            throw new IOException("illegal characters in string");
        }
        if (i2 == 6) {
            return new zziaj(new zzhko(zzibcVar.zzi()));
        }
        if (i2 == 7) {
            return new zziaj(Boolean.valueOf(zzibcVar.zzj()));
        }
        if (i2 != 8) {
            throw new IllegalStateException("Unexpected token: ".concat(zzibd.zza(i)));
        }
        zzibcVar.zzk();
        return zziag.zza;
    }

    @Nullable
    private static final zziaf zzc(zzibc zzibcVar, int i) throws IOException {
        int i2 = i - 1;
        if (i2 == 0) {
            zzibcVar.zzb();
            return new zziae();
        }
        if (i2 != 2) {
            return null;
        }
        zzibcVar.zzd();
        return new zziah();
    }
}
