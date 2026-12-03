package com.google.android.gms.internal.ads;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.view.Surface;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaco extends Surface {
    private static int zzb;
    private static boolean zzc;
    public final boolean zza;
    private final zzacn zzd;
    private boolean zze;

    /* synthetic */ zzaco(zzacn zzacnVar, SurfaceTexture surfaceTexture, boolean z, byte[] bArr) {
        super(surfaceTexture);
        this.zzd = zzacnVar;
        this.zza = z;
    }

    public static synchronized boolean zza(Context context) {
        int i;
        if (!zzc) {
            try {
                if (zzdw.zza(context)) {
                    i = zzdw.zzb() ? 1 : 2;
                } else {
                    i = 0;
                }
            } catch (zzdv e) {
                String message = e.getMessage();
                String.valueOf(message);
                zzef.zze("PlaceholderSurface", "Failed to determine secure mode due to GL error: ".concat(String.valueOf(message)));
            }
            zzb = i;
            zzc = true;
        }
        return zzb != 0;
    }

    public static zzaco zzb(Context context, boolean z) {
        boolean z2 = true;
        if (z && !zza(context)) {
            z2 = false;
        }
        zzgsj.zzi(z2);
        return new zzacn().zza(z ? zzb : 0);
    }

    @Override // android.view.Surface
    public final void release() {
        super.release();
        zzacn zzacnVar = this.zzd;
        synchronized (zzacnVar) {
            if (!this.zze) {
                zzacnVar.zzb();
                this.zze = true;
            }
        }
    }
}
