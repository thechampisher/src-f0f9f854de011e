package com.google.android.gms.internal.mlkit_translate;

import java.io.File;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
final class zzav extends zzbh {
    private zzav() {
        throw null;
    }

    /* synthetic */ zzav(zzau zzauVar) {
        super(null);
    }

    @Override // com.google.android.gms.internal.mlkit_translate.zzbh
    final File zza() {
        File file = new File(zzh.JAVA_IO_TMPDIR.zza());
        String str = System.currentTimeMillis() + "-";
        for (int i = 0; i < 10000; i++) {
            File file2 = new File(file, str + i);
            if (file2.mkdir()) {
                return file2;
            }
        }
        throw new IllegalStateException("Failed to create directory within 10000 attempts (tried " + str + "0 to " + str + "9999)");
    }
}
