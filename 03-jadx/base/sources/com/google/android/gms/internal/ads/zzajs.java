package com.google.android.gms.internal.ads;

import android.util.SparseArray;
import androidx.collection.SieveCacheKt;
import androidx.media3.extractor.ts.TsExtractor;
import com.google.android.gms.dynamite.descriptors.com.google.android.gms.measurement.dynamite.ModuleDescriptor;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.io.IOException;
import java.math.RoundingMode;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzajs implements zzaff {
    public static final /* synthetic */ int zza = 0;
    private static final byte[] zzb;
    private static final byte[] zzc;
    private static final byte[] zzd;
    private static final byte[] zze;
    private static final UUID zzf;
    private static final Map zzg;
    private long zzA;
    private long zzB;
    private boolean zzC;
    private boolean zzD;
    private zzajr zzE;
    private boolean zzF;
    private int zzG;
    private long zzH;
    private final SparseArray zzI;
    private boolean zzJ;
    private long zzK;
    private int zzL;
    private long zzM;
    private long zzN;
    private int zzO;
    private boolean zzP;
    private long zzQ;
    private long zzR;
    private long zzS;
    private boolean zzT;
    private int zzU;
    private long zzV;
    private long zzW;
    private int zzX;
    private int zzY;
    private int[] zzZ;
    private int zzaa;
    private int zzab;
    private int zzac;
    private int zzad;
    private boolean zzae;
    private long zzaf;
    private int zzag;
    private int zzah;
    private int zzai;
    private boolean zzaj;
    private boolean zzak;
    private boolean zzal;
    private int zzam;
    private byte zzan;
    private boolean zzao;
    private zzafi zzap;
    private final zzajl zzaq;
    private final zzaju zzh;
    private final SparseArray zzi;
    private final boolean zzj;
    private final boolean zzk;
    private final zzamt zzl;
    private final zzes zzm;
    private final zzes zzn;
    private final zzes zzo;
    private final zzes zzp;
    private final zzes zzq;
    private final zzes zzr;
    private final zzes zzs;
    private final zzes zzt;
    private final zzes zzu;
    private final zzes zzv;
    private ByteBuffer zzw;
    private long zzx;
    private long zzy;
    private long zzz;

    static {
        int i = zzajo.zza;
        zzb = new byte[]{49, 10, 48, 48, 58, 48, 48, 58, 48, 48, 44, 48, 48, 48, 32, 45, 45, 62, 32, 48, 48, 58, 48, 48, 58, 48, 48, 44, 48, 48, 48, 10};
        String str = zzfk.zza;
        zzc = "Format: Start, End, ReadOrder, Layer, Style, Name, MarginL, MarginR, MarginV, Effect, Text".getBytes(StandardCharsets.UTF_8);
        zzd = new byte[]{68, 105, 97, 108, 111, 103, 117, 101, 58, 32, 48, 58, 48, 48, 58, 48, 48, 58, 48, 48, 44, 48, 58, 48, 48, 58, 48, 48, 58, 48, 48, 44};
        zze = new byte[]{87, 69, 66, 86, 84, 84, 10, 10, 48, 48, 58, 48, 48, 58, 48, 48, 46, 48, 48, 48, 32, 45, 45, 62, 32, 48, 48, 58, 48, 48, 58, 48, 48, 46, 48, 48, 48, 10};
        zzf = new UUID(72057594037932032L, -9223371306706625679L);
        HashMap map = new HashMap();
        map.put("htc_video_rotA-000", 0);
        map.put("htc_video_rotA-090", 90);
        map.put("htc_video_rotA-180", 180);
        map.put("htc_video_rotA-270", 270);
        zzg = Collections.unmodifiableMap(map);
    }

    @Deprecated
    public zzajs() {
        this(new zzajl(), 2, zzamt.zza);
    }

    private static int[] zzA(int[] iArr, int i) {
        if (iArr == null) {
            return new int[i];
        }
        int length = iArr.length;
        return length >= i ? iArr : new int[Math.max(length + length, i)];
    }

    private final void zzB() {
        if (!this.zzD) {
            return;
        }
        int i = 0;
        while (true) {
            SparseArray sparseArray = this.zzi;
            if (i >= sparseArray.size()) {
                zzafi zzafiVar = this.zzap;
                zzafiVar.getClass();
                zzafiVar.zzv();
                this.zzD = false;
                return;
            }
            if (((zzajr) sparseArray.valueAt(i)).zzV) {
                return;
            } else {
                i++;
            }
        }
    }

    @EnsuresNonNull({"currentTrack"})
    private final void zzq(int i) throws zzat {
        if (this.zzE != null) {
            return;
        }
        StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 32);
        sb.append("Element ");
        sb.append(i);
        sb.append(" must be in a TrackEntry");
        throw zzat.zzb(sb.toString(), null);
    }

    private final void zzr(int i) throws zzat {
        if (this.zzJ) {
            return;
        }
        StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 26);
        sb.append("Element ");
        sb.append(i);
        sb.append(" must be in a Cues");
        throw zzat.zzb(sb.toString(), null);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:38:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:41:0x00bf A[LOOP:0: B:36:0x00ad->B:41:0x00bf, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:55:0x00bb A[SYNTHETIC] */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0092, code lost:
    
        if (r2.equals("S_TEXT/SSA") != false) goto L34;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0099, code lost:
    
        if (r2.equals("S_TEXT/ASS") != false) goto L34;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x009b, code lost:
    
        r2 = zzx(r11, "%01d:%02d:%02d:%02d", 10000);
        r3 = 21;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @org.checkerframework.checker.nullness.qual.RequiresNonNull({"#1.output"})
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private final void zzs(com.google.android.gms.internal.ads.zzajr r18, long r19, int r21, int r22, int r23) {
        /*
            Method dump skipped, instruction units count: 282
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.internal.ads.zzajs.zzs(com.google.android.gms.internal.ads.zzajr, long, int, int, int):void");
    }

    private final void zzt(zzafg zzafgVar, int i) throws IOException {
        zzes zzesVar = this.zzo;
        if (zzesVar.zze() >= i) {
            return;
        }
        if (zzesVar.zzj() < i) {
            int iZzj = zzesVar.zzj();
            zzesVar.zzc(Math.max(iZzj + iZzj, i));
        }
        zzafgVar.zzc(zzesVar.zzi(), zzesVar.zze(), i - zzesVar.zze());
        zzesVar.zzf(i);
    }

    @RequiresNonNull({"#2.output"})
    private final int zzu(zzafg zzafgVar, zzajr zzajrVar, int i, boolean z) throws IOException {
        int i2;
        String str = zzajrVar.zzc;
        if ("S_TEXT/UTF8".equals(str)) {
            zzw(zzafgVar, zzb, i);
            int i3 = this.zzah;
            zzv();
            return i3;
        }
        if ("S_TEXT/ASS".equals(str) || "S_TEXT/SSA".equals(str)) {
            zzw(zzafgVar, zzd, i);
            int i4 = this.zzah;
            zzv();
            return i4;
        }
        if ("S_TEXT/WEBVTT".equals(str)) {
            zzw(zzafgVar, zze, i);
            int i5 = this.zzah;
            zzv();
            return i5;
        }
        if (zzajrVar.zzV) {
            zzajrVar.zzZ.getClass();
            int i6 = zzafe.zza;
            zzes zzesVar = new zzes(i);
            if (zzafgVar.zzh(zzesVar.zzi(), 0, i, true)) {
                zzafgVar.zzl();
                if (zzafe.zza(zzesVar.zzr()) == 1 && zzesVar.zzd() >= 10) {
                    byte[] bArr = new byte[10];
                    zzesVar.zzm(bArr, 0, 10);
                    zzesVar.zzh(0);
                    int iZzc = zzafe.zzc(bArr);
                    if (zzesVar.zzd() >= iZzc + 4) {
                        zzesVar.zzk(iZzc);
                        if (zzafe.zza(zzesVar.zzB()) == 2) {
                            zzt zztVarZza = zzajrVar.zzZ.zza();
                            zztVarZza.zzn("audio/vnd.dts.hd");
                            zzajrVar.zzZ = zztVarZza.zzN();
                        }
                    }
                }
            }
            zzajrVar.zzY.zzz(zzajrVar.zzZ);
            zzajrVar.zzV = false;
            zzB();
        }
        zzags zzagsVar = zzajrVar.zzY;
        if (!this.zzaj) {
            if (zzajrVar.zzh) {
                this.zzac &= -1073741825;
                if (!this.zzak) {
                    zzes zzesVar2 = this.zzo;
                    zzafgVar.zzc(zzesVar2.zzi(), 0, 1);
                    this.zzag++;
                    if ((zzesVar2.zzi()[0] & 128) == 128) {
                        throw zzat.zzb("Extension bit is set in signal byte", null);
                    }
                    this.zzan = zzesVar2.zzi()[0];
                    this.zzak = true;
                }
                byte b = this.zzan;
                if ((b & 1) == 1) {
                    int i7 = b & 2;
                    this.zzac |= 1073741824;
                    if (!this.zzao) {
                        zzes zzesVar3 = this.zzt;
                        zzafgVar.zzc(zzesVar3.zzi(), 0, 8);
                        this.zzag += 8;
                        this.zzao = true;
                        zzes zzesVar4 = this.zzo;
                        zzesVar4.zzi()[0] = (byte) ((i7 != 2 ? 0 : 128) | 8);
                        zzesVar4.zzh(0);
                        zzagsVar.zzd(zzesVar4, 1, 1);
                        this.zzah++;
                        zzesVar3.zzh(0);
                        zzagsVar.zzd(zzesVar3, 8, 1);
                        this.zzah += 8;
                    }
                    if (i7 == 2) {
                        if (!this.zzal) {
                            zzes zzesVar5 = this.zzo;
                            zzafgVar.zzc(zzesVar5.zzi(), 0, 1);
                            this.zzag++;
                            zzesVar5.zzh(0);
                            this.zzam = zzesVar5.zzs();
                            this.zzal = true;
                        }
                        int i8 = this.zzam * 4;
                        zzes zzesVar6 = this.zzo;
                        zzesVar6.zza(i8);
                        zzafgVar.zzc(zzesVar6.zzi(), 0, i8);
                        this.zzag += i8;
                        int i9 = (this.zzam >> 1) + 1;
                        int i10 = (i9 * 6) + 2;
                        ByteBuffer byteBuffer = this.zzw;
                        if (byteBuffer == null || byteBuffer.capacity() < i10) {
                            this.zzw = ByteBuffer.allocate(i10);
                        }
                        this.zzw.position(0);
                        this.zzw.putShort((short) i9);
                        int i11 = 0;
                        int i12 = 0;
                        while (true) {
                            i2 = this.zzam;
                            if (i11 >= i2) {
                                break;
                            }
                            int iZzH = zzesVar6.zzH();
                            int i13 = iZzH - i12;
                            if (i11 % 2 == 0) {
                                this.zzw.putShort((short) i13);
                            } else {
                                this.zzw.putInt(i13);
                            }
                            i11++;
                            i12 = iZzH;
                        }
                        int i14 = (i - this.zzag) - i12;
                        if ((i2 & 1) == 1) {
                            this.zzw.putInt(i14);
                        } else {
                            this.zzw.putShort((short) i14);
                            this.zzw.putInt(0);
                        }
                        zzes zzesVar7 = this.zzu;
                        zzesVar7.zzb(this.zzw.array(), i10);
                        zzagsVar.zzd(zzesVar7, i10, 1);
                        this.zzah += i10;
                    }
                }
            } else {
                byte[] bArr2 = zzajrVar.zzi;
                if (bArr2 != null) {
                    this.zzr.zzb(bArr2, bArr2.length);
                }
            }
            if (!"A_OPUS".equals(zzajrVar.zzc) ? zzajrVar.zzg > 0 : z) {
                this.zzac |= 268435456;
                this.zzv.zza(0);
                int iZze = (this.zzr.zze() + i) - this.zzag;
                zzes zzesVar8 = this.zzo;
                zzesVar8.zza(4);
                zzesVar8.zzi()[0] = (byte) ((iZze >> 24) & 255);
                zzesVar8.zzi()[1] = (byte) ((iZze >> 16) & 255);
                zzesVar8.zzi()[2] = (byte) ((iZze >> 8) & 255);
                zzesVar8.zzi()[3] = (byte) (iZze & 255);
                zzagsVar.zzd(zzesVar8, 4, 2);
                this.zzah += 4;
            }
            this.zzaj = true;
        }
        zzes zzesVar9 = this.zzr;
        int iZze2 = i + zzesVar9.zze();
        String str2 = zzajrVar.zzc;
        if (!"V_MPEG4/ISO/AVC".equals(str2) && !"V_MPEGH/ISO/HEVC".equals(str2)) {
            if (zzajrVar.zzU != null) {
                zzgsj.zzi(zzesVar9.zze() == 0);
                zzajrVar.zzU.zzb(zzafgVar);
            }
            while (true) {
                int i15 = this.zzag;
                if (i15 >= iZze2) {
                    break;
                }
                int iZzy = zzy(zzafgVar, zzagsVar, iZze2 - i15);
                this.zzag += iZzy;
                this.zzah += iZzy;
            }
        } else {
            zzes zzesVar10 = this.zzn;
            byte[] bArrZzi = zzesVar10.zzi();
            bArrZzi[0] = 0;
            bArrZzi[1] = 0;
            bArrZzi[2] = 0;
            int i16 = zzajrVar.zzaa;
            int i17 = 4 - i16;
            while (this.zzag < iZze2) {
                int i18 = this.zzai;
                if (i18 == 0) {
                    int iMin = Math.min(i16, zzesVar9.zzd());
                    zzafgVar.zzc(bArrZzi, i17 + iMin, i16 - iMin);
                    if (iMin > 0) {
                        zzesVar9.zzm(bArrZzi, i17, iMin);
                    }
                    this.zzag += i16;
                    zzesVar10.zzh(0);
                    this.zzai = zzesVar10.zzH();
                    zzes zzesVar11 = this.zzm;
                    zzesVar11.zzh(0);
                    zzagsVar.zzc(zzesVar11, 4);
                    this.zzah += 4;
                } else {
                    int iZzy2 = zzy(zzafgVar, zzagsVar, i18);
                    this.zzag += iZzy2;
                    this.zzah += iZzy2;
                    this.zzai -= iZzy2;
                }
            }
        }
        if ("A_VORBIS".equals(zzajrVar.zzc)) {
            zzes zzesVar12 = this.zzp;
            zzesVar12.zzh(0);
            zzagsVar.zzc(zzesVar12, 4);
            this.zzah += 4;
        }
        int i19 = this.zzah;
        zzv();
        return i19;
    }

    private final void zzv() {
        this.zzag = 0;
        this.zzah = 0;
        this.zzai = 0;
        this.zzaj = false;
        this.zzak = false;
        this.zzal = false;
        this.zzam = 0;
        this.zzan = (byte) 0;
        this.zzao = false;
        this.zzr.zza(0);
    }

    private final void zzw(zzafg zzafgVar, byte[] bArr, int i) throws IOException {
        int length = bArr.length;
        int i2 = length + i;
        zzes zzesVar = this.zzs;
        if (zzesVar.zzj() < i2) {
            byte[] bArrCopyOf = Arrays.copyOf(bArr, i2 + i);
            zzesVar.zzb(bArrCopyOf, bArrCopyOf.length);
        } else {
            System.arraycopy(bArr, 0, zzesVar.zzi(), 0, length);
        }
        zzafgVar.zzc(zzesVar.zzi(), length, i);
        zzesVar.zzh(0);
        zzesVar.zzf(i2);
    }

    private static byte[] zzx(long j, String str, long j2) {
        zzgsj.zza(j != -9223372036854775807L);
        Locale locale = Locale.US;
        int i = (int) (j / 3600000000L);
        Integer numValueOf = Integer.valueOf(i);
        long j3 = j - (((long) i) * 3600000000L);
        int i2 = (int) (j3 / 60000000);
        Integer numValueOf2 = Integer.valueOf(i2);
        long j4 = j3 - (((long) i2) * 60000000);
        int i3 = (int) (j4 / 1000000);
        String str2 = String.format(locale, str, numValueOf, numValueOf2, Integer.valueOf(i3), Integer.valueOf((int) ((j4 - (((long) i3) * 1000000)) / j2)));
        String str3 = zzfk.zza;
        return str2.getBytes(StandardCharsets.UTF_8);
    }

    private final int zzy(zzafg zzafgVar, zzags zzagsVar, int i) throws IOException {
        zzes zzesVar = this.zzr;
        int iZzd = zzesVar.zzd();
        if (iZzd <= 0) {
            return zzagsVar.zza(zzafgVar, i, false);
        }
        int iMin = Math.min(i, iZzd);
        zzagsVar.zzc(zzesVar, iMin);
        return iMin;
    }

    private final long zzz(long j) throws zzat {
        long j2 = this.zzz;
        if (j2 != -9223372036854775807L) {
            return zzfk.zzt(j, j2, 1000L, RoundingMode.DOWN);
        }
        throw zzat.zzb("Can't scale timecode prior to timecodeScale being set.", null);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        return new zzajt().zza(zzafgVar);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        if (this.zzk) {
            zzafiVar = new zzamw(zzafiVar, this.zzl);
        }
        this.zzap = zzafiVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        int i = 0;
        this.zzT = false;
        while (!this.zzT) {
            boolean zZzc = this.zzaq.zzc(zzafgVar);
            if (zZzc) {
                long jZzn = zzafgVar.zzn();
                if (this.zzP) {
                    this.zzR = jZzn;
                    zzaggVar.zza = this.zzQ;
                    this.zzP = false;
                    return 1;
                }
                if (this.zzF) {
                    long j = this.zzR;
                    if (j != -1) {
                        zzaggVar.zza = j;
                        this.zzR = -1L;
                        return 1;
                    }
                }
            }
            if (!zZzc) {
                while (true) {
                    SparseArray sparseArray = this.zzi;
                    if (i >= sparseArray.size()) {
                        return -1;
                    }
                    zzajr zzajrVar = (zzajr) sparseArray.valueAt(i);
                    zzajrVar.zzb();
                    zzagt zzagtVar = zzajrVar.zzU;
                    if (zzagtVar != null) {
                        zzagtVar.zzd(zzajrVar.zzY, zzajrVar.zzj);
                    }
                    i++;
                }
            }
        }
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        this.zzS = -9223372036854775807L;
        int i = 0;
        this.zzU = 0;
        this.zzaq.zzb();
        this.zzh.zza();
        zzv();
        this.zzJ = false;
        this.zzK = -9223372036854775807L;
        this.zzL = -1;
        this.zzM = -1L;
        this.zzN = -1L;
        if (!this.zzF) {
            this.zzI.clear();
        }
        while (true) {
            SparseArray sparseArray = this.zzi;
            if (i >= sparseArray.size()) {
                return;
            }
            zzagt zzagtVar = ((zzajr) sparseArray.valueAt(i)).zzU;
            if (zzagtVar != null) {
                zzagtVar.zza();
            }
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }

    zzajs(zzajl zzajlVar, int i, zzamt zzamtVar) {
        this.zzy = -1L;
        this.zzz = -9223372036854775807L;
        this.zzA = -9223372036854775807L;
        this.zzB = -9223372036854775807L;
        this.zzK = -9223372036854775807L;
        this.zzL = -1;
        this.zzM = -1L;
        this.zzN = -1L;
        this.zzO = -1;
        this.zzQ = -1L;
        this.zzR = -1L;
        this.zzS = -9223372036854775807L;
        this.zzaq = zzajlVar;
        zzajlVar.zza(new zzajn(this, null));
        this.zzl = zzamtVar;
        this.zzI = new SparseArray();
        this.zzj = 1 == ((i & 1) ^ 1);
        this.zzk = (i & 2) == 0;
        this.zzh = new zzaju();
        this.zzi = new SparseArray();
        this.zzo = new zzes(4);
        this.zzp = new zzes(ByteBuffer.allocate(4).putInt(-1).array());
        this.zzq = new zzes(4);
        this.zzm = new zzes(zzgo.zza);
        this.zzn = new zzes(4);
        this.zzr = new zzes();
        this.zzs = new zzes();
        this.zzt = new zzes(8);
        this.zzu = new zzes();
        this.zzv = new zzes();
        this.zzZ = new int[1];
        this.zzD = true;
    }

    protected final void zzh(int i, long j, long j2) throws zzat {
        zzafi zzafiVar = this.zzap;
        zzafiVar.getClass();
        if (i == 160) {
            this.zzae = false;
            this.zzaf = 0L;
            return;
        }
        if (i == 174) {
            zzajr zzajrVar = new zzajr();
            this.zzE = zzajrVar;
            zzajrVar.zza = this.zzC;
            return;
        }
        if (i == 183) {
            if (this.zzF) {
                return;
            }
            zzr(i);
            this.zzL = -1;
            this.zzM = -1L;
            this.zzN = -1L;
            return;
        }
        if (i == 187) {
            if (this.zzF) {
                return;
            }
            zzr(i);
            this.zzK = -9223372036854775807L;
            return;
        }
        if (i == 19899) {
            this.zzG = -1;
            this.zzH = -1L;
            return;
        }
        if (i == 20533) {
            zzq(i);
            this.zzE.zzh = true;
            return;
        }
        if (i == 21968) {
            zzq(i);
            this.zzE.zzy = true;
            return;
        }
        if (i == 408125543) {
            long j3 = this.zzy;
            if (j3 != -1 && j3 != j) {
                throw zzat.zzb("Multiple Segment elements not supported", null);
            }
            this.zzy = j;
            this.zzx = j2;
            return;
        }
        if (i == 475249515) {
            if (this.zzF) {
                return;
            }
            this.zzJ = true;
        } else if (i == 524531317 && !this.zzF) {
            if (this.zzj && this.zzQ != -1) {
                this.zzP = true;
            } else {
                zzafiVar.zzw(new zzagi(this.zzB, 0L));
                this.zzF = true;
            }
        }
    }

    protected final void zzl(int i, String str) throws zzat {
        if (i == 134) {
            zzq(i);
            this.zzE.zzc = str;
            return;
        }
        if (i != 17026) {
            if (i == 21358) {
                zzq(i);
                this.zzE.zzb = str;
                return;
            } else {
                if (i != 2274716) {
                    return;
                }
                zzq(i);
                this.zzE.zze(str);
                return;
            }
        }
        if ("webm".equals(str) || "matroska".equals(str)) {
            this.zzC = Objects.equals(str, "webm");
            return;
        }
        StringBuilder sb = new StringBuilder(str.length() + 22);
        sb.append("DocType ");
        sb.append(str);
        sb.append(" not supported");
        throw zzat.zzb(sb.toString(), null);
    }

    /* JADX WARN: Code duplicated, block: B:111:0x02b1  */
    /* JADX WARN: Code duplicated, block: B:113:0x02b5  */
    /* JADX WARN: Code duplicated, block: B:115:0x02c0  */
    /* JADX WARN: Code duplicated, block: B:116:0x02c2  */
    /* JADX WARN: Code duplicated, block: B:118:0x02c7  */
    /* JADX WARN: Code duplicated, block: B:119:0x02ca  */
    protected final void zzm(int i, int i2, zzafg zzafgVar) throws IOException {
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        long j;
        int i9;
        int i10;
        int i11;
        int i12;
        int i13 = i;
        zzafg zzafgVar2 = zzafgVar;
        int i14 = 2;
        int i15 = 0;
        if (i13 != 161 && i13 != 163) {
            if (i13 == 165) {
                if (this.zzU != 2) {
                    return;
                }
                zzajr zzajrVar = (zzajr) this.zzi.get(this.zzaa);
                if (this.zzad != 4 || !"V_VP9".equals(zzajrVar.zzc)) {
                    zzafgVar2.zzf(i2);
                    return;
                }
                zzes zzesVar = this.zzv;
                zzesVar.zza(i2);
                zzafgVar2.zzc(zzesVar.zzi(), 0, i2);
                return;
            }
            if (i13 == 16877) {
                zzq(i);
                zzajr zzajrVar2 = this.zzE;
                if (zzajrVar2.zzc() != 1685485123 && zzajrVar2.zzc() != 1685480259) {
                    zzafgVar2.zzf(i2);
                    return;
                } else {
                    zzajrVar2.zzO = new byte[i2];
                    zzafgVar2.zzc(zzajrVar2.zzO, 0, i2);
                    return;
                }
            }
            if (i13 == 16981) {
                zzq(i);
                zzajr zzajrVar3 = this.zzE;
                zzajrVar3.zzi = new byte[i2];
                zzafgVar2.zzc(zzajrVar3.zzi, 0, i2);
                return;
            }
            if (i13 == 18402) {
                byte[] bArr = new byte[i2];
                zzafgVar2.zzc(bArr, 0, i2);
                zzq(i);
                this.zzE.zzj = new zzagr(1, bArr, 0, 0);
                return;
            }
            if (i13 == 21419) {
                zzes zzesVar2 = this.zzq;
                Arrays.fill(zzesVar2.zzi(), (byte) 0);
                zzafgVar2.zzc(zzesVar2.zzi(), 4 - i2, i2);
                zzesVar2.zzh(0);
                this.zzG = (int) zzesVar2.zzz();
                return;
            }
            if (i13 == 25506) {
                zzq(i);
                zzajr zzajrVar4 = this.zzE;
                zzajrVar4.zzk = new byte[i2];
                zzafgVar2.zzc(zzajrVar4.zzk, 0, i2);
                return;
            }
            if (i13 != 30322) {
                StringBuilder sb = new StringBuilder(String.valueOf(i13).length() + 15);
                sb.append("Unexpected id: ");
                sb.append(i13);
                throw zzat.zzb(sb.toString(), null);
            }
            zzq(i);
            zzajr zzajrVar5 = this.zzE;
            zzajrVar5.zzw = new byte[i2];
            zzafgVar2.zzc(zzajrVar5.zzw, 0, i2);
            return;
        }
        int i16 = 8;
        if (this.zzU == 0) {
            zzaju zzajuVar = this.zzh;
            this.zzaa = (int) zzajuVar.zzb(zzafgVar2, false, true, 8);
            this.zzab = zzajuVar.zzc();
            this.zzW = -9223372036854775807L;
            this.zzU = 1;
            this.zzo.zza(0);
        }
        zzajr zzajrVar6 = (zzajr) this.zzi.get(this.zzaa);
        if (zzajrVar6 == null) {
            zzafgVar2.zzf(i2 - this.zzab);
            this.zzU = 0;
            return;
        }
        zzajrVar6.zzb();
        if (this.zzU == 1) {
            zzt(zzafgVar2, 3);
            zzes zzesVar3 = this.zzo;
            int i17 = (zzesVar3.zzi()[2] & 6) >> 1;
            if (i17 == 0) {
                this.zzY = 1;
                int[] iArrZzA = zzA(this.zzZ, 1);
                this.zzZ = iArrZzA;
                iArrZzA[0] = (i2 - this.zzab) - 3;
            } else {
                zzt(zzafgVar2, 4);
                int i18 = (zzesVar3.zzi()[3] & 255) + 1;
                this.zzY = i18;
                int[] iArrZzA2 = zzA(this.zzZ, i18);
                this.zzZ = iArrZzA2;
                if (i17 == 2) {
                    int i19 = (i2 - this.zzab) - 4;
                    int i20 = this.zzY;
                    Arrays.fill(iArrZzA2, 0, i20, i19 / i20);
                } else {
                    if (i17 == 1) {
                        int i21 = 0;
                        int i22 = 0;
                        int i23 = 4;
                        while (true) {
                            i9 = this.zzY - 1;
                            if (i21 >= i9) {
                                break;
                            }
                            this.zzZ[i21] = 0;
                            while (true) {
                                i10 = i23 + 1;
                                zzt(zzafgVar2, i10);
                                int i24 = zzesVar3.zzi()[i23] & 255;
                                int[] iArr = this.zzZ;
                                i11 = iArr[i21] + i24;
                                iArr[i21] = i11;
                                if (i24 != 255) {
                                    break;
                                } else {
                                    i23 = i10;
                                }
                            }
                            i22 += i11;
                            i21++;
                            i23 = i10;
                        }
                        this.zzZ[i9] = ((i2 - this.zzab) - i23) - i22;
                    } else {
                        if (i17 != 3) {
                            throw zzat.zzb("Unexpected lacing value: 2", null);
                        }
                        int i25 = 0;
                        int i26 = 0;
                        int i27 = 4;
                        while (true) {
                            int i28 = this.zzY - 1;
                            if (i25 >= i28) {
                                i4 = i14;
                                i5 = i15;
                                this.zzZ[i28] = ((i2 - this.zzab) - i27) - i26;
                                break;
                            }
                            this.zzZ[i25] = i15;
                            int i29 = i27 + 1;
                            zzt(zzafgVar2, i29);
                            if (zzesVar3.zzi()[i27] == 0) {
                                throw zzat.zzb("No valid varint length mask found", null);
                            }
                            int i30 = i15;
                            while (true) {
                                if (i15 >= i16) {
                                    i6 = i14;
                                    i7 = i16;
                                    i8 = i26;
                                    j = 0;
                                    break;
                                }
                                i7 = i16;
                                int i31 = 1 << (7 - i15);
                                if ((zzesVar3.zzi()[i27] & i31) != 0) {
                                    i29 += i15;
                                    zzt(zzafgVar2, i29);
                                    int i32 = i27 + 1;
                                    int i33 = zzesVar3.zzi()[i27] & 255 & (~i31);
                                    int i34 = i14;
                                    j = i33;
                                    while (true) {
                                        int i35 = i32;
                                        if (i35 >= i29) {
                                            break;
                                        }
                                        i32 = i35 + 1;
                                        j = (j << i7) | ((long) (zzesVar3.zzi()[i35] & 255));
                                        i26 = i26;
                                        i34 = i34;
                                    }
                                    i6 = i34;
                                    i8 = i26;
                                    if (i25 <= 0) {
                                        break;
                                    }
                                    j -= (1 << ((i15 * 7) + 6)) - 1;
                                    break;
                                }
                                i15++;
                                zzafgVar2 = zzafgVar;
                                i16 = i7;
                            }
                            i27 = i29;
                            if (j < SieveCacheKt.NodeMetaAndPreviousMask || j > SieveCacheKt.NodeLinkMask) {
                                throw zzat.zzb("EBML lacing sample size out of range.", null);
                            }
                            int[] iArr2 = this.zzZ;
                            int i36 = (int) j;
                            if (i25 != 0) {
                                i36 += iArr2[i25 - 1];
                            }
                            iArr2[i25] = i36;
                            i26 = i8 + i36;
                            i25++;
                            zzafgVar2 = zzafgVar;
                            i15 = i30;
                            i16 = i7;
                            i14 = i6;
                        }
                    }
                    this.zzV = this.zzS + zzz((zzesVar3.zzi()[i5] << 8) | (zzesVar3.zzi()[1] & 255));
                    if (zzajrVar6.zze != 1) {
                        i12 = 1;
                    } else if (i13 == 163) {
                        if ((zzesVar3.zzi()[i4] & 128) == 128) {
                            i12 = 1;
                        } else {
                            i12 = i5;
                        }
                        i13 = WebRequestError.ERROR_HTTPS_ONLY;
                    } else {
                        i12 = i5;
                    }
                    this.zzac = i12;
                    this.zzU = i4;
                    this.zzX = i5;
                    i3 = WebRequestError.ERROR_HTTPS_ONLY;
                }
            }
            i4 = 2;
            i5 = 0;
            this.zzV = this.zzS + zzz((zzesVar3.zzi()[i5] << 8) | (zzesVar3.zzi()[1] & 255));
            if (zzajrVar6.zze != 1) {
                i12 = 1;
            } else if (i13 == 163) {
                if ((zzesVar3.zzi()[i4] & 128) == 128) {
                    i12 = 1;
                } else {
                    i12 = i5;
                }
                i13 = WebRequestError.ERROR_HTTPS_ONLY;
            } else {
                i12 = i5;
            }
            this.zzac = i12;
            this.zzU = i4;
            this.zzX = i5;
            i3 = WebRequestError.ERROR_HTTPS_ONLY;
        } else {
            i3 = 163;
        }
        if (i13 == i3) {
            while (true) {
                int i37 = this.zzX;
                if (i37 >= this.zzY) {
                    this.zzU = 0;
                    return;
                }
                int iZzu = zzu(zzafgVar, zzajrVar6, this.zzZ[i37], false);
                zzajr zzajrVar7 = zzajrVar6;
                zzs(zzajrVar7, this.zzV + ((long) ((this.zzX * zzajrVar6.zzf) / 1000)), this.zzac, iZzu, 0);
                this.zzX++;
                zzajrVar6 = zzajrVar7;
            }
        } else {
            while (true) {
                int i38 = this.zzX;
                if (i38 >= this.zzY) {
                    return;
                }
                int[] iArr3 = this.zzZ;
                iArr3[i38] = zzu(zzafgVar, zzajrVar6, iArr3[i38], true);
                this.zzX++;
            }
        }
    }

    public zzajs(zzamt zzamtVar, int i) {
        this(new zzajl(), 0, zzamtVar);
    }

    protected final void zzk(int i, double d) throws zzat {
        if (i == 181) {
            zzq(i);
            this.zzE.zzR = (int) d;
            return;
        }
        if (i == 17545) {
            this.zzA = (long) d;
            return;
        }
        switch (i) {
            case 21969:
                zzq(i);
                this.zzE.zzE = (float) d;
                break;
            case 21970:
                zzq(i);
                this.zzE.zzF = (float) d;
                break;
            case 21971:
                zzq(i);
                this.zzE.zzG = (float) d;
                break;
            case 21972:
                zzq(i);
                this.zzE.zzH = (float) d;
                break;
            case 21973:
                zzq(i);
                this.zzE.zzI = (float) d;
                break;
            case 21974:
                zzq(i);
                this.zzE.zzJ = (float) d;
                break;
            case 21975:
                zzq(i);
                this.zzE.zzK = (float) d;
                break;
            case 21976:
                zzq(i);
                this.zzE.zzL = (float) d;
                break;
            case 21977:
                zzq(i);
                this.zzE.zzM = (float) d;
                break;
            case 21978:
                zzq(i);
                this.zzE.zzN = (float) d;
                break;
            default:
                switch (i) {
                    case 30323:
                        zzq(i);
                        this.zzE.zzt = (float) d;
                        break;
                    case 30324:
                        zzq(i);
                        this.zzE.zzu = (float) d;
                        break;
                    case 30325:
                        zzq(i);
                        this.zzE.zzv = (float) d;
                        break;
                }
                break;
        }
    }

    protected final void zzj(int i, long j) throws zzat {
        boolean z;
        if (i == 240) {
            if (this.zzF) {
                return;
            }
            zzr(i);
            if (this.zzN == -1) {
                this.zzN = j;
                return;
            }
            return;
        }
        if (i == 241) {
            if (this.zzF) {
                return;
            }
            zzr(i);
            if (this.zzM == -1) {
                this.zzM = j;
                return;
            }
            return;
        }
        if (i == 20529) {
            if (j == 0) {
                return;
            }
            StringBuilder sb = new StringBuilder(String.valueOf(j).length() + 35);
            sb.append("ContentEncodingOrder ");
            sb.append(j);
            sb.append(" not supported");
            throw zzat.zzb(sb.toString(), null);
        }
        if (i == 20530) {
            if (j == 1) {
                return;
            }
            StringBuilder sb2 = new StringBuilder(String.valueOf(j).length() + 35);
            sb2.append("ContentEncodingScope ");
            sb2.append(j);
            sb2.append(" not supported");
            throw zzat.zzb(sb2.toString(), null);
        }
        switch (i) {
            case WebRequestError.ERROR_PORT_BLOCKED /* 131 */:
                int i2 = (int) j;
                if (i2 == 1) {
                    zzq(i);
                    this.zzE.zze = 2;
                    return;
                }
                if (i2 == 2) {
                    zzq(i);
                    this.zzE.zze = 1;
                    return;
                } else if (i2 == 17) {
                    zzq(i);
                    this.zzE.zze = 3;
                    return;
                } else if (i2 != 33) {
                    zzq(i);
                    this.zzE.zze = -1;
                    return;
                } else {
                    zzq(i);
                    this.zzE.zze = 5;
                    return;
                }
            case TsExtractor.TS_STREAM_TYPE_DTS_HD /* 136 */:
                z = j == 1;
                zzq(i);
                this.zzE.zzX = z;
                return;
            case ModuleDescriptor.MODULE_VERSION /* 155 */:
                this.zzW = zzz(j);
                return;
            case 159:
                zzq(i);
                this.zzE.zzP = (int) j;
                return;
            case 176:
                zzq(i);
                this.zzE.zzm = (int) j;
                return;
            case WebRequestError.ERROR_BAD_HSTS_CERT /* 179 */:
                if (this.zzF) {
                    return;
                }
                zzr(i);
                this.zzK = zzz(j);
                return;
            case 186:
                zzq(i);
                this.zzE.zzn = (int) j;
                return;
            case 215:
                zzq(i);
                this.zzE.zzd = (int) j;
                return;
            case 231:
                this.zzS = zzz(j);
                return;
            case 238:
                this.zzad = (int) j;
                return;
            case 247:
                if (this.zzF) {
                    return;
                }
                zzr(i);
                this.zzL = (int) j;
                return;
            case 251:
                this.zzae = true;
                return;
            case 16871:
                zzq(i);
                this.zzE.zzd((int) j);
                return;
            case 16980:
                if (j == 3) {
                    return;
                }
                StringBuilder sb3 = new StringBuilder(String.valueOf(j).length() + 30);
                sb3.append("ContentCompAlgo ");
                sb3.append(j);
                sb3.append(" not supported");
                throw zzat.zzb(sb3.toString(), null);
            case 17029:
                if (j < 1 || j > 2) {
                    StringBuilder sb4 = new StringBuilder(String.valueOf(j).length() + 33);
                    sb4.append("DocTypeReadVersion ");
                    sb4.append(j);
                    sb4.append(" not supported");
                    throw zzat.zzb(sb4.toString(), null);
                }
                return;
            case 17143:
                if (j == 1) {
                    return;
                }
                StringBuilder sb5 = new StringBuilder(String.valueOf(j).length() + 30);
                sb5.append("EBMLReadVersion ");
                sb5.append(j);
                sb5.append(" not supported");
                throw zzat.zzb(sb5.toString(), null);
            case 18401:
                if (j == 5) {
                    return;
                }
                StringBuilder sb6 = new StringBuilder(String.valueOf(j).length() + 29);
                sb6.append("ContentEncAlgo ");
                sb6.append(j);
                sb6.append(" not supported");
                throw zzat.zzb(sb6.toString(), null);
            case 18408:
                if (j == 1) {
                    return;
                }
                StringBuilder sb7 = new StringBuilder(String.valueOf(j).length() + 36);
                sb7.append("AESSettingsCipherMode ");
                sb7.append(j);
                sb7.append(" not supported");
                throw zzat.zzb(sb7.toString(), null);
            case 21420:
                this.zzH = j + this.zzy;
                return;
            case 21432:
                int i3 = (int) j;
                zzq(i);
                if (i3 == 0) {
                    this.zzE.zzx = 0;
                    return;
                }
                if (i3 == 1) {
                    this.zzE.zzx = 2;
                    return;
                } else if (i3 == 3) {
                    this.zzE.zzx = 1;
                    return;
                } else {
                    if (i3 != 15) {
                        return;
                    }
                    this.zzE.zzx = 3;
                    return;
                }
            case 21680:
                zzq(i);
                this.zzE.zzp = (int) j;
                return;
            case 21682:
                zzq(i);
                this.zzE.zzr = (int) j;
                return;
            case 21690:
                zzq(i);
                this.zzE.zzq = (int) j;
                return;
            case 21930:
                z = j == 1;
                zzq(i);
                this.zzE.zzW = z;
                return;
            case 21938:
                zzq(i);
                zzajr zzajrVar = this.zzE;
                zzajrVar.zzy = true;
                zzajrVar.zzo = (int) j;
                return;
            case 21998:
                zzq(i);
                this.zzE.zzg = (int) j;
                return;
            case 22186:
                zzq(i);
                this.zzE.zzS = j;
                return;
            case 22203:
                zzq(i);
                this.zzE.zzT = j;
                return;
            case 25188:
                zzq(i);
                this.zzE.zzQ = (int) j;
                return;
            case 30114:
                this.zzaf = j;
                return;
            case 30321:
                int i4 = (int) j;
                zzq(i);
                if (i4 == 0) {
                    this.zzE.zzs = 0;
                    return;
                }
                if (i4 == 1) {
                    this.zzE.zzs = 1;
                    return;
                } else if (i4 == 2) {
                    this.zzE.zzs = 2;
                    return;
                } else {
                    if (i4 != 3) {
                        return;
                    }
                    this.zzE.zzs = 3;
                    return;
                }
            case 2352003:
                zzq(i);
                this.zzE.zzf = (int) j;
                return;
            case 2807729:
                this.zzz = j;
                return;
            default:
                switch (i) {
                    case 21945:
                        int i5 = (int) j;
                        zzq(i);
                        if (i5 == 1) {
                            this.zzE.zzB = 2;
                            return;
                        } else {
                            if (i5 != 2) {
                                return;
                            }
                            this.zzE.zzB = 1;
                            return;
                        }
                    case 21946:
                        zzq(i);
                        int iZzc = zzi.zzc((int) j);
                        if (iZzc != -1) {
                            this.zzE.zzA = iZzc;
                            return;
                        }
                        return;
                    case 21947:
                        zzq(i);
                        this.zzE.zzy = true;
                        int iZzb = zzi.zzb((int) j);
                        if (iZzb != -1) {
                            this.zzE.zzz = iZzb;
                            return;
                        }
                        return;
                    case 21948:
                        zzq(i);
                        this.zzE.zzC = (int) j;
                        return;
                    case 21949:
                        zzq(i);
                        this.zzE.zzD = (int) j;
                        return;
                    default:
                        return;
                }
        }
    }

    /* JADX WARN: Code duplicated, block: B:284:0x048e  */
    /* JADX WARN: Code duplicated, block: B:72:0x017d  */
    /* JADX WARN: Code duplicated, block: B:74:0x018e  */
    /* JADX WARN: Code duplicated, block: B:75:0x019b  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    protected final void zzi(int i) throws zzat {
        int i2;
        int i3;
        SparseArray sparseArray;
        List list;
        int i4;
        long jZza;
        long jZzb;
        long jZzb2;
        long jZza2;
        zzap zzapVar;
        zzaii zzaiiVar;
        zzap zzapVarZzg;
        this.zzap.getClass();
        long j = 0;
        int i5 = 2;
        int i6 = 0;
        if (i == 160) {
            if (this.zzU == 2) {
                zzajr zzajrVar = (zzajr) this.zzi.get(this.zzaa);
                zzajrVar.zzb();
                if (this.zzaf > 0 && "A_OPUS".equals(zzajrVar.zzc)) {
                    zzes zzesVar = this.zzv;
                    byte[] bArrArray = ByteBuffer.allocate(8).order(ByteOrder.LITTLE_ENDIAN).putLong(this.zzaf).array();
                    zzesVar.zzb(bArrArray, bArrArray.length);
                }
                int i7 = 0;
                for (int i8 = 0; i8 < this.zzY; i8++) {
                    i7 += this.zzZ[i8];
                }
                int i9 = 0;
                while (i9 < this.zzY) {
                    long j2 = this.zzV + ((long) ((zzajrVar.zzf * i9) / 1000));
                    int i10 = this.zzac;
                    if (i9 == 0) {
                        if (!this.zzae) {
                            i10 |= 1;
                        }
                        i2 = 0;
                    } else {
                        i2 = i9;
                    }
                    int i11 = this.zzZ[i2];
                    int i12 = i7 - i11;
                    zzs(zzajrVar, j2, i10, i11, i12);
                    i9 = i2 + 1;
                    i7 = i12;
                }
                this.zzU = 0;
                return;
            }
            return;
        }
        if (i == 174) {
            zzajr zzajrVar2 = this.zzE;
            zzajrVar2.getClass();
            String str = zzajrVar2.zzc;
            if (str == null) {
                throw zzat.zzb("CodecId is missing in TrackEntry element", null);
            }
            switch (str.hashCode()) {
                case -2095576542:
                    if (str.equals("V_MPEG4/ISO/AP")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -2095575984:
                    if (str.equals("V_MPEG4/ISO/SP")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -1985379776:
                    if (str.equals("A_MS/ACM")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -1784763192:
                    if (str.equals("A_TRUEHD")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -1730367663:
                    if (str.equals("A_VORBIS")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -1482641358:
                    if (str.equals("A_MPEG/L2")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -1482641357:
                    if (str.equals("A_MPEG/L3")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -1373388978:
                    if (str.equals("V_MS/VFW/FOURCC")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -933872740:
                    if (str.equals("S_DVBSUB")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -538363189:
                    if (str.equals("V_MPEG4/ISO/ASP")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -538363109:
                    if (str.equals("V_MPEG4/ISO/AVC")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -425012669:
                    if (str.equals("S_VOBSUB")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case -356037306:
                    if (str.equals("A_DTS/LOSSLESS")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 62923557:
                    if (str.equals("A_AAC")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 62923603:
                    if (str.equals("A_AC3")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 62927045:
                    if (str.equals("A_DTS")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 82318131:
                    if (str.equals("V_AV1")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 82338133:
                    if (str.equals("V_VP8")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 82338134:
                    if (str.equals("V_VP9")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 99146302:
                    if (str.equals("S_HDMV/PGS")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 444813526:
                    if (str.equals("V_THEORA")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 542569478:
                    if (str.equals("A_DTS/EXPRESS")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 635596514:
                    if (str.equals("A_PCM/FLOAT/IEEE")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 725948237:
                    if (str.equals("A_PCM/INT/BIG")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 725957860:
                    if (str.equals("A_PCM/INT/LIT")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 738597099:
                    if (str.equals("S_TEXT/ASS")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 738614379:
                    if (str.equals("S_TEXT/SSA")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 855502857:
                    if (str.equals("V_MPEGH/ISO/HEVC")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 1045209816:
                    if (str.equals("S_TEXT/WEBVTT")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 1422270023:
                    if (str.equals("S_TEXT/UTF8")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 1809237540:
                    if (str.equals("V_MPEG2")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 1950749482:
                    if (str.equals("A_EAC3")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 1950789798:
                    if (str.equals("A_FLAC")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
                case 1951062397:
                    if (str.equals("A_OPUS")) {
                        zzajrVar2.zza(zzajrVar2.zzd);
                        zzajrVar2.zzY = this.zzap.zzu(zzajrVar2.zzd, zzajrVar2.zze);
                        this.zzi.put(zzajrVar2.zzd, zzajrVar2);
                    }
                    break;
            }
            this.zzE = null;
            return;
        }
        long j3 = -9223372036854775807L;
        if (i == 183) {
            if (this.zzF) {
                return;
            }
            zzr(i);
            if (this.zzK == -9223372036854775807L || (i3 = this.zzL) == -1 || this.zzM == -1) {
                return;
            }
            SparseArray sparseArray2 = this.zzI;
            List arrayList = (List) sparseArray2.get(i3);
            if (arrayList == null) {
                arrayList = new ArrayList();
                sparseArray2.put(this.zzL, arrayList);
            }
            arrayList.add(new zzajp(this.zzK, this.zzy + this.zzM, this.zzN, null));
            return;
        }
        if (i == 19899) {
            int i13 = this.zzG;
            if (i13 != -1) {
                long j4 = this.zzH;
                if (j4 != -1) {
                    if (i13 == 475249515) {
                        this.zzQ = j4;
                        return;
                    }
                    return;
                }
            }
            throw zzat.zzb("Mandatory element SeekID or SeekPosition not found", null);
        }
        if (i == 25152) {
            zzq(i);
            zzajr zzajrVar3 = this.zzE;
            if (zzajrVar3.zzh) {
                if (zzajrVar3.zzj == null) {
                    throw zzat.zzb("Encrypted Track found but ContentEncKeyID was not found", null);
                }
                zzajrVar3.zzl = new zzq(null, new zzp(zzg.zza, null, "video/webm", this.zzE.zzj.zzb));
                return;
            }
            return;
        }
        if (i == 28032) {
            zzq(i);
            zzajr zzajrVar4 = this.zzE;
            if (zzajrVar4.zzh && zzajrVar4.zzi != null) {
                throw zzat.zzb("Combining encryption and compression is not supported", null);
            }
            return;
        }
        if (i == 357149030) {
            if (this.zzz == -9223372036854775807L) {
                this.zzz = 1000000L;
            }
            long j5 = this.zzA;
            if (j5 != -9223372036854775807L) {
                this.zzB = zzz(j5);
                return;
            }
            return;
        }
        if (i == 374648427) {
            SparseArray sparseArray3 = this.zzi;
            if (sparseArray3.size() == 0) {
                throw zzat.zzb("No valid tracks were found", null);
            }
            boolean z = !this.zzj || this.zzQ == -1;
            int i14 = -1;
            int i15 = -1;
            int i16 = -1;
            int i17 = -1;
            for (int i18 = 0; i18 < sparseArray3.size(); i18++) {
                zzajr zzajrVar5 = (zzajr) sparseArray3.valueAt(i18);
                int i19 = zzajrVar5.zze;
                if (i19 == 2) {
                    if (zzajrVar5.zzX) {
                        i14 = zzajrVar5.zzd;
                    }
                    if (i15 == -1) {
                        i15 = zzajrVar5.zzd;
                    }
                } else if (i19 == 1) {
                    if (zzajrVar5.zzX) {
                        i16 = zzajrVar5.zzd;
                    }
                    if (i17 == -1) {
                        i17 = zzajrVar5.zzd;
                    }
                }
                if (z) {
                    zzajrVar5.zzb();
                    if (!zzajrVar5.zzV) {
                        zzags zzagsVar = zzajrVar5.zzY;
                        zzv zzvVar = zzajrVar5.zzZ;
                        zzvVar.getClass();
                        zzagsVar.zzz(zzvVar);
                    }
                }
            }
            if (i14 != -1) {
                this.zzO = i14;
            } else if (i15 != -1) {
                this.zzO = i15;
            } else if (i16 != -1) {
                this.zzO = i16;
            } else if (i17 != -1) {
                this.zzO = i17;
            } else {
                this.zzO = sparseArray3.size() > 0 ? ((zzajr) sparseArray3.valueAt(0)).zzd : -1;
            }
            if (z) {
                zzB();
                return;
            }
            return;
        }
        if (i != 475249515 || this.zzF) {
            return;
        }
        int i20 = 0;
        while (true) {
            sparseArray = this.zzI;
            if (i20 < sparseArray.size()) {
                if (!((List) sparseArray.valueAt(i20)).isEmpty()) {
                    if (this.zzB != -9223372036854775807L) {
                        for (int i21 = 0; i21 < sparseArray.size(); i21++) {
                            Collections.sort((List) sparseArray.valueAt(i21));
                        }
                        this.zzap.zzw(new zzajq(sparseArray, this.zzB, this.zzO, this.zzy, this.zzx));
                        break;
                    }
                    break;
                }
                i20++;
            }
            this.zzap.zzw(new zzagi(this.zzB, 0L));
            break;
        }
        this.zzF = true;
        this.zzJ = false;
        int i22 = 0;
        while (true) {
            SparseArray sparseArray4 = this.zzi;
            if (i22 >= sparseArray4.size()) {
                zzB();
                return;
            }
            zzajr zzajrVar6 = (zzajr) sparseArray4.valueAt(i22);
            long j6 = this.zzB;
            long j7 = this.zzy;
            long j8 = this.zzx;
            long j9 = j;
            if (zzajrVar6.zze != i5 || (list = (List) sparseArray.get(zzajrVar6.zzd)) == null || list.isEmpty()) {
                i4 = i6;
            } else {
                if (list.isEmpty()) {
                    i4 = i6;
                } else {
                    i4 = i6;
                    int iMin = Math.min(list.size(), 20);
                    double d = FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
                    int i23 = i4;
                    int i24 = -1;
                    while (i23 < iMin) {
                        zzajp zzajpVar = (zzajp) list.get(i23);
                        if (zzajpVar.zza() > 10000000) {
                            break;
                        }
                        int i25 = i23 + 1;
                        if (i23 < list.size() - 1) {
                            zzajp zzajpVar2 = (zzajp) list.get(i25);
                            jZzb = zzajpVar2.zzb() + zzajpVar2.zzc();
                            jZzb2 = zzajpVar.zzb() + zzajpVar.zzc();
                            jZza2 = zzajpVar2.zza() - zzajpVar.zza();
                        } else {
                            jZzb = j7 + j8;
                            jZzb2 = zzajpVar.zzb() + zzajpVar.zzc();
                            jZza2 = j6 - zzajpVar.zza();
                        }
                        long j10 = jZzb - jZzb2;
                        int i26 = i23;
                        long j11 = j6;
                        long j12 = jZza2;
                        if (j12 > j9) {
                            double d2 = j10 / j12;
                            if (d2 > d) {
                                i24 = i26;
                                d = d2;
                            }
                        }
                        i23 = i25;
                        j6 = j11;
                    }
                    if (i24 != -1) {
                        jZza = ((zzajp) list.get(i24)).zza();
                    }
                    if (jZza != j3) {
                        zzv zzvVar2 = zzajrVar6.zzZ;
                        zzvVar2.getClass();
                        zzapVar = zzvVar2.zzl;
                        zzaiiVar = new zzaii(jZza);
                        if (zzapVar == null) {
                            zzao[] zzaoVarArr = new zzao[1];
                            zzaoVarArr[i4] = zzaiiVar;
                            zzapVarZzg = new zzap(j3, zzaoVarArr);
                        } else {
                            zzao[] zzaoVarArr2 = new zzao[1];
                            zzaoVarArr2[i4] = zzaiiVar;
                            zzapVarZzg = zzapVar.zzg(zzaoVarArr2);
                        }
                        zzt zztVarZza = zzajrVar6.zzZ.zza();
                        zztVarZza.zzl(zzapVarZzg);
                        zzajrVar6.zzZ = zztVarZza.zzN();
                    }
                }
                jZza = j3;
                if (jZza != j3) {
                    zzv zzvVar3 = zzajrVar6.zzZ;
                    zzvVar3.getClass();
                    zzapVar = zzvVar3.zzl;
                    zzaiiVar = new zzaii(jZza);
                    if (zzapVar == null) {
                        zzao[] zzaoVarArr3 = new zzao[1];
                        zzaoVarArr3[i4] = zzaiiVar;
                        zzapVarZzg = new zzap(j3, zzaoVarArr3);
                    } else {
                        zzao[] zzaoVarArr4 = new zzao[1];
                        zzaoVarArr4[i4] = zzaiiVar;
                        zzapVarZzg = zzapVar.zzg(zzaoVarArr4);
                    }
                    zzt zztVarZza2 = zzajrVar6.zzZ.zza();
                    zztVarZza2.zzl(zzapVarZzg);
                    zzajrVar6.zzZ = zztVarZza2.zzN();
                }
            }
            if (!zzajrVar6.zzV) {
                zzajrVar6.zzb();
                zzags zzagsVar2 = zzajrVar6.zzY;
                zzv zzvVar4 = zzajrVar6.zzZ;
                zzvVar4.getClass();
                zzagsVar2.zzz(zzvVar4);
            }
            i22++;
            j = j9;
            i6 = i4;
            i5 = 2;
            j3 = -9223372036854775807L;
        }
    }
}
