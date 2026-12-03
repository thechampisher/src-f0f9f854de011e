package com.google.android.gms.internal.ads;

import android.content.Context;
import android.media.AudioDeviceInfo;
import android.media.AudioFormat;
import android.media.AudioTrack;
import android.os.Build;
import android.os.Looper;
import android.util.Pair;
import java.util.Objects;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzsq implements zzqu {
    private final Context zza;
    private final zzsp zzb;
    private zzee zzc;
    private zzdo zzd;
    private zzqa zze;
    private zzqf zzf;
    private Looper zzg;
    private Context zzh;
    private final zzsu zzi;

    /* synthetic */ zzsq(zzso zzsoVar, byte[] bArr) {
        this.zza = zzsoVar.zzd();
        zzsu zzsuVarZzg = zzsoVar.zzg();
        zzsuVarZzg.getClass();
        this.zzi = zzsuVarZzg;
        this.zze = zzsoVar.zze();
        this.zzb = zzsoVar.zzd() != null ? new zzsp(this, null) : null;
        this.zzd = zzdo.zza;
    }

    @EnsuresNonNull({"audioCapabilities"})
    private final void zzj(zzqn zzqnVar) {
        Context context;
        zzk();
        zzqf zzqfVar = this.zzf;
        if (zzqfVar == null && (context = this.zza) != null) {
            zzqf zzqfVar2 = new zzqf(context, new zzqe() { // from class: com.google.android.gms.internal.ads.zzsn
                @Override // com.google.android.gms.internal.ads.zzqe
                public final /* synthetic */ void zza(zzqa zzqaVar) {
                    this.zza.zzg(zzqaVar);
                }
            }, zzqnVar.zzb, zzqnVar.zzc);
            this.zzf = zzqfVar2;
            this.zze = zzqfVar2.zzd();
        } else if (zzqfVar != null) {
            AudioDeviceInfo audioDeviceInfo = zzqnVar.zzc;
            if (audioDeviceInfo != null) {
                zzqfVar.zzc(audioDeviceInfo);
            }
            this.zzf.zzb(zzqnVar.zzb);
        }
        this.zze.getClass();
    }

    private final void zzk() {
        if (this.zza == null) {
            return;
        }
        Looper looperMyLooper = Looper.myLooper();
        Looper looper = this.zzg;
        boolean z = true;
        if (looper != null && looper != looperMyLooper) {
            z = false;
        }
        String strZzl = zzl(looper);
        String strZzl2 = zzl(looperMyLooper);
        if (!z) {
            throw new IllegalStateException(zzgta.zzd("AudioTrackAudioOutputProvider accessed on multiple threads: %s and %s", strZzl, strZzl2));
        }
        this.zzg = looperMyLooper;
    }

    private static String zzl(Looper looper) {
        return looper == null ? AbstractJsonLexerKt.NULL : looper.getThread().getName();
    }

    @Override // com.google.android.gms.internal.ads.zzqu
    public final zzqp zza(zzqn zzqnVar) {
        zzj(zzqnVar);
        zzsu zzsuVar = this.zzi;
        zzv zzvVar = zzqnVar.zza;
        zzd zzdVar = zzqnVar.zzb;
        zzqh zzqhVarZza = zzsuVar.zza(zzvVar, zzdVar);
        zzqo zzqoVar = new zzqo();
        int i = 0;
        if (!Objects.equals(zzvVar.zzo, "audio/raw") ? this.zze.zzd(zzvVar, zzdVar) != null : zzvVar.zzI == 2) {
            i = 2;
        }
        zzqoVar.zzd(i);
        zzqoVar.zza(zzqhVarZza.zzb);
        zzqoVar.zzb(zzqhVarZza.zzc);
        zzqoVar.zzc(zzqhVarZza.zzd);
        return zzqoVar.zze();
    }

    @Override // com.google.android.gms.internal.ads.zzqu
    public final zzqt zzb(zzqn zzqnVar) throws zzql {
        int i;
        int iIntValue;
        int i2;
        int iZzD;
        int i3;
        zzj(zzqnVar);
        zzv zzvVar = zzqnVar.zza;
        String str = zzvVar.zzo;
        if (Objects.equals(str, "audio/raw")) {
            int i4 = zzvVar.zzI;
            zzgsj.zza(zzfk.zzA(i4));
            i = zzvVar.zzH;
            int i5 = zzvVar.zzG;
            iIntValue = zzfk.zzB(i5);
            iZzD = zzfk.zzD(i4) * i5;
            i3 = i4;
            i2 = 0;
        } else {
            i = zzvVar.zzH;
            zzqh zzqhVar = zzqh.zza;
            Pair pairZzd = this.zze.zzd(zzvVar, zzqnVar.zzb);
            if (pairZzd == null) {
                String strValueOf = String.valueOf(zzvVar);
                String.valueOf(strValueOf);
                throw new zzql("Unable to configure passthrough for: ".concat(String.valueOf(strValueOf)));
            }
            int iIntValue2 = ((Integer) pairZzd.first).intValue();
            iIntValue = ((Integer) pairZzd.second).intValue();
            i2 = 2;
            iZzD = -1;
            i3 = iIntValue2;
        }
        int i6 = i;
        int i7 = zzvVar.zzj;
        if (Objects.equals(str, "audio/vnd.dts.hd;profile=lbr") && i7 == -1) {
            i7 = 768000;
        }
        int i8 = i7;
        int iMax = zzqnVar.zzf;
        if (iMax == -1) {
            int i9 = iZzD;
            int minBufferSize = AudioTrack.getMinBufferSize(i6, iIntValue, i3);
            zzgsj.zzi(minBufferSize != -2);
            int i10 = i9 == -1 ? 1 : i9;
            int i11 = i10;
            iMax = (((Math.max(minBufferSize, zztg.zzb(minBufferSize, i3, i2, i10, i6, i8)) + i11) - 1) / i11) * i11;
        }
        zzqs zzqsVar = new zzqs();
        zzqsVar.zzb(i6);
        zzqsVar.zzc(iIntValue);
        zzqsVar.zza(i3);
        zzqsVar.zze(iMax);
        zzqsVar.zzg(zzqnVar.zzd);
        zzqsVar.zzf(zzqnVar.zzb);
        zzqsVar.zzd(false);
        zzqsVar.zzh(zzqnVar.zze);
        return new zzqt(zzqsVar, null);
    }

    @Override // com.google.android.gms.internal.ads.zzqu
    public final void zzc(zzqr zzqrVar) {
        zzk();
        if (this.zzc == null) {
            zzee zzeeVar = new zzee(Thread.currentThread());
            this.zzc = zzeeVar;
            zzeeVar.zzg(false);
        }
        this.zzc.zzb(zzqrVar);
    }

    @Override // com.google.android.gms.internal.ads.zzqu
    public final void zzd(zzdo zzdoVar) {
        this.zzd = zzdoVar;
    }

    @Override // com.google.android.gms.internal.ads.zzqu
    public final void zze() {
        zzee zzeeVar = this.zzc;
        if (zzeeVar != null) {
            zzeeVar.zzf();
        }
        zzqf zzqfVar = this.zzf;
        if (zzqfVar != null) {
            zzqfVar.zze();
        }
    }

    public final zzsl zzf(zzqt zzqtVar) throws zzqq {
        Context context;
        try {
            int i = zzqtVar.zzg;
            int i2 = zzqtVar.zzh;
            Context context2 = null;
            if (i2 != -1 && (context = this.zza) != null && Build.VERSION.SDK_INT >= 34) {
                Context context3 = this.zzh;
                if (context3 == null || context3.getDeviceId() != i2) {
                    this.zzh = context.createDeviceContext(i2);
                }
                context2 = this.zzh;
                i = 0;
            }
            AudioTrack.Builder sessionId = new AudioTrack.Builder().setAudioAttributes(zzqtVar.zzf.zza()).setAudioFormat(new AudioFormat.Builder().setSampleRate(zzqtVar.zzb).setChannelMask(zzqtVar.zzc).setEncoding(zzqtVar.zza).build()).setTransferMode(1).setBufferSizeInBytes(zzqtVar.zze).setSessionId(i);
            if (Build.VERSION.SDK_INT >= 29) {
                sessionId.setOffloadedPlayback(false);
            }
            if (Build.VERSION.SDK_INT >= 34 && context2 != null) {
                sessionId.setContext(context2);
            }
            AudioTrack audioTrackBuild = sessionId.build();
            if (audioTrackBuild.getState() == 1) {
                return new zzsl(audioTrackBuild, zzqtVar, this.zzb, this.zzd);
            }
            try {
                audioTrackBuild.release();
            } catch (Exception unused) {
            }
            throw new zzqq();
        } catch (IllegalArgumentException | UnsupportedOperationException e) {
            throw new zzqq(e);
        }
    }

    final void zzg(zzqa zzqaVar) {
        zzk();
        zzqa zzqaVar2 = this.zze;
        if (zzqaVar2 == null || zzqaVar.equals(zzqaVar2)) {
            return;
        }
        this.zze = zzqaVar;
        zzee zzeeVar = this.zzc;
        if (zzeeVar != null) {
            zzeeVar.zzd(-1, zzsm.zza);
            zzeeVar.zze();
        }
    }

    final /* synthetic */ void zzh(zzqa zzqaVar) {
        this.zze = zzqaVar;
    }

    final /* synthetic */ zzqf zzi() {
        return this.zzf;
    }
}
