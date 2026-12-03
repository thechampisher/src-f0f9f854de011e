package com.google.android.gms.internal.ads;

import android.util.DisplayMetrics;
import android.view.MotionEvent;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgie extends zzgib {
    private final Map zza;
    private final zzggx zzb;
    private final DisplayMetrics zzc;

    zzgie(zzaww zzawwVar, zzggx zzggxVar, Map map, DisplayMetrics displayMetrics, zzgph zzgphVar) {
        super("NA8MUX6rAUjCGKx9rUTFgjSSf1DpiINd+YP0doYNDEALs4TN457k8C363dzqTadK", "PCTMQTCazx8vfwOeADWxex3OghCCVOE2mHUnvo6dfs0=", zzawwVar, zzggxVar, zzgphVar.zza(123));
        this.zzb = zzggxVar;
        this.zza = map;
        this.zzc = displayMetrics;
    }

    private static long zzb(double d, DisplayMetrics displayMetrics) {
        return Math.round(d / ((double) displayMetrics.density));
    }

    private static boolean zzc(DisplayMetrics displayMetrics) {
        return (displayMetrics == null || displayMetrics.density == 0.0f) ? false : true;
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        Map map = this.zza;
        MotionEvent motionEvent = (MotionEvent) map.get("nv");
        DisplayMetrics displayMetrics = this.zzc;
        Object[] objArr = (Object[]) method.invoke("", motionEvent, displayMetrics);
        objArr.getClass();
        Object[] objArr2 = objArr;
        zzaxs zzaxsVarZza = zzaxt.zza();
        Object obj = objArr2[0];
        if (obj != null && objArr2[1] != null) {
            zzaxsVarZza.zza(((Long) obj).longValue());
            zzaxsVarZza.zzb(((Long) objArr2[1]).longValue());
        }
        Object obj2 = objArr2[2];
        if (obj2 != null) {
            zzaxsVarZza.zzh(((Long) obj2).longValue());
        }
        Object obj3 = objArr2[3];
        if (obj3 != null) {
            zzaxsVarZza.zzf(((Long) obj3).longValue());
        }
        Object obj4 = objArr2[4];
        if (obj4 != null) {
            zzaxsVarZza.zzc(((Long) obj4).longValue());
        }
        Object obj5 = objArr2[5];
        if (obj5 != null) {
            zzaxsVarZza.zzs(((Long) obj5).longValue() != 0 ? 2 : 1);
        }
        Object obj6 = objArr2[6];
        if (obj6 != null) {
            zzaxsVarZza.zzj(((Long) obj6).longValue());
        }
        Object obj7 = objArr2[7];
        if (obj7 != null) {
            zzaxsVarZza.zzi(((Long) obj7).longValue());
        }
        Object obj8 = objArr2[8];
        if (obj8 != null) {
            zzaxsVarZza.zzt(((Long) obj8).longValue() != 0 ? 2 : 1);
        }
        synchronized (zzawwVar) {
            Method methodZzc = this.zzb.zzc("SaLZ3PI3KLapk3KjH7eYd5dku98p0WUh1tO4AoGsvQWwGEzdQ/QHR0bfanvgjofQ", "8QFXbwj4inrmnmsgVXbyBGfJiwZrfjD5+4f07YDIg1Y=");
            if (methodZzc == null) {
                throw null;
            }
            Method method2 = methodZzc;
            Object[] objArr3 = (Object[]) methodZzc.invoke("", (MotionEvent) map.get("nv"), displayMetrics);
            if (objArr3 == null) {
                throw null;
            }
            Object[] objArr4 = objArr3;
            Object obj9 = objArr4[0];
            if (obj9 != null) {
                zzawwVar.zzh(((Long) obj9).longValue());
            }
            Object obj10 = objArr4[1];
            if (obj10 != null) {
                zzawwVar.zzi(((Long) obj10).longValue());
            }
            Object obj11 = objArr4[2];
            if (obj11 != null) {
                zzawwVar.zzj(((Long) obj11).longValue());
            }
            Object obj12 = objArr4[3];
            if (obj12 != null) {
                zzawwVar.zzv(((Long) obj12).longValue());
            }
            Object obj13 = objArr4[4];
            if (obj13 != null) {
                zzawwVar.zzw(((Long) obj13).longValue());
            }
            zzgfr zzgfrVar = (zzgfr) map.get("oe");
            if (zzgfrVar != null) {
                long j = zzgfrVar.zza;
                if (j > 0) {
                    zzawwVar.zzz(j);
                }
                long j2 = zzgfrVar.zzb;
                if (j2 > 0) {
                    zzawwVar.zzy(j2);
                }
                long j3 = zzgfrVar.zzc;
                if (j3 > 0) {
                    zzawwVar.zzx(j3);
                }
                long j4 = zzgfrVar.zzd;
                if (j4 > 0) {
                    zzawwVar.zzA(j4);
                }
            }
            zzgfr zzgfrVar2 = (zzgfr) map.get("oe");
            if (zzgfrVar2 != null && zzgfrVar2.zza != 0 && zzc(displayMetrics)) {
                double d = zzgfrVar2.zze;
                if (displayMetrics == null) {
                    throw null;
                }
                zzaxsVarZza.zzl(zzb(d, displayMetrics));
                zzaxsVarZza.zzm(zzb(zzgfrVar2.zzh - zzgfrVar2.zzf, displayMetrics));
                zzaxsVarZza.zzn(zzb(zzgfrVar2.zzi - zzgfrVar2.zzg, displayMetrics));
                zzaxsVarZza.zzq(zzb(zzgfrVar2.zzf, displayMetrics));
                zzaxsVarZza.zzr(zzb(zzgfrVar2.zzg, displayMetrics));
                MotionEvent motionEvent2 = (MotionEvent) map.get("nv");
                if (motionEvent2 != null) {
                    long jZzb = zzb(((zzgfrVar2.zzf - zzgfrVar2.zzh) + motionEvent2.getRawX()) - motionEvent2.getX(), displayMetrics);
                    if (jZzb != 0) {
                        zzaxsVarZza.zzo(jZzb);
                    }
                    long jZzb2 = zzb(((zzgfrVar2.zzg - zzgfrVar2.zzi) + motionEvent2.getRawY()) - motionEvent2.getY(), displayMetrics);
                    if (jZzb2 != 0) {
                        zzaxsVarZza.zzp(jZzb2);
                    }
                }
            }
            zzawwVar.zzJ(zzaxsVarZza);
            zzgfs[] zzgfsVarArr = (zzgfs[]) map.get("ro");
            if (zzgfsVarArr != null && zzc(displayMetrics)) {
                for (int i = 0; i <= zzgfsVarArr.length - 2; i++) {
                    zzgfs zzgfsVar = zzgfsVarArr[i];
                    zzaxs zzaxsVarZza2 = zzaxt.zza();
                    double d2 = zzgfsVar.zza;
                    if (displayMetrics == null) {
                        throw null;
                    }
                    zzaxsVarZza2.zza(zzb(d2, displayMetrics));
                    zzaxsVarZza2.zzb(zzb(zzgfsVar.zzb, displayMetrics));
                    zzawwVar.zzK((zzaxt) zzaxsVarZza2.zzbu());
                }
            }
        }
    }
}
