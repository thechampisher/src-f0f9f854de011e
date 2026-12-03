package com.google.android.gms.internal.ads;

import android.net.Uri;
import com.google.common.net.HttpHeaders;
import java.io.InterruptedIOException;
import java.util.List;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzxq implements zzabk, zzwi {
    final /* synthetic */ zzxz zza;
    private final long zzb;
    private final Uri zzc;
    private final zzif zzd;
    private final zzxm zze;
    private final zzafi zzf;
    private final zzdr zzg;
    private final zzagg zzh;
    private volatile boolean zzi;
    private boolean zzj;
    private long zzk;
    private zzhm zzl;
    private zzags zzm;
    private boolean zzn;

    public zzxq(zzxz zzxzVar, Uri uri, zzhi zzhiVar, zzxm zzxmVar, zzafi zzafiVar, zzdr zzdrVar) {
        Objects.requireNonNull(zzxzVar);
        this.zza = zzxzVar;
        this.zzc = uri;
        this.zzd = new zzif(zzhiVar);
        this.zze = zzxmVar;
        this.zzf = zzafiVar;
        this.zzg = zzdrVar;
        this.zzh = new zzagg();
        this.zzj = true;
        this.zzb = zzwk.zza();
        this.zzl = zzi(0L, null);
    }

    private final zzhm zzi(long j, String str) {
        Map mapZzd = zzxz.zzb;
        if (str != null && !str.startsWith("W/")) {
            zzgvo zzgvoVar = new zzgvo();
            zzgvoVar.zzb(mapZzd.entrySet());
            zzgvoVar.zza(HttpHeaders.IF_RANGE, str);
            mapZzd = zzgvoVar.zzd();
        }
        zzhl zzhlVar = new zzhl();
        zzhlVar.zza(this.zzc);
        zzhlVar.zzc(j);
        zzhlVar.zzd(6);
        zzhlVar.zzb(mapZzd);
        return zzhlVar.zze();
    }

    @Override // com.google.android.gms.internal.ads.zzabk
    public final void zzb() {
        this.zzi = true;
    }

    /* JADX WARN: Code duplicated, block: B:111:0x0233  */
    /* JADX WARN: Code duplicated, block: B:113:0x023d  */
    @Override // com.google.android.gms.internal.ads.zzabk
    public final void zzc() throws Throwable {
        int i;
        long j;
        int i2;
        zzxm zzxmVar;
        int i3;
        int i4;
        boolean z;
        String str;
        String str2;
        String str3;
        boolean zEquals;
        int i5;
        zzj zzjVar;
        int iZzf;
        int i6;
        int i7 = 0;
        String str4 = null;
        for (int i8 = 0; i8 == 0 && !this.zzi; i8 = iZzf) {
            try {
                long j2 = this.zzh.zza;
                zzhm zzhmVarZzi = zzi(j2, str4);
                this.zzl = zzhmVarZzi;
                zzif zzifVar = this.zzd;
                long jZzb = zzifVar.zzb(zzhmVarZzi);
                if (this.zzi) {
                    zzxm zzxmVar2 = this.zze;
                    if (zzxmVar2.zzd() != -1) {
                        this.zzh.zza = zzxmVar2.zzd();
                    }
                    zzhk.zza(this.zzd);
                    return;
                }
                List list = (List) zzifVar.zzj().get(HttpHeaders.ETAG);
                str4 = (list == null || list.isEmpty()) ? null : (String) list.get(i7);
                if (jZzb != -1) {
                    jZzb += j2;
                    this.zza.zzH();
                }
                long j3 = jZzb;
                zzxz zzxzVar = this.zza;
                Map mapZzj = zzifVar.zzj();
                List list2 = (List) mapZzj.get("icy-br");
                j = -1;
                if (list2 != null) {
                    try {
                        String str5 = (String) list2.get(i7);
                        try {
                            i3 = Integer.parseInt(str5) * 1000;
                            if (i3 > 0) {
                                i4 = i3;
                                z = true;
                            } else {
                                try {
                                    StringBuilder sb = new StringBuilder(String.valueOf(str5).length() + 17);
                                    sb.append("Invalid bitrate: ");
                                    sb.append(str5);
                                    zzef.zzc("IcyHeaders", sb.toString());
                                    z = false;
                                    i4 = -1;
                                } catch (NumberFormatException unused) {
                                    String.valueOf(str5);
                                    zzef.zzc("IcyHeaders", "Invalid bitrate header: ".concat(String.valueOf(str5)));
                                    i4 = i3;
                                    z = false;
                                }
                            }
                        } catch (NumberFormatException unused2) {
                            i3 = -1;
                        }
                    } catch (Throwable th) {
                        th = th;
                        i = 0;
                        i2 = i;
                        if (i2 != 1) {
                            zzxmVar = this.zze;
                            if (zzxmVar.zzd() != j) {
                                this.zzh.zza = zzxmVar.zzd();
                            }
                        }
                        zzhk.zza(this.zzd);
                        throw th;
                    }
                } else {
                    z = false;
                    i4 = -1;
                }
                List list3 = (List) mapZzj.get("icy-genre");
                if (list3 != null) {
                    str = (String) list3.get(0);
                    z = true;
                } else {
                    str = null;
                }
                List list4 = (List) mapZzj.get("icy-name");
                if (list4 != null) {
                    str2 = (String) list4.get(0);
                    z = true;
                } else {
                    str2 = null;
                }
                List list5 = (List) mapZzj.get("icy-url");
                if (list5 != null) {
                    str3 = (String) list5.get(0);
                    z = true;
                } else {
                    str3 = null;
                }
                List list6 = (List) mapZzj.get("icy-pub");
                if (list6 != null) {
                    zEquals = ((String) list6.get(0)).equals("1");
                    z = true;
                } else {
                    zEquals = false;
                }
                List list7 = (List) mapZzj.get("icy-metaint");
                if (list7 != null) {
                    String str6 = (String) list7.get(0);
                    try {
                        i6 = Integer.parseInt(str6);
                        if (i6 > 0) {
                            i5 = i6;
                            z = true;
                        } else {
                            try {
                                StringBuilder sb2 = new StringBuilder(String.valueOf(str6).length() + 27);
                                sb2.append("Invalid metadata interval: ");
                                sb2.append(str6);
                                zzef.zzc("IcyHeaders", sb2.toString());
                                i5 = -1;
                            } catch (NumberFormatException unused3) {
                                String.valueOf(str6);
                                zzef.zzc("IcyHeaders", "Invalid metadata interval: ".concat(String.valueOf(str6)));
                                i5 = i6;
                            }
                        }
                    } catch (NumberFormatException unused4) {
                        i6 = -1;
                    }
                } else {
                    i5 = -1;
                }
                zzxzVar.zzP(z ? new zzain(i4, str, str2, str3, zEquals, i5) : null);
                zzif zzifVar2 = this.zzd;
                zzxz zzxzVar2 = this.zza;
                if (zzxzVar2.zzO() == null || zzxzVar2.zzO().zzf == -1) {
                    zzjVar = zzifVar2;
                } else {
                    zzwj zzwjVar = new zzwj(zzifVar2, zzxzVar2.zzO().zzf, this);
                    zzags zzagsVarZzx = zzxzVar2.zzx();
                    this.zzm = zzagsVarZzx;
                    zzagsVarZzx.zzz(zzxz.zzc);
                    zzjVar = zzwjVar;
                }
                zzxm zzxmVar3 = this.zze;
                zzxmVar3.zza(zzjVar, this.zzc, zzifVar2.zzj(), j2, j3, this.zzf);
                if (zzxzVar2.zzO() != null) {
                    zzxmVar3.zzc();
                }
                if (this.zzj) {
                    zzxmVar3.zze(j2, this.zzk);
                    i = 0;
                    try {
                        this.zzj = false;
                    } catch (Throwable th2) {
                        th = th2;
                        i2 = i;
                        if (i2 != 1) {
                            zzxmVar = this.zze;
                            if (zzxmVar.zzd() != j) {
                                this.zzh.zza = zzxmVar.zzd();
                            }
                        }
                        zzhk.zza(this.zzd);
                        throw th;
                    }
                } else {
                    i = 0;
                }
                iZzf = i;
                while (iZzf == 0) {
                    try {
                        if (this.zzi) {
                            iZzf = i;
                            break;
                        }
                        try {
                            zzdr zzdrVar = this.zzg;
                            zzdrVar.zzc();
                            iZzf = zzxmVar3.zzf(this.zzh);
                            long jZzd = zzxmVar3.zzd();
                            if (jZzd > zzxzVar2.zzL() + j2) {
                                zzdrVar.zzb();
                                zzxzVar2.zzN().post(zzxzVar2.zzM());
                                j2 = jZzd;
                            }
                        } catch (InterruptedException unused5) {
                            throw new InterruptedIOException();
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        i2 = iZzf;
                        if (i2 != 1) {
                            zzxmVar = this.zze;
                            if (zzxmVar.zzd() != j) {
                                this.zzh.zza = zzxmVar.zzd();
                            }
                        }
                        zzhk.zza(this.zzd);
                        throw th;
                    }
                }
                if (iZzf == 1) {
                    iZzf = i;
                } else if (zzxmVar3.zzd() != -1) {
                    this.zzh.zza = zzxmVar3.zzd();
                }
                zzhk.zza(zzifVar2);
                i7 = i;
            } catch (Throwable th4) {
                th = th4;
                i = i7;
                j = -1;
            }
        }
    }

    final /* synthetic */ void zzd(long j, long j2) {
        this.zzh.zza = j;
        this.zzk = j2;
        this.zzj = true;
        this.zzn = false;
    }

    final /* synthetic */ long zze() {
        return this.zzb;
    }

    final /* synthetic */ zzif zzf() {
        return this.zzd;
    }

    final /* synthetic */ long zzg() {
        return this.zzk;
    }

    final /* synthetic */ zzhm zzh() {
        return this.zzl;
    }

    @Override // com.google.android.gms.internal.ads.zzwi
    public final void zza(zzes zzesVar) {
        long jMax = !this.zzn ? this.zzk : Math.max(this.zza.zzI(true), this.zzk);
        int iZzd = zzesVar.zzd();
        zzags zzagsVar = this.zzm;
        zzagsVar.getClass();
        zzagsVar.zzc(zzesVar, iZzd);
        zzagsVar.zze(jMax, 1, iZzd, 0, null);
        this.zzn = true;
    }
}
