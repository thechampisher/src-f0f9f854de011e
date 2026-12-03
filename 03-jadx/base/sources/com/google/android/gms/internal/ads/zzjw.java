package com.google.android.gms.internal.ads;

import android.graphics.SurfaceTexture;
import android.view.SurfaceHolder;
import android.view.TextureView;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzjw implements SurfaceHolder.Callback, TextureView.SurfaceTextureListener, zzadx, zzrk, zzyz, zzvr, zzby, zzev {
    public static final /* synthetic */ int zzb = 0;
    final /* synthetic */ zzla zza;

    /* synthetic */ zzjw(zzla zzlaVar, byte[] bArr) {
        Objects.requireNonNull(zzlaVar);
        this.zza = zzlaVar;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
        zzla zzlaVar = this.zza;
        zzlaVar.zzQ(surfaceTexture);
        zzlaVar.zzS(i, i2);
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        zzla zzlaVar = this.zza;
        zzlaVar.zzR(null);
        zzlaVar.zzS(0, 0);
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i, int i2) {
        this.zza.zzS(i, i2);
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }

    @Override // android.view.SurfaceHolder.Callback
    public final void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
        this.zza.zzS(i2, i3);
    }

    @Override // android.view.SurfaceHolder.Callback
    public final void surfaceCreated(SurfaceHolder surfaceHolder) {
    }

    @Override // android.view.SurfaceHolder.Callback
    public final void surfaceDestroyed(SurfaceHolder surfaceHolder) {
        this.zza.zzS(0, 0);
    }

    @Override // com.google.android.gms.internal.ads.zzev
    public final void zza(zzfc zzfcVar) {
        this.zza.zzP(zzjd.zzc(zzfcVar, 1003));
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zzb(zziu zziuVar) {
        this.zza.zzV().zzN(zziuVar);
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zzc(String str, long j, long j2) {
        this.zza.zzV().zzO(str, j, j2);
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zzd(zzv zzvVar, zziv zzivVar) {
        this.zza.zzV().zzP(zzvVar, zzivVar);
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zze(int i, long j) {
        this.zza.zzV().zzQ(i, j);
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zzf(final zzbv zzbvVar) {
        zzdz zzdzVar = new zzdz() { // from class: com.google.android.gms.internal.ads.zzju
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                int i = zzjw.zzb;
                ((zzaz) obj).zzt(zzbvVar);
            }
        };
        zzee zzeeVarZzU = this.zza.zzU();
        zzeeVarZzU.zzd(25, zzdzVar);
        zzeeVarZzU.zze();
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zzg(Object obj, long j) {
        zzla zzlaVar = this.zza;
        zzlaVar.zzV().zzT(obj, j);
        if (zzlaVar.zzab() == obj) {
            zzee zzeeVarZzU = zzlaVar.zzU();
            zzeeVarZzU.zzd(26, zzjv.zza);
            zzeeVarZzU.zze();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zzh(String str) {
        this.zza.zzV().zzR(str);
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zzi(zziu zziuVar) {
        this.zza.zzV().zzS(zziuVar);
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zzj(long j, int i) {
        this.zza.zzV().zzU(j, i);
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zzk(Exception exc) {
        this.zza.zzV().zzV(exc);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzl(zziu zziuVar) {
        this.zza.zzV().zzC(zziuVar);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzm(String str, long j, long j2) {
        this.zza.zzV().zzD(str, j, j2);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzn(zzv zzvVar, zziv zzivVar) {
        this.zza.zzV().zzE(zzvVar, zzivVar);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzo(long j) {
        this.zza.zzV().zzF(j);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzp(int i, long j, long j2) {
        this.zza.zzV().zzG(i, j, j2);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzq(String str) {
        this.zza.zzV().zzH(str);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzr(zziu zziuVar) {
        this.zza.zzV().zzI(zziuVar);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzs(final boolean z) {
        zzla zzlaVar = this.zza;
        if (zzlaVar.zzac() == z) {
            return;
        }
        zzlaVar.zzad(z);
        zzee zzeeVarZzU = zzlaVar.zzU();
        zzeeVarZzU.zzd(23, new zzdz() { // from class: com.google.android.gms.internal.ads.zzjr
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                int i = zzjw.zzb;
                ((zzaz) obj).zzs(z);
            }
        });
        zzeeVarZzU.zze();
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzt(Exception exc) {
        this.zza.zzV().zzJ(exc);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzu(Exception exc) {
        this.zza.zzV().zzK(exc);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzv(zzrl zzrlVar) {
        this.zza.zzV().zzL(zzrlVar);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzw(zzrl zzrlVar) {
        this.zza.zzV().zzM(zzrlVar);
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzx(final int i) {
        this.zza.zzY().zza(new zzgsa() { // from class: com.google.android.gms.internal.ads.zzjs
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                int i2 = zzjw.zzb;
                return Integer.valueOf(i);
            }
        }, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzjt
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                int i2 = zzjw.zzb;
                return Integer.valueOf(i);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzrk
    public final void zzy(zzis zzisVar) {
        this.zza.zzZ().zza(zzisVar);
    }

    @Override // com.google.android.gms.internal.ads.zzadx
    public final void zzz(zzis zzisVar) {
        this.zza.zzaa().zza(zzisVar);
    }
}
