package com.google.android.gms.internal.ads;

import android.os.SystemClock;
import androidx.media3.common.C;
import com.google.common.net.HttpHeaders;
import java.io.IOException;
import java.io.InputStream;
import java.net.MalformedURLException;
import java.net.SocketTimeoutException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzatd implements zzash {
    protected final zzatf zza;
    private final zzatc zzb;

    public zzatd(zzatc zzatcVar) {
        zzatf zzatfVar = new zzatf(4096);
        this.zzb = zzatcVar;
        this.zza = zzatfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzash
    public zzask zza(zzaso zzasoVar) throws Throwable {
        byte[] bArr;
        zzasx zzasjVar;
        String str;
        Map map;
        byte[] byteArray;
        byte[] bArrZza;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        while (true) {
            List list = Collections.EMPTY_LIST;
            zzatm zzatmVar = null;
            try {
                zzarx zzarxVarZzk = zzasoVar.zzk();
                if (zzarxVarZzk == null) {
                    map = Collections.EMPTY_MAP;
                } else {
                    HashMap map2 = new HashMap();
                    String str2 = zzarxVarZzk.zzb;
                    if (str2 != null) {
                        map2.put(HttpHeaders.IF_NONE_MATCH, str2);
                    }
                    long j = zzarxVarZzk.zzd;
                    if (j > 0) {
                        map2.put(HttpHeaders.IF_MODIFIED_SINCE, zzatl.zzc(j));
                    }
                    map = map2;
                }
                zzatm zzatmVarZza = this.zzb.zza(zzasoVar, map);
                try {
                    int iZza = zzatmVarZza.zza();
                    List listZzb = zzatmVarZza.zzb();
                    if (iZza == 304) {
                        long jElapsedRealtime2 = SystemClock.elapsedRealtime() - jElapsedRealtime;
                        zzarx zzarxVarZzk2 = zzasoVar.zzk();
                        if (zzarxVarZzk2 == null) {
                            return new zzask(304, (byte[]) null, true, jElapsedRealtime2, listZzb);
                        }
                        TreeSet treeSet = new TreeSet(String.CASE_INSENSITIVE_ORDER);
                        if (!listZzb.isEmpty()) {
                            Iterator it = listZzb.iterator();
                            while (it.hasNext()) {
                                treeSet.add(((zzasg) it.next()).zza());
                            }
                        }
                        ArrayList arrayList = new ArrayList(listZzb);
                        List list2 = zzarxVarZzk2.zzh;
                        if (list2 != null) {
                            if (!list2.isEmpty()) {
                                for (zzasg zzasgVar : zzarxVarZzk2.zzh) {
                                    if (!treeSet.contains(zzasgVar.zza())) {
                                        arrayList.add(zzasgVar);
                                    }
                                }
                            }
                        } else if (!zzarxVarZzk2.zzg.isEmpty()) {
                            for (Map.Entry entry : zzarxVarZzk2.zzg.entrySet()) {
                                if (!treeSet.contains(entry.getKey())) {
                                    arrayList.add(new zzasg((String) entry.getKey(), (String) entry.getValue()));
                                }
                            }
                        }
                        return new zzask(304, zzarxVarZzk2.zza, true, jElapsedRealtime2, (List) arrayList);
                    }
                    InputStream inputStreamZzd = zzatmVarZza.zzd();
                    if (inputStreamZzd != null) {
                        int iZzc = zzatmVarZza.zzc();
                        zzatf zzatfVar = this.zza;
                        zzatq zzatqVar = new zzatq(zzatfVar, iZzc);
                        try {
                            bArrZza = zzatfVar.zza(1024);
                            while (true) {
                                try {
                                    int i = inputStreamZzd.read(bArrZza);
                                    if (i == -1) {
                                        break;
                                    }
                                    zzatqVar.write(bArrZza, 0, i);
                                } catch (Throwable th) {
                                    th = th;
                                    try {
                                        inputStreamZzd.close();
                                    } catch (IOException unused) {
                                        zzata.zza("Error occurred when closing InputStream", new Object[0]);
                                    }
                                    zzatfVar.zzb(bArrZza);
                                    zzatqVar.close();
                                    throw th;
                                }
                            }
                            byteArray = zzatqVar.toByteArray();
                            try {
                                inputStreamZzd.close();
                            } catch (IOException unused2) {
                                zzata.zza("Error occurred when closing InputStream", new Object[0]);
                            }
                            zzatfVar.zzb(bArrZza);
                            zzatqVar.close();
                        } catch (Throwable th2) {
                            th = th2;
                            bArrZza = null;
                        }
                    } else {
                        byteArray = new byte[0];
                    }
                    byte[] bArr2 = byteArray;
                    try {
                        long jElapsedRealtime3 = SystemClock.elapsedRealtime() - jElapsedRealtime;
                        if (zzata.zzb || jElapsedRealtime3 > C.DEFAULT_MAX_SEEK_TO_PREVIOUS_POSITION_MS) {
                            zzata.zzb("HTTP response for request=<%s> [lifetime=%d], [size=%s], [rc=%d], [retryCount=%s]", zzasoVar, Long.valueOf(jElapsedRealtime3), bArr2 != null ? Integer.valueOf(bArr2.length) : AbstractJsonLexerKt.NULL, Integer.valueOf(iZza), Integer.valueOf(zzasoVar.zzy().zzb()));
                        }
                        if (iZza < 200 || iZza > 299) {
                            throw new IOException();
                        }
                        return new zzask(iZza, bArr2, false, SystemClock.elapsedRealtime() - jElapsedRealtime, listZzb);
                    } catch (IOException e) {
                        e = e;
                        zzatmVar = zzatmVarZza;
                        bArr = bArr2;
                    }
                } catch (IOException e2) {
                    e = e2;
                    bArr = null;
                    zzatmVar = zzatmVarZza;
                }
            } catch (IOException e3) {
                e = e3;
                bArr = null;
            }
            if (e instanceof SocketTimeoutException) {
                zzasjVar = new zzasw();
                str = "socket";
            } else {
                if (e instanceof MalformedURLException) {
                    String strZzh = zzasoVar.zzh();
                    String.valueOf(strZzh);
                    throw new RuntimeException("Bad URL ".concat(String.valueOf(strZzh)), e);
                }
                if (zzatmVar == null) {
                    throw new zzasl(e);
                }
                int iZza2 = zzatmVar.zza();
                zzata.zzc("Unexpected response code %d for %s", Integer.valueOf(iZza2), zzasoVar.zzh());
                if (bArr != null) {
                    zzask zzaskVar = new zzask(iZza2, bArr, false, SystemClock.elapsedRealtime() - jElapsedRealtime, zzatmVar.zzb());
                    if (iZza2 != 401 && iZza2 != 403) {
                        if (iZza2 < 400 || iZza2 > 499) {
                            throw new zzasv(zzaskVar);
                        }
                        throw new zzasb(zzaskVar);
                    }
                    zzasjVar = new zzarw(zzaskVar);
                    str = "auth";
                } else {
                    zzasjVar = new zzasj();
                    str = "network";
                }
            }
            zzasc zzascVarZzy = zzasoVar.zzy();
            int iZzo = zzasoVar.zzo();
            try {
                zzascVarZzy.zzc(zzasjVar);
                zzasoVar.zzc(String.format("%s-retry [timeout=%s]", str, Integer.valueOf(iZzo)));
            } catch (zzasx e4) {
                zzasoVar.zzc(String.format("%s-timeout-giveup [timeout=%s]", str, Integer.valueOf(iZzo)));
                throw e4;
            }
        }
    }
}
