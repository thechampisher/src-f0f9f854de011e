package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgcm implements zzgcc {
    private ExecutorService zza;
    private Context zzb;
    private zzgcf zzc;

    private zzgcm() {
        throw null;
    }

    /* synthetic */ zzgcm(byte[] bArr) {
    }

    @Override // com.google.android.gms.internal.ads.zzgcc
    public final zzgcd zza() {
        zzimc.zzc(this.zza, ExecutorService.class);
        zzimc.zzc(this.zzb, Context.class);
        zzimc.zzc(this.zzc, zzgcf.class);
        return new zzgcl(new zzgik(), new zzgim(), new zzgio(), this.zza, this.zzb, this.zzc);
    }

    public final zzgcm zzb(ExecutorService executorService) {
        executorService.getClass();
        this.zza = executorService;
        return this;
    }

    public final zzgcm zzc(Context context) {
        context.getClass();
        this.zzb = context;
        return this;
    }

    public final zzgcm zzd(zzgcf zzgcfVar) {
        zzgcfVar.getClass();
        this.zzc = zzgcfVar;
        return this;
    }
}
