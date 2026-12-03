package com.google.android.gms.internal.ads;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgyr {
    public static final FileOutputStream zza(File file, zzgvw zzgvwVar, zzgyi zzgyiVar) throws IOException {
        return new FileOutputStream(file, zzgvwVar.contains(zzgyq.APPEND));
    }
}
