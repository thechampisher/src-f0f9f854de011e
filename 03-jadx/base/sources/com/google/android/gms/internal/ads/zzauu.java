package com.google.android.gms.internal.ads;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Optional;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final /* synthetic */ class zzauu implements zzavo {
    public static final /* synthetic */ zzauu zza;
    public static final /* synthetic */ zzauu zzb;
    public static final /* synthetic */ zzauu zzc;
    public static final /* synthetic */ zzauu zzd;
    public static final /* synthetic */ zzauu zze;
    public static final /* synthetic */ zzauu zzf;
    public static final /* synthetic */ zzauu zzg;
    public static final /* synthetic */ zzauu zzh;
    public static final /* synthetic */ zzauu zzi;
    public static final /* synthetic */ zzauu zzj;
    public static final /* synthetic */ zzauu zzk;
    public static final /* synthetic */ zzauu zzl;
    public static final /* synthetic */ zzauu zzm;
    public static final /* synthetic */ zzauu zzn;
    public static final /* synthetic */ zzauu zzo;
    public static final /* synthetic */ zzauu zzp;
    public static final /* synthetic */ zzauu zzq;
    public static final /* synthetic */ zzauu zzr;
    public static final /* synthetic */ zzauu zzs;
    public static final /* synthetic */ zzauu zzt;
    public static final /* synthetic */ zzauu zzu;
    private final /* synthetic */ int zzv;

    static {
        int i = (((((~574682290) & 203332142) | 828655825) + ((574682290 & 488280686) | 1367367889)) - 2039730118) ^ (1891066487 % 382926234);
        int i2 = (((((~138700754) & 1311190796) | 1098494210) + ((138700754 & 235277837) | 2126145)) - 1303500118) ^ (631340353 % 54449299);
        int i3 = (((((~429857344) & 761470753) | 244716435) + ((429857344 & 862030880) | 1585885407)) - (-1912977126)) ^ (1209597698 % 1200977805);
        int i4 = (((((~353056618) & 587352576) | 1209239528) + ((353056618 & 1728108930) | 1420269559)) - (-1847305937)) ^ (1896236448 % 1127167744);
        int i5 = (((((~899633766) & 123837830) | 368257288) + ((899633766 & 167810182) | 1023429240)) - 1335244442) ^ (2104001379 % 2013966848);
        int i6 = (((((~1451163042) & 1144033732) | 979119168) + ((1451163042 & 1142985108) | 17523737)) - 1635219142) ^ (1178835412 % 674426555);
        int i7 = (((((~2129768394) & 1627076842) | 1930240353) + ((2129768394 & 384997514) | 369722160)) - (-1995771891)) ^ (1450967523 % 42186306);
        zzu = new zzauu((((((~880944650) & 1717883648) | 10231720) + ((880944650 & 1718140932) | 277359766)) - 1470954277) ^ (2122533302 % 1588279465));
        zzt = new zzauu((((((~2105342203) & 63587109) | 1700430907) + ((2105342203 & 42025732) | 358031402)) - 2053339984) ^ (1059789835 % 1012707329));
        zzs = new zzauu((((((~217704412) & 144255288) | 1174857666) + ((217704412 & 1788447288) | 1667270208)) - (-1441824169)) ^ (1234644696 % 220282619));
        zzr = new zzauu(i7);
        zzq = new zzauu(i4);
        zzp = new zzauu(i5);
        zzauu zzauuVar = new zzauu(i6);
        int i8 = (((((~363159161) & 562794784) | 672605403) + ((363159161 & 25727904) | 2081572569)) - (-1616076716)) ^ (912078408 % 135177290);
        int i9 = (((((~1362243428) & 18451060) | 1179867339) + ((1362243428 & 558662325) | 550966467)) - 1623872455) ^ (1106211926 % 327305250);
        int i10 = (((((~1725362297) & 1360741300) | 1109702041) + ((1725362297 & 354116135) | 1147188355)) - (-1834394863)) ^ (1760481135 % 279527351);
        int i11 = (((((~167368542) & 67146177) | 1656237739) + ((167368542 & 1145098568) | 1113671327)) - (-1733089599)) ^ (1999038585 % 574620392);
        int i12 = (((((~1855103807) & 659964675) | 1290440236) + ((1855103807 & 588562691) | 482511980)) - 1987315200) ^ (988506952 % 614340012);
        int i13 = (((((~309667127) & 3230344) | 101519449) + ((309667127 & 607439488) | 793023522)) - 846909944) ^ (1953534826 % 1902736997);
        int i14 = (((((~682736626) & 1985796848) | 208315317) + ((682736626 & 1922324801) | 8464129)) - 2089727599) ^ (649022765 % 608034986);
        int i15 = (((((~2068224547) & 575179716) | 1587938398) + ((2068224547 & 1013484418) | 1605526586)) - (-1152499266)) ^ (1603386966 % 1010764797);
        int i16 = (((((~1281944976) & 1463473736) | 847256033) + ((1281944976 & 1698424328) | 948255187)) - (-1974214194)) ^ (1727952741 % 1091714937);
        zzo = zzauuVar;
        zzn = new zzauu(i3);
        zzm = new zzauu(i8);
        zzl = new zzauu(i9);
        zzk = new zzauu(i10);
        zzj = new zzauu(i2);
        zzi = new zzauu(i11);
        zzh = new zzauu(i12);
        zzg = new zzauu(i13);
        zzf = new zzauu(i);
        zze = new zzauu(i14);
        zzd = new zzauu(i15);
        zzc = new zzauu(i16);
        zzb = new zzauu(1);
        zza = new zzauu(0);
    }

    private /* synthetic */ zzauu(int i) {
        this.zzv = i;
    }

    @Override // java.util.function.Function
    public final /* synthetic */ Object apply(Object obj) {
        zzaug zzaugVar;
        zzaug zzaugVar2;
        long j = 1;
        try {
            try {
                try {
                    try {
                        try {
                            try {
                                try {
                                    try {
                                        switch (this.zzv) {
                                            case 0:
                                                zzavr zzavrVar = (zzavr) obj;
                                                zzavn zzavnVar = zzavrVar.zzb;
                                                long jZzm = zzavnVar.zzc().zzm();
                                                if (zzavnVar.zzc().zzm() != 0) {
                                                    zzavrVar.zzd.zza(jZzm);
                                                }
                                                return Optional.empty();
                                            case 1:
                                                try {
                                                    zzavn zzavnVar2 = ((zzavr) obj).zzb;
                                                    long jZzm2 = zzavnVar2.zzc().zzm();
                                                    zzavw zzavwVarZzc = zzavnVar2.zzc();
                                                    zzavw zzavwVarZzc2 = zzavnVar2.zzc();
                                                    List listZzo = zzavwVarZzc2.zzo();
                                                    if (jZzm2 < 0) {
                                                        jZzm2 += (long) (listZzo.size() + 1);
                                                    }
                                                    if (jZzm2 < 0 || jZzm2 >= listZzo.size() + 1) {
                                                        throw new zzavu();
                                                    }
                                                    listZzo.add((int) jZzm2, zzavwVarZzc);
                                                    zzavnVar2.zzb(zzavwVarZzc2);
                                                    return Optional.empty();
                                                } catch (zzavu unused) {
                                                    zzaugVar = zzaug.zzI;
                                                }
                                                break;
                                            case 2:
                                                zzavr zzavrVar2 = (zzavr) obj;
                                                zzavn zzavnVar3 = zzavrVar2.zzb;
                                                long jZzm3 = zzavnVar3.zzc().zzm();
                                                if (zzavnVar3.zzc().zzm() == 0) {
                                                    zzavrVar2.zzd.zza(jZzm3);
                                                }
                                                return Optional.empty();
                                            case 3:
                                                zzavn zzavnVar4 = ((zzavr) obj).zzb;
                                                zzavnVar4.zzb(zzavw.zzb(zzavnVar4.zzc().zzo().size()));
                                                return Optional.empty();
                                            case 4:
                                                zzavn zzavnVar5 = ((zzavr) obj).zzb;
                                                zzavnVar5.zzb(zzavw.zzb(zzavnVar5.zzc().zzn().zza.length));
                                                return Optional.empty();
                                            case 5:
                                                zzavn zzavnVar6 = ((zzavr) obj).zzb;
                                                zzavnVar6.zzb(zzavw.zzc(Math.log(zzavnVar6.zzc().zzq())));
                                                return Optional.empty();
                                            case 6:
                                                zzavn zzavnVar7 = ((zzavr) obj).zzb;
                                                long jZzm4 = zzavnVar7.zzc().zzm();
                                                long jZzm5 = zzavnVar7.zzc().zzm();
                                                if (jZzm4 == 0 || jZzm5 == 0) {
                                                    j = 0;
                                                }
                                                zzavnVar7.zzb(zzavw.zzb(j));
                                                return Optional.empty();
                                            case 7:
                                                zzavn zzavnVar8 = ((zzavr) obj).zzb;
                                                if (zzavnVar8.zzc().zzm() != 0) {
                                                    j = 0;
                                                }
                                                zzavnVar8.zzb(zzavw.zzb(j));
                                                return Optional.empty();
                                            case 8:
                                                zzavn zzavnVar9 = ((zzavr) obj).zzb;
                                                long jZzm6 = zzavnVar9.zzc().zzm();
                                                long jZzm7 = zzavnVar9.zzc().zzm();
                                                if (jZzm6 == 0 && jZzm7 == 0) {
                                                    j = 0;
                                                }
                                                zzavnVar9.zzb(zzavw.zzb(j));
                                                return Optional.empty();
                                            case 9:
                                                zzavr zzavrVar3 = (zzavr) obj;
                                                zzavn zzavnVar10 = zzavrVar3.zzb;
                                                try {
                                                    int iCompare = new zzavs(false).compare(zzavnVar10.zzc(), zzavnVar10.zzc());
                                                    zzavn zzavnVar11 = zzavrVar3.zzb;
                                                    if (iCompare >= 0) {
                                                        j = 0;
                                                    }
                                                    zzavnVar11.zzb(zzavw.zzb(j));
                                                    return Optional.empty();
                                                } catch (IllegalArgumentException unused2) {
                                                    return Optional.of(zzaug.zzd);
                                                }
                                            case 10:
                                                int[] iArr = {1944216249, 348137722, 926438168, 13122018, 1882968836, -1273372307, 246144337, 1723705710, 1677157265};
                                                int i = iArr[0];
                                                int i2 = iArr[1];
                                                int i3 = iArr[2];
                                                int i4 = iArr[3];
                                                int i5 = iArr[4];
                                                int i6 = iArr[5];
                                                int i7 = iArr[6];
                                                int i8 = iArr[7];
                                                int i9 = i7 + ((((i2 & (~i)) | i3) + ((i & i4) | i5)) - i6);
                                                int i10 = i8 % 1677157265;
                                                zzavr zzavrVar4 = (zzavr) obj;
                                                try {
                                                    zzavn zzavnVar12 = zzavrVar4.zzb;
                                                    long jZzm8 = zzavnVar12.zzc().zzm();
                                                    zzaum zzaumVar = zzavrVar4.zza;
                                                    zzavn zzavnVar13 = new zzavn(i10 ^ i9);
                                                    for (int i11 = 0; i11 < zzavnVar12.zzb; i11++) {
                                                        try {
                                                            zzavnVar13.zzb(zzavw.zzj((zzavw) zzavnVar12.zza.get(i11)));
                                                        } catch (zzavm e) {
                                                            throw new AssertionError(zzauy.zza("CEiv6BFfPnitUE+D"), e);
                                                        }
                                                    }
                                                    zzavf zzavfVar = zzavrVar4.zzd;
                                                    new zzavr(zzaumVar, zzavnVar13, new zzavf(zzavfVar.zzb, zzavfVar.zza, zzavfVar.zzc.zzc(), zzavfVar.zzd)).zzd.zza(jZzm8);
                                                    zzavnVar12.zzb(zzavw.zza(new zzauw()));
                                                    return Optional.empty();
                                                } catch (zzavd | zzave unused3) {
                                                    zzaugVar = zzaug.zzt;
                                                }
                                                break;
                                            case 11:
                                                try {
                                                    zzavn zzavnVar14 = ((zzavr) obj).zzb;
                                                    zzavnVar14.zzb(zzavw.zza(zzavnVar14.zzc().zzi((Class) zzavnVar14.zzc().zzl())));
                                                    return Optional.empty();
                                                } catch (zzavt unused4) {
                                                    zzaugVar = zzaug.zzp;
                                                }
                                                break;
                                            case 12:
                                                zzavn zzavnVar15 = ((zzavr) obj).zzb;
                                                long jZzm9 = zzavnVar15.zzc().zzm();
                                                long jZzm10 = zzavnVar15.zzc().zzm();
                                                if (jZzm9 == 0) {
                                                    return Optional.of(zzaug.zzF);
                                                }
                                                zzavnVar15.zzb(zzavw.zzb(jZzm10 % jZzm9));
                                                return Optional.empty();
                                            case 13:
                                                zzavn zzavnVar16 = ((zzavr) obj).zzb;
                                                zzavnVar16.zzb(zzavw.zzc(zzavnVar16.zzc().zzq() * zzavnVar16.zzc().zzq()));
                                                return Optional.empty();
                                            case 14:
                                                zzavn zzavnVar17 = ((zzavr) obj).zzb;
                                                zzavnVar17.zzb(zzavw.zzb(zzavnVar17.zzc().zzm() * zzavnVar17.zzc().zzm()));
                                                return Optional.empty();
                                            case 15:
                                                zzavn zzavnVar18 = ((zzavr) obj).zzb;
                                                long jZzm11 = zzavnVar18.zzc().zzm();
                                                ArrayList arrayList = new ArrayList();
                                                for (long j2 = 0; j2 < jZzm11; j2++) {
                                                    arrayList.add(zzavnVar18.zzc());
                                                }
                                                Collections.reverse(arrayList);
                                                zzavnVar18.zzb(zzavw.zze(arrayList));
                                                return Optional.empty();
                                            case 16:
                                                zzavn zzavnVar19 = ((zzavr) obj).zzb;
                                                zzavnVar19.zzb(zzavw.zzc(Math.pow(zzavnVar19.zzc().zzq(), zzavnVar19.zzc().zzq())));
                                                return Optional.empty();
                                            case 17:
                                                ((zzavr) obj).zzb.zzb(zzavw.zza(null));
                                                return Optional.empty();
                                            case 18:
                                                zzavr zzavrVar5 = (zzavr) obj;
                                                ByteBuffer byteBufferWrap = ByteBuffer.wrap(zzavrVar5.zzd.zzf((((((~1201162069L) & 403189074) | 1043752718) + ((1201162069 & 95979632) | 900760100)) - 1766798336) ^ (507611410 % 329370448)).zza());
                                                byteBufferWrap.order(ByteOrder.LITTLE_ENDIAN);
                                                zzavrVar5.zzb.zzb(zzavw.zzc(Double.longBitsToDouble(byteBufferWrap.getLong())));
                                                return Optional.empty();
                                            case 19:
                                                zzavr zzavrVar6 = (zzavr) obj;
                                                zzavrVar6.zzb.zzb(zzavw.zzb(zzavrVar6.zzd.zze()));
                                                return Optional.empty();
                                            default:
                                                long j3 = ((((~346030096L) & 203234088) | 575197286) + ((346030096 & 2352425736L) | 2745332883L)) - 1505840317;
                                                long j4 = 1246101662 % 372004513;
                                                long j5 = ((((~1810821955L) & 1747262537) | 563863662) + ((1810821955 & 1295301633) | 94020008)) - 1690999106;
                                                long j6 = 1675644664 % 749217043;
                                                zzavr zzavrVar7 = (zzavr) obj;
                                                zzavf zzavfVar2 = zzavrVar7.zzd;
                                                long jZze = zzavfVar2.zze();
                                                if (jZze < 0 || jZze > (j3 ^ j4)) {
                                                    zzaugVar2 = zzaug.zzz;
                                                } else {
                                                    if (((j5 ^ j6) & jZze) == 0) {
                                                        zzavrVar7.zzb.zzb(zzavw.zzd(zzavfVar2.zzf(jZze)));
                                                        return Optional.empty();
                                                    }
                                                    zzaugVar2 = zzaug.zze;
                                                }
                                                return Optional.of(zzaugVar2);
                                        }
                                    } catch (zzavl unused5) {
                                        zzaugVar = zzaug.zzx;
                                    }
                                } catch (zzavm e2) {
                                    e = e2;
                                    throw new AssertionError(zzauy.zza("CEiv6BFfPnitUE+D"), e);
                                }
                            } catch (zzavd e3) {
                                e = e3;
                                throw new AssertionError(zzauy.zza("CEiv6BFfPnitUE+D"), e);
                            }
                        } catch (zzave unused6) {
                            zzaugVar = zzaug.zzz;
                        }
                    } catch (zzavd | zzave unused7) {
                        zzaugVar = zzaug.zzi;
                    }
                } catch (zzavm unused8) {
                    zzaugVar = zzaug.zza;
                }
            } catch (zzavt unused9) {
                zzaugVar = zzaug.zzy;
            }
        } catch (zzavc unused10) {
            zzaugVar = zzaug.zzD;
        }
        return Optional.of(zzaugVar);
    }
}
