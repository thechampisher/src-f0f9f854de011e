package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.util.Collections;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzapc implements zzapd {
    private final List zza;
    private final zzags[] zzc;
    private boolean zzd;
    private int zze;
    private int zzf;
    private final String zzb = MimeTypes.VIDEO_MP2T;
    private long zzg = -9223372036854775807L;

    public zzapc(List list, String str) {
        this.zza = list;
        this.zzc = new zzags[list.size()];
    }

    private final boolean zzf(zzes zzesVar, int i) {
        if (zzesVar.zzd() == 0) {
            return false;
        }
        if (zzesVar.zzs() != i) {
            this.zzd = false;
        }
        this.zze--;
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zza() {
        this.zzd = false;
        this.zzg = -9223372036854775807L;
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzb(zzafi zzafiVar, zzaqr zzaqrVar) {
        int i = 0;
        while (true) {
            zzags[] zzagsVarArr = this.zzc;
            if (i >= zzagsVarArr.length) {
                return;
            }
            zzaqo zzaqoVar = (zzaqo) this.zza.get(i);
            zzaqrVar.zza();
            zzags zzagsVarZzu = zzafiVar.zzu(zzaqrVar.zzb(), 3);
            zzt zztVar = new zzt();
            zztVar.zza(zzaqrVar.zzc());
            zztVar.zzm(this.zzb);
            zztVar.zzn("application/dvbsubs");
            zztVar.zzq(Collections.singletonList(zzaqoVar.zzb));
            zztVar.zze(zzaqoVar.zza);
            zzagsVarZzu.zzz(zztVar.zzN());
            zzagsVarArr[i] = zzagsVarZzu;
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzc(long j, int i) {
        if ((i & 4) == 0) {
            return;
        }
        this.zzd = true;
        this.zzg = j;
        this.zzf = 0;
        this.zze = 2;
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzd(zzes zzesVar) {
        if (this.zzd) {
            if (this.zze != 2 || zzf(zzesVar, 32)) {
                if (this.zze != 1 || zzf(zzesVar, 0)) {
                    int iZzg = zzesVar.zzg();
                    int iZzd = zzesVar.zzd();
                    for (zzags zzagsVar : this.zzc) {
                        zzesVar.zzh(iZzg);
                        zzagsVar.zzc(zzesVar, iZzd);
                    }
                    this.zzf += iZzd;
                }
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zze(boolean z) {
        if (this.zzd) {
            zzgsj.zzi(this.zzg != -9223372036854775807L);
            for (zzags zzagsVar : this.zzc) {
                zzagsVar.zze(this.zzg, 1, this.zzf, 0, null);
            }
            this.zzd = false;
        }
    }
}
