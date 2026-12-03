package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import androidx.media3.exoplayer.DefaultLoadControl;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.Iterator;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zziz implements zzlr {
    public static final zzgvm zza = zzgvm.zzn("file", FirebaseAnalytics.Param.CONTENT, "data", "android.resource", "rawresource", "asset");
    private final zzbe zzb;
    private final zzbd zzc;
    private final zzabc zzd;
    private final long zze;
    private final long zzf;
    private final long zzg;
    private final long zzh;
    private final long zzi;
    private final long zzj;
    private final long zzk;
    private final long zzl;
    private final long zzm;
    private final zzgvp zzn;
    private final ConcurrentHashMap zzo;
    private long zzp;

    public zziz() {
        zzabc zzabcVar = new zzabc(true, 65536);
        zzgvp zzgvpVarZza = zzgvp.zza();
        zzq(1000, 0, "bufferForPlaybackMs", SessionDescription.SUPPORTED_SDP_VERSION);
        zzq(1000, 0, "bufferForPlaybackForLocalPlaybackMs", SessionDescription.SUPPORTED_SDP_VERSION);
        zzq(2000, 0, "bufferForPlaybackAfterRebufferMs", SessionDescription.SUPPORTED_SDP_VERSION);
        zzq(1000, 0, "bufferForPlaybackAfterRebufferForLocalPlaybackMs", SessionDescription.SUPPORTED_SDP_VERSION);
        zzq(50000, 1000, "minBufferMs", "bufferForPlaybackMs");
        zzq(1000, 1000, "minBufferForLocalPlaybackMs", "bufferForPlaybackForLocalPlaybackMs");
        zzq(50000, 2000, "minBufferMs", "bufferForPlaybackAfterRebufferMs");
        zzq(1000, 1000, "minBufferForLocalPlaybackMs", "bufferForPlaybackAfterRebufferForLocalPlaybackMs");
        zzq(50000, 50000, "maxBufferMs", "minBufferMs");
        zzq(50000, 1000, "maxBufferForLocalPlaybackMs", "minBufferForLocalPlaybackMs");
        zzq(0, 0, "backBufferDurationMs", SessionDescription.SUPPORTED_SDP_VERSION);
        this.zzb = new zzbe();
        this.zzc = new zzbd();
        this.zzd = zzabcVar;
        this.zze = zzfk.zzq(50000L);
        this.zzf = zzfk.zzq(1000L);
        this.zzg = zzfk.zzq(50000L);
        this.zzh = zzfk.zzq(50000L);
        this.zzi = zzfk.zzq(1000L);
        this.zzj = zzfk.zzq(1000L);
        this.zzk = zzfk.zzq(2000L);
        this.zzl = zzfk.zzq(1000L);
        this.zzm = zzfk.zzq(0L);
        this.zzo = new ConcurrentHashMap();
        this.zzn = zzgvp.zzc(zzgvpVarZza);
        this.zzp = -1L;
    }

    private final int zzm(zzpy zzpyVar) {
        Integer num = (Integer) this.zzn.get(zzpyVar.zzb);
        if (num == null || num.intValue() == -1) {
            return -1;
        }
        return num.intValue();
    }

    private final void zzn(zzpy zzpyVar) {
        ConcurrentHashMap concurrentHashMap = this.zzo;
        zziy zziyVar = (zziy) concurrentHashMap.get(zzpyVar);
        if (zziyVar != null) {
            int i = zziyVar.zza - 1;
            zziyVar.zza = i;
            if (i == 0) {
                concurrentHashMap.remove(zzpyVar);
                zzo();
            }
        }
    }

    private final void zzo() {
        ConcurrentHashMap concurrentHashMap = this.zzo;
        if (concurrentHashMap.isEmpty()) {
            this.zzd.zze();
            return;
        }
        zzabc zzabcVar = this.zzd;
        Iterator it = concurrentHashMap.values().iterator();
        int i = 0;
        while (it.hasNext()) {
            i += ((zziy) it.next()).zzc;
        }
        zzabcVar.zzf(i);
    }

    private final boolean zzp(zzlq zzlqVar) {
        zzbf zzbfVar = zzlqVar.zzb;
        zzag zzagVar = zzbfVar.zzb(zzbfVar.zzo(zzlqVar.zzc.zza, this.zzc).zzc, this.zzb, 0L).zzd.zzb;
        if (zzagVar == null) {
            return false;
        }
        String scheme = zzagVar.zza.getScheme();
        return TextUtils.isEmpty(scheme) || zza.contains(scheme);
    }

    private static void zzq(int i, int i2, String str, String str2) {
        zzgsj.zzh(i >= i2, "%s cannot be less than %s", str, str2);
    }

    private final int zzr(zzpy zzpyVar) {
        zziy zziyVar = (zziy) this.zzo.get(zzpyVar);
        zziyVar.getClass();
        return zziyVar.zzc() * 65536;
    }

    private final int zzs(zzpy zzpyVar) {
        zziy zziyVar = (zziy) this.zzo.get(zzpyVar);
        zziyVar.getClass();
        return zziyVar.zzc;
    }

    private static final boolean zzt(boolean z) {
        return z;
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final void zza(zzpy zzpyVar) {
        long id = Thread.currentThread().getId();
        long j = this.zzp;
        zzgsj.zzj(j == -1 || j == id, "Players that share the same LoadControl must share the same playback thread. See ExoPlayer.Builder.setPlaybackLooper(Looper).");
        this.zzp = id;
        ConcurrentHashMap concurrentHashMap = this.zzo;
        zziy zziyVar = (zziy) concurrentHashMap.get(zzpyVar);
        if (zziyVar == null) {
            concurrentHashMap.put(zzpyVar, new zziy());
        } else {
            zziyVar.zza++;
        }
        zziy zziyVar2 = (zziy) concurrentHashMap.get(zzpyVar);
        zziyVar2.getClass();
        int iZzm = zzm(zzpyVar);
        if (iZzm == -1) {
            iZzm = 13107200;
        }
        zziyVar2.zzc = iZzm;
        zziyVar2.zzb = false;
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final void zzb(zzlq zzlqVar, zzyw zzywVar, zzaal[] zzaalVarArr) {
        ConcurrentHashMap concurrentHashMap = this.zzo;
        zzpy zzpyVar = zzlqVar.zza;
        int iZzm = zzm(zzpyVar);
        zziy zziyVar = (zziy) concurrentHashMap.get(zzpyVar);
        zziyVar.getClass();
        if (iZzm == -1) {
            boolean zZzp = zzp(zzlqVar);
            int length = zzaalVarArr.length;
            int i = 0;
            int i2 = 0;
            while (true) {
                int i3 = 13107200;
                if (i < length) {
                    zzaal zzaalVar = zzaalVarArr[i];
                    if (zzaalVar != null) {
                        switch (zzaalVar.zza().zzc) {
                            case -1:
                            case 1:
                                break;
                            case 0:
                                i3 = DefaultLoadControl.DEFAULT_MUXED_BUFFER_SIZE;
                                break;
                            case 2:
                                i3 = !zZzp ? DefaultLoadControl.DEFAULT_VIDEO_BUFFER_SIZE : DefaultLoadControl.DEFAULT_VIDEO_BUFFER_SIZE_FOR_LOCAL_PLAYBACK;
                                break;
                            case 3:
                            case 5:
                            default:
                                i3 = 131072;
                                break;
                            case 4:
                                i3 = DefaultLoadControl.DEFAULT_IMAGE_BUFFER_SIZE;
                                break;
                        }
                        i2 += i3;
                    }
                    i++;
                } else {
                    String str = zzfk.zza;
                    iZzm = Math.max(13107200, Math.min(i2, DefaultLoadControl.DEFAULT_MAX_BUFFER_SIZE));
                }
            }
        }
        zziyVar.zzc = iZzm;
        zzo();
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final void zzc(zzpy zzpyVar) {
        zzn(zzpyVar);
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final void zzd(zzpy zzpyVar) {
        zzn(zzpyVar);
        if (this.zzo.isEmpty()) {
            this.zzp = -1L;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final zzaaw zze(zzpy zzpyVar) {
        return new zzix(this, zzpyVar);
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final long zzf(zzpy zzpyVar) {
        return this.zzm;
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final boolean zzg(zzpy zzpyVar) {
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final boolean zzh(zzlq zzlqVar) {
        ConcurrentHashMap concurrentHashMap = this.zzo;
        zzpy zzpyVar = zzlqVar.zza;
        zziy zziyVar = (zziy) concurrentHashMap.get(zzpyVar);
        zziyVar.getClass();
        int iZzr = zzr(zzpyVar);
        int iZzs = zzs(zzpyVar);
        boolean z = true;
        if (zzpyVar.equals(zzpy.zza)) {
            return iZzr < iZzs;
        }
        boolean zZzp = zzp(zzlqVar);
        long jMin = zZzp ? this.zzf : this.zze;
        long j = zZzp ? this.zzh : this.zzg;
        float f = zzlqVar.zzf;
        if (f > 1.0f) {
            jMin = Math.min(zzfk.zzv(jMin, f), j);
        }
        long j2 = zzlqVar.zze;
        if (j2 < Math.max(jMin, 500000L)) {
            if (!zzt(zZzp) && iZzr >= iZzs) {
                z = false;
            }
            zziyVar.zzb = z;
            if (!z && j2 < 500000) {
                zzef.zzc("DefaultLoadControl", "Target buffer size reached with less than 500ms of buffered media data.");
            }
        } else if (j2 >= j || iZzr >= iZzs) {
            zziyVar.zzb = false;
        }
        return zziyVar.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final boolean zzi(zzlq zzlqVar) {
        long jMin;
        boolean z;
        boolean z2 = zzlqVar.zzg;
        long j = zzlqVar.zze;
        float f = zzlqVar.zzf;
        boolean zZzp = zzp(zzlqVar);
        long jZzw = zzfk.zzw(j, f);
        if (z2) {
            if (zZzp) {
                jMin = this.zzl;
                z = true;
            } else {
                jMin = this.zzk;
                z = false;
            }
        } else if (zZzp) {
            jMin = this.zzj;
            z = true;
        } else {
            jMin = this.zzi;
            z = false;
        }
        long j2 = zzlqVar.zzh;
        if (j2 != -9223372036854775807L) {
            jMin = Math.min(j2 / 2, jMin);
        }
        if (jMin <= 0 || jZzw >= jMin) {
            return true;
        }
        if (!zzt(z)) {
            zzpy zzpyVar = zzlqVar.zza;
            if (zzr(zzpyVar) >= zzs(zzpyVar)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzlr
    public final boolean zzj(zzpy zzpyVar, zzbf zzbfVar, zzwt zzwtVar, long j) {
        Iterator it = this.zzo.values().iterator();
        while (it.hasNext()) {
            if (((zziy) it.next()).zzb) {
                return false;
            }
        }
        return true;
    }

    final /* synthetic */ zzabc zzk() {
        return this.zzd;
    }

    final /* synthetic */ ConcurrentHashMap zzl() {
        return this.zzo;
    }
}
