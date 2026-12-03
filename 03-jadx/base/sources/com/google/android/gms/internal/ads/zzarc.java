package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzarc {
    public final int zza;
    public final long zzb;

    private zzarc(int i, long j) {
        this.zza = i;
        this.zzb = j;
    }

    public static zzarc zza(zzafg zzafgVar, zzes zzesVar) throws IOException {
        zzafgVar.zzi(zzesVar.zzi(), 0, 8);
        zzesVar.zzh(0);
        return new zzarc(zzesVar.zzB(), zzesVar.zzA());
    }
}
