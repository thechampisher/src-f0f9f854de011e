package com.google.android.gms.internal.ads;

import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioDeviceInfo;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioProfile;
import android.media.AudioTrack;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import android.util.Pair;
import android.util.SparseArray;
import androidx.media3.container.OpusUtil;
import androidx.media3.exoplayer.drm.FrameworkMediaDrm$$ExternalSyntheticApiModelOutline0;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzqa {
    static final zzgvp zzb;
    private final SparseArray zzd = new SparseArray();
    private final int zze;
    public static final zzqa zza = new zzqa(zzgvm.zzj(zzpz.zza));
    private static final zzgvm zzc = zzgvm.zzl(2, 5, 6);

    static {
        zzgvo zzgvoVar = new zzgvo();
        zzgvoVar.zza(5, 6);
        zzgvoVar.zza(17, 6);
        zzgvoVar.zza(7, 6);
        zzgvoVar.zza(30, 10);
        zzgvoVar.zza(18, 6);
        zzgvoVar.zza(6, 8);
        zzgvoVar.zza(8, 8);
        zzgvoVar.zza(14, 8);
        zzb = zzgvoVar.zzc();
    }

    private zzqa(List list) {
        for (int i = 0; i < list.size(); i++) {
            zzpz zzpzVar = (zzpz) list.get(i);
            this.zzd.put(zzpzVar.zzb, zzpzVar);
        }
        int iMax = 0;
        for (int i2 = 0; i2 < this.zzd.size(); i2++) {
            iMax = Math.max(iMax, ((zzpz) this.zzd.valueAt(i2)).zzc);
        }
        this.zze = iMax;
    }

    static zzqa zza(Context context, zzd zzdVar, AudioDeviceInfo audioDeviceInfo) {
        return zzb(context, context.registerReceiver(null, new IntentFilter("android.media.action.HDMI_AUDIO_PLUG")), zzdVar, audioDeviceInfo);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0028  */
    static zzqa zzb(Context context, Intent intent, zzd zzdVar, AudioDeviceInfo audioDeviceInfo) {
        AudioManager audioManagerZza = zzcj.zza(context);
        if (audioDeviceInfo == null) {
            if (Build.VERSION.SDK_INT >= 33) {
                List audioDevicesForAttributes = audioManagerZza.getAudioDevicesForAttributes(zzdVar.zza());
                if (audioDevicesForAttributes.isEmpty()) {
                    audioDeviceInfo = null;
                } else {
                    audioDeviceInfo = (AudioDeviceInfo) audioDevicesForAttributes.get(0);
                }
            } else {
                audioDeviceInfo = null;
            }
        }
        if (Build.VERSION.SDK_INT >= 33 && (zzfk.zzM(context) || zzfk.zzN(context))) {
            List directProfilesForAttributes = audioManagerZza.getDirectProfilesForAttributes(zzdVar.zza());
            HashMap map = new HashMap();
            map.put(2, new HashSet(zzgzg.zzg(12)));
            for (int i = 0; i < directProfilesForAttributes.size(); i++) {
                AudioProfile audioProfileM9660m = FrameworkMediaDrm$$ExternalSyntheticApiModelOutline0.m9660m(directProfilesForAttributes.get(i));
                if (audioProfileM9660m.getEncapsulationType() != 1) {
                    int format = audioProfileM9660m.getFormat();
                    if (zzfk.zzA(format) || zzb.containsKey(Integer.valueOf(format))) {
                        Integer numValueOf = Integer.valueOf(format);
                        if (map.containsKey(numValueOf)) {
                            Set set = (Set) map.get(numValueOf);
                            set.getClass();
                            set.addAll(zzgzg.zzg(audioProfileM9660m.getChannelMasks()));
                        } else {
                            map.put(numValueOf, new HashSet(zzgzg.zzg(audioProfileM9660m.getChannelMasks())));
                        }
                    }
                }
            }
            int i2 = zzgvm.zzd;
            zzgvj zzgvjVar = new zzgvj();
            for (Map.Entry entry : map.entrySet()) {
                zzgvjVar.zzf(new zzpz(((Integer) entry.getKey()).intValue(), (Set) entry.getValue()));
            }
            return new zzqa(zzgvjVar.zzi());
        }
        AudioDeviceInfo[] devices = audioDeviceInfo == null ? audioManagerZza.getDevices(2) : new AudioDeviceInfo[]{audioDeviceInfo};
        zzgvv zzgvvVar = new zzgvv();
        zzgvvVar.zzg(8, 7);
        if (Build.VERSION.SDK_INT >= 31) {
            zzgvvVar.zzg(26, 27);
        }
        if (Build.VERSION.SDK_INT >= 33) {
            zzgvvVar.zzf((Object) 30);
        }
        zzgvw zzgvwVarZzi = zzgvvVar.zzi();
        for (AudioDeviceInfo audioDeviceInfo2 : devices) {
            if (zzgvwVarZzi.contains(Integer.valueOf(audioDeviceInfo2.getType()))) {
                return zza;
            }
        }
        zzgvv zzgvvVar2 = new zzgvv();
        zzgvvVar2.zzf((Object) 2);
        if (Build.VERSION.SDK_INT >= 29 && (zzfk.zzM(context) || zzfk.zzN(context))) {
            int i3 = zzgvm.zzd;
            zzgvj zzgvjVar2 = new zzgvj();
            zzgya it = zzb.keySet().iterator();
            while (it.hasNext()) {
                Integer num = (Integer) it.next();
                int iIntValue = num.intValue();
                if (Build.VERSION.SDK_INT >= zzfk.zzC(iIntValue) && AudioTrack.isDirectPlaybackSupported(new AudioFormat.Builder().setChannelMask(12).setEncoding(iIntValue).setSampleRate(OpusUtil.SAMPLE_RATE).build(), zzdVar.zza())) {
                    zzgvjVar2.zzf(num);
                }
            }
            zzgvjVar2.zzf((Object) 2);
            zzgvvVar2.zzh(zzgvjVar2.zzi());
            return new zzqa(zzf(zzgzg.zzf(zzgvvVar2.zzi()), 10));
        }
        ContentResolver contentResolver = context.getContentResolver();
        boolean z = Settings.Global.getInt(contentResolver, "use_external_surround_sound_flag", 0) == 1;
        if ((z || zze()) && Settings.Global.getInt(contentResolver, "external_surround_sound_enabled", 0) == 1) {
            zzgvvVar2.zzh(zzc);
        }
        if (intent == null || z || intent.getIntExtra("android.media.extra.AUDIO_PLUG_STATE", 0) != 1) {
            return new zzqa(zzf(zzgzg.zzf(zzgvvVar2.zzi()), 10));
        }
        int[] intArrayExtra = intent.getIntArrayExtra("android.media.extra.ENCODINGS");
        if (intArrayExtra != null) {
            zzgvvVar2.zzh(zzgzg.zzg(intArrayExtra));
        }
        return new zzqa(zzf(zzgzg.zzf(zzgvvVar2.zzi()), intent.getIntExtra("android.media.extra.MAX_CHANNEL_COUNT", 10)));
    }

    static Uri zzc() {
        if (zze()) {
            return Settings.Global.getUriFor("external_surround_sound_enabled");
        }
        return null;
    }

    private static boolean zze() {
        return Build.MANUFACTURER.equals("Amazon") || Build.MANUFACTURER.equals("Xiaomi");
    }

    private static zzgvm zzf(int[] iArr, int i) {
        int i2 = zzgvm.zzd;
        zzgvj zzgvjVar = new zzgvj();
        if (iArr == null) {
            iArr = new int[0];
        }
        for (int i3 : iArr) {
            zzgvjVar.zzf(new zzpz(i3, i));
        }
        return zzgvjVar.zzi();
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0047 A[RETURN] */
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof zzqa)) {
            return false;
        }
        zzqa zzqaVar = (zzqa) obj;
        SparseArray sparseArray = this.zzd;
        SparseArray sparseArray2 = zzqaVar.zzd;
        String str = zzfk.zza;
        if (Build.VERSION.SDK_INT < 31) {
            int size = sparseArray.size();
            if (size == sparseArray2.size()) {
                for (int i = 0; i < size; i++) {
                    if (Objects.equals(sparseArray.valueAt(i), sparseArray2.get(sparseArray.keyAt(i)))) {
                    }
                }
                if (this.zze == zzqaVar.zze) {
                    return true;
                }
            }
        } else if (sparseArray.contentEquals(sparseArray2)) {
            if (this.zze == zzqaVar.zze) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int iContentHashCode;
        String str = zzfk.zza;
        int i = Build.VERSION.SDK_INT;
        SparseArray sparseArray = this.zzd;
        if (i >= 31) {
            iContentHashCode = sparseArray.contentHashCode();
        } else {
            int iKeyAt = 17;
            for (int i2 = 0; i2 < sparseArray.size(); i2++) {
                iKeyAt = (((iKeyAt * 31) + sparseArray.keyAt(i2)) * 31) + Objects.hashCode(sparseArray.valueAt(i2));
            }
            iContentHashCode = iKeyAt;
        }
        return this.zze + (iContentHashCode * 31);
    }

    public final String toString() {
        String string = this.zzd.toString();
        int i = this.zze;
        StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 50 + string.length() + 1);
        sb.append("AudioCapabilities[maxChannelCount=");
        sb.append(i);
        sb.append(", audioProfiles=");
        sb.append(string);
        sb.append("]");
        return sb.toString();
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0031  */
    /* JADX WARN: Code duplicated, block: B:14:0x0039  */
    /* JADX WARN: Code duplicated, block: B:15:0x003b  */
    /* JADX WARN: Code duplicated, block: B:16:0x003d A[PHI: r1
      0x003d: PHI (r1v5 int) = (r1v4 int), (r1v9 int) binds: [B:11:0x002f, B:14:0x0039] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:18:0x0041  */
    /* JADX WARN: Code duplicated, block: B:52:0x009f  */
    public final Pair zzd(zzv zzvVar, zzd zzdVar) {
        String str = zzvVar.zzo;
        str.getClass();
        int iZzg = zzas.zzg(str, zzvVar.zzk);
        if (!zzb.containsKey(Integer.valueOf(iZzg))) {
            return null;
        }
        int i = 6;
        if (iZzg != 18) {
            if (iZzg != 8) {
                if (iZzg == 30 && !zzfk.zza(this.zzd, 30)) {
                    iZzg = 7;
                }
            } else if (zzfk.zza(this.zzd, 8)) {
                iZzg = 8;
                if (iZzg == 30) {
                    iZzg = 7;
                }
            } else {
                iZzg = 7;
            }
        } else if (zzfk.zza(this.zzd, 18)) {
            iZzg = 18;
            if (iZzg != 8) {
                if (iZzg == 30) {
                    iZzg = 7;
                }
            } else if (zzfk.zza(this.zzd, 8)) {
                iZzg = 8;
                if (iZzg == 30) {
                    iZzg = 7;
                }
            } else {
                iZzg = 7;
            }
        } else {
            iZzg = 6;
        }
        SparseArray sparseArray = this.zzd;
        if (!zzfk.zza(sparseArray, iZzg)) {
            return null;
        }
        zzpz zzpzVar = (zzpz) sparseArray.get(iZzg);
        zzpzVar.getClass();
        int iZzb = zzvVar.zzG;
        if (iZzb == -1 || iZzg == 18) {
            int i2 = zzvVar.zzH;
            if (i2 == -1) {
                i2 = OpusUtil.SAMPLE_RATE;
            }
            iZzb = zzpzVar.zzb(i2, zzdVar);
        } else if (!str.equals("audio/vnd.dts.uhd;profile=p2") || Build.VERSION.SDK_INT >= 33) {
            if (!zzpzVar.zza(iZzb)) {
                return null;
            }
        } else if (iZzb > 10) {
            return null;
        }
        if (Build.VERSION.SDK_INT > 28) {
            i = iZzb;
        } else if (iZzb == 7) {
            i = 8;
        } else if (iZzb != 3 && iZzb != 4 && iZzb != 5) {
            i = iZzb;
        }
        if (Build.VERSION.SDK_INT <= 26 && "fugu".equals(Build.DEVICE) && i == 1) {
            i = 2;
        }
        int iZzB = zzfk.zzB(i);
        if (iZzB != 0) {
            return Pair.create(Integer.valueOf(iZzg), Integer.valueOf(iZzB));
        }
        return null;
    }
}
