package com.google.android.gms.internal.ads;

import android.util.Base64;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgfz {
    private final zzhbf zza;
    private final zzgge zzb;
    private final Set zzc;
    private final String zzd;
    private final zzaww zze;
    private final zzggx zzf;
    private final zzgph zzg;

    zzgfz(zzhbf zzhbfVar, zzgge zzggeVar, zzggx zzggxVar, zzgdc zzgdcVar, String str, zzaww zzawwVar, zzimj zzimjVar, zzimj zzimjVar2, zzimj zzimjVar3, zzgph zzgphVar) {
        this.zza = zzhbfVar;
        this.zzb = zzggeVar;
        this.zzd = str;
        this.zzf = zzggxVar;
        this.zze = zzawwVar;
        this.zzg = zzgphVar;
        int iOrdinal = zzgdcVar.ordinal();
        if (iOrdinal == 0) {
            this.zzc = ((zzimg) zzimjVar).zzb();
        } else if (iOrdinal == 1) {
            this.zzc = ((zzimg) zzimjVar2).zzb();
        } else {
            if (iOrdinal != 2) {
                throw new IllegalStateException();
            }
            this.zzc = ((zzimg) zzimjVar3).zzb();
        }
    }

    final ListenableFuture zza() {
        if (!this.zzb.zzc()) {
            return zzhav.zza(Integer.toString(7));
        }
        if (!this.zzf.zzb()) {
            return zzhav.zzd(new Callable() { // from class: com.google.android.gms.internal.ads.zzgfy
                @Override // java.util.concurrent.Callable
                public final /* synthetic */ Object call() {
                    return this.zza.zzb();
                }
            }, this.zza);
        }
        Set set = this.zzc;
        ArrayList arrayList = new ArrayList(set.size());
        Iterator it = set.iterator();
        while (it.hasNext()) {
            arrayList.add(this.zza.submit((zzgia) it.next()));
        }
        return zzhav.zzn(arrayList).zza(new Callable() { // from class: com.google.android.gms.internal.ads.zzgfw
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        }, zzhbm.zza());
    }

    final /* synthetic */ String zzb() {
        return this.zzb.zzg(16384, this.zzd);
    }

    final /* synthetic */ String zzc() {
        Callable callable = new Callable() { // from class: com.google.android.gms.internal.ads.zzgfx
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzd();
            }
        };
        zzgpf zzgpfVarZza = this.zzg.zza(101);
        try {
            zzgpfVarZza.zza();
            Object objCall = callable.call();
            zzgpfVarZza.zzc();
            return (String) objCall;
        } catch (Throwable th) {
            try {
                zzgpfVarZza.zzb(th);
                throw th;
            } catch (Throwable th2) {
                zzgpfVarZza.zzc();
                throw th2;
            }
        }
    }

    final /* synthetic */ String zzd() {
        zzaxw zzaxwVar = (zzaxw) this.zze.zzbu();
        String str = this.zzd;
        zzgge zzggeVar = this.zzb;
        try {
            return Base64.encodeToString(((zzayp) zzggeVar.zzf(zzaxwVar.zzaN(), str).zzbu()).zzaN(), 11);
        } catch (IllegalArgumentException unused) {
            return zzggeVar.zzg(4096, str);
        }
    }
}
