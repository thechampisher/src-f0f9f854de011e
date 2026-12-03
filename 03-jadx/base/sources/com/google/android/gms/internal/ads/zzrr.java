package com.google.android.gms.internal.ads;

import android.media.AudioDeviceInfo;
import java.nio.ByteBuffer;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzrr {
    void zzA();

    void zzB();

    default void zzC() {
    }

    void zza(zzro zzroVar);

    default void zzb(zzpy zzpyVar) {
    }

    default void zzc(zzdo zzdoVar) {
    }

    boolean zzd(zzv zzvVar);

    int zze(zzv zzvVar);

    default zzqh zzf(zzv zzvVar) {
        throw null;
    }

    long zzg(boolean z);

    void zzh(zzv zzvVar, int i, int[] iArr) throws zzrm;

    void zzi();

    void zzj();

    boolean zzk(ByteBuffer byteBuffer, long j, int i) throws zzrq, zzrn;

    void zzl() throws zzrq;

    boolean zzm();

    boolean zzn();

    void zzo(zzav zzavVar);

    zzav zzp();

    void zzq(boolean z);

    void zzr(zzd zzdVar);

    void zzs(int i);

    void zzt(zze zzeVar);

    default void zzu(AudioDeviceInfo audioDeviceInfo) {
    }

    default void zzv(int i) {
    }

    long zzw();

    default void zzx(int i, int i2) {
    }

    void zzy(float f);

    void zzz();
}
