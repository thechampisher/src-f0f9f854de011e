package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzaqk implements zzaqd {
    final /* synthetic */ zzaqn zza;
    private final zzer zzb;

    public zzaqk(zzaqn zzaqnVar) {
        Objects.requireNonNull(zzaqnVar);
        this.zza = zzaqnVar;
        this.zzb = new zzer(new byte[4], 4);
    }

    @Override // com.google.android.gms.internal.ads.zzaqd
    public final void zza(zzfh zzfhVar, zzafi zzafiVar, zzaqr zzaqrVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzaqd
    public final void zzb(zzes zzesVar) {
        if (zzesVar.zzs() == 0 && (zzesVar.zzs() & 128) != 0) {
            zzesVar.zzk(6);
            int iZzd = zzesVar.zzd() / 4;
            for (int i = 0; i < iZzd; i++) {
                zzer zzerVar = this.zzb;
                zzesVar.zzl(zzerVar, 4);
                int iZzj = zzerVar.zzj(16);
                zzerVar.zzh(3);
                if (iZzj == 0) {
                    zzerVar.zzh(13);
                } else {
                    int iZzj2 = zzerVar.zzj(13);
                    zzaqn zzaqnVar = this.zza;
                    if (zzaqnVar.zzj().get(iZzj2) == null) {
                        zzaqnVar.zzj().put(iZzj2, new zzaqe(new zzaql(zzaqnVar, iZzj2)));
                        zzaqnVar.zzo(zzaqnVar.zzn() + 1);
                    }
                }
            }
            this.zza.zzj().remove(0);
        }
    }
}
