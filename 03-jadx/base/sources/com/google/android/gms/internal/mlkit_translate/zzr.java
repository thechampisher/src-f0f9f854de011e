package com.google.android.gms.internal.mlkit_translate;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
final class zzr extends zzk {
    private final zzt zza;

    zzr(zzt zztVar, int i) {
        super(zztVar.size(), i);
        this.zza = zztVar;
    }

    @Override // com.google.android.gms.internal.mlkit_translate.zzk
    protected final Object zza(int i) {
        return this.zza.get(i);
    }
}
