package com.google.android.gms.internal.ads;

import java.io.UnsupportedEncodingException;
import java.util.Map;
import org.mozilla.thirdparty.com.google.android.exoplayer2.C;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzatr extends zzaso {
    private final Object zza;
    private final zzast zzb;

    public zzatr(int i, String str, zzast zzastVar, zzass zzassVar) {
        super(i, str, zzassVar);
        this.zza = new Object();
        this.zzb = zzastVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaso
    protected final zzasu zzr(zzask zzaskVar) {
        String str;
        String str2;
        try {
            byte[] bArr = zzaskVar.zzb;
            Map map = zzaskVar.zzc;
            String str3 = C.ISO88591_NAME;
            if (map != null && (str2 = (String) map.get("Content-Type")) != null) {
                String[] strArrSplit = str2.split(";", 0);
                for (int i = 1; i < strArrSplit.length; i++) {
                    String[] strArrSplit2 = strArrSplit[i].trim().split("=", 0);
                    if (strArrSplit2.length == 2 && strArrSplit2[0].equals("charset")) {
                        str3 = strArrSplit2[1];
                        break;
                    }
                }
            }
            str = new String(bArr, str3);
        } catch (UnsupportedEncodingException unused) {
            str = new String(zzaskVar.zzb);
        }
        return zzasu.zza(str, zzatl.zza(zzaskVar));
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.ads.zzaso
    /* JADX INFO: renamed from: zzz, reason: merged with bridge method [inline-methods] */
    public void zzs(String str) {
        zzast zzastVar;
        synchronized (this.zza) {
            zzastVar = this.zzb;
        }
        zzastVar.zza(str);
    }
}
