package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import androidx.media3.common.PlaybackException;
import dalvik.system.DexClassLoader;
import java.io.File;
import java.security.GeneralSecurityException;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfya {
    private static final HashMap zza = new HashMap();
    private final Context zzb;
    private final zzfyb zzc;
    private final zzfwh zzd;
    private final zzfwc zze;
    private final boolean zzf;
    private zzfxp zzg;
    private final Object zzh = new Object();

    public zzfya(Context context, zzfyb zzfybVar, zzfwh zzfwhVar, zzfwc zzfwcVar, boolean z) {
        this.zzb = context;
        this.zzc = zzfybVar;
        this.zzd = zzfwhVar;
        this.zze = zzfwcVar;
        this.zzf = z;
    }

    private final synchronized Class zzd(zzfxq zzfxqVar) throws zzfxz {
        if (zzfxqVar.zza() == null) {
            throw new zzfxz(4010, "mc");
        }
        String strZza = zzfxqVar.zza().zza();
        HashMap map = zza;
        Class cls = (Class) map.get(strZza);
        if (cls != null) {
            return cls;
        }
        try {
            if (!this.zze.zza(zzfxqVar.zzb())) {
                throw new zzfxz(2026, "VM did not pass signature verification");
            }
            try {
                File fileZzc = zzfxqVar.zzc();
                if (!fileZzc.exists()) {
                    fileZzc.mkdirs();
                }
                Class clsLoadClass = new DexClassLoader(zzfxqVar.zzb().getAbsolutePath(), fileZzc.getAbsolutePath(), null, this.zzb.getClassLoader()).loadClass("com.google.ccc.abuse.droidguard.DroidGuard");
                map.put(strZza, clsLoadClass);
                return clsLoadClass;
            } catch (ClassNotFoundException | IllegalArgumentException | SecurityException e) {
                throw new zzfxz(2008, e);
            }
        } catch (GeneralSecurityException e2) {
            throw new zzfxz(2026, e2);
        }
    }

    public final boolean zza(zzfxq zzfxqVar) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        try {
            try {
                zzfxp zzfxpVar = new zzfxp(zzd(zzfxqVar).getDeclaredConstructor(Context.class, String.class, byte[].class, Object.class, Bundle.class, Integer.TYPE).newInstance(this.zzb, "msa-r", zzfxqVar.zzd(), null, new Bundle(), 2), zzfxqVar, this.zzc, this.zzd, this.zzf);
                if (!zzfxpVar.zzf()) {
                    throw new zzfxz(4000, "init failed");
                }
                int iZzh = zzfxpVar.zzh();
                if (iZzh != 0) {
                    StringBuilder sb = new StringBuilder(String.valueOf(iZzh).length() + 4);
                    sb.append("ci: ");
                    sb.append(iZzh);
                    throw new zzfxz(PlaybackException.ERROR_CODE_DECODER_INIT_FAILED, sb.toString());
                }
                synchronized (this.zzh) {
                    zzfxp zzfxpVar2 = this.zzg;
                    if (zzfxpVar2 != null) {
                        try {
                            zzfxpVar2.zzg();
                        } catch (zzfxz e) {
                            this.zzd.zzc(e.zza(), -1L, e);
                        }
                        this.zzg = zzfxpVar;
                    } else {
                        this.zzg = zzfxpVar;
                    }
                    throw th;
                }
                this.zzd.zzb(3000, System.currentTimeMillis() - jCurrentTimeMillis);
                return true;
            } catch (Exception e2) {
                throw new zzfxz(2004, e2);
            }
        } catch (zzfxz e3) {
            this.zzd.zzc(e3.zza(), System.currentTimeMillis() - jCurrentTimeMillis, e3);
            return false;
        } catch (Exception e4) {
            this.zzd.zzc(4010, System.currentTimeMillis() - jCurrentTimeMillis, e4);
            return false;
        }
    }

    public final zzfwk zzb() {
        zzfxp zzfxpVar;
        synchronized (this.zzh) {
            zzfxpVar = this.zzg;
        }
        return zzfxpVar;
    }

    public final zzfxq zzc() {
        synchronized (this.zzh) {
            zzfxp zzfxpVar = this.zzg;
            if (zzfxpVar == null) {
                return null;
            }
            return zzfxpVar.zze();
        }
    }
}
