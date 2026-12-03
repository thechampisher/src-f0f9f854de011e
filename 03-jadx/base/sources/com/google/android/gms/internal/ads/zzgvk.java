package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgvk extends zzgtj {
    private final zzgvm zza;

    zzgvk(zzgvm zzgvmVar, int i) {
        super(zzgvmVar.size(), i);
        this.zza = zzgvmVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgtj
    protected final Object zza(int i) {
        return this.zza.get(i);
    }
}
