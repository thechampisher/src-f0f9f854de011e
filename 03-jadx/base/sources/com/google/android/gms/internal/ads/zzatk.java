package com.google.android.gms.internal.ads;

import android.os.SystemClock;
import android.text.TextUtils;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.DataInputStream;
import java.io.EOFException;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzatk implements zzary {
    private final zzatj zzc;
    private final Map zza = new LinkedHashMap(16, 0.75f, true);
    private long zzb = 0;
    private final int zzd = 5242880;

    public zzatk(zzatj zzatjVar, int i) {
        this.zzc = zzatjVar;
    }

    static byte[] zzg(zzati zzatiVar, long j) throws IOException {
        long jZza = zzatiVar.zza();
        if (j >= 0 && j <= jZza) {
            int i = (int) j;
            if (i == j) {
                byte[] bArr = new byte[i];
                new DataInputStream(zzatiVar).readFully(bArr);
                return bArr;
            }
        }
        StringBuilder sb = new StringBuilder(String.valueOf(j).length() + 33 + String.valueOf(jZza).length());
        sb.append("streamToBytes length=");
        sb.append(j);
        sb.append(", maxLength=");
        sb.append(jZza);
        throw new IOException(sb.toString());
    }

    static void zzh(OutputStream outputStream, int i) throws IOException {
        outputStream.write(i & 255);
        outputStream.write((i >> 8) & 255);
        outputStream.write((i >> 16) & 255);
        outputStream.write((i >> 24) & 255);
    }

    static int zzi(InputStream inputStream) throws IOException {
        return (zzp(inputStream) << 24) | zzp(inputStream) | (zzp(inputStream) << 8) | (zzp(inputStream) << 16);
    }

    static void zzj(OutputStream outputStream, long j) throws IOException {
        outputStream.write((byte) j);
        outputStream.write((byte) (j >>> 8));
        outputStream.write((byte) (j >>> 16));
        outputStream.write((byte) (j >>> 24));
        outputStream.write((byte) (j >>> 32));
        outputStream.write((byte) (j >>> 40));
        outputStream.write((byte) (j >>> 48));
        outputStream.write((byte) (j >>> 56));
    }

    static long zzk(InputStream inputStream) throws IOException {
        return (((long) zzp(inputStream)) & 255) | ((((long) zzp(inputStream)) & 255) << 8) | ((((long) zzp(inputStream)) & 255) << 16) | ((((long) zzp(inputStream)) & 255) << 24) | ((((long) zzp(inputStream)) & 255) << 32) | ((((long) zzp(inputStream)) & 255) << 40) | ((((long) zzp(inputStream)) & 255) << 48) | ((((long) zzp(inputStream)) & 255) << 56);
    }

    static void zzl(OutputStream outputStream, String str) throws IOException {
        byte[] bytes = str.getBytes("UTF-8");
        int length = bytes.length;
        zzj(outputStream, length);
        outputStream.write(bytes, 0, length);
    }

    static String zzm(zzati zzatiVar) throws IOException {
        return new String(zzg(zzatiVar, zzk(zzatiVar)), "UTF-8");
    }

    private final void zzn(String str, zzath zzathVar) {
        Map map = this.zza;
        if (map.containsKey(str)) {
            this.zzb += zzathVar.zza - ((zzath) map.get(str)).zza;
        } else {
            this.zzb += zzathVar.zza;
        }
        map.put(str, zzathVar);
    }

    private final void zzo(String str) {
        zzath zzathVar = (zzath) this.zza.remove(str);
        if (zzathVar != null) {
            this.zzb -= zzathVar.zza;
        }
    }

    private static int zzp(InputStream inputStream) throws IOException {
        int i = inputStream.read();
        if (i != -1) {
            return i;
        }
        throw new EOFException();
    }

    private static final String zzq(String str) {
        int length = str.length() >> 1;
        String strValueOf = String.valueOf(str.substring(0, length).hashCode());
        String strValueOf2 = String.valueOf(str.substring(length).hashCode());
        String.valueOf(strValueOf);
        String.valueOf(strValueOf2);
        return String.valueOf(strValueOf).concat(String.valueOf(strValueOf2));
    }

    @Override // com.google.android.gms.internal.ads.zzary
    public final synchronized zzarx zza(String str) {
        zzath zzathVar = (zzath) this.zza.get(str);
        if (zzathVar == null) {
            return null;
        }
        File fileZzf = zzf(str);
        try {
            zzati zzatiVar = new zzati(new BufferedInputStream(new FileInputStream(fileZzf)), fileZzf.length());
            try {
                String str2 = zzath.zza(zzatiVar).zzb;
                if (!TextUtils.equals(str, str2)) {
                    zzata.zzb("%s: key=%s, found=%s", fileZzf.getAbsolutePath(), str, str2);
                    zzo(str);
                    zzatiVar.close();
                    return null;
                }
                byte[] bArrZzg = zzg(zzatiVar, zzatiVar.zza());
                zzarx zzarxVar = new zzarx();
                zzarxVar.zza = bArrZzg;
                zzarxVar.zzb = zzathVar.zzc;
                zzarxVar.zzc = zzathVar.zzd;
                zzarxVar.zzd = zzathVar.zze;
                zzarxVar.zze = zzathVar.zzf;
                zzarxVar.zzf = zzathVar.zzg;
                List<zzasg> list = zzathVar.zzh;
                TreeMap treeMap = new TreeMap(String.CASE_INSENSITIVE_ORDER);
                for (zzasg zzasgVar : list) {
                    treeMap.put(zzasgVar.zza(), zzasgVar.zzb());
                }
                zzarxVar.zzg = treeMap;
                zzarxVar.zzh = Collections.unmodifiableList(list);
                zzatiVar.close();
                return zzarxVar;
            } catch (Throwable th) {
                zzatiVar.close();
                throw th;
            }
        } catch (IOException e) {
            zzata.zzb("%s: %s", fileZzf.getAbsolutePath(), e.toString());
            zze(str);
            return null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzary
    public final synchronized void zzb(String str, zzarx zzarxVar) {
        long j = this.zzb;
        int length = zzarxVar.zza.length;
        long j2 = j + ((long) length);
        int i = this.zzd;
        float f = 0.9f;
        if (j2 <= i || length <= i * 0.9f) {
            File fileZzf = zzf(str);
            try {
                BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(fileZzf));
                zzath zzathVar = new zzath(str, zzarxVar);
                try {
                    zzh(bufferedOutputStream, 538247942);
                    zzl(bufferedOutputStream, zzathVar.zzb);
                    String str2 = zzathVar.zzc;
                    if (str2 == null) {
                        str2 = "";
                    }
                    zzl(bufferedOutputStream, str2);
                    zzj(bufferedOutputStream, zzathVar.zzd);
                    zzj(bufferedOutputStream, zzathVar.zze);
                    zzj(bufferedOutputStream, zzathVar.zzf);
                    zzj(bufferedOutputStream, zzathVar.zzg);
                    List<zzasg> list = zzathVar.zzh;
                    if (list != null) {
                        zzh(bufferedOutputStream, list.size());
                        for (zzasg zzasgVar : list) {
                            zzl(bufferedOutputStream, zzasgVar.zza());
                            zzl(bufferedOutputStream, zzasgVar.zzb());
                        }
                    } else {
                        zzh(bufferedOutputStream, 0);
                    }
                    bufferedOutputStream.flush();
                    bufferedOutputStream.write(zzarxVar.zza);
                    bufferedOutputStream.close();
                    zzathVar.zza = fileZzf.length();
                    zzn(str, zzathVar);
                    long j3 = this.zzb;
                    int i2 = this.zzd;
                    if (j3 >= i2) {
                        boolean z = zzata.zzb;
                        if (z) {
                            zzata.zza("Pruning old cache entries.", new Object[0]);
                        }
                        long j4 = this.zzb;
                        long jElapsedRealtime = SystemClock.elapsedRealtime();
                        Iterator it = this.zza.entrySet().iterator();
                        int i3 = 0;
                        while (it.hasNext()) {
                            zzath zzathVar2 = (zzath) ((Map.Entry) it.next()).getValue();
                            String str3 = zzathVar2.zzb;
                            if (zzf(str3).delete()) {
                                this.zzb -= zzathVar2.zza;
                            } else {
                                zzata.zzb("Could not delete cache entry for key=%s, filename=%s", str3, zzq(str3));
                            }
                            it.remove();
                            i3++;
                            if (this.zzb < i2 * f) {
                                break;
                            } else {
                                f = f;
                            }
                        }
                        if (z) {
                            zzata.zza("pruned %d files, %d bytes, %d ms", Integer.valueOf(i3), Long.valueOf(this.zzb - j4), Long.valueOf(SystemClock.elapsedRealtime() - jElapsedRealtime));
                        }
                    }
                } catch (IOException e) {
                    zzata.zzb("%s", e.toString());
                    bufferedOutputStream.close();
                    zzata.zzb("Failed to write header for %s", fileZzf.getAbsolutePath());
                    throw new IOException();
                }
            } catch (IOException unused) {
                if (!fileZzf.delete()) {
                    zzata.zzb("Could not clean up file %s", fileZzf.getAbsolutePath());
                }
                if (!this.zzc.zza().exists()) {
                    zzata.zzb("Re-initializing cache after external clearing.", new Object[0]);
                    this.zza.clear();
                    this.zzb = 0L;
                    zzc();
                }
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzary
    public final synchronized void zzc() {
        File fileZza = this.zzc.zza();
        if (fileZza.exists()) {
            File[] fileArrListFiles = fileZza.listFiles();
            if (fileArrListFiles != null) {
                for (File file : fileArrListFiles) {
                    try {
                        long length = file.length();
                        zzati zzatiVar = new zzati(new BufferedInputStream(new FileInputStream(file)), length);
                        try {
                            zzath zzathVarZza = zzath.zza(zzatiVar);
                            zzathVarZza.zza = length;
                            zzn(zzathVarZza.zzb, zzathVarZza);
                            zzatiVar.close();
                        } catch (Throwable th) {
                            zzatiVar.close();
                            throw th;
                        }
                    } catch (IOException unused) {
                        file.delete();
                    }
                }
            }
        } else if (!fileZza.mkdirs()) {
            zzata.zzc("Unable to create cache dir %s", fileZza.getAbsolutePath());
        }
    }

    @Override // com.google.android.gms.internal.ads.zzary
    public final synchronized void zzd(String str, boolean z) {
        zzarx zzarxVarZza = zza(str);
        if (zzarxVarZza != null) {
            zzarxVarZza.zzf = 0L;
            zzarxVarZza.zze = 0L;
            zzb(str, zzarxVarZza);
        }
    }

    public final synchronized void zze(String str) {
        boolean zDelete = zzf(str).delete();
        zzo(str);
        if (zDelete) {
            return;
        }
        zzata.zzb("Could not delete cache entry for key=%s, filename=%s", str, zzq(str));
    }

    public final File zzf(String str) {
        return new File(this.zzc.zza(), zzq(str));
    }

    public zzatk(File file, int i) {
        this.zzc = new zzatg(this, file);
    }
}
