package com.google.android.gms.internal.ads;

import android.util.Pair;
import java.io.IOException;
import java.util.List;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzmf implements zzxe, zzts {
    final /* synthetic */ zzmk zza;
    private final zzmh zzb;

    public zzmf(zzmk zzmkVar, zzmh zzmhVar) {
        Objects.requireNonNull(zzmkVar);
        this.zza = zzmkVar;
        this.zzb = zzmhVar;
    }

    private final Pair zzf(int i, zzwt zzwtVar) {
        zzwt zzwtVarZza;
        zzwt zzwtVar2 = null;
        if (zzwtVar != null) {
            zzmh zzmhVar = this.zzb;
            int i2 = 0;
            while (true) {
                List list = zzmhVar.zzc;
                if (i2 >= list.size()) {
                    zzwtVarZza = null;
                    break;
                }
                if (((zzwt) list.get(i2)).zzd == zzwtVar.zzd) {
                    Object obj = zzwtVar.zza;
                    Object obj2 = zzmhVar.zzb;
                    int i3 = zzmr.zzb;
                    zzwtVarZza = zzwtVar.zza(Pair.create(obj2, obj));
                    break;
                }
                i2++;
            }
            if (zzwtVarZza == null) {
                return null;
            }
            zzwtVar2 = zzwtVarZza;
        }
        return Pair.create(Integer.valueOf(this.zzb.zzd), zzwtVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzai(int i, zzwt zzwtVar, final zzwk zzwkVar, final zzwp zzwpVar, final int i2) {
        final Pair pairZzf = zzf(0, zzwtVar);
        if (pairZzf != null) {
            zzmk zzmkVar = this.zza;
            zzmkVar.zzk().zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zzme
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    Pair pair = pairZzf;
                    this.zza.zza.zzj().zzai(((Integer) pair.first).intValue(), (zzwt) pair.second, zzwkVar, zzwpVar, i2);
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzaj(int i, zzwt zzwtVar, final zzwk zzwkVar, final zzwp zzwpVar) {
        final Pair pairZzf = zzf(0, zzwtVar);
        if (pairZzf != null) {
            zzmk zzmkVar = this.zza;
            zzmkVar.zzk().zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zzma
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    Pair pair = pairZzf;
                    this.zza.zza.zzj().zzaj(((Integer) pair.first).intValue(), (zzwt) pair.second, zzwkVar, zzwpVar);
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzak(int i, zzwt zzwtVar, final zzwk zzwkVar, final zzwp zzwpVar) {
        final Pair pairZzf = zzf(0, zzwtVar);
        if (pairZzf != null) {
            zzmk zzmkVar = this.zza;
            zzmkVar.zzk().zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zzmb
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    Pair pair = pairZzf;
                    this.zza.zza.zzj().zzak(((Integer) pair.first).intValue(), (zzwt) pair.second, zzwkVar, zzwpVar);
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzal(int i, zzwt zzwtVar, final zzwk zzwkVar, final zzwp zzwpVar, final IOException iOException, final boolean z) {
        final Pair pairZzf = zzf(0, zzwtVar);
        if (pairZzf != null) {
            zzmk zzmkVar = this.zza;
            zzmkVar.zzk().zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zzmc
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    Pair pair = pairZzf;
                    this.zza.zza.zzj().zzal(((Integer) pair.first).intValue(), (zzwt) pair.second, zzwkVar, zzwpVar, iOException, z);
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzam(int i, zzwt zzwtVar, final zzwp zzwpVar) {
        final Pair pairZzf = zzf(0, zzwtVar);
        if (pairZzf != null) {
            zzmk zzmkVar = this.zza;
            zzmkVar.zzk().zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zzmd
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    Pair pair = pairZzf;
                    this.zza.zza.zzj().zzam(((Integer) pair.first).intValue(), (zzwt) pair.second, zzwpVar);
                }
            });
        }
    }
}
