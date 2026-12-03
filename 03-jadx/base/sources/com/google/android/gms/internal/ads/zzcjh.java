package com.google.android.gms.internal.ads;

import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.view.Surface;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcjh extends zzcgj implements zzig, zzni {
    public static final /* synthetic */ int zza = 0;
    private final Context zzb;
    private final zzcir zzc;
    private final zzaaj zzd;
    private final zzcgr zze;
    private final WeakReference zzf;
    private final zzyc zzg;
    private zzjo zzh;
    private ByteBuffer zzi;
    private boolean zzj;
    private zzcgi zzk;
    private int zzl;
    private int zzm;
    private long zzn;
    private final String zzo;
    private final int zzp;
    private Integer zzr;
    private final ArrayList zzs;
    private volatile zzciu zzt;
    private final Object zzq = new Object();
    private final Set zzu = new HashSet();

    /* JADX WARN: Code duplicated, block: B:21:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:23:0x00e9  */
    public zzcjh(Context context, zzcgr zzcgrVar, zzcgs zzcgsVar, Integer num) {
        final boolean z;
        final zzhh zzhhVar;
        this.zzb = context;
        this.zze = zzcgrVar;
        this.zzr = num;
        this.zzf = new WeakReference(zzcgsVar);
        zzcir zzcirVar = new zzcir();
        this.zzc = zzcirVar;
        zzaaj zzaajVar = new zzaaj(context);
        this.zzd = zzaajVar;
        if (com.google.android.gms.ads.internal.util.zze.zzc()) {
            com.google.android.gms.ads.internal.util.zze.zza("SimpleExoPlayerAdapter initialize ".concat(toString()));
        }
        zzf().incrementAndGet();
        zznc zzncVar = new zznc(context, new zzmy() { // from class: com.google.android.gms.internal.ads.zzcjc
            @Override // com.google.android.gms.internal.ads.zzmy
            public final /* synthetic */ zzmt[] zza(Handler handler, zzadx zzadxVar, zzrk zzrkVar, zzyz zzyzVar, zzvr zzvrVar) {
                return this.zza.zzW(handler, zzadxVar, zzrkVar, zzyzVar, zzvrVar);
            }
        });
        zzncVar.zza(zzaajVar);
        zzncVar.zzb(zzcirVar);
        zznd zzndVarZzc = zzncVar.zzc();
        this.zzh = zzndVarZzc;
        zzndVarZzc.zzD(this);
        this.zzl = 0;
        this.zzn = 0L;
        this.zzm = 0;
        this.zzs = new ArrayList();
        this.zzt = null;
        this.zzo = (String) zzgsh.zzd(zzcgsVar != null ? zzcgsVar.zzn() : null).zza("");
        this.zzp = zzcgsVar != null ? zzcgsVar.zzp() : 0;
        final String strZze = com.google.android.gms.ads.internal.zzt.zzc().zze(context, zzcgsVar.zzs().afmaVersion);
        if (!this.zzj || this.zzi.limit() <= 0) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcJ)).booleanValue()) {
                if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcB)).booleanValue()) {
                    z = zzcgrVar.zzi ? false : true;
                }
            } else if (zzcgrVar.zzi) {
            }
            final zzhh zzhhVar2 = zzcgrVar.zzl ? new zzhh() { // from class: com.google.android.gms.internal.ads.zzcix
                @Override // com.google.android.gms.internal.ads.zzhh
                public final /* synthetic */ zzhi zza() {
                    return this.zza.zzS(strZze, z);
                }
            } : zzcgrVar.zzh > 0 ? new zzhh() { // from class: com.google.android.gms.internal.ads.zzciz
                @Override // com.google.android.gms.internal.ads.zzhh
                public final /* synthetic */ zzhi zza() {
                    return this.zza.zzU(strZze, z);
                }
            } : new zzhh() { // from class: com.google.android.gms.internal.ads.zzciy
                @Override // com.google.android.gms.internal.ads.zzhh
                public final /* synthetic */ zzhi zza() {
                    return this.zza.zzT(strZze, z);
                }
            };
            zzhhVar = zzcgrVar.zzi ? new zzhh() { // from class: com.google.android.gms.internal.ads.zzcja
                @Override // com.google.android.gms.internal.ads.zzhh
                public final /* synthetic */ zzhi zza() {
                    return this.zza.zzV(zzhhVar2);
                }
            } : zzhhVar2;
            ByteBuffer byteBuffer = this.zzi;
            if (byteBuffer != null && byteBuffer.limit() > 0) {
                final byte[] bArr = new byte[this.zzi.limit()];
                this.zzi.get(bArr);
                zzhhVar = new zzhh() { // from class: com.google.android.gms.internal.ads.zzcjb
                    @Override // com.google.android.gms.internal.ads.zzhh
                    public final /* synthetic */ zzhi zza() {
                        int i = zzcjh.zza;
                        zzhi zzhiVarZza = zzhhVar.zza();
                        byte[] bArr2 = bArr;
                        return new zzciv(new zzhd(bArr2), bArr2.length, zzhiVarZza);
                    }
                };
            }
        } else {
            final byte[] bArr2 = new byte[this.zzi.limit()];
            this.zzi.get(bArr2);
            zzhhVar = new zzhh() { // from class: com.google.android.gms.internal.ads.zzciw
                @Override // com.google.android.gms.internal.ads.zzhh
                public final /* synthetic */ zzhi zza() {
                    int i = zzcjh.zza;
                    return new zzhd(bArr2);
                }
            };
        }
        this.zzg = new zzyc(zzhhVar, ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzp)).booleanValue() ? zzcje.zza : zzcjd.zza);
    }

    private final boolean zzY() {
        return this.zzt != null && this.zzt.zzl();
    }

    public final void finalize() {
        zzf().decrementAndGet();
        if (com.google.android.gms.ads.internal.util.zze.zzc()) {
            com.google.android.gms.ads.internal.util.zze.zza("SimpleExoPlayerAdapter finalize ".concat(toString()));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzA(int i) {
        Iterator it = this.zzu.iterator();
        while (it.hasNext()) {
            zzciq zzciqVar = (zzciq) ((WeakReference) it.next()).get();
            if (zzciqVar != null) {
                zzciqVar.zzk(i);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final boolean zzB() {
        return this.zzh != null;
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final int zzC() {
        return this.zzh.zzh();
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final long zzD() {
        return this.zzh.zzu();
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzE(boolean z) {
        this.zzh.zzj(z);
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzF(int i) {
        this.zzc.zzk(i);
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzG(int i) {
        this.zzc.zzl(i);
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final long zzH() {
        return this.zzh.zzt();
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final long zzI() {
        if (zzY()) {
            return 0L;
        }
        return this.zzl;
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final long zzJ() {
        if (zzY() && this.zzt.zzm()) {
            return Math.min(this.zzl, this.zzt.zzo());
        }
        return 0L;
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final long zzK() {
        if (zzY()) {
            return this.zzt.zzp();
        }
        synchronized (this.zzq) {
            while (true) {
                ArrayList arrayList = this.zzs;
                if (!arrayList.isEmpty()) {
                    long j = this.zzn;
                    Map mapZzj = ((zzib) arrayList.remove(0)).zzj();
                    long j2 = 0;
                    if (mapZzj != null) {
                        for (Map.Entry entry : mapZzj.entrySet()) {
                            if (entry != null) {
                                try {
                                    if (entry.getKey() != null && zzgrs.zze("content-length", (CharSequence) entry.getKey()) && entry.getValue() != null && ((List) entry.getValue()).get(0) != null) {
                                        j2 = Long.parseLong((String) ((List) entry.getValue()).get(0));
                                        break;
                                    }
                                } catch (NumberFormatException unused) {
                                    continue;
                                }
                            }
                        }
                    }
                    this.zzn = j + j2;
                }
            }
        }
        return this.zzn;
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final int zzL() {
        return this.zzm;
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzM(boolean z) {
        if (this.zzh == null) {
            return;
        }
        int i = 0;
        while (true) {
            this.zzh.zzF();
            if (i >= 2) {
                return;
            }
            zzaaj zzaajVar = this.zzd;
            zzzt zzztVarZzd = zzaajVar.zzc().zzd();
            zzztVarZzd.zzy(i, !z);
            zzaajVar.zzf(zzztVarZzd);
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final long zzN() {
        return this.zzh.zzv();
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final long zzO() {
        return this.zzl;
    }

    final zzwv zzR(Uri uri) {
        zzz zzzVar = new zzz();
        zzzVar.zzb(uri);
        zzak zzakVarZzc = zzzVar.zzc();
        zzyc zzycVar = this.zzg;
        zzycVar.zza(this.zze.zzf);
        return zzycVar.zzb(zzakVarZzc);
    }

    final /* synthetic */ zzhi zzS(String str, boolean z) {
        zzcjh zzcjhVar = true != z ? null : this;
        zzcgr zzcgrVar = this.zze;
        return new zzcjk(str, zzcjhVar, zzcgrVar.zzd, zzcgrVar.zze, zzcgrVar.zzm, zzcgrVar.zzn);
    }

    final /* synthetic */ zzhi zzT(String str, boolean z) {
        zzhp zzhpVar = new zzhp();
        zzhpVar.zzb(str);
        zzhpVar.zzf(true != z ? null : this);
        zzcgr zzcgrVar = this.zze;
        zzhpVar.zzc(zzcgrVar.zzd);
        zzhpVar.zzd(zzcgrVar.zze);
        zzhpVar.zze(true);
        return zzhpVar.zza();
    }

    final /* synthetic */ zzhi zzU(String str, boolean z) {
        zzcjh zzcjhVar = true != z ? null : this;
        zzcgr zzcgrVar = this.zze;
        zzciq zzciqVar = new zzciq(str, zzcjhVar, zzcgrVar.zzd, zzcgrVar.zze, zzcgrVar.zzh);
        this.zzu.add(new WeakReference(zzciqVar));
        return zzciqVar;
    }

    final /* synthetic */ zzhi zzV(zzhh zzhhVar) {
        zzhi zzhiVarZza = zzhhVar.zza();
        zzcis zzcisVar = new zzcis() { // from class: com.google.android.gms.internal.ads.zzcjf
            @Override // com.google.android.gms.internal.ads.zzcis
            public final /* synthetic */ void zza(boolean z, long j) {
                this.zza.zzX(z, j);
            }
        };
        return new zzciu(this.zzb, zzhiVarZza, this.zzo, this.zzp, this, zzcisVar);
    }

    final /* synthetic */ zzmt[] zzW(Handler handler, zzadx zzadxVar, zzrk zzrkVar, zzyz zzyzVar, zzvr zzvrVar) {
        zzve zzveVar = zzve.zzb;
        Context context = this.zzb;
        zzti zztiVar = new zzti(context, new zzuk(context, null, null), zzveVar, false, handler, zzrkVar, new zzsx(context).zza());
        zzack zzackVar = new zzack(context);
        zzackVar.zza(zzveVar);
        zzackVar.zzb(handler);
        zzackVar.zzc(zzadxVar);
        return new zzmt[]{zztiVar, zzackVar.zzd()};
    }

    final /* synthetic */ void zzX(boolean z, long j) {
        zzcgi zzcgiVar = this.zzk;
        if (zzcgiVar != null) {
            zzcgiVar.zzr(z, j);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzig
    public final void zza(zzhi zzhiVar, zzhm zzhmVar, boolean z) {
    }

    @Override // com.google.android.gms.internal.ads.zzig
    public final void zzb(zzhi zzhiVar, zzhm zzhmVar, boolean z) {
        if (zzhiVar instanceof zzib) {
            synchronized (this.zzq) {
                this.zzs.add((zzib) zzhiVar);
            }
        } else if (zzhiVar instanceof zzciu) {
            this.zzt = (zzciu) zzhiVar;
            final zzcgs zzcgsVar = (zzcgs) this.zzf.get();
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcB)).booleanValue() && zzcgsVar != null && this.zzt.zzk()) {
                final HashMap map = new HashMap();
                map.put("gcacheHit", String.valueOf(this.zzt.zzm()));
                map.put("gcacheDownloaded", String.valueOf(this.zzt.zzn()));
                com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcjg
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        int i = zzcjh.zza;
                        zzcgsVar.zze("onGcacheInfoEvent", map);
                    }
                });
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzig
    public final void zzc(zzhi zzhiVar, zzhm zzhmVar, boolean z, int i) {
        this.zzl += i;
    }

    @Override // com.google.android.gms.internal.ads.zzig
    public final void zzd(zzhi zzhiVar, zzhm zzhmVar, boolean z) {
    }

    @Override // com.google.android.gms.internal.ads.zzni
    public final void zze(zzng zzngVar, int i) {
        zzcgi zzcgiVar = this.zzk;
        if (zzcgiVar != null) {
            zzcgiVar.zzs(i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzni
    public final void zzg(zzng zzngVar, zzau zzauVar) {
        zzcgi zzcgiVar = this.zzk;
        if (zzcgiVar != null) {
            zzcgiVar.zzu("onPlayerError", zzauVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzni
    public final void zzh(zzng zzngVar, zzwk zzwkVar, zzwp zzwpVar, IOException iOException, boolean z) {
        zzcgi zzcgiVar = this.zzk;
        if (zzcgiVar != null) {
            if (this.zze.zzj) {
                zzcgiVar.zzv("onLoadException", iOException);
            } else {
                zzcgiVar.zzu("onLoadError", iOException);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final Integer zzj() {
        return this.zzr;
    }

    @Override // com.google.android.gms.internal.ads.zzni
    public final void zzk(zzng zzngVar, zzv zzvVar, zziv zzivVar) {
        zzcgs zzcgsVar = (zzcgs) this.zzf.get();
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcB)).booleanValue() || zzcgsVar == null) {
            return;
        }
        HashMap map = new HashMap();
        String str = zzvVar.zzn;
        if (str != null) {
            map.put("audioMime", str);
        }
        String str2 = zzvVar.zzo;
        if (str2 != null) {
            map.put("audioSampleMime", str2);
        }
        String str3 = zzvVar.zzk;
        if (str3 != null) {
            map.put("audioCodec", str3);
        }
        zzcgsVar.zze("onMetadataEvent", map);
    }

    @Override // com.google.android.gms.internal.ads.zzni
    public final void zzl(zzng zzngVar, zzv zzvVar, zziv zzivVar) {
        zzcgs zzcgsVar = (zzcgs) this.zzf.get();
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcB)).booleanValue() || zzcgsVar == null) {
            return;
        }
        HashMap map = new HashMap();
        map.put("frameRate", String.valueOf(zzvVar.zzz));
        map.put("bitRate", String.valueOf(zzvVar.zzj));
        int i = zzvVar.zzv;
        int i2 = zzvVar.zzw;
        StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 1 + String.valueOf(i2).length());
        sb.append(i);
        sb.append("x");
        sb.append(i2);
        map.put("resolution", sb.toString());
        String str = zzvVar.zzn;
        if (str != null) {
            map.put("videoMime", str);
        }
        String str2 = zzvVar.zzo;
        if (str2 != null) {
            map.put("videoSampleMime", str2);
        }
        String str3 = zzvVar.zzk;
        if (str3 != null) {
            map.put("videoCodec", str3);
        }
        zzcgsVar.zze("onMetadataEvent", map);
    }

    @Override // com.google.android.gms.internal.ads.zzni
    public final void zzm(zzng zzngVar, int i, long j) {
        this.zzm += i;
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzn(Integer num) {
        this.zzr = num;
    }

    @Override // com.google.android.gms.internal.ads.zzni
    public final void zzo(zzng zzngVar, Object obj, long j) {
        zzcgi zzcgiVar = this.zzk;
        if (zzcgiVar != null) {
            zzcgiVar.zzD();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzni
    public final void zzp(zzng zzngVar, zzbv zzbvVar) {
        zzcgi zzcgiVar = this.zzk;
        if (zzcgiVar != null) {
            zzcgiVar.zzt(zzbvVar.zzb, zzbvVar.zzc);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzq(Uri[] uriArr, String str) {
        zzr(uriArr, str, ByteBuffer.allocate(0), false);
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzs(zzcgi zzcgiVar) {
        this.zzk = zzcgiVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzt() {
        zzjo zzjoVar = this.zzh;
        if (zzjoVar != null) {
            zzjoVar.zzE(this);
            this.zzh.zzH();
            this.zzh = null;
            zzi().decrementAndGet();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzu(Surface surface, boolean z) {
        zzjo zzjoVar = this.zzh;
        if (zzjoVar != null) {
            zzjoVar.zzC(surface);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzv(float f, boolean z) {
        zzjo zzjoVar = this.zzh;
        if (zzjoVar != null) {
            zzjoVar.zzB(f);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzw() {
        this.zzh.zzo();
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzx(long j) {
        this.zzh.zzb(j);
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzy(int i) {
        this.zzc.zzm(i);
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzz(int i) {
        this.zzc.zzn(i);
    }

    @Override // com.google.android.gms.internal.ads.zzcgj
    public final void zzr(Uri[] uriArr, String str, ByteBuffer byteBuffer, boolean z) {
        zzwv zzxkVar;
        if (this.zzh != null) {
            this.zzi = byteBuffer;
            this.zzj = z;
            int length = uriArr.length;
            if (length == 1) {
                zzxkVar = zzR(uriArr[0]);
            } else {
                zzwv[] zzwvVarArr = new zzwv[length];
                for (int i = 0; i < uriArr.length; i++) {
                    zzwvVarArr[i] = zzR(uriArr[i]);
                }
                zzxkVar = new zzxk(false, false, new zzwe(), zzwvVarArr);
            }
            this.zzh.zzG(zzxkVar);
            this.zzh.zzg();
            zzi().incrementAndGet();
        }
    }
}
