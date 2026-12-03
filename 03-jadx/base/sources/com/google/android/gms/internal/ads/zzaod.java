package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.Collections;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaod implements zzamv {
    private final zzes zza = new zzes();

    @Override // com.google.android.gms.internal.ads.zzamv
    public final void zza(byte[] bArr, int i, int i2, zzamu zzamuVar, zzds zzdsVar) {
        zzcx zzcxVarZzr;
        zzes zzesVar = this.zza;
        zzesVar.zzb(bArr, i2 + i);
        zzesVar.zzh(i);
        ArrayList arrayList = new ArrayList();
        while (zzesVar.zzd() > 0) {
            zzgsj.zzb(zzesVar.zzd() >= 8, "Incomplete Mp4Webvtt Top Level box header found.");
            int iZzB = zzesVar.zzB() - 8;
            if (zzesVar.zzB() == 1987343459) {
                CharSequence charSequenceZzc = null;
                zzcw zzcwVarZzb = null;
                while (iZzB > 0) {
                    zzgsj.zzb(iZzB >= 8, "Incomplete vtt cue box header found.");
                    int iZzB2 = zzesVar.zzB();
                    int iZzB3 = zzesVar.zzB();
                    int i3 = iZzB - 8;
                    int i4 = iZzB2 - 8;
                    String strZzj = zzfk.zzj(zzesVar.zzi(), zzesVar.zzg(), i4);
                    zzesVar.zzk(i4);
                    if (iZzB3 == 1937011815) {
                        zzcwVarZzb = zzaom.zzb(strZzj);
                    } else if (iZzB3 == 1885436268) {
                        charSequenceZzc = zzaom.zzc(null, strZzj.trim(), Collections.EMPTY_LIST);
                    }
                    iZzB = i3 - i4;
                }
                if (charSequenceZzc == null) {
                    charSequenceZzc = "";
                }
                if (zzcwVarZzb != null) {
                    zzcwVarZzb.zza(charSequenceZzc);
                    zzcxVarZzr = zzcwVarZzb.zzr();
                } else {
                    Pattern pattern = zzaom.zza;
                    zzaol zzaolVar = new zzaol();
                    zzaolVar.zzc = charSequenceZzc;
                    zzcxVarZzr = zzaolVar.zza().zzr();
                }
                arrayList.add(zzcxVarZzr);
            } else {
                zzesVar.zzk(iZzB);
            }
        }
        zzdsVar.zza(new zzamn(arrayList, -9223372036854775807L, -9223372036854775807L));
    }
}
