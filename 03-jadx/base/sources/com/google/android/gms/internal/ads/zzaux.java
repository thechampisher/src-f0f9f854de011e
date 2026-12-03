package com.google.android.gms.internal.ads;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.Optional;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final /* synthetic */ class zzaux implements zzavo {
    public static final /* synthetic */ zzaux zza;
    public static final /* synthetic */ zzaux zzb;
    public static final /* synthetic */ zzaux zzc;
    public static final /* synthetic */ zzaux zzd;
    public static final /* synthetic */ zzaux zze;
    public static final /* synthetic */ zzaux zzf;
    public static final /* synthetic */ zzaux zzg;
    public static final /* synthetic */ zzaux zzh;
    public static final /* synthetic */ zzaux zzi;
    public static final /* synthetic */ zzaux zzj;
    public static final /* synthetic */ zzaux zzk;
    public static final /* synthetic */ zzaux zzl;
    public static final /* synthetic */ zzaux zzm;
    public static final /* synthetic */ zzaux zzn;
    public static final /* synthetic */ zzaux zzo;
    public static final /* synthetic */ zzaux zzp;
    private final /* synthetic */ int zzq;

    static {
        int i = (((((~358984857) & 11257432) | 369424399) + ((358984857 & 615188052) | 873771151)) - 1245366369) ^ (1985433483 % 395279207);
        int i2 = (((((~1402492972) & 1009329808) | 1643537068) + ((1402492972 & 503911450) | 580170602)) - (-2136216298)) ^ (1489001354 % 953691761);
        int i3 = (((((~1389079342) & 405954790) | 5768193) + ((1389079342 & 967468022) | 1640566552)) - 1618010502) ^ (1588695568 % 1155465115);
        int i4 = (((((~1666231349) & 289538432) | 621649449) + ((1666231349 & 406985104) | 264059443)) - 1093855303) ^ (1698487330 % 272312086);
        int i5 = (((((~1953161956) & 2021553924) | 1308628610) + ((1953161956 & 813590916) | 134225131)) - 2074905685) ^ (1172063133 % 990526343);
        int i6 = (((((~1889804310) & 69748745) | 707083896) + ((1889804310 & 604795185) | 951435262)) - 1284100923) ^ (1663080928 % 610506582);
        int i7 = (((((~279121308) & 136482862) | 293951273) + ((279121308 & 1302561302) | 1440046744)) - 1857458389) ^ (1404515797 % 695748720);
        int i8 = (((((~1460082195) & 849562858) | 543970048) + ((1460082195 & 381881578) | 1279262981)) - 1872584419) ^ (1122336503 % 861109485);
        int i9 = (((((~70788355) & 1377181904) | 713084892) + ((70788355 & 1410740224) | 99160279)) - 1955016785) ^ (1156541312 % 318561886);
        int i10 = (((((~12895151) & 1277237303) | 185162640) + ((12895151 & 1411547303) | 306429832)) - 1475739783) ^ (1498617647 % 669908538);
        int i11 = (((((~1566288819) & 1018167620) | 793479703) + ((1566288819 & 284165456) | 1648575546)) - (-1895196318)) ^ (846942590 % 524688209);
        int i12 = (((((~1540846267) & 571107379) | 1484708373) + ((1540846267 & 709108258) | 1568035525)) - (-834164565)) ^ (2037335344 % 1874960596);
        zzp = new zzaux((((((~1245644428) & 268473430) | 2019232319) + ((1245644428 & 2266696) | 1693582250)) - (-827594116)) ^ (1308581515 % 354367395));
        zzo = new zzaux((((((~464837581) & 1181588952) | 603091067) + ((464837581 & 1544523140) | 967967255)) - (-2124025763)) ^ (1295815494 % 753959819));
        zzn = new zzaux(i12);
        zzm = new zzaux(i3);
        zzl = new zzaux(i4);
        zzk = new zzaux(i5);
        zzj = new zzaux(i2);
        zzi = new zzaux(i6);
        zzh = new zzaux(i7);
        zzg = new zzaux(i8);
        zzf = new zzaux(i);
        zze = new zzaux(i9);
        zzd = new zzaux(i10);
        zzc = new zzaux(i11);
        zzb = new zzaux(1);
        zza = new zzaux(0);
    }

    private /* synthetic */ zzaux(int i) {
        this.zzq = i;
    }

    @Override // java.util.function.Function
    public final /* synthetic */ Object apply(Object obj) {
        zzaug zzaugVar;
        zzavw zzavwVarZzc;
        int i = ((((~603123090) & 1079339320) | 204100681) + ((603123090 & 1131784560) | 52466888)) - 1316176740;
        int i2 = 1216803069 % 33252481;
        try {
            try {
                try {
                    try {
                        try {
                            switch (this.zzq) {
                                case 0:
                                    return ((zzavr) obj).zza();
                                case 1:
                                    try {
                                        zzavn zzavnVar = ((zzavr) obj).zzb;
                                        long jZzm = zzavnVar.zzc().zzm();
                                        zzavw zzavwVarZzc2 = zzavnVar.zzc();
                                        List listZzo = zzavwVarZzc2.zzo();
                                        if (jZzm < 0) {
                                            jZzm += (long) listZzo.size();
                                        }
                                        if (jZzm < 0 || jZzm >= listZzo.size()) {
                                            throw new zzavu();
                                        }
                                        listZzo.remove((int) jZzm);
                                        zzavnVar.zzb(zzavwVarZzc2);
                                        return Optional.empty();
                                    } catch (zzavu unused) {
                                        zzaugVar = zzaug.zzI;
                                    }
                                    break;
                                case 2:
                                    zzavr zzavrVar = (zzavr) obj;
                                    zzavn zzavnVar2 = zzavrVar.zzb;
                                    zzavw zzavwVarZzc3 = zzavnVar2.zzc();
                                    zzava zzavaVarZzn = zzavnVar2.zzc().zzn();
                                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                                    zzavwVarZzc3.zzk(byteArrayOutputStream);
                                    zzavrVar.zzb.zzb(zzavw.zzd(zzavaVarZzn.zzd(zzava.zze(byteArrayOutputStream.toByteArray()))));
                                    return Optional.empty();
                                case 3:
                                    zzavr zzavrVar2 = (zzavr) obj;
                                    zzavn zzavnVar3 = zzavrVar2.zzb;
                                    zzavw zzavwVarZzc4 = zzavnVar3.zzc();
                                    zzava zzavaVarZzn2 = zzavnVar3.zzc().zzn();
                                    ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                                    zzauw.zzb(zzavwVarZzc4.zzm(), new zzavv(byteArrayOutputStream2, i ^ i2), false);
                                    zzavrVar2.zzb.zzb(zzavw.zzd(zzavaVarZzn2.zzd(zzava.zze(byteArrayOutputStream2.toByteArray()))));
                                    return Optional.empty();
                                case 4:
                                    zzavr zzavrVar3 = (zzavr) obj;
                                    zzavrVar3.zzb.zze(-(zzavrVar3.zzc.zzb().zzb + zzavrVar3.zzd.zze()), zzavrVar3.zzb.zzc());
                                    return Optional.empty();
                                case 5:
                                    zzavn zzavnVar4 = ((zzavr) obj).zzb;
                                    zzavnVar4.zzb(zzavw.zzb(zzavnVar4.zzc().zzm() << ((int) zzavnVar4.zzc().zzm())));
                                    return Optional.empty();
                                case 6:
                                    zzavn zzavnVar5 = ((zzavr) obj).zzb;
                                    zzavnVar5.zzb(zzavw.zzb(zzavnVar5.zzc().zzm() >>> ((int) zzavnVar5.zzc().zzm())));
                                    return Optional.empty();
                                case 7:
                                    zzavn zzavnVar6 = ((zzavr) obj).zzb;
                                    zzavnVar6.zzb(zzavw.zzc(zzavnVar6.zzc().zzq() - zzavnVar6.zzc().zzq()));
                                    return Optional.empty();
                                case 8:
                                    zzavn zzavnVar7 = ((zzavr) obj).zzb;
                                    zzavnVar7.zzb(zzavw.zzb(zzavnVar7.zzc().zzm() - zzavnVar7.zzc().zzm()));
                                    return Optional.empty();
                                case 9:
                                    zzavr zzavrVar4 = (zzavr) obj;
                                    zzavn zzavnVar8 = zzavrVar4.zzb;
                                    long jZzm2 = zzavnVar8.zzc().zzm();
                                    zzavw zzavwVarZzc5 = zzavnVar8.zzc();
                                    zzavn zzavnVar9 = zzavrVar4.zzb;
                                    zzavw zzavwVarZzd = zzavnVar9.zzd(jZzm2);
                                    zzavnVar9.zze(jZzm2, zzavwVarZzc5);
                                    zzavnVar9.zzb(zzavwVarZzd);
                                    return Optional.empty();
                                case 10:
                                    zzavr zzavrVar5 = (zzavr) obj;
                                    zzavn zzavnVar10 = zzavrVar5.zzb;
                                    long jZzm3 = zzavrVar5.zzc.zzb().zzb + zzavnVar10.zzc().zzm();
                                    zzavw zzavwVarZzc6 = zzavnVar10.zzc();
                                    zzavn zzavnVar11 = zzavrVar5.zzb;
                                    long j = -jZzm3;
                                    zzavw zzavwVarZzd2 = zzavnVar11.zzd(j);
                                    zzavnVar11.zze(j, zzavwVarZzc6);
                                    zzavnVar11.zzb(zzavwVarZzd2);
                                    return Optional.empty();
                                case 11:
                                    zzavr zzavrVar6 = (zzavr) obj;
                                    long jZze = zzavrVar6.zzc.zzb().zzb + zzavrVar6.zzd.zze();
                                    zzavw zzavwVarZzc7 = zzavrVar6.zzb.zzc();
                                    zzavn zzavnVar12 = zzavrVar6.zzb;
                                    long j2 = -jZze;
                                    zzavw zzavwVarZzd3 = zzavnVar12.zzd(j2);
                                    zzavnVar12.zze(j2, zzavwVarZzc7);
                                    zzavnVar12.zzb(zzavwVarZzd3);
                                    return Optional.empty();
                                case 12:
                                    zzavr zzavrVar7 = (zzavr) obj;
                                    long jZzm4 = zzavrVar7.zzb.zzc().zzm();
                                    try {
                                        zzavn zzavnVar13 = zzavrVar7.zzb;
                                        int i3 = ((((~1349029729) & 1683806466) | 298308136) + ((1349029729 & (-199751405)) | (-1830723495))) - 438321650;
                                        int i4 = 1478326644 % 593443203;
                                        if (jZzm4 == 0) {
                                            zzavwVarZzc = zzavnVar13.zzc();
                                        } else {
                                            int iZza = zzavnVar13.zza(jZzm4);
                                            zzavnVar13.zzb += i3 ^ i4;
                                            zzavwVarZzc = (zzavw) zzavnVar13.zza.remove(iZza);
                                        }
                                        zzavnVar13.zzb(zzavwVarZzc);
                                        return Optional.empty();
                                    } catch (zzavl unused2) {
                                        zzaugVar = zzaug.zzg;
                                    }
                                    break;
                                case 13:
                                    zzavr zzavrVar8 = (zzavr) obj;
                                    try {
                                        zzavn zzavnVar14 = zzavrVar8.zzb;
                                        long jZzm5 = zzavnVar14.zzc().zzm();
                                        long jZzm6 = zzavnVar14.zzc().zzm();
                                        zzavk zzavkVar = zzavrVar8.zzc;
                                        zzavf zzavfVar = zzavrVar8.zzd;
                                        zzavkVar.zza(zzavfVar.zzb(), jZzm6, zzavkVar.zzb().zzb);
                                        zzavfVar.zza(jZzm5);
                                        return Optional.empty();
                                    } catch (zzavd | zzave unused3) {
                                        zzaugVar = zzaug.zzr;
                                    } catch (zzavi unused4) {
                                        zzaugVar = zzaug.zzB;
                                    } catch (zzavj unused5) {
                                        zzaugVar = zzaug.zzw;
                                    }
                                    break;
                                case 14:
                                    zzavr zzavrVar9 = (zzavr) obj;
                                    try {
                                        zzavrVar9.zzb.zzb(zzavw.zzg(zzavrVar9.zzb.zzc().zzl()));
                                        return Optional.empty();
                                    } catch (zzavt unused6) {
                                        zzaugVar = zzaug.zzp;
                                    }
                                    break;
                                default:
                                    try {
                                        zzavn zzavnVar15 = ((zzavr) obj).zzb;
                                        Iterator it = zzavnVar15.zzc().zzo().iterator();
                                        while (it.hasNext()) {
                                            zzavnVar15.zzb((zzavw) it.next());
                                        }
                                        return Optional.empty();
                                    } catch (zzavm unused7) {
                                        zzaugVar = zzaug.zza;
                                    }
                                    break;
                            }
                        } catch (zzavm e) {
                            e = e;
                            throw new AssertionError(zzauy.zza("CEiv6BFfPnitUE+D"), e);
                        }
                    } catch (zzavc | zzave | zzavt unused8) {
                        zzaugVar = zzaug.zzy;
                    }
                } catch (zzavl unused9) {
                    zzaugVar = zzaug.zzh;
                }
            } catch (zzavj | zzavl unused10) {
                zzaugVar = zzaug.zzx;
            }
        } catch (zzavt unused11) {
            zzaugVar = zzaug.zzk;
        } catch (IOException e2) {
            e = e2;
            throw new AssertionError(zzauy.zza("CEiv6BFfPnitUE+D"), e);
        }
        return Optional.of(zzaugVar);
    }
}
