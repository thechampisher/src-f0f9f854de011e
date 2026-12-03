package com.google.android.gms.internal.ads;

import java.util.List;
import java.util.Map;
import java.util.Optional;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgld {
    private final zzauh zza;
    private final long zzb;
    private final long zzc;
    private final String zzd;

    private zzgld(zzauh zzauhVar, long j, long j2, String str) {
        this.zza = zzauhVar;
        this.zzb = j;
        this.zzc = j2;
        this.zzd = str;
    }

    static /* synthetic */ zzgld zza(zzauh zzauhVar, byte[] bArr, boolean z) throws zzauf, zzauj {
        zzauhVar.zza();
        zzauhVar.zzb(bArr);
        List list = (List) zzauhVar.zzc(Optional.empty());
        long jLongValue = ((Long) list.get(0)).longValue();
        long jLongValue2 = ((Long) list.get(1)).longValue();
        long jLongValue3 = ((Long) list.get(2)).longValue();
        zzauhVar.zzd(jLongValue, Optional.empty());
        String strZza = zzgda.zza(zzauk.zza(), false);
        int length = strZza.length();
        String str = true != z ? "" : "-s";
        StringBuilder sb = new StringBuilder(length + 12 + str.length());
        sb.append("3.856415045.");
        sb.append(strZza);
        sb.append(str);
        return new zzgld(zzauhVar, jLongValue2, jLongValue3, sb.toString());
    }

    final /* synthetic */ String zzb(Map map) {
        return zzgda.zza((byte[]) this.zza.zzd(this.zzb, Optional.of(map)), true);
    }

    final /* synthetic */ void zzc(Map map) throws zzauf, zzauj {
        this.zza.zzd(this.zzc, Optional.of(map));
    }

    final /* synthetic */ String zzd() {
        return this.zzd;
    }
}
