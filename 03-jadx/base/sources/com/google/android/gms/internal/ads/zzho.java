package com.google.android.gms.internal.ads;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzho implements zzhi {
    private final Context zza;
    private final List zzb = new ArrayList();
    private final zzhi zzc;
    private zzhi zzd;
    private zzhi zze;
    private zzhi zzf;
    private zzhi zzg;
    private zzhi zzh;
    private zzhi zzi;
    private zzhi zzj;
    private zzhi zzk;

    public zzho(Context context, zzhi zzhiVar) {
        this.zza = context.getApplicationContext();
        this.zzc = zzhiVar;
    }

    private final zzhi zzf() {
        if (this.zze == null) {
            zzgz zzgzVar = new zzgz(this.zza);
            this.zze = zzgzVar;
            zzg(zzgzVar);
        }
        return this.zze;
    }

    private final void zzg(zzhi zzhiVar) {
        int i = 0;
        while (true) {
            List list = this.zzb;
            if (i >= list.size()) {
                return;
            }
            zzhiVar.zze((zzig) list.get(i));
            i++;
        }
    }

    private static final void zzh(zzhi zzhiVar, zzig zzigVar) {
        if (zzhiVar != null) {
            zzhiVar.zze(zzigVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final long zzb(zzhm zzhmVar) throws IOException {
        zzhi zzhiVar;
        zzgsj.zzi(this.zzk == null);
        Uri uri = zzhmVar.zza;
        String scheme = uri.getScheme();
        String str = zzfk.zza;
        String scheme2 = uri.getScheme();
        if (TextUtils.isEmpty(scheme2) || Objects.equals(scheme2, "file")) {
            String path = uri.getPath();
            if (path == null || !path.startsWith("/android_asset/")) {
                if (this.zzd == null) {
                    zzhv zzhvVar = new zzhv();
                    this.zzd = zzhvVar;
                    zzg(zzhvVar);
                }
                this.zzk = this.zzd;
            } else {
                this.zzk = zzf();
            }
        } else if ("asset".equals(scheme)) {
            this.zzk = zzf();
        } else if (FirebaseAnalytics.Param.CONTENT.equals(scheme)) {
            if (this.zzf == null) {
                zzhf zzhfVar = new zzhf(this.zza);
                this.zzf = zzhfVar;
                zzg(zzhfVar);
            }
            this.zzk = this.zzf;
        } else if ("rtmp".equals(scheme)) {
            if (this.zzg == null) {
                try {
                    zzhi zzhiVar2 = (zzhi) Class.forName("androidx.media3.datasource.rtmp.RtmpDataSource").getConstructor(null).newInstance(null);
                    this.zzg = zzhiVar2;
                    zzg(zzhiVar2);
                } catch (ClassNotFoundException unused) {
                    zzef.zzc("DefaultDataSource", "Attempting to play RTMP stream without depending on the RTMP extension");
                } catch (Exception e) {
                    throw new RuntimeException("Error instantiating RTMP extension", e);
                }
                if (this.zzg == null) {
                    this.zzg = this.zzc;
                }
            }
            this.zzk = this.zzg;
        } else if ("udp".equals(scheme)) {
            if (this.zzh == null) {
                zzii zziiVar = new zzii(2000);
                this.zzh = zziiVar;
                zzg(zziiVar);
            }
            this.zzk = this.zzh;
        } else if ("data".equals(scheme)) {
            if (this.zzi == null) {
                zzhg zzhgVar = new zzhg();
                this.zzi = zzhgVar;
                zzg(zzhgVar);
            }
            this.zzk = this.zzi;
        } else {
            if ("rawresource".equals(scheme) || "android.resource".equals(scheme)) {
                if (this.zzj == null) {
                    zzie zzieVar = new zzie(this.zza);
                    this.zzj = zzieVar;
                    zzg(zzieVar);
                }
                zzhiVar = this.zzj;
            } else {
                zzhiVar = this.zzc;
            }
            this.zzk = zzhiVar;
        }
        return this.zzk.zzb(zzhmVar);
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final Uri zzc() {
        zzhi zzhiVar = this.zzk;
        if (zzhiVar == null) {
            return null;
        }
        return zzhiVar.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final void zzd() throws IOException {
        zzhi zzhiVar = this.zzk;
        if (zzhiVar != null) {
            try {
                zzhiVar.zzd();
            } finally {
                this.zzk = null;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhi, com.google.android.gms.internal.ads.zzib
    public final Map zzj() {
        zzhi zzhiVar = this.zzk;
        return zzhiVar == null ? Collections.EMPTY_MAP : zzhiVar.zzj();
    }

    @Override // com.google.android.gms.internal.ads.zzj
    public final int zza(byte[] bArr, int i, int i2) throws IOException {
        zzhi zzhiVar = this.zzk;
        zzhiVar.getClass();
        return zzhiVar.zza(bArr, i, i2);
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final void zze(zzig zzigVar) {
        zzigVar.getClass();
        this.zzc.zze(zzigVar);
        this.zzb.add(zzigVar);
        zzh(this.zzd, zzigVar);
        zzh(this.zze, zzigVar);
        zzh(this.zzf, zzigVar);
        zzh(this.zzg, zzigVar);
        zzh(this.zzh, zzigVar);
        zzh(this.zzi, zzigVar);
        zzh(this.zzj, zzigVar);
    }
}
