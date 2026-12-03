package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzath {
    long zza;
    final String zzb;
    final String zzc;
    final long zzd;
    final long zze;
    final long zzf;
    final long zzg;
    final List zzh;

    private zzath(String str, String str2, long j, long j2, long j3, long j4, List list) {
        this.zzb = str;
        this.zzc = true == "".equals(str2) ? null : str2;
        this.zzd = j;
        this.zze = j2;
        this.zzf = j3;
        this.zzg = j4;
        this.zzh = list;
    }

    static zzath zza(zzati zzatiVar) throws IOException {
        if (zzatk.zzi(zzatiVar) != 538247942) {
            throw new IOException();
        }
        String strZzm = zzatk.zzm(zzatiVar);
        String strZzm2 = zzatk.zzm(zzatiVar);
        long jZzk = zzatk.zzk(zzatiVar);
        long jZzk2 = zzatk.zzk(zzatiVar);
        long jZzk3 = zzatk.zzk(zzatiVar);
        long jZzk4 = zzatk.zzk(zzatiVar);
        int iZzi = zzatk.zzi(zzatiVar);
        if (iZzi < 0) {
            StringBuilder sb = new StringBuilder(String.valueOf(iZzi).length() + 20);
            sb.append("readHeaderList size=");
            sb.append(iZzi);
            throw new IOException(sb.toString());
        }
        List arrayList = iZzi == 0 ? Collections.EMPTY_LIST : new ArrayList();
        for (int i = 0; i < iZzi; i++) {
            arrayList.add(new zzasg(zzatk.zzm(zzatiVar).intern(), zzatk.zzm(zzatiVar).intern()));
        }
        return new zzath(strZzm, strZzm2, jZzk, jZzk2, jZzk3, jZzk4, arrayList);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    zzath(String str, zzarx zzarxVar) {
        String str2 = zzarxVar.zzb;
        long j = zzarxVar.zzc;
        long j2 = zzarxVar.zzd;
        long j3 = zzarxVar.zze;
        long j4 = zzarxVar.zzf;
        List arrayList = zzarxVar.zzh;
        if (arrayList == null) {
            Map map = zzarxVar.zzg;
            arrayList = new ArrayList(map.size());
            for (Map.Entry entry : map.entrySet()) {
                arrayList.add(new zzasg((String) entry.getKey(), (String) entry.getValue()));
            }
        }
        this(str, str2, j, j2, j3, j4, arrayList);
    }
}
