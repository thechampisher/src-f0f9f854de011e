package com.google.android.gms.internal.ads;

import android.net.Network;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfzj extends zzfyx {
    private zzgtb<Integer> zza;
    private zzgtb<Integer> zzb;
    private zzfyz zzc;
    private HttpURLConnection zzd;

    zzfzj() {
        this(zzfzi.zza, zzfza.zza, null);
    }

    zzfzj(zzgtb<Integer> zzgtbVar, zzgtb<Integer> zzgtbVar2, zzfyz zzfyzVar) {
        this.zza = zzgtbVar;
        this.zzb = zzgtbVar2;
        this.zzc = zzfyzVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Integer zzA() {
        return -1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Integer zzB() {
        return -1;
    }

    public static void zzi(HttpURLConnection httpURLConnection) {
        zzfyy.zzb();
        if (httpURLConnection != null) {
            httpURLConnection.disconnect();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ URLConnection zzy(URL url) throws IOException {
        int i = zzfys.zzb;
        return url.openConnection();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        zzi(this.zzd);
    }

    public URLConnection zzf(final URL url, final int i) throws IOException {
        this.zza = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzfzb
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                return Integer.valueOf(i);
            }
        };
        this.zzc = new zzfyz() { // from class: com.google.android.gms.internal.ads.zzfzc
            @Override // com.google.android.gms.internal.ads.zzfyz
            public final /* synthetic */ URLConnection zza() {
                return zzfzj.zzy(url);
            }
        };
        return zzj();
    }

    public HttpURLConnection zzg(final Network network, final URL url, final int i, final int i2) throws IOException {
        this.zza = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzfzd
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                return Integer.valueOf(i);
            }
        };
        this.zzb = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzfze
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                return Integer.valueOf(i2);
            }
        };
        this.zzc = new zzfyz() { // from class: com.google.android.gms.internal.ads.zzfzf
            @Override // com.google.android.gms.internal.ads.zzfyz
            public final /* synthetic */ URLConnection zza() {
                return network.openConnection(url);
            }
        };
        return zzj();
    }

    public HttpURLConnection zzh(zzfyz zzfyzVar, final int i, final int i2) throws IOException {
        this.zza = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzfzg
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                return Integer.valueOf(i);
            }
        };
        this.zzb = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzfzh
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                return Integer.valueOf(i2);
            }
        };
        this.zzc = zzfyzVar;
        return zzj();
    }

    public HttpURLConnection zzj() throws IOException {
        zzfyy.zza(((Integer) this.zza.zza()).intValue(), ((Integer) this.zzb.zza()).intValue());
        zzfyz zzfyzVar = this.zzc;
        zzfyzVar.getClass();
        HttpURLConnection httpURLConnection = (HttpURLConnection) zzfyzVar.zza();
        this.zzd = httpURLConnection;
        return httpURLConnection;
    }
}
