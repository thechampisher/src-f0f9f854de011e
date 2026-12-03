package com.google.android.gms.internal.ads;

import android.content.Context;
import android.media.MediaCodec;
import android.media.MediaCrypto;
import android.os.Build;
import android.os.Trace;
import android.view.Surface;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzuk implements zzuq {
    private final Context zza;

    @Deprecated
    public zzuk() {
        this.zza = null;
    }

    public zzuk(Context context, zzgtb zzgtbVar, zzgtb zzgtbVar2) {
        this.zza = context;
    }

    @Override // com.google.android.gms.internal.ads.zzuq
    public final zzus zzc(zzup zzupVar) throws Throwable {
        Context context;
        if (Build.VERSION.SDK_INT >= 31 || ((context = this.zza) != null && Build.VERSION.SDK_INT >= 28 && context.getPackageManager().hasSystemFeature("com.amazon.hardware.tv_screen"))) {
            int iZzf = zzas.zzf(zzupVar.zzc.zzo);
            zzef.zzb("DMCodecAdapterFactory", "Creating an asynchronous MediaCodec adapter for track type ".concat(zzfk.zzP(iZzf)));
            zzuc zzucVar = new zzuc(iZzf);
            zzucVar.zza(true);
            return zzucVar.zzb(zzupVar);
        }
        MediaCodec mediaCodec = null;
        try {
            zzuv zzuvVar = zzupVar.zza;
            String str = zzuvVar.zza;
            Trace.beginSection("createCodec:".concat(str));
            MediaCodec mediaCodecCreateByCodecName = MediaCodec.createByCodecName(str);
            Trace.endSection();
            try {
                Trace.beginSection("configureCodec");
                Surface surface = zzupVar.zzd;
                int i = 0;
                if (surface == null && zzuvVar.zzh && Build.VERSION.SDK_INT >= 35) {
                    i = 8;
                }
                mediaCodecCreateByCodecName.configure(zzupVar.zzb, surface, (MediaCrypto) null, i);
                Trace.endSection();
                Trace.beginSection("startCodec");
                mediaCodecCreateByCodecName.start();
                Trace.endSection();
                return new zzvp(mediaCodecCreateByCodecName, zzupVar.zzf, null);
            } catch (IOException | RuntimeException e) {
                e = e;
                mediaCodec = mediaCodecCreateByCodecName;
                if (mediaCodec != null) {
                    mediaCodec.release();
                }
                throw e;
            }
        } catch (IOException e2) {
            e = e2;
        } catch (RuntimeException e3) {
            e = e3;
        }
    }
}
