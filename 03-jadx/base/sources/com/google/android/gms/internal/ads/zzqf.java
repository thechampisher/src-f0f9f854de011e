package com.google.android.gms.internal.ads;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.media.AudioDeviceInfo;
import android.net.Uri;
import android.os.Handler;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzqf {
    private final Context zza;
    private final zzqe zzb;
    private final Handler zzc;
    private final zzqb zzd;
    private final BroadcastReceiver zze;
    private final zzqc zzf;
    private zzqa zzg;
    private AudioDeviceInfo zzh;
    private zzd zzi;
    private boolean zzj;

    /* JADX WARN: Multi-variable type inference failed */
    public zzqf(Context context, zzqe zzqeVar, zzd zzdVar, AudioDeviceInfo audioDeviceInfo) {
        Context applicationContext = context.getApplicationContext();
        this.zza = applicationContext;
        this.zzb = zzqeVar;
        this.zzi = zzdVar;
        this.zzh = audioDeviceInfo;
        Handler handler = new Handler(zzfk.zze(), null);
        this.zzc = handler;
        this.zzd = new zzqb(this, 0 == true ? 1 : 0);
        this.zze = new zzqd(this, null);
        Uri uriZzc = zzqa.zzc();
        this.zzf = uriZzc != null ? new zzqc(this, handler, applicationContext.getContentResolver(), uriZzc) : null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzk, reason: merged with bridge method [inline-methods] */
    public final void zzf(zzqa zzqaVar) {
        if (!this.zzj || zzqaVar.equals(this.zzg)) {
            return;
        }
        this.zzg = zzqaVar;
        this.zzb.zza(zzqaVar);
    }

    public final void zza(zzqa zzqaVar) {
        zzf(zzqaVar);
    }

    public final void zzb(zzd zzdVar) {
        if (Objects.equals(zzdVar, this.zzi)) {
            return;
        }
        this.zzi = zzdVar;
        zzf(zzqa.zza(this.zza, zzdVar, this.zzh));
    }

    public final void zzc(AudioDeviceInfo audioDeviceInfo) {
        if (Objects.equals(audioDeviceInfo, this.zzh)) {
            return;
        }
        this.zzh = audioDeviceInfo;
        zzf(zzqa.zza(this.zza, this.zzi, audioDeviceInfo));
    }

    public final void zze() {
        if (this.zzj) {
            this.zzg = null;
            Context context = this.zza;
            zzcj.zza(context).unregisterAudioDeviceCallback(this.zzd);
            context.unregisterReceiver(this.zze);
            zzqc zzqcVar = this.zzf;
            if (zzqcVar != null) {
                zzqcVar.zzb();
            }
            this.zzj = false;
        }
    }

    final /* synthetic */ Context zzg() {
        return this.zza;
    }

    final /* synthetic */ AudioDeviceInfo zzh() {
        return this.zzh;
    }

    final /* synthetic */ void zzi(AudioDeviceInfo audioDeviceInfo) {
        this.zzh = null;
    }

    final /* synthetic */ zzd zzj() {
        return this.zzi;
    }

    public final zzqa zzd() {
        if (this.zzj) {
            zzqa zzqaVar = this.zzg;
            zzqaVar.getClass();
            return zzqaVar;
        }
        this.zzj = true;
        zzqc zzqcVar = this.zzf;
        if (zzqcVar != null) {
            zzqcVar.zza();
        }
        Context context = this.zza;
        zzqb zzqbVar = this.zzd;
        Handler handler = this.zzc;
        zzcj.zza(context).registerAudioDeviceCallback(zzqbVar, handler);
        zzqa zzqaVarZzb = zzqa.zzb(context, context.registerReceiver(this.zze, new IntentFilter("android.media.action.HDMI_AUDIO_PLUG"), null, handler), this.zzi, this.zzh);
        this.zzg = zzqaVarZzb;
        return zzqaVarZzb;
    }
}
