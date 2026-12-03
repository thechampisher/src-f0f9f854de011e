package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdjc extends zzdhu implements zzdje {
    public zzdjc(Set set) {
        super(set);
    }

    @Override // com.google.android.gms.internal.ads.zzdje
    public final void zza(final String str) {
        zzs(new zzdht() { // from class: com.google.android.gms.internal.ads.zzdjb
            @Override // com.google.android.gms.internal.ads.zzdht
            public final /* synthetic */ void zza(Object obj) {
                ((zzdje) obj).zza(str);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdje
    public final void zzb(final String str) {
        zzs(new zzdht() { // from class: com.google.android.gms.internal.ads.zzdiw
            @Override // com.google.android.gms.internal.ads.zzdht
            public final /* synthetic */ void zza(Object obj) {
                ((zzdje) obj).zzb(str);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdje
    public final void zzc(final String str, final String str2) {
        zzs(new zzdht() { // from class: com.google.android.gms.internal.ads.zzdix
            @Override // com.google.android.gms.internal.ads.zzdht
            public final /* synthetic */ void zza(Object obj) {
                ((zzdje) obj).zzc(str, str2);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdje
    public final void zzd(String str) {
        final String str2 = "MalformedJson";
        zzs(new zzdht(str2) { // from class: com.google.android.gms.internal.ads.zzdiy
            @Override // com.google.android.gms.internal.ads.zzdht
            public final /* synthetic */ void zza(Object obj) {
                ((zzdje) obj).zzd("MalformedJson");
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdje
    public final void zze() {
        zzs(zzdiz.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdje
    public final void zzf() {
        zzs(zzdja.zza);
    }
}
