package com.google.android.gms.internal.ads;

import android.content.Context;
import android.media.AudioDeviceInfo;
import android.media.MediaCrypto;
import android.media.MediaFormat;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.util.Pair;
import androidx.media3.common.PlaybackException;
import com.google.android.gms.common.Scopes;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.List;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzti extends zzvc implements zzlu {
    private final Context zzb;
    private final zzrj zzc;
    private final zzrr zzd;
    private final zzuo zze;
    private int zzf;
    private boolean zzg;
    private boolean zzh;
    private zzv zzi;
    private zzv zzj;
    private long zzk;
    private boolean zzl;
    private boolean zzm;
    private boolean zzn;
    private boolean zzo;
    private int zzp;
    private boolean zzq;
    private long zzr;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public zzti(Context context, zzuq zzuqVar, zzve zzveVar, boolean z, Handler handler, zzrk zzrkVar, zzrr zzrrVar) {
        super(context.getApplicationContext(), 1, zzuqVar, zzveVar, false, 44100.0f);
        zzuo zzuoVar = Build.VERSION.SDK_INT >= 35 ? new zzuo(zzun.zzb) : null;
        this.zzb = context.getApplicationContext();
        this.zzd = zzrrVar;
        this.zze = zzuoVar;
        this.zzp = -1000;
        this.zzc = new zzrj(handler, zzrkVar);
        this.zzr = -9223372036854775807L;
        zzrrVar.zza(new zzth(this, null));
    }

    private static List zzbm(zzve zzveVar, zzv zzvVar, boolean z, zzrr zzrrVar) throws zzvg {
        zzuv zzuvVarZza;
        if (zzvVar.zzo == null) {
            return zzgvm.zzi();
        }
        return (!zzrrVar.zzd(zzvVar) || (zzuvVarZza = zzvo.zza()) == null) ? zzvo.zzc(zzveVar, zzvVar, false, false) : zzgvm.zzj(zzuvVarZza);
    }

    private final int zzbn(zzuv zzuvVar, zzv zzvVar) {
        "OMX.google.raw.decoder".equals(zzuvVar.zza);
        return zzvVar.zzp;
    }

    private final void zzbo() {
        long jZzg = this.zzd.zzg(zzab());
        if (jZzg != Long.MIN_VALUE) {
            if (!this.zzl) {
                jZzg = Math.max(this.zzk, jZzg);
            }
            this.zzk = jZzg;
            this.zzl = false;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzvc, com.google.android.gms.internal.ads.zziq
    protected final void zzA(long j, boolean z, boolean z2) throws zzjd {
        super.zzA(j, z, z2);
        this.zzd.zzA();
        this.zzk = j;
        this.zzr = -9223372036854775807L;
        this.zzn = false;
        this.zzo = false;
        this.zzl = true;
    }

    @Override // com.google.android.gms.internal.ads.zziq
    protected final void zzB() {
        this.zzd.zzi();
        this.zzq = true;
    }

    @Override // com.google.android.gms.internal.ads.zziq
    protected final void zzC() {
        zzbo();
        this.zzq = false;
        this.zzd.zzz();
        this.zzo = false;
    }

    @Override // com.google.android.gms.internal.ads.zzvc, com.google.android.gms.internal.ads.zziq
    protected final void zzD() {
        this.zzm = true;
        this.zzi = null;
        this.zzr = -9223372036854775807L;
        this.zzo = false;
        try {
            this.zzd.zzA();
            super.zzD();
        } catch (Throwable th) {
            super.zzD();
            throw th;
        } finally {
            this.zzc.zzg(this.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzvc, com.google.android.gms.internal.ads.zziq
    protected final void zzE() {
        this.zzn = false;
        this.zzo = false;
        this.zzr = -9223372036854775807L;
        try {
            super.zzE();
            if (this.zzm) {
            }
        } finally {
            if (this.zzm) {
                this.zzm = false;
                this.zzd.zzB();
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zziq
    protected final void zzF() {
        zzuo zzuoVar;
        this.zzd.zzC();
        if (Build.VERSION.SDK_INT < 35 || (zzuoVar = this.zze) == null) {
            return;
        }
        zzuoVar.zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzmt, com.google.android.gms.internal.ads.zzmv
    public final String zzU() {
        return "MediaCodecAudioRenderer";
    }

    final /* synthetic */ zzuo zzaA() {
        return this.zze;
    }

    final /* synthetic */ void zzaB(boolean z) {
        this.zzn = true;
    }

    final /* synthetic */ void zzaC(boolean z) {
        this.zzo = true;
    }

    @Override // com.google.android.gms.internal.ads.zzvc, com.google.android.gms.internal.ads.zzmt
    public final boolean zzaa() {
        return this.zzd.zzn();
    }

    @Override // com.google.android.gms.internal.ads.zzvc, com.google.android.gms.internal.ads.zzmt
    public final boolean zzab() {
        return super.zzab() && this.zzd.zzm();
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final int zzae(zzve zzveVar, zzv zzvVar) throws zzvg {
        int i;
        boolean z;
        String str = zzvVar.zzo;
        if (!zzas.zza(str)) {
            return 128;
        }
        int i2 = zzvVar.zzN;
        boolean zZzbj = zzbj(zzvVar);
        int i3 = 1;
        if (!zZzbj || (i2 != 0 && zzvo.zza() == null)) {
            i = 0;
        } else {
            zzrr zzrrVar = this.zzd;
            zzqh zzqhVarZzf = zzrrVar.zzf(zzvVar);
            if (zzqhVarZzf.zzb) {
                i = true != zzqhVarZzf.zzc ? 512 : 1536;
                if (zzqhVarZzf.zzd) {
                    i |= 2048;
                }
            } else {
                i = 0;
            }
            if (zzrrVar.zzd(zzvVar)) {
                return i | 172;
            }
        }
        if (!"audio/raw".equals(str) || this.zzd.zzd(zzvVar)) {
            zzrr zzrrVar2 = this.zzd;
            if (zzrrVar2.zzd(zzfk.zzy(2, zzvVar.zzG, zzvVar.zzH))) {
                List listZzbm = zzbm(zzveVar, zzvVar, false, zzrrVar2);
                if (!listZzbm.isEmpty()) {
                    if (zZzbj) {
                        zzuv zzuvVar = (zzuv) listZzbm.get(0);
                        Context context = this.zzb;
                        boolean zZzc = zzuvVar.zzc(context, zzvVar);
                        if (!zZzc) {
                            int i4 = 1;
                            while (true) {
                                if (i4 >= listZzbm.size()) {
                                    z = true;
                                    break;
                                }
                                zzuv zzuvVar2 = (zzuv) listZzbm.get(i4);
                                if (zzuvVar2.zzc(context, zzvVar)) {
                                    z = false;
                                    zZzc = true;
                                    zzuvVar = zzuvVar2;
                                    break;
                                }
                                i4++;
                            }
                        } else {
                            z = true;
                            break;
                        }
                        int i5 = true != zZzc ? 3 : 4;
                        int i6 = 8;
                        if (zZzc && zzuvVar.zze(zzvVar)) {
                            i6 = 16;
                        }
                        return i5 | i6 | 32 | (true != zzuvVar.zzg ? 0 : 64) | (true != z ? 0 : 128) | i;
                    }
                    i3 = 2;
                }
            }
        }
        return i3 | 128;
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final List zzaf(zzve zzveVar, zzv zzvVar, boolean z) throws zzvg {
        return zzvo.zze(this.zzb, zzbm(zzveVar, zzvVar, false, this.zzd), zzvVar);
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final boolean zzag(zzv zzvVar) {
        zzK();
        return this.zzd.zzd(zzvVar);
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final zzup zzah(zzuv zzuvVar, zzv zzvVar, MediaCrypto mediaCrypto, float f) {
        zzv[] zzvVarArrZzJ = zzJ();
        int length = zzvVarArrZzJ.length;
        int iZzbn = zzbn(zzuvVar, zzvVar);
        if (length != 1) {
            for (zzv zzvVar2 : zzvVarArrZzJ) {
                if (zzuvVar.zzf(zzvVar, zzvVar2).zzd != 0) {
                    iZzbn = Math.max(iZzbn, zzbn(zzuvVar, zzvVar2));
                }
            }
        }
        this.zzf = iZzbn;
        String str = zzuvVar.zza;
        this.zzg = false;
        this.zzh = str.equals("OMX.google.opus.decoder") || str.equals("c2.android.opus.decoder") || str.equals("OMX.google.vorbis.decoder") || str.equals("c2.android.vorbis.decoder");
        String str2 = zzuvVar.zzc;
        int i = this.zzf;
        MediaFormat mediaFormat = new MediaFormat();
        mediaFormat.setString("mime", str2);
        int i2 = zzvVar.zzG;
        mediaFormat.setInteger("channel-count", i2);
        int i3 = zzvVar.zzH;
        mediaFormat.setInteger("sample-rate", i3);
        zzei.zza(mediaFormat, zzvVar.zzr);
        zzei.zzb(mediaFormat, "max-input-size", i);
        mediaFormat.setInteger("priority", 0);
        if (f != -1.0f) {
            mediaFormat.setFloat("operating-rate", f);
        }
        String str3 = zzvVar.zzo;
        if ("audio/ac4".equals(str3)) {
            Pair pairZze = zzdp.zze(zzvVar);
            if (pairZze != null) {
                zzei.zzb(mediaFormat, Scopes.PROFILE, ((Integer) pairZze.first).intValue());
                zzei.zzb(mediaFormat, FirebaseAnalytics.Param.LEVEL, ((Integer) pairZze.second).intValue());
            }
            if (Build.VERSION.SDK_INT <= 28) {
                mediaFormat.setInteger("ac4-is-sync", 1);
            }
        }
        if (this.zzd.zze(zzfk.zzy(4, i2, i3)) == 2) {
            mediaFormat.setInteger("pcm-encoding", 4);
        }
        if (Build.VERSION.SDK_INT >= 32) {
            mediaFormat.setInteger("max-output-channel-count", 99);
        }
        if (Build.VERSION.SDK_INT >= 35) {
            mediaFormat.setInteger("importance", Math.max(0, -this.zzp));
        }
        zzbi(mediaFormat);
        this.zzj = (!"audio/raw".equals(zzuvVar.zzb) || "audio/raw".equals(str3)) ? null : zzvVar;
        return zzup.zza(zzuvVar, mediaFormat, zzvVar, null, this.zze);
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final zziv zzai(zzuv zzuvVar, zzv zzvVar, zzv zzvVar2) {
        int i;
        int i2;
        zziv zzivVarZzf = zzuvVar.zzf(zzvVar, zzvVar2);
        int i3 = zzivVarZzf.zze;
        if (zzaF(zzvVar2)) {
            i3 |= 32768;
        }
        if (zzbn(zzuvVar, zzvVar2) > this.zzf) {
            i3 |= 64;
        }
        String str = zzuvVar.zza;
        if (i3 != 0) {
            i2 = 0;
            i = i3;
        } else {
            i = 0;
            i2 = zzivVarZzf.zzd;
        }
        return new zziv(str, zzvVar, zzvVar2, i2, i);
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final long zzaj(long j, long j2, boolean z) {
        zzrr zzrrVar = this.zzd;
        boolean z2 = false;
        if (zzrrVar.zzn() && this.zzr != -9223372036854775807L) {
            z2 = true;
        }
        if (!this.zzq) {
            return (z2 || super.zzab()) ? 1000000L : 10000L;
        }
        long jZzw = zzrrVar.zzw();
        if (this.zzo && z2 && jZzw != -9223372036854775807L) {
            return Math.max(10000L, (long) ((Math.min(jZzw, this.zzr - j) / (zzj() != null ? zzj().zzb : 1.0f)) / 2.0f));
        }
        return 10000L;
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final float zzak(float f, zzv zzvVar, zzv[] zzvVarArr) {
        int iMax = -1;
        for (zzv zzvVar2 : zzvVarArr) {
            int i = zzvVar2.zzH;
            if (i != -1) {
                iMax = Math.max(iMax, i);
            }
        }
        if (iMax == -1) {
            return -1.0f;
        }
        return iMax * f;
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final void zzal(String str, zzup zzupVar, long j, long j2) {
        this.zzc.zzb(str, j, j2);
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final void zzam(String str) {
        this.zzc.zzf(str);
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final void zzan(Exception exc) {
        zzef.zzf("MediaCodecAudioRenderer", "Audio codec error", exc);
        this.zzc.zzj(exc);
    }

    protected final void zzaq() {
        this.zzl = true;
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final void zzar() {
        this.zzd.zzj();
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final void zzat(zzis zzisVar) {
        this.zzc.zzn(zzisVar);
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final void zzau() throws zzjd {
        try {
            this.zzd.zzl();
            if (zzbe() != -9223372036854775807L) {
                this.zzr = zzbe();
            }
        } catch (zzrq e) {
            throw zzP(e, e.zzc, e.zzb, true != zzaH() ? PlaybackException.ERROR_CODE_AUDIO_TRACK_WRITE_FAILED : PlaybackException.ERROR_CODE_AUDIO_TRACK_OFFLOAD_WRITE_FAILED);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final void zzav(zzio zzioVar) {
        zzv zzvVar;
        if (Build.VERSION.SDK_INT < 29 || (zzvVar = zzioVar.zza) == null || !Objects.equals(zzvVar.zzo, "audio/opus") || !zzaH()) {
            return;
        }
        ByteBuffer byteBuffer = zzioVar.zzf;
        byteBuffer.getClass();
        zzv zzvVar2 = zzioVar.zza;
        zzvVar2.getClass();
        int i = zzvVar2.zzJ;
        if (byteBuffer.remaining() == 8) {
            this.zzd.zzx(i, (int) ((byteBuffer.order(ByteOrder.LITTLE_ENDIAN).getLong() * 48000) / 1000000000));
        }
    }

    final /* synthetic */ zzrj zzaz() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zziq, com.google.android.gms.internal.ads.zzmt
    public final zzlu zzd() {
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzlu
    public final long zzg() {
        if (zze() == 2) {
            zzbo();
        }
        return this.zzk;
    }

    @Override // com.google.android.gms.internal.ads.zzlu
    public final boolean zzh() {
        boolean z = this.zzn;
        this.zzn = false;
        return z;
    }

    @Override // com.google.android.gms.internal.ads.zzlu
    public final void zzi(zzav zzavVar) {
        this.zzd.zzo(zzavVar);
    }

    @Override // com.google.android.gms.internal.ads.zzlu
    public final zzav zzj() {
        return this.zzd.zzp();
    }

    @Override // com.google.android.gms.internal.ads.zzvc, com.google.android.gms.internal.ads.zziq
    protected final void zzy(boolean z, boolean z2) throws zzjd {
        super.zzy(z, z2);
        this.zzc.zza(this.zza);
        zzK();
        zzrr zzrrVar = this.zzd;
        zzrrVar.zzb(zzL());
        zzrrVar.zzc(zzM());
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final zziv zzao(zzlp zzlpVar) throws zzjd {
        zzv zzvVar = zzlpVar.zzb;
        zzvVar.getClass();
        this.zzi = zzvVar;
        zziv zzivVarZzao = super.zzao(zzlpVar);
        this.zzc.zzc(zzvVar, zzivVarZzao);
        return zzivVarZzao;
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final boolean zzas(long j, long j2, zzus zzusVar, ByteBuffer byteBuffer, int i, int i2, int i3, long j3, boolean z, boolean z2, zzv zzvVar) throws zzjd {
        byteBuffer.getClass();
        this.zzr = -9223372036854775807L;
        if (this.zzj != null && (i2 & 2) != 0) {
            zzusVar.getClass();
            zzusVar.zzc(i, false);
            return true;
        }
        if (z) {
            if (zzusVar != null) {
                zzusVar.zzc(i, false);
            }
            this.zza.zzf += i3;
            this.zzd.zzj();
            return true;
        }
        try {
            if (!this.zzd.zzk(byteBuffer, j3, i3)) {
                this.zzr = j3;
                return false;
            }
            if (zzusVar != null) {
                zzusVar.zzc(i, false);
            }
            this.zza.zze += i3;
            return true;
        } catch (zzrn e) {
            zzv zzvVar2 = this.zzi;
            if (zzaH()) {
                zzK();
            }
            throw zzP(e, zzvVar2, false, PlaybackException.ERROR_CODE_AUDIO_TRACK_INIT_FAILED);
        } catch (zzrq e2) {
            if (zzaH()) {
                zzK();
            }
            throw zzP(e2, zzvVar, e2.zzb, PlaybackException.ERROR_CODE_AUDIO_TRACK_WRITE_FAILED);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzvc, com.google.android.gms.internal.ads.zziq, com.google.android.gms.internal.ads.zzmo
    public final void zzx(int i, Object obj) throws zzjd {
        zzuo zzuoVar;
        if (i == 2) {
            zzrr zzrrVar = this.zzd;
            obj.getClass();
            zzrrVar.zzy(((Float) obj).floatValue());
            return;
        }
        if (i == 3) {
            zzd zzdVar = (zzd) obj;
            zzrr zzrrVar2 = this.zzd;
            zzdVar.getClass();
            zzrrVar2.zzr(zzdVar);
            return;
        }
        if (i == 6) {
            zze zzeVar = (zze) obj;
            zzrr zzrrVar3 = this.zzd;
            zzeVar.getClass();
            zzrrVar3.zzt(zzeVar);
            return;
        }
        if (i == 12) {
            this.zzd.zzu((AudioDeviceInfo) obj);
            return;
        }
        if (i == 16) {
            obj.getClass();
            this.zzp = ((Integer) obj).intValue();
            zzus zzusVarZzaI = zzaI();
            if (zzusVarZzaI == null || Build.VERSION.SDK_INT < 35) {
                return;
            }
            Bundle bundle = new Bundle();
            bundle.putInt("importance", Math.max(0, -this.zzp));
            zzusVarZzaI.zzp(bundle);
            return;
        }
        if (i == 19) {
            zzrr zzrrVar4 = this.zzd;
            obj.getClass();
            zzrrVar4.zzv(((Integer) obj).intValue());
            return;
        }
        if (i == 9) {
            zzrr zzrrVar5 = this.zzd;
            obj.getClass();
            zzrrVar5.zzq(((Boolean) obj).booleanValue());
        } else {
            if (i != 10) {
                super.zzx(i, obj);
                return;
            }
            obj.getClass();
            int iIntValue = ((Integer) obj).intValue();
            this.zzd.zzs(iIntValue);
            if (Build.VERSION.SDK_INT < 35 || (zzuoVar = this.zze) == null) {
                return;
            }
            zzuoVar.zza(iIntValue);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzvc
    protected final void zzap(zzv zzvVar, MediaFormat mediaFormat) throws zzjd {
        int iZzz;
        int[] iArr;
        int i;
        zzv zzvVar2 = this.zzj;
        int[] iArr2 = null;
        boolean z = true;
        if (zzvVar2 != null) {
            zzvVar = zzvVar2;
        } else if (zzaI() != null) {
            mediaFormat.getClass();
            if ("audio/raw".equals(zzvVar.zzo)) {
                iZzz = zzvVar.zzI;
            } else if (mediaFormat.containsKey("pcm-encoding")) {
                iZzz = mediaFormat.getInteger("pcm-encoding");
            } else {
                iZzz = mediaFormat.containsKey("v-bits-per-sample") ? zzfk.zzz(mediaFormat.getInteger("v-bits-per-sample"), ByteOrder.LITTLE_ENDIAN) : 2;
            }
            zzt zztVar = new zzt();
            zztVar.zzn("audio/raw");
            zztVar.zzH(iZzz);
            zztVar.zzI(zzvVar.zzJ);
            zztVar.zzJ(zzvVar.zzK);
            zztVar.zzl(zzvVar.zzl);
            Object obj = zzvVar.zzm;
            zztVar.zza(zzvVar.zza);
            zztVar.zzc(zzvVar.zzb);
            zztVar.zzd(zzvVar.zzc);
            zztVar.zze(zzvVar.zzd);
            zztVar.zzf(zzvVar.zze);
            zztVar.zzg(zzvVar.zzf);
            zztVar.zzF(mediaFormat.getInteger("channel-count"));
            zztVar.zzG(mediaFormat.getInteger("sample-rate"));
            zzv zzvVarZzN = zztVar.zzN();
            if (this.zzg && zzvVarZzN.zzG == 6 && (i = zzvVar.zzG) < 6) {
                iArr2 = new int[i];
                for (int i2 = 0; i2 < i; i2++) {
                    iArr2[i2] = i2;
                }
            } else if (this.zzh) {
                int i3 = zzvVarZzN.zzG;
                if (i3 == 3) {
                    iArr = new int[]{0, 2, 1};
                } else if (i3 == 5) {
                    iArr = new int[]{0, 2, 1, 3, 4};
                } else if (i3 == 6) {
                    iArr = new int[]{0, 2, 1, 5, 3, 4};
                } else if (i3 == 7) {
                    iArr = new int[]{0, 2, 1, 6, 5, 3, 4};
                } else if (i3 == 8) {
                    iArr = new int[]{0, 2, 1, 7, 5, 6, 3, 4};
                }
                iArr2 = iArr;
            }
            zzvVar = zzvVarZzN;
        }
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                if (zzaH()) {
                    zzK();
                }
                if (Build.VERSION.SDK_INT < 29) {
                    z = false;
                }
                zzgsj.zzi(z);
            }
            this.zzd.zzh(zzvVar, 0, iArr2);
        } catch (zzrm e) {
            throw zzP(e, e.zza, false, PlaybackException.ERROR_CODE_AUDIO_TRACK_INIT_FAILED);
        }
    }
}
