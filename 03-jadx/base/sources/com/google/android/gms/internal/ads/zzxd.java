package com.google.android.gms.internal.ads;

import android.os.Handler;
import java.io.IOException;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzxd {
    public final int zza;
    public final zzwt zzb;
    private final CopyOnWriteArrayList zzc;

    public zzxd() {
        this(new CopyOnWriteArrayList(), 0, null);
    }

    private zzxd(CopyOnWriteArrayList copyOnWriteArrayList, int i, zzwt zzwtVar) {
        this.zzc = copyOnWriteArrayList;
        this.zza = 0;
        this.zzb = zzwtVar;
    }

    public final zzxd zza(int i, zzwt zzwtVar) {
        return new zzxd(this.zzc, 0, zzwtVar);
    }

    public final void zzb(Handler handler, zzxe zzxeVar) {
        this.zzc.add(new zzww(handler, zzxeVar));
    }

    public final void zzc(zzxe zzxeVar) {
        CopyOnWriteArrayList<zzww> copyOnWriteArrayList = this.zzc;
        for (zzww zzwwVar : copyOnWriteArrayList) {
            if (zzwwVar.zzb == zzxeVar) {
                copyOnWriteArrayList.remove(zzwwVar);
            }
        }
    }

    public final void zzd(final zzwk zzwkVar, final zzwp zzwpVar, final int i) {
        zzi(new zzds() { // from class: com.google.android.gms.internal.ads.zzxc
            @Override // com.google.android.gms.internal.ads.zzds
            public final /* synthetic */ void zza(Object obj) {
                ((zzxe) obj).zzai(0, this.zza.zzb, zzwkVar, zzwpVar, i);
            }
        });
    }

    public final void zze(final zzwk zzwkVar, final zzwp zzwpVar) {
        zzi(new zzds() { // from class: com.google.android.gms.internal.ads.zzwx
            @Override // com.google.android.gms.internal.ads.zzds
            public final /* synthetic */ void zza(Object obj) {
                ((zzxe) obj).zzaj(0, this.zza.zzb, zzwkVar, zzwpVar);
            }
        });
    }

    public final void zzf(final zzwk zzwkVar, final zzwp zzwpVar) {
        zzi(new zzds() { // from class: com.google.android.gms.internal.ads.zzwy
            @Override // com.google.android.gms.internal.ads.zzds
            public final /* synthetic */ void zza(Object obj) {
                ((zzxe) obj).zzak(0, this.zza.zzb, zzwkVar, zzwpVar);
            }
        });
    }

    public final void zzg(final zzwk zzwkVar, final zzwp zzwpVar, final IOException iOException, final boolean z) {
        zzi(new zzds() { // from class: com.google.android.gms.internal.ads.zzwz
            @Override // com.google.android.gms.internal.ads.zzds
            public final /* synthetic */ void zza(Object obj) {
                ((zzxe) obj).zzal(0, this.zza.zzb, zzwkVar, zzwpVar, iOException, z);
            }
        });
    }

    public final void zzh(final zzwp zzwpVar) {
        zzi(new zzds() { // from class: com.google.android.gms.internal.ads.zzxa
            @Override // com.google.android.gms.internal.ads.zzds
            public final /* synthetic */ void zza(Object obj) {
                ((zzxe) obj).zzam(0, this.zza.zzb, zzwpVar);
            }
        });
    }

    public final void zzi(final zzds zzdsVar) {
        for (zzww zzwwVar : this.zzc) {
            final zzxe zzxeVar = zzwwVar.zzb;
            zzfk.zzd(zzwwVar.zza, new Runnable() { // from class: com.google.android.gms.internal.ads.zzxb
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzdsVar.zza(zzxeVar);
                }
            });
        }
    }
}
