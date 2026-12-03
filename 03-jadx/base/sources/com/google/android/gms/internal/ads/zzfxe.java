package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.HashSet;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfxe {
    public static boolean zza(zzbcy zzbcyVar) {
        int iOrdinal = zzbcyVar.ordinal();
        return iOrdinal == 1 || iOrdinal == 2 || iOrdinal == 3 || iOrdinal == 4 || iOrdinal == 5;
    }

    public static final zzbcy zzb(Context context, zzfwh zzfwhVar) {
        zzbcy zzbcyVar;
        File file = new File(new File(context.getApplicationInfo().dataDir), "lib");
        if (file.exists()) {
            File[] fileArrListFiles = file.listFiles(new zzgyu(Pattern.compile(".*\\.so$", 2)));
            if (fileArrListFiles == null || fileArrListFiles.length == 0) {
                if (zzfwhVar != null) {
                    zzfwhVar.zze(5017, "No .so");
                } else {
                    zzfwhVar = null;
                }
                zzbcyVar = zzbcy.UNKNOWN;
            } else {
                try {
                    FileInputStream fileInputStream = new FileInputStream(fileArrListFiles[0]);
                    try {
                        byte[] bArr = new byte[20];
                        if (fileInputStream.read(bArr) == 20) {
                            byte[] bArr2 = {0, 0};
                            if (bArr[5] == 2) {
                                zzc(bArr, null, context, zzfwhVar);
                                zzbcyVar = zzbcy.UNSUPPORTED;
                            } else {
                                bArr2[0] = bArr[19];
                                bArr2[1] = bArr[18];
                                short s = ByteBuffer.wrap(bArr2).getShort();
                                if (s == 3) {
                                    zzbcyVar = zzbcy.X86;
                                } else if (s == 40) {
                                    zzbcyVar = zzbcy.ARM7;
                                } else if (s == 62) {
                                    zzbcyVar = zzbcy.X86_64;
                                } else if (s == 183) {
                                    zzbcyVar = zzbcy.ARM64;
                                } else if (s != 243) {
                                    zzc(bArr, null, context, zzfwhVar);
                                    zzbcyVar = zzbcy.UNSUPPORTED;
                                } else {
                                    zzbcyVar = zzbcy.RISCV64;
                                }
                            }
                            fileInputStream.close();
                        } else {
                            fileInputStream.close();
                            zzbcyVar = zzbcy.UNSUPPORTED;
                        }
                    } catch (Throwable th) {
                        try {
                            fileInputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (IOException e) {
                    zzc(null, e.toString(), context, zzfwhVar);
                }
            }
        } else {
            if (zzfwhVar != null) {
                zzfwhVar.zze(5017, "No lib/");
            } else {
                zzfwhVar = null;
            }
            zzbcyVar = zzbcy.UNKNOWN;
        }
        if (zzbcyVar == zzbcy.UNKNOWN) {
            String strZzd = zzd(context, zzfwhVar);
            if (TextUtils.isEmpty(strZzd)) {
                zzc(null, "Empty dev arch", context, zzfwhVar);
                zzbcyVar = zzbcy.UNSUPPORTED;
            } else if (strZzd.equalsIgnoreCase("i686") || strZzd.equalsIgnoreCase("x86")) {
                zzbcyVar = zzbcy.X86;
            } else if (strZzd.equalsIgnoreCase("x86_64")) {
                zzbcyVar = zzbcy.X86_64;
            } else if (strZzd.equalsIgnoreCase("arm64-v8a")) {
                zzbcyVar = zzbcy.ARM64;
            } else if (strZzd.equalsIgnoreCase("armeabi-v7a") || strZzd.equalsIgnoreCase("armv71")) {
                zzbcyVar = zzbcy.ARM7;
            } else if (strZzd.equalsIgnoreCase("riscv64")) {
                zzbcyVar = zzbcy.RISCV64;
            } else {
                zzc(null, strZzd, context, zzfwhVar);
                zzbcyVar = zzbcy.UNSUPPORTED;
            }
        }
        if (zzfwhVar != null) {
            zzfwhVar.zze(5018, zzbcyVar.name());
        }
        return zzbcyVar;
    }

    private static final void zzc(byte[] bArr, String str, Context context, zzfwh zzfwhVar) {
        if (zzfwhVar == null) {
            return;
        }
        StringBuilder sb = new StringBuilder("os.arch:");
        sb.append(zzgsz.OS_ARCH.zza());
        sb.append(";");
        try {
            String[] strArr = (String[]) Build.class.getField("SUPPORTED_ABIS").get(null);
            if (strArr != null) {
                sb.append("supported_abis:");
                sb.append(Arrays.toString(strArr));
                sb.append(";");
            }
        } catch (IllegalAccessException | NoSuchFieldException unused) {
        }
        sb.append("CPU_ABI:");
        sb.append(Build.CPU_ABI);
        sb.append(";CPU_ABI2:");
        sb.append(Build.CPU_ABI2);
        sb.append(";");
        if (bArr != null) {
            sb.append("ELF:");
            sb.append(Arrays.toString(bArr));
            sb.append(";");
        }
        if (str != null) {
            sb.append("dbg:");
            sb.append(str);
            sb.append(";");
        }
        zzfwhVar.zze(4007, sb.toString());
    }

    private static final String zzd(Context context, zzfwh zzfwhVar) {
        HashSet hashSet = new HashSet(Arrays.asList("i686", "armv71"));
        String strZza = zzgsz.OS_ARCH.zza();
        if (!TextUtils.isEmpty(strZza) && hashSet.contains(strZza)) {
            return strZza;
        }
        try {
            String[] strArr = (String[]) Build.class.getField("SUPPORTED_ABIS").get(null);
            if (strArr != null && strArr.length > 0) {
                return strArr[0];
            }
        } catch (IllegalAccessException e) {
            if (zzfwhVar != null) {
                zzfwhVar.zzc(2024, 0L, e);
            }
        } catch (NoSuchFieldException e2) {
            if (zzfwhVar != null) {
                zzfwhVar.zzc(2024, 0L, e2);
            }
        }
        return Build.CPU_ABI != null ? Build.CPU_ABI : Build.CPU_ABI2;
    }
}
