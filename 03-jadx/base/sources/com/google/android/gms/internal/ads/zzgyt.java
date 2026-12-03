package com.google.android.gms.internal.ads;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgyt {
    public static void zza(byte[] bArr, File file) throws IOException {
        zzgyi zzgyiVar = new zzgyi();
        file.getClass();
        zzgvw zzgvwVarZzp = zzgvw.zzp(new zzgyq[0]);
        bArr.getClass();
        FileOutputStream fileOutputStreamZza = zzgyr.zza(file, zzgvwVarZzp, zzgyiVar);
        try {
            fileOutputStreamZza.write(bArr);
            fileOutputStreamZza.close();
        } catch (Throwable th) {
            try {
                fileOutputStreamZza.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static void zzb(File file) throws IOException {
        file.getClass();
        File parentFile = file.getCanonicalFile().getParentFile();
        if (parentFile == null) {
            return;
        }
        parentFile.mkdirs();
        if (!parentFile.isDirectory()) {
            throw new IOException("Unable to create parent directories of ".concat(file.toString()));
        }
    }

    public static void zzc(File file, File file2) throws Throwable {
        file.getClass();
        file2.getClass();
        zzgsj.zzh(!file.equals(file2), "Source %s and destination %s must be different", file, file2);
        if (file.renameTo(file2)) {
            return;
        }
        zzgsj.zzh(!file.equals(file2), "Source %s and destination %s must be different", file, file2);
        zzgys zzgysVar = new zzgys(file, null);
        zzgyi zzgyiVar = new zzgyi();
        zzgvw zzgvwVarZzp = zzgvw.zzp(new zzgyq[0]);
        zzgyp zzgypVarZza = zzgyp.zza();
        try {
            InputStream inputStreamZza = zzgysVar.zza();
            zzgypVarZza.zzb(inputStreamZza);
            InputStream inputStream = inputStreamZza;
            FileOutputStream fileOutputStreamZza = zzgyr.zza(file2, zzgvwVarZzp, zzgyiVar);
            zzgypVarZza.zzb(fileOutputStreamZza);
            FileOutputStream fileOutputStream = fileOutputStreamZza;
            int i = zzgym.zza;
            byte[] bArr = new byte[8192];
            while (true) {
                int i2 = inputStreamZza.read(bArr);
                if (i2 == -1) {
                    break;
                } else {
                    fileOutputStream.write(bArr, 0, i2);
                }
            }
            zzgypVarZza.close();
            if (file.delete()) {
                return;
            }
            if (!file2.delete()) {
                throw new IOException("Unable to delete ".concat(file2.toString()));
            }
            throw new IOException("Unable to delete ".concat(file.toString()));
        } catch (Throwable th) {
            try {
                throw zzgypVarZza.zzc(th);
            } catch (Throwable th2) {
                zzgypVarZza.close();
                throw th2;
            }
        }
    }
}
