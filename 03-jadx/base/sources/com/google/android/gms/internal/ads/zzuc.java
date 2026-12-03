package com.google.android.gms.internal.ads;

import android.media.MediaCodec;
import android.os.Build;
import android.os.HandlerThread;
import android.os.Trace;
import android.view.Surface;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzuc implements zzuq {
    private final zzgtb zza;
    private final zzgtb zzb;
    private boolean zzc;

    public zzuc(final int i) {
        zzgtb zzgtbVar = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzub
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                return new HandlerThread(zzud.zzw(i, "ExoPlayer:MediaCodecAsyncAdapter:"));
            }
        };
        zzgtb zzgtbVar2 = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzua
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                return new HandlerThread(zzud.zzw(i, "ExoPlayer:MediaCodecQueueingThread:"));
            }
        };
        this.zza = zzgtbVar;
        this.zzb = zzgtbVar2;
        this.zzc = true;
    }

    public final void zza(boolean z) {
        this.zzc = true;
    }

    public final zzud zzb(zzup zzupVar) throws Exception {
        Exception exc;
        MediaCodec mediaCodecCreateByCodecName;
        zzut zzvqVar;
        int i;
        zzuv zzuvVar = zzupVar.zza;
        String str = zzuvVar.zza;
        zzud zzudVar = null;
        try {
            StringBuilder sb = new StringBuilder(str.length() + 12);
            sb.append("createCodec:");
            sb.append(str);
            Trace.beginSection(sb.toString());
            mediaCodecCreateByCodecName = MediaCodec.createByCodecName(str);
            try {
                if (this.zzc && Build.VERSION.SDK_INT >= 36) {
                    zzvqVar = new zzvq(mediaCodecCreateByCodecName);
                    i = 4;
                } else {
                    zzvqVar = new zzug(mediaCodecCreateByCodecName, (HandlerThread) this.zzb.zza());
                    i = 0;
                }
                zzud zzudVar2 = new zzud(mediaCodecCreateByCodecName, (HandlerThread) this.zza.zza(), zzvqVar, zzupVar.zzf, null);
                try {
                    Trace.endSection();
                    Surface surface = zzupVar.zzd;
                    if (surface == null && zzuvVar.zzh && Build.VERSION.SDK_INT >= 35) {
                        i |= 8;
                    }
                    zzudVar2.zzt(zzupVar.zzb, surface, null, i);
                    return zzudVar2;
                } catch (Exception e) {
                    exc = e;
                    zzudVar = zzudVar2;
                    if (zzudVar != null) {
                        zzudVar.zzl();
                        throw exc;
                    }
                    if (mediaCodecCreateByCodecName == null) {
                        throw exc;
                    }
                    mediaCodecCreateByCodecName.release();
                    throw exc;
                }
            } catch (Exception e2) {
                exc = e2;
            }
        } catch (Exception e3) {
            exc = e3;
            mediaCodecCreateByCodecName = null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzuq
    public final /* bridge */ /* synthetic */ zzus zzc(zzup zzupVar) throws IOException {
        throw null;
    }
}
