package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzaqv {
    private final List zza;
    private final String zzb = MimeTypes.VIDEO_MP2T;
    private final zzags[] zzc;
    private final zzgx zzd;

    public zzaqv(List list, String str) {
        this.zza = list;
        this.zzc = new zzags[list.size()];
        zzgx zzgxVar = new zzgx(new zzgw() { // from class: com.google.android.gms.internal.ads.zzaqu
            @Override // com.google.android.gms.internal.ads.zzgw
            public final /* synthetic */ void zza(long j, zzes zzesVar) {
                this.zza.zzc(j, zzesVar);
            }
        });
        this.zzd = zzgxVar;
        zzgxVar.zza(3);
    }

    public final void zza(zzafi zzafiVar, zzaqr zzaqrVar) {
        int i = 0;
        while (true) {
            zzags[] zzagsVarArr = this.zzc;
            if (i >= zzagsVarArr.length) {
                return;
            }
            zzaqrVar.zza();
            zzags zzagsVarZzu = zzafiVar.zzu(zzaqrVar.zzb(), 3);
            zzv zzvVar = (zzv) this.zza.get(i);
            String str = zzvVar.zzo;
            boolean z = true;
            if (!"application/cea-608".equals(str) && !"application/cea-708".equals(str)) {
                z = false;
            }
            zzgsj.zzf(z, "Invalid closed caption MIME type provided: %s", str);
            zzt zztVar = new zzt();
            zztVar.zza(zzaqrVar.zzc());
            zztVar.zzm(this.zzb);
            zztVar.zzn(str);
            zztVar.zzf(zzvVar.zze);
            zztVar.zze(zzvVar.zzd);
            zztVar.zzK(zzvVar.zzL);
            zztVar.zzq(zzvVar.zzr);
            zzagsVarZzu.zzz(zztVar.zzN());
            zzagsVarArr[i] = zzagsVarZzu;
            i++;
        }
    }

    public final void zzb(long j, zzes zzesVar) {
        if (zzesVar.zzd() < 9) {
            return;
        }
        int iZzB = zzesVar.zzB();
        int iZzB2 = zzesVar.zzB();
        int iZzs = zzesVar.zzs();
        if (iZzB == 434 && iZzB2 == 1195456820 && iZzs == 3) {
            this.zzd.zzc(j, zzesVar);
        }
    }

    final /* synthetic */ void zzc(long j, zzes zzesVar) {
        zzaes.zzb(j, zzesVar, this.zzc);
    }
}
