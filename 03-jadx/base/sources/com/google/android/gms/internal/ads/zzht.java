package com.google.android.gms.internal.ads;

import android.net.TrafficStats;
import android.net.Uri;
import android.os.Build;
import androidx.browser.trusted.sharing.ShareTarget;
import androidx.webkit.ProxyConfig;
import com.google.common.net.HttpHeaders;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.NoRouteToHostException;
import java.net.URL;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.zip.GZIPInputStream;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzht extends zzha implements zzib {
    private final boolean zza;
    private final int zzb;
    private final int zzc;
    private final String zzd;
    private final zzia zze;
    private final zzia zzf;
    private zzhm zzg;
    private HttpURLConnection zzh;
    private InputStream zzi;
    private boolean zzj;
    private int zzk;
    private long zzl;
    private long zzm;

    /* synthetic */ zzht(String str, int i, int i2, boolean z, boolean z2, zzia zziaVar, zzgsk zzgskVar, boolean z3, byte[] bArr) {
        super(true);
        this.zzd = str;
        this.zzb = i;
        this.zzc = i2;
        this.zza = z;
        this.zze = zziaVar;
        this.zzf = new zzia();
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0070  */
    private final HttpURLConnection zzk(URL url, int i, byte[] bArr, long j, long j2, boolean z, boolean z2, Map map) throws IOException {
        StringBuilder sb;
        String string;
        HttpURLConnection httpURLConnection = (HttpURLConnection) url.openConnection();
        httpURLConnection.setConnectTimeout(this.zzb);
        httpURLConnection.setReadTimeout(this.zzc);
        HashMap map2 = new HashMap();
        map2.putAll(this.zze.zza());
        map2.putAll(this.zzf.zza());
        map2.putAll(map);
        for (Map.Entry entry : map2.entrySet()) {
            httpURLConnection.setRequestProperty((String) entry.getKey(), (String) entry.getValue());
        }
        if (j != 0) {
            sb = new StringBuilder("bytes=");
            sb.append(j);
            sb.append("-");
            if (j2 != -1) {
                sb.append((j + j2) - 1);
            }
            string = sb.toString();
        } else if (j2 == -1) {
            string = null;
        } else {
            j = 0;
            sb = new StringBuilder("bytes=");
            sb.append(j);
            sb.append("-");
            if (j2 != -1) {
                sb.append((j + j2) - 1);
            }
            string = sb.toString();
        }
        if (string != null) {
            httpURLConnection.setRequestProperty("Range", string);
        }
        String str = this.zzd;
        if (str != null) {
            httpURLConnection.setRequestProperty("User-Agent", str);
        }
        httpURLConnection.setRequestProperty(HttpHeaders.ACCEPT_ENCODING, true != z ? "identity" : "gzip");
        httpURLConnection.setInstanceFollowRedirects(z2);
        httpURLConnection.setDoOutput(false);
        int i2 = zzhm.zzh;
        httpURLConnection.setRequestMethod(ShareTarget.METHOD_GET);
        httpURLConnection.connect();
        return httpURLConnection;
    }

    private final URL zzl(URL url, String str, zzhm zzhmVar) throws zzhx {
        if (str == null) {
            throw new zzhx("Null location redirect", zzhmVar, 2001, 1);
        }
        try {
            URL url2 = new URL(url, str);
            String protocol = url2.getProtocol();
            if (!ProxyConfig.MATCH_HTTPS.equals(protocol) && !ProxyConfig.MATCH_HTTP.equals(protocol)) {
                String.valueOf(protocol);
                throw new zzhx("Unsupported protocol redirect: ".concat(String.valueOf(protocol)), zzhmVar, 2001, 1);
            }
            if (this.zza || protocol.equals(url.getProtocol())) {
                return url2;
            }
            String protocol2 = url.getProtocol();
            StringBuilder sb = new StringBuilder(String.valueOf(protocol2).length() + 40 + String.valueOf(protocol).length() + 1);
            sb.append("Disallowed cross-protocol redirect (");
            sb.append(protocol2);
            sb.append(" to ");
            sb.append(protocol);
            sb.append(")");
            throw new zzhx(sb.toString(), zzhmVar, 2001, 1);
        } catch (MalformedURLException e) {
            throw new zzhx(e, zzhmVar, 2001, 1);
        }
    }

    private final void zzm() {
        HttpURLConnection httpURLConnection = this.zzh;
        if (httpURLConnection != null) {
            try {
                httpURLConnection.disconnect();
            } catch (Exception e) {
                zzef.zzf("DefaultHttpDataSource", "Unexpected error while disconnecting", e);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzj
    public final int zza(byte[] bArr, int i, int i2) throws zzhx {
        if (i2 == 0) {
            return 0;
        }
        try {
            long j = this.zzl;
            if (j != -1) {
                long j2 = j - this.zzm;
                if (j2 == 0) {
                    return -1;
                }
                i2 = (int) Math.min(i2, j2);
            }
            InputStream inputStream = this.zzi;
            String str = zzfk.zza;
            int i3 = inputStream.read(bArr, i, i2);
            if (i3 == -1) {
                return -1;
            }
            this.zzm += (long) i3;
            zzh(i3);
            return i3;
        } catch (IOException e) {
            zzhm zzhmVar = this.zzg;
            String str2 = zzfk.zza;
            throw zzhx.zza(e, zzhmVar, 2);
        }
    }

    /* JADX WARN: Code duplicated, block: B:44:0x00cb  */
    @Override // com.google.android.gms.internal.ads.zzhi
    public final long zzb(zzhm zzhmVar) throws zzhx {
        zzht zzhtVar;
        long j;
        int i;
        HttpURLConnection httpURLConnectionZzk;
        byte[] bArrZza;
        long j2;
        zzht zzhtVar2 = this;
        zzhtVar2.zzg = zzhmVar;
        long j3 = 0;
        zzhtVar2.zzm = 0L;
        zzhtVar2.zzl = 0L;
        zzf(zzhmVar);
        try {
            Thread threadCurrentThread = Thread.currentThread();
            TrafficStats.setThreadStatsTag((int) (Build.VERSION.SDK_INT < 36 ? threadCurrentThread.getId() : threadCurrentThread.threadId()));
            URL url = new URL(zzhmVar.zza.toString());
            int i2 = zzhmVar.zzb;
            byte[] bArr = zzhmVar.zzc;
            long j4 = zzhmVar.zze;
            long j5 = zzhmVar.zzf;
            boolean zZza = zzhmVar.zza(1);
            int i3 = 0;
            try {
                if (zzhtVar2.zza) {
                    int i4 = 0;
                    while (true) {
                        int i5 = i3 + 1;
                        if (i3 > 20) {
                            StringBuilder sb = new StringBuilder(String.valueOf(i5).length() + 20);
                            sb.append("Too many redirects: ");
                            sb.append(i5);
                            throw new zzhx(new NoRouteToHostException(sb.toString()), zzhmVar, 2001, 1);
                        }
                        j = j3;
                        i = i4;
                        zzhtVar2 = this;
                        HttpURLConnection httpURLConnectionZzk2 = zzhtVar2.zzk(url, 1, null, j4, j5, zZza, false, zzhmVar.zzd);
                        URL url2 = url;
                        long j6 = j5;
                        zzhtVar = zzhtVar2;
                        try {
                            int responseCode = httpURLConnectionZzk2.getResponseCode();
                            String headerField = httpURLConnectionZzk2.getHeaderField("Location");
                            if (responseCode != 300 && responseCode != 301 && responseCode != 302 && responseCode != 303 && responseCode != 307 && responseCode != 308) {
                                httpURLConnectionZzk = httpURLConnectionZzk2;
                                break;
                            }
                            httpURLConnectionZzk2.disconnect();
                            URL urlZzl = zzhtVar.zzl(url2, headerField, zzhmVar);
                            j5 = j6;
                            url = urlZzl;
                            i4 = i;
                            i3 = i5;
                            j3 = j;
                        } catch (IOException e) {
                            e = e;
                        }
                        zzhtVar.zzm();
                        throw zzhx.zza(e, zzhmVar, 1);
                    }
                }
                httpURLConnectionZzk = zzhtVar2.zzk(url, 1, null, j4, j5, zZza, true, zzhmVar.zzd);
                zzhtVar = this;
                j = 0;
                i = 0;
                zzhtVar.zzh = httpURLConnectionZzk;
                zzhtVar.zzk = httpURLConnectionZzk.getResponseCode();
                String responseMessage = httpURLConnectionZzk.getResponseMessage();
                int i6 = zzhtVar.zzk;
                if (i6 < 200 || i6 > 299) {
                    Map<String, List<String>> headerFields = httpURLConnectionZzk.getHeaderFields();
                    if (zzhtVar.zzk == 416) {
                        if (zzhmVar.zze == zzic.zza(httpURLConnectionZzk.getHeaderField(HttpHeaders.CONTENT_RANGE))) {
                            zzhtVar.zzj = true;
                            zzg(zzhmVar);
                            long j7 = zzhmVar.zzf;
                            return j7 != -1 ? j7 : j;
                        }
                    }
                    InputStream errorStream = httpURLConnectionZzk.getErrorStream();
                    try {
                        bArrZza = errorStream != null ? zzgym.zza(errorStream) : zzfk.zzb;
                    } catch (IOException unused) {
                        bArrZza = zzfk.zzb;
                    }
                    zzhtVar.zzm();
                    throw new zzhz(zzhtVar.zzk, responseMessage, zzhtVar.zzk == 416 ? new zzhj(2008) : null, headerFields, zzhmVar, bArrZza);
                }
                httpURLConnectionZzk.getContentType();
                if (zzhtVar.zzk == 200) {
                    j2 = zzhmVar.zze;
                    if (j2 == j) {
                        j2 = j;
                    }
                } else {
                    j2 = j;
                }
                boolean zEqualsIgnoreCase = "gzip".equalsIgnoreCase(httpURLConnectionZzk.getHeaderField("Content-Encoding"));
                if (zEqualsIgnoreCase) {
                    zzhtVar.zzl = zzhmVar.zzf;
                } else {
                    long j8 = zzhmVar.zzf;
                    if (j8 != -1) {
                        zzhtVar.zzl = j8;
                    } else {
                        long jZzb = zzic.zzb(httpURLConnectionZzk.getHeaderField("Content-Length"), httpURLConnectionZzk.getHeaderField(HttpHeaders.CONTENT_RANGE));
                        zzhtVar.zzl = jZzb != -1 ? jZzb - j2 : -1L;
                    }
                }
                try {
                    zzhtVar.zzi = httpURLConnectionZzk.getInputStream();
                    if (zEqualsIgnoreCase) {
                        zzhtVar.zzi = new GZIPInputStream(zzhtVar.zzi);
                    }
                    zzhtVar.zzj = true;
                    zzg(zzhmVar);
                    if (j2 != j) {
                        try {
                            byte[] bArr2 = new byte[4096];
                            while (j2 > j) {
                                int iMin = (int) Math.min(j2, 4096L);
                                InputStream inputStream = zzhtVar.zzi;
                                String str = zzfk.zza;
                                int i7 = inputStream.read(bArr2, i, iMin);
                                if (Thread.currentThread().isInterrupted()) {
                                    throw new zzhx(new InterruptedIOException(), zzhmVar, 2000, 1);
                                }
                                if (i7 == -1) {
                                    throw new zzhx(zzhmVar, 2008, 1);
                                }
                                j2 -= (long) i7;
                                zzhtVar.zzh(i7);
                            }
                        } catch (IOException e2) {
                            zzhtVar.zzm();
                            if (e2 instanceof zzhx) {
                                throw ((zzhx) e2);
                            }
                            throw new zzhx(e2, zzhmVar, 2000, 1);
                        }
                    }
                    return zzhtVar.zzl;
                } catch (IOException e3) {
                    zzhtVar.zzm();
                    throw new zzhx(e3, zzhmVar, 2000, 1);
                }
            } catch (IOException e4) {
                e = e4;
                zzhtVar = this;
            }
        } catch (IOException e5) {
            e = e5;
            zzhtVar = zzhtVar2;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final Uri zzc() {
        HttpURLConnection httpURLConnection = this.zzh;
        if (httpURLConnection != null) {
            return Uri.parse(httpURLConnection.getURL().toString());
        }
        zzhm zzhmVar = this.zzg;
        if (zzhmVar != null) {
            return zzhmVar.zza;
        }
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final void zzd() throws zzhx {
        try {
            InputStream inputStream = this.zzi;
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (IOException e) {
                    zzhm zzhmVar = this.zzg;
                    String str = zzfk.zza;
                    throw new zzhx(e, zzhmVar, 2000, 3);
                }
            }
            this.zzi = null;
            zzm();
            if (this.zzj) {
                this.zzj = false;
                zzi();
            }
            this.zzh = null;
            this.zzg = null;
            TrafficStats.clearThreadStatsTag();
        } catch (Throwable th) {
            this.zzi = null;
            zzm();
            if (this.zzj) {
                this.zzj = false;
                zzi();
            }
            this.zzh = null;
            this.zzg = null;
            TrafficStats.clearThreadStatsTag();
            throw th;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhi, com.google.android.gms.internal.ads.zzib
    public final Map zzj() {
        HttpURLConnection httpURLConnection = this.zzh;
        return httpURLConnection == null ? zzgvp.zza() : new zzhs(httpURLConnection.getHeaderFields());
    }
}
