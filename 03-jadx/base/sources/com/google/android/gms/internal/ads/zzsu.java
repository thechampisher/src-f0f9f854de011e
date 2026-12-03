package com.google.android.gms.internal.ads;

import android.content.Context;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.os.Build;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzsu {
    private final Context zza;
    private Boolean zzb;

    public zzsu() {
        this(null);
    }

    public zzsu(Context context) {
        this.zza = context == null ? null : context.getApplicationContext();
    }

    public final zzqh zza(zzv zzvVar, zzd zzdVar) {
        int i;
        boolean zBooleanValue;
        zzvVar.getClass();
        zzdVar.getClass();
        if (Build.VERSION.SDK_INT < 29 || (i = zzvVar.zzH) == -1) {
            return zzqh.zza;
        }
        Context context = this.zza;
        Boolean bool = this.zzb;
        boolean z = false;
        if (bool != null) {
            zBooleanValue = bool.booleanValue();
        } else {
            if (context != null) {
                String parameters = zzcj.zza(context).getParameters("offloadVariableRateSupported");
                this.zzb = Boolean.valueOf(parameters != null && parameters.equals("offloadVariableRateSupported=1"));
            } else {
                this.zzb = false;
            }
            zBooleanValue = this.zzb.booleanValue();
        }
        String str = zzvVar.zzo;
        str.getClass();
        int iZzg = zzas.zzg(str, zzvVar.zzk);
        if (iZzg == 0 || Build.VERSION.SDK_INT < zzfk.zzC(iZzg)) {
            return zzqh.zza;
        }
        int iZzB = zzfk.zzB(zzvVar.zzG);
        if (iZzB == 0) {
            return zzqh.zza;
        }
        try {
            AudioFormat audioFormatBuild = new AudioFormat.Builder().setSampleRate(i).setChannelMask(iZzB).setEncoding(iZzg).build();
            if (Build.VERSION.SDK_INT < 31) {
                if (!AudioManager.isOffloadedPlaybackSupported(audioFormatBuild, zzdVar.zza())) {
                    return zzqh.zza;
                }
                zzqg zzqgVar = new zzqg();
                zzqgVar.zza(true);
                zzqgVar.zzc(zBooleanValue);
                return zzqgVar.zzd();
            }
            int playbackOffloadSupport = AudioManager.getPlaybackOffloadSupport(audioFormatBuild, zzdVar.zza());
            if (playbackOffloadSupport == 0) {
                return zzqh.zza;
            }
            zzqg zzqgVar2 = new zzqg();
            if (Build.VERSION.SDK_INT > 32 && playbackOffloadSupport == 2) {
                z = true;
            }
            zzqgVar2.zza(true);
            zzqgVar2.zzb(z);
            zzqgVar2.zzc(zBooleanValue);
            return zzqgVar2.zzd();
        } catch (IllegalArgumentException unused) {
            return zzqh.zza;
        }
    }
}
