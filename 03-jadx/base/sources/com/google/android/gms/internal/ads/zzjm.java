package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Build;
import android.os.Looper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzjm {
    public static final /* synthetic */ int zzA = 0;
    final Context zza;
    zzdo zzb;
    zzgtb zzc;
    zzgtb zzd;
    zzgtb zze;
    zzgtb zzf;
    zzgtb zzg;
    zzgsa zzh;
    Looper zzi;
    int zzj;
    zzd zzk;
    int zzl;
    boolean zzm;
    zznb zzn;
    zzna zzo;
    long zzp;
    long zzq;
    int zzr;
    int zzs;
    int zzt;
    int zzu;
    boolean zzv;
    boolean zzw;
    String zzx;
    boolean zzy;
    zziw zzz;

    static {
        String str = zzfk.zza;
        String strZza = zzgrs.zza(Build.DEVICE);
        if (strZza.contains("emulator") || strZza.contains("emu64a") || strZza.contains("emu64x")) {
            return;
        }
        strZza.contains("generic");
    }

    public zzjm(final Context context, final zzmy zzmyVar) {
        zzgtb zzgtbVar = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzjl
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                int i = zzjm.zzA;
                return zzmyVar;
            }
        };
        zzgtb zzgtbVar2 = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzjg
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                int i = zzjm.zzA;
                return new zzwg(context, new zzafb());
            }
        };
        zzgtb zzgtbVar3 = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzjh
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                int i = zzjm.zzA;
                return new zzaaj(context);
            }
        };
        zzjf zzjfVar = zzjf.zza;
        zzgtb zzgtbVar4 = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzji
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                int i = zzjm.zzA;
                return zzabe.zzh(context);
            }
        };
        zzje zzjeVar = zzje.zza;
        context.getClass();
        this.zza = context;
        this.zzc = zzgtbVar;
        this.zzd = zzgtbVar2;
        this.zze = zzgtbVar3;
        this.zzf = zzjfVar;
        this.zzg = zzgtbVar4;
        this.zzh = zzjeVar;
        this.zzi = zzfk.zze();
        this.zzk = zzd.zza;
        this.zzl = 1;
        this.zzm = true;
        this.zzn = zznb.zzc;
        this.zzo = zzna.zza;
        this.zzz = new zziw(0.97f, 1.03f, 1000L, 1.0E-7f, zzfk.zzq(20L), zzfk.zzq(500L), 0.999f, null);
        this.zzb = zzdo.zza;
        this.zzp = 500L;
        this.zzq = 2000L;
        this.zzr = 600000;
        this.zzs = Integer.MAX_VALUE;
        this.zzt = Integer.MAX_VALUE;
        this.zzu = 600000;
        this.zzv = true;
        this.zzx = "";
        this.zzj = -1000;
        if (Build.VERSION.SDK_INT >= 35) {
            int i = zzjc.zza;
        }
        this.zzy = true;
    }
}
