package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzse implements zzsr {
    final /* synthetic */ zzsl zza;

    /* synthetic */ zzse(zzsl zzslVar, byte[] bArr) {
        Objects.requireNonNull(zzslVar);
        this.zza = zzslVar;
    }

    @Override // com.google.android.gms.internal.ads.zzsr
    public final void zza(long j) {
        StringBuilder sb = new StringBuilder(String.valueOf(j).length() + 41);
        sb.append("Ignoring impossibly large audio latency: ");
        sb.append(j);
        zzef.zzc("AudioTrackAudioOutput", sb.toString());
    }

    @Override // com.google.android.gms.internal.ads.zzsr
    public final void zzb(final long j) {
        zzdz zzdzVar = new zzdz() { // from class: com.google.android.gms.internal.ads.zzsd
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzqi) obj).zza(j);
            }
        };
        zzee zzeeVarZzs = this.zza.zzs();
        zzeeVarZzs.zzd(-1, zzdzVar);
        zzeeVarZzs.zze();
    }
}
