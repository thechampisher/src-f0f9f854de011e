package com.google.android.gms.internal.ads;

import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.zip.Inflater;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaoc implements zzamv {
    public static final zzamn zza = new zzamn(zzgvm.zzi(), -9223372036854775807L, -9223372036854775807L);
    private final zzes zzb = new zzes();
    private final zzes zzc = new zzes();
    private final zzaob zzd;
    private Inflater zze;

    public zzaoc(List list) {
        zzaob zzaobVar = new zzaob();
        this.zzd = zzaobVar;
        zzaobVar.zza(new String((byte[]) list.get(0), StandardCharsets.UTF_8));
    }

    /* JADX WARN: Code duplicated, block: B:20:0x006e  */
    @Override // com.google.android.gms.internal.ads.zzamv
    public final void zza(byte[] bArr, int i, int i2, zzamu zzamuVar, zzds zzdsVar) {
        zzamn zzamnVar;
        zzes zzesVar = this.zzb;
        zzesVar.zzb(bArr, i2 + i);
        zzesVar.zzh(i);
        if (this.zze == null) {
            this.zze = new Inflater();
        }
        zzes zzesVar2 = this.zzc;
        if (zzfk.zzL(zzesVar, zzesVar2, this.zze)) {
            zzesVar.zzb(zzesVar2.zzi(), zzesVar2.zze());
        }
        zzaob zzaobVar = this.zzd;
        zzaobVar.zzc();
        int iZzd = zzesVar.zzd();
        if (iZzd < 2 || zzesVar.zzt() != iZzd) {
            zzamnVar = zza;
        } else {
            zzaobVar.zzd(zzesVar);
            long jZzf = zzaobVar.zzf();
            zzcx zzcxVarZzb = zzaobVar.zzb(zzesVar);
            long jZzf2 = -9223372036854775807L;
            if (jZzf != -9223372036854775807L) {
                if (zzaobVar.zze() != -9223372036854775807L) {
                    if (zzaobVar.zzf() > zzaobVar.zze()) {
                        jZzf2 = zzaobVar.zzf() - zzaobVar.zze();
                    } else {
                        jZzf2 = zzaobVar.zzf();
                    }
                } else {
                    jZzf2 = zzaobVar.zzf();
                }
            }
            zzamnVar = new zzamn(zzcxVarZzb != null ? zzgvm.zzj(zzcxVarZzb) : zzgvm.zzi(), zzaobVar.zze(), jZzf2);
        }
        zzdsVar.zza(zzamnVar);
    }
}
