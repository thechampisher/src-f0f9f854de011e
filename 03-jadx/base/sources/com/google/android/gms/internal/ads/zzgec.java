package com.google.android.gms.internal.ads;

import java.io.File;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgec {
    private final ExecutorService zza;

    public zzgec(ExecutorService executorService) {
        this.zza = executorService;
    }

    public final zzgdt zza(File file, zzieo zzieoVar, zzgsa zzgsaVar) {
        return new zzgeb(file, this.zza, new zzgdz(zzieoVar), zzgsaVar);
    }

    public final zzgdt zzb(File file, byte[] bArr, zzgsa zzgsaVar) {
        return new zzgeb(file, this.zza, new zzgdv(bArr), zzgsaVar);
    }
}
