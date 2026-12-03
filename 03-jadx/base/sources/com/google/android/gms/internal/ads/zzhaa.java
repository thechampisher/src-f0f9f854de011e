package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhaa extends zzgzy {
    private zzhaa() {
        throw null;
    }

    /* synthetic */ zzhaa(byte[] bArr) {
        super(null);
    }

    @Override // com.google.android.gms.internal.ads.zzgzy
    final void zza(zzhab zzhabVar, Set set, Set set2) {
        synchronized (zzhabVar) {
            if (zzhabVar.seenExceptionsField == null) {
                zzhabVar.seenExceptionsField = set2;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgzy
    final int zzb(zzhab zzhabVar) {
        int i;
        synchronized (zzhabVar) {
            i = zzhabVar.remainingField - 1;
            zzhabVar.remainingField = i;
        }
        return i;
    }
}
