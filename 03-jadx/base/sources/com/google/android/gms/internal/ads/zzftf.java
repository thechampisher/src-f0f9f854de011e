package com.google.android.gms.internal.ads;

import java.util.Collection;
import java.util.LinkedList;
import java.util.ListIterator;
import java.util.Queue;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzftf extends zzgve {
    private final LinkedList zza = new LinkedList();

    @Override // com.google.android.gms.internal.ads.zzgvb, java.util.Collection, java.util.Queue
    public final /* bridge */ /* synthetic */ boolean add(Object obj) {
        zzfsp zzfspVar = (zzfsp) obj;
        if (zzfspVar.zzf() != 3) {
            this.zza.add(zzfspVar);
            return true;
        }
        LinkedList linkedList = this.zza;
        ListIterator listIterator = linkedList.listIterator();
        while (listIterator.hasNext()) {
            zzfsp zzfspVar2 = (zzfsp) listIterator.next();
            if (zzfspVar2.zzf() == 3) {
                double dZze = zzfspVar2.zze();
                double dZze2 = zzfspVar.zze();
                if (dZze < dZze2 || (dZze == dZze2 && zzfspVar2.zzc() > zzfspVar.zzc())) {
                    listIterator.set(zzfspVar);
                    zzfspVar = zzfspVar2;
                }
            }
        }
        linkedList.add(zzfspVar);
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzgve
    public final Queue zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzgvb, com.google.android.gms.internal.ads.zzgvd
    public final /* synthetic */ Object zzb() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzgve, com.google.android.gms.internal.ads.zzgvb
    public final /* synthetic */ Collection zzc() {
        return this.zza;
    }
}
