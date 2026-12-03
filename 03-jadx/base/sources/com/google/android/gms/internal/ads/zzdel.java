package com.google.android.gms.internal.ads;

import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdel extends zzdhu implements zzdcq, zzddv {
    private final zzfjk zzb;
    private final AtomicBoolean zzc;
    private final zzfjv zzd;

    public zzdel(Set set, zzfjk zzfjkVar, zzfjv zzfjvVar) {
        super(set);
        this.zzc = new AtomicBoolean();
        this.zzb = zzfjkVar;
        this.zzd = zzfjvVar;
    }

    private final void zzb() {
        final com.google.android.gms.ads.internal.client.zzt zztVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziX)).booleanValue() && this.zzc.compareAndSet(false, true) && (zztVar = this.zzb.zzae) != null && zztVar.zza == 3) {
            zzs(new zzdht() { // from class: com.google.android.gms.internal.ads.zzdek
                @Override // com.google.android.gms.internal.ads.zzdht
                public final /* synthetic */ void zza(Object obj) {
                    ((zzden) obj).zzm(zztVar);
                }
            });
        }
    }

    public final void zza(final com.google.android.gms.ads.internal.client.zzt zztVar) {
        if (com.google.android.gms.ads.nonagon.signalgeneration.zzv.zza(this.zzd) && this.zzb.zzaB) {
            zzs(new zzdht() { // from class: com.google.android.gms.internal.ads.zzdej
                @Override // com.google.android.gms.internal.ads.zzdht
                public final /* synthetic */ void zza(Object obj) {
                    ((zzden) obj).zzm(zztVar);
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final void zzdr() {
        int i = this.zzb.zzb;
        if (i == 2 || i == 5 || i == 4 || i == 6 || i == 7) {
            zzb();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzddv
    public final void zzl() {
        if (this.zzb.zzb == 1) {
            zzb();
        }
    }
}
