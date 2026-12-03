package com.google.android.gms.internal.ads;

import android.os.ConditionVariable;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.Random;
import java.util.concurrent.ThreadLocalRandom;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzazt {
    protected volatile Boolean zzb;
    private final zzbbc zzc;
    private static final ConditionVariable zzd = new ConditionVariable();
    protected static volatile zzfyd zza = null;
    private static volatile Random zze = null;

    public zzazt(zzbbc zzbbcVar) {
        this.zzc = zzbbcVar;
        zzbbcVar.zzd().execute(new zzazs(this));
    }

    public static final int zzd() {
        try {
            return ThreadLocalRandom.current().nextInt();
        } catch (RuntimeException unused) {
            if (zze == null) {
                synchronized (zzazt.class) {
                    if (zze == null) {
                        zze = new Random();
                    }
                }
            }
            return zze.nextInt();
        }
    }

    public final void zza(int i, int i2, long j, String str, Exception exc) {
        try {
            zzd.block();
            if (!this.zzb.booleanValue() || zza == null) {
                return;
            }
            zzawc zzawcVarZza = zzawg.zza();
            zzawcVarZza.zza(this.zzc.zza.getPackageName());
            zzawcVarZza.zzb(j);
            if (str != null) {
                zzawcVarZza.zze(str);
            }
            if (exc != null) {
                StringWriter stringWriter = new StringWriter();
                exc.printStackTrace(new PrintWriter(stringWriter));
                zzawcVarZza.zzc(stringWriter.toString());
                zzawcVarZza.zzd(exc.getClass().getName());
            }
            zzfyc zzfycVarZza = zza.zza(((zzawg) zzawcVarZza.zzbu()).zzaN());
            zzfycVarZza.zzc(i);
            if (i2 != -1) {
                zzfycVarZza.zzb(i2);
            }
            zzfycVarZza.zza();
        } catch (Exception unused) {
        }
    }

    final /* synthetic */ zzbbc zzb() {
        return this.zzc;
    }
}
