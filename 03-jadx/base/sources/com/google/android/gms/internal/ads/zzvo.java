package com.google.android.gms.internal.ads;

import android.content.Context;
import android.media.MediaCodecInfo;
import android.os.Build;
import android.util.Pair;
import androidx.media3.common.MimeTypes;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzvo {
    public static final /* synthetic */ int zza = 0;
    private static final HashMap zzb = new HashMap();

    public static zzuv zza() throws zzvg {
        List listZzb = zzb("audio/raw", false, false);
        if (listZzb.isEmpty()) {
            return null;
        }
        return (zzuv) listZzb.get(0);
    }

    public static synchronized List zzb(String str, boolean z, boolean z2) throws zzvg {
        zzvf zzvfVar = new zzvf(str, z, z2);
        HashMap map = zzb;
        List list = (List) map.get(zzvfVar);
        if (list != null) {
            return list;
        }
        ArrayList arrayListZzh = zzh(zzvfVar, new zzvj(z, z2, str.equals(MimeTypes.VIDEO_MV_HEVC)));
        if (z) {
            arrayListZzh.isEmpty();
        }
        if ("audio/raw".equals(str)) {
            if (Build.VERSION.SDK_INT < 26 && Build.DEVICE.equals("R9") && arrayListZzh.size() == 1 && ((zzuv) arrayListZzh.get(0)).zza.equals("OMX.MTK.AUDIO.DECODER.RAW")) {
                arrayListZzh.add(zzuv.zza("OMX.google.raw.decoder", "audio/raw", "audio/raw", null, false, true, false, false, false));
            }
            zzj(arrayListZzh, zzvk.zza);
        }
        if (Build.VERSION.SDK_INT < 32 && arrayListZzh.size() > 1 && "OMX.qti.audio.decoder.flac".equals(((zzuv) arrayListZzh.get(0)).zza)) {
            arrayListZzh.add((zzuv) arrayListZzh.remove(0));
        }
        zzgvm zzgvmVarZzq = zzgvm.zzq(arrayListZzh);
        map.put(zzvfVar, zzgvmVarZzq);
        return zzgvmVarZzq;
    }

    @RequiresNonNull({"#2.sampleMimeType"})
    public static List zzc(zzve zzveVar, zzv zzvVar, boolean z, boolean z2) throws zzvg {
        List listZza = zzveVar.zza(zzvVar.zzo, z, z2);
        List listZzd = zzd(zzveVar, zzvVar, z, z2);
        int i = zzgvm.zzd;
        zzgvj zzgvjVar = new zzgvj();
        zzgvjVar.zzh(listZza);
        zzgvjVar.zzh(listZzd);
        return zzgvjVar.zzi();
    }

    public static List zzd(zzve zzveVar, zzv zzvVar, boolean z, boolean z2) throws zzvg {
        String strZzg = zzg(zzvVar);
        return strZzg == null ? zzgvm.zzi() : zzveVar.zza(strZzg, z, z2);
    }

    public static List zze(final Context context, List list, final zzv zzvVar) {
        ArrayList arrayList = new ArrayList(list);
        zzj(arrayList, new zzvn() { // from class: com.google.android.gms.internal.ads.zzvm
            @Override // com.google.android.gms.internal.ads.zzvn
            public final /* synthetic */ int zza(Object obj) {
                int i = zzvo.zza;
                return ((zzuv) obj).zzd(context, zzvVar) ? 1 : 0;
            }
        });
        return arrayList;
    }

    public static MediaCodecInfo.CodecProfileLevel zzf(int i, int i2) {
        MediaCodecInfo.CodecProfileLevel codecProfileLevel = new MediaCodecInfo.CodecProfileLevel();
        codecProfileLevel.profile = i;
        codecProfileLevel.level = i2;
        return codecProfileLevel;
    }

    public static String zzg(zzv zzvVar) {
        Pair pairZze;
        String str = zzvVar.zzo;
        if ("audio/eac3-joc".equals(str)) {
            return "audio/eac3";
        }
        if ("video/dolby-vision".equals(str) && (pairZze = zzdp.zze(zzvVar)) != null) {
            int iIntValue = ((Integer) pairZze.first).intValue();
            if (iIntValue == 16 || iIntValue == 256) {
                return "video/hevc";
            }
            if (iIntValue == 512) {
                return "video/avc";
            }
            if (iIntValue == 1024) {
                return "video/av01";
            }
        }
        if (MimeTypes.VIDEO_MV_HEVC.equals(str)) {
            return "video/hevc";
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:104:0x019c A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:112:0x01f6  */
    /* JADX WARN: Code duplicated, block: B:132:0x01fc A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:39:0x00aa A[EDGE_INSN: B:39:0x00aa->B:56:0x00e7 BREAK  A[LOOP:1: B:17:0x0059->B:21:0x0067]] */
    /* JADX WARN: Code duplicated, block: B:68:0x0115  */
    /* JADX WARN: Code duplicated, block: B:69:0x0117 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:70:0x0119  */
    /* JADX WARN: Code duplicated, block: B:73:0x0123 A[Catch: Exception -> 0x01c4, TryCatch #3 {Exception -> 0x01c4, blocks: (B:58:0x00eb, B:65:0x0107, B:71:0x011b, B:73:0x0123, B:78:0x0135, B:80:0x0143, B:81:0x0148, B:83:0x0158, B:85:0x0160, B:74:0x0129), top: B:125:0x00eb }] */
    /* JADX WARN: Code duplicated, block: B:74:0x0129 A[Catch: Exception -> 0x01c4, TryCatch #3 {Exception -> 0x01c4, blocks: (B:58:0x00eb, B:65:0x0107, B:71:0x011b, B:73:0x0123, B:78:0x0135, B:80:0x0143, B:81:0x0148, B:83:0x0158, B:85:0x0160, B:74:0x0129), top: B:125:0x00eb }] */
    /* JADX WARN: Code duplicated, block: B:76:0x0130  */
    /* JADX WARN: Code duplicated, block: B:77:0x0133  */
    /* JADX WARN: Code duplicated, block: B:80:0x0143 A[Catch: Exception -> 0x01c4, TryCatch #3 {Exception -> 0x01c4, blocks: (B:58:0x00eb, B:65:0x0107, B:71:0x011b, B:73:0x0123, B:78:0x0135, B:80:0x0143, B:81:0x0148, B:83:0x0158, B:85:0x0160, B:74:0x0129), top: B:125:0x00eb }] */
    /* JADX WARN: Code duplicated, block: B:81:0x0148 A[Catch: Exception -> 0x01c4, TryCatch #3 {Exception -> 0x01c4, blocks: (B:58:0x00eb, B:65:0x0107, B:71:0x011b, B:73:0x0123, B:78:0x0135, B:80:0x0143, B:81:0x0148, B:83:0x0158, B:85:0x0160, B:74:0x0129), top: B:125:0x00eb }] */
    /* JADX WARN: Code duplicated, block: B:83:0x0158 A[Catch: Exception -> 0x01c4, TryCatch #3 {Exception -> 0x01c4, blocks: (B:58:0x00eb, B:65:0x0107, B:71:0x011b, B:73:0x0123, B:78:0x0135, B:80:0x0143, B:81:0x0148, B:83:0x0158, B:85:0x0160, B:74:0x0129), top: B:125:0x00eb }] */
    /* JADX WARN: Code duplicated, block: B:88:0x016b  */
    /* JADX WARN: Code duplicated, block: B:90:0x016f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:91:0x0171  */
    /* JADX WARN: Code duplicated, block: B:92:0x0173 A[DONT_INVERT, PHI: r3
      0x0173: PHI (r3v7 boolean) = (r3v6 boolean), (r3v8 boolean) binds: [B:89:0x016d, B:91:0x0171] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:93:0x0175 A[ADDED_TO_REGION] */
    private static ArrayList zzh(zzvf zzvfVar, zzvh zzvhVar) throws zzvg {
        String str;
        int i;
        int i2;
        String str2;
        String str3;
        String str4;
        boolean zZzd;
        boolean z;
        MediaCodecInfo.CodecCapabilities codecCapabilities;
        boolean zIsHardwareAccelerated;
        boolean zZzi;
        boolean z2;
        MediaCodecInfo.CodecCapabilities codecCapabilities2;
        String strZza;
        boolean zIsVendor;
        zzvf zzvfVar2 = zzvfVar;
        zzvh zzvhVar2 = zzvhVar;
        String str5 = "secure-playback";
        String str6 = "tunneled-playback";
        try {
            ArrayList arrayList = new ArrayList();
            String str7 = zzvfVar2.zza;
            int iZza = zzvhVar2.zza();
            boolean zZzc = zzvhVar2.zzc();
            int i3 = 0;
            while (i3 < iZza) {
                MediaCodecInfo mediaCodecInfoZzb = zzvhVar2.zzb(i3);
                if (Build.VERSION.SDK_INT < 29 || !mediaCodecInfoZzb.isAlias()) {
                    int i4 = iZza;
                    String name = mediaCodecInfoZzb.getName();
                    if (mediaCodecInfoZzb.isEncoder() || (!zZzc && name.endsWith(".secure"))) {
                        str = str6;
                        i = i3;
                        i2 = i4;
                    } else {
                        String[] supportedTypes = mediaCodecInfoZzb.getSupportedTypes();
                        int length = supportedTypes.length;
                        int i5 = 0;
                        while (true) {
                            if (i5 >= length) {
                                if (!str7.equals("video/dolby-vision")) {
                                    if (!str7.equals(MimeTypes.VIDEO_MV_HEVC)) {
                                        if (!str7.equals("audio/alac") || !"OMX.lge.alac.decoder".equals(name)) {
                                            if (!str7.equals("audio/flac") || !"OMX.lge.flac.decoder".equals(name)) {
                                                if (!str7.equals("audio/ac3") || !"OMX.lge.ac3.decoder".equals(name)) {
                                                    str2 = null;
                                                    break;
                                                }
                                                str2 = "audio/lg-ac3";
                                                break;
                                            }
                                            str2 = "audio/x-lg-flac";
                                            break;
                                        }
                                        str2 = "audio/x-lg-alac";
                                        break;
                                    }
                                    if (!"c2.qti.mvhevc.decoder".equals(name) && !"c2.qti.mvhevc.decoder.secure".equals(name)) {
                                        str2 = null;
                                        break;
                                    }
                                    str2 = "video/x-mvhevc";
                                    break;
                                }
                                if (!"OMX.MS.HEVCDV.Decoder".equals(name)) {
                                    if (!"OMX.RTK.video.decoder".equals(name) && !"OMX.realtek.video.decoder.tunneled".equals(name)) {
                                        str2 = null;
                                        break;
                                    }
                                    str2 = "video/dv_hevc";
                                    break;
                                }
                                str2 = "video/hevcdv";
                                break;
                            }
                            int i6 = i5;
                            str2 = supportedTypes[i6];
                            if (str2.equalsIgnoreCase(str7)) {
                                break;
                            }
                            i5 = i6 + 1;
                        }
                        if (str2 != null) {
                            try {
                                MediaCodecInfo.CodecCapabilities capabilitiesForType = mediaCodecInfoZzb.getCapabilitiesForType(str2);
                                boolean zZzd2 = zzvhVar2.zzd(str6, str2, capabilitiesForType);
                                boolean zZze = zzvhVar2.zze(str6, str2, capabilitiesForType);
                                str = str6;
                                if (zzvfVar2.zzc) {
                                    if (zZzd2) {
                                        zZzd = zzvhVar2.zzd(str5, str2, capabilitiesForType);
                                        boolean zZze2 = zzvhVar2.zze(str5, str2, capabilitiesForType);
                                        z = zzvfVar2.zzb;
                                        if (z) {
                                            if (z) {
                                                if (zZzd) {
                                                    zZzd = true;
                                                }
                                            }
                                            str5 = str5;
                                            if (Build.VERSION.SDK_INT >= 29) {
                                                zIsHardwareAccelerated = mediaCodecInfoZzb.isHardwareAccelerated();
                                                codecCapabilities = capabilitiesForType;
                                            } else {
                                                codecCapabilities = capabilitiesForType;
                                                if (zzi(mediaCodecInfoZzb, str7)) {
                                                    zIsHardwareAccelerated = false;
                                                } else {
                                                    zIsHardwareAccelerated = true;
                                                }
                                            }
                                            zZzi = zzi(mediaCodecInfoZzb, str7);
                                            z2 = zIsHardwareAccelerated;
                                            codecCapabilities2 = codecCapabilities;
                                            if (Build.VERSION.SDK_INT >= 29) {
                                                zIsVendor = mediaCodecInfoZzb.isVendor();
                                            } else {
                                                strZza = zzgrs.zza(mediaCodecInfoZzb.getName());
                                                if (strZza.startsWith("omx.google.")) {
                                                    zIsVendor = false;
                                                } else {
                                                    zIsVendor = false;
                                                }
                                            }
                                            if (!zZzc) {
                                                if (z != zZzd) {
                                                    zZzd = true;
                                                    if (zZzc) {
                                                    }
                                                    boolean z3 = zIsVendor;
                                                    i = i3;
                                                    i2 = i4;
                                                    str3 = str2;
                                                    str4 = name;
                                                    if (!zZzc) {
                                                        continue;
                                                    }
                                                }
                                                i2 = i4;
                                                boolean z4 = zIsVendor;
                                                i = i3;
                                                str3 = str2;
                                                str4 = name;
                                                arrayList.add(zzuv.zza(name, str7, str3, codecCapabilities2, z2, zZzi, z4, false, false));
                                            } else {
                                                if (zZzc) {
                                                }
                                                boolean z5 = zIsVendor;
                                                i = i3;
                                                i2 = i4;
                                                str3 = str2;
                                                str4 = name;
                                                if (!zZzc) {
                                                    continue;
                                                }
                                            }
                                            StringBuilder sb = new StringBuilder(String.valueOf(str4).length() + 24 + str3.length() + 1);
                                            sb.append("Failed to query codec ");
                                            sb.append(str4);
                                            sb.append(" (");
                                            sb.append(str3);
                                            sb.append(")");
                                            zzef.zze("MediaCodecUtil", sb.toString());
                                            throw e;
                                        }
                                        if (z) {
                                            if (zZzd) {
                                                zZzd = true;
                                            }
                                        }
                                        str5 = str5;
                                        if (Build.VERSION.SDK_INT >= 29) {
                                            zIsHardwareAccelerated = mediaCodecInfoZzb.isHardwareAccelerated();
                                            codecCapabilities = capabilitiesForType;
                                        } else {
                                            codecCapabilities = capabilitiesForType;
                                            if (zzi(mediaCodecInfoZzb, str7)) {
                                                zIsHardwareAccelerated = true;
                                            } else {
                                                zIsHardwareAccelerated = false;
                                            }
                                        }
                                        zZzi = zzi(mediaCodecInfoZzb, str7);
                                        z2 = zIsHardwareAccelerated;
                                        codecCapabilities2 = codecCapabilities;
                                        if (Build.VERSION.SDK_INT >= 29) {
                                            zIsVendor = mediaCodecInfoZzb.isVendor();
                                        } else {
                                            strZza = zzgrs.zza(mediaCodecInfoZzb.getName());
                                            if (strZza.startsWith("omx.google.")) {
                                                zIsVendor = false;
                                            } else {
                                                zIsVendor = false;
                                            }
                                        }
                                        if (!zZzc) {
                                            if (zZzc) {
                                            }
                                            boolean z6 = zIsVendor;
                                            i = i3;
                                            i2 = i4;
                                            str3 = str2;
                                            str4 = name;
                                            if (!zZzc) {
                                                continue;
                                            }
                                        } else {
                                            if (z != zZzd) {
                                                zZzd = true;
                                                if (zZzc) {
                                                }
                                                boolean z7 = zIsVendor;
                                                i = i3;
                                                i2 = i4;
                                                str3 = str2;
                                                str4 = name;
                                                if (!zZzc) {
                                                    continue;
                                                }
                                            }
                                            i2 = i4;
                                            boolean z8 = zIsVendor;
                                            i = i3;
                                            str3 = str2;
                                            str4 = name;
                                            arrayList.add(zzuv.zza(name, str7, str3, codecCapabilities2, z2, zZzi, z8, false, false));
                                        }
                                        StringBuilder sb2 = new StringBuilder(String.valueOf(str4).length() + 24 + str3.length() + 1);
                                        sb2.append("Failed to query codec ");
                                        sb2.append(str4);
                                        sb2.append(" (");
                                        sb2.append(str3);
                                        sb2.append(")");
                                        zzef.zze("MediaCodecUtil", sb2.toString());
                                        throw e;
                                    }
                                } else if (!zZze) {
                                    zZzd = zzvhVar2.zzd(str5, str2, capabilitiesForType);
                                    boolean zZze3 = zzvhVar2.zze(str5, str2, capabilitiesForType);
                                    z = zzvfVar2.zzb;
                                    if (z || !zZze3) {
                                        if (z) {
                                            if (zZzd) {
                                                zZzd = true;
                                            }
                                        }
                                        str5 = str5;
                                        if (Build.VERSION.SDK_INT >= 29) {
                                            zIsHardwareAccelerated = mediaCodecInfoZzb.isHardwareAccelerated();
                                            codecCapabilities = capabilitiesForType;
                                        } else {
                                            codecCapabilities = capabilitiesForType;
                                            if (zzi(mediaCodecInfoZzb, str7)) {
                                                zIsHardwareAccelerated = true;
                                            } else {
                                                zIsHardwareAccelerated = false;
                                            }
                                        }
                                        zZzi = zzi(mediaCodecInfoZzb, str7);
                                        z2 = zIsHardwareAccelerated;
                                        codecCapabilities2 = codecCapabilities;
                                        if (Build.VERSION.SDK_INT >= 29) {
                                            zIsVendor = mediaCodecInfoZzb.isVendor();
                                        } else {
                                            strZza = zzgrs.zza(mediaCodecInfoZzb.getName());
                                            if (strZza.startsWith("omx.google.") || strZza.startsWith("c2.android.") || strZza.startsWith("c2.google.")) {
                                                zIsVendor = false;
                                            } else {
                                                zIsVendor = true;
                                            }
                                        }
                                        if (!zZzc) {
                                            if (z != zZzd) {
                                                zZzd = true;
                                                if (zZzc) {
                                                }
                                                boolean z9 = zIsVendor;
                                                i = i3;
                                                i2 = i4;
                                                str3 = str2;
                                                str4 = name;
                                                if (!zZzc) {
                                                    continue;
                                                }
                                            }
                                            i2 = i4;
                                            boolean z10 = zIsVendor;
                                            i = i3;
                                            str3 = str2;
                                            str4 = name;
                                            arrayList.add(zzuv.zza(name, str7, str3, codecCapabilities2, z2, zZzi, z10, false, false));
                                        } else if (!zZzc || z) {
                                            boolean z11 = zIsVendor;
                                            i = i3;
                                            i2 = i4;
                                            str3 = str2;
                                            str4 = name;
                                            if (!zZzc && zZzd) {
                                                StringBuilder sb3 = new StringBuilder(String.valueOf(str4).length() + 7);
                                                sb3.append(str4);
                                                sb3.append(".secure");
                                                arrayList.add(zzuv.zza(sb3.toString(), str7, str3, codecCapabilities2, z2, zZzi, z11, false, true));
                                                return arrayList;
                                            }
                                        } else {
                                            i2 = i4;
                                            boolean z12 = zIsVendor;
                                            i = i3;
                                            str3 = str2;
                                            try {
                                                str4 = name;
                                                try {
                                                    arrayList.add(zzuv.zza(name, str7, str3, codecCapabilities2, z2, zZzi, z12, false, false));
                                                } catch (Exception e) {
                                                    e = e;
                                                }
                                            } catch (Exception e2) {
                                                e = e2;
                                                str4 = name;
                                                StringBuilder sb4 = new StringBuilder(String.valueOf(str4).length() + 24 + str3.length() + 1);
                                                sb4.append("Failed to query codec ");
                                                sb4.append(str4);
                                                sb4.append(" (");
                                                sb4.append(str3);
                                                sb4.append(")");
                                                zzef.zze("MediaCodecUtil", sb4.toString());
                                                throw e;
                                            }
                                        }
                                        StringBuilder sb5 = new StringBuilder(String.valueOf(str4).length() + 24 + str3.length() + 1);
                                        sb5.append("Failed to query codec ");
                                        sb5.append(str4);
                                        sb5.append(" (");
                                        sb5.append(str3);
                                        sb5.append(")");
                                        zzef.zze("MediaCodecUtil", sb5.toString());
                                        throw e;
                                    }
                                }
                            } catch (Exception e3) {
                                e = e3;
                                str3 = str2;
                            }
                        } else {
                            str = str6;
                        }
                        i = i3;
                        i2 = i4;
                    }
                } else {
                    str5 = str5;
                    str = str6;
                    i2 = iZza;
                    i = i3;
                }
                i3 = i + 1;
                zzvfVar2 = zzvfVar;
                iZza = i2;
                str5 = str5;
                str6 = str;
                zzvhVar2 = zzvhVar;
            }
            return arrayList;
        } catch (Exception e4) {
            throw new zzvg(e4, null);
        }
    }

    private static boolean zzi(MediaCodecInfo mediaCodecInfo, String str) {
        if (Build.VERSION.SDK_INT >= 29) {
            return mediaCodecInfo.isSoftwareOnly();
        }
        if (zzas.zza(str)) {
            return true;
        }
        String strZza = zzgrs.zza(mediaCodecInfo.getName());
        if (strZza.startsWith("arc.")) {
            return false;
        }
        if (strZza.startsWith("omx.google.") || strZza.startsWith("omx.ffmpeg.") || ((strZza.startsWith("omx.sec.") && strZza.contains(".sw.")) || strZza.equals("omx.qcom.video.decoder.hevcswvdec") || strZza.startsWith("c2.android.") || strZza.startsWith("c2.google."))) {
            return true;
        }
        return (strZza.startsWith("omx.") || strZza.startsWith("c2.")) ? false : true;
    }

    private static void zzj(List list, final zzvn zzvnVar) {
        Collections.sort(list, new Comparator() { // from class: com.google.android.gms.internal.ads.zzvl
            @Override // java.util.Comparator
            public final /* synthetic */ int compare(Object obj, Object obj2) {
                int i = zzvo.zza;
                zzvn zzvnVar2 = zzvnVar;
                return zzvnVar2.zza(obj2) - zzvnVar2.zza(obj);
            }
        });
    }
}
