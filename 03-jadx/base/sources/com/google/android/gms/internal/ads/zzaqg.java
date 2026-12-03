package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaqg {
    private final List zza;
    private final zzags[] zzc;
    private final String zzb = MimeTypes.VIDEO_MP2T;
    private final zzgx zzd = new zzgx(new zzgw() { // from class: com.google.android.gms.internal.ads.zzaqf
        @Override // com.google.android.gms.internal.ads.zzgw
        public final /* synthetic */ void zza(long j, zzes zzesVar) {
            this.zza.zzf(j, zzesVar);
        }
    });

    public zzaqg(List list, String str) {
        this.zza = list;
        this.zzc = new zzags[list.size()];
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
            String strZzc = zzvVar.zza;
            if (strZzc == null) {
                strZzc = zzaqrVar.zzc();
            }
            zzt zztVar = new zzt();
            zztVar.zza(strZzc);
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

    public final void zzb(int i) {
        this.zzd.zza(i);
    }

    public final void zzc(long j, zzes zzesVar) {
        this.zzd.zzc(j, zzesVar);
    }

    public final void zzd() {
        this.zzd.zze();
    }

    public final void zze() {
        this.zzd.zze();
    }

    final /* synthetic */ void zzf(long j, zzes zzesVar) {
        zzaes.zza(j, zzesVar, this.zzc);
    }
}
