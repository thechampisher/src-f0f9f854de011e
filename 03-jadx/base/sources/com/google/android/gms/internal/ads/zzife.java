package com.google.android.gms.internal.ads;

import java.util.ArrayDeque;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzife implements Iterator {
    private final ArrayDeque zza;
    private zzibw zzb;

    /* synthetic */ zzife(zzibz zzibzVar, byte[] bArr) {
        if (!(zzibzVar instanceof zziff)) {
            this.zza = null;
            this.zzb = (zzibw) zzibzVar;
            return;
        }
        zziff zziffVar = (zziff) zzibzVar;
        ArrayDeque arrayDeque = new ArrayDeque(zziffVar.zzo());
        this.zza = arrayDeque;
        arrayDeque.push(zziffVar);
        this.zzb = zzb(zziffVar.zzn());
    }

    private final zzibw zzb(zzibz zzibzVar) {
        while (zzibzVar instanceof zziff) {
            zziff zziffVar = (zziff) zzibzVar;
            this.zza.push(zziffVar);
            zzibzVar = zziffVar.zzn();
        }
        return (zzibw) zzibzVar;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.zzb != null;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Iterator
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzibw next() {
        zzibw zzibwVarZzb;
        zzibw zzibwVar = this.zzb;
        if (zzibwVar == null) {
            throw new NoSuchElementException();
        }
        do {
            ArrayDeque arrayDeque = this.zza;
            zzibwVarZzb = null;
            if (arrayDeque == null || arrayDeque.isEmpty()) {
                break;
            }
            zzibwVarZzb = zzb(((zziff) arrayDeque.pop()).zzE());
        } while (zzibwVarZzb.zzr());
        this.zzb = zzibwVarZzb;
        return zzibwVar;
    }
}
