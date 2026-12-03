package com.google.android.gms.internal.ads;

import android.media.AudioDeviceCallback;
import android.media.AudioDeviceInfo;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzqb extends AudioDeviceCallback {
    final /* synthetic */ zzqf zza;

    /* synthetic */ zzqb(zzqf zzqfVar, byte[] bArr) {
        Objects.requireNonNull(zzqfVar);
        this.zza = zzqfVar;
    }

    @Override // android.media.AudioDeviceCallback
    public final void onAudioDevicesAdded(AudioDeviceInfo[] audioDeviceInfoArr) {
        zzqf zzqfVar = this.zza;
        zzqfVar.zzf(zzqa.zza(zzqfVar.zzg(), zzqfVar.zzj(), zzqfVar.zzh()));
    }

    @Override // android.media.AudioDeviceCallback
    public final void onAudioDevicesRemoved(AudioDeviceInfo[] audioDeviceInfoArr) {
        String str = zzfk.zza;
        for (AudioDeviceInfo audioDeviceInfo : audioDeviceInfoArr) {
            zzqf zzqfVar = this.zza;
            if (Objects.equals(audioDeviceInfo, zzqfVar.zzh())) {
                zzqfVar.zzi(null);
                break;
            }
        }
        zzqf zzqfVar2 = this.zza;
        zzqfVar2.zzf(zzqa.zza(zzqfVar2.zzg(), zzqfVar2.zzj(), zzqfVar2.zzh()));
    }
}
