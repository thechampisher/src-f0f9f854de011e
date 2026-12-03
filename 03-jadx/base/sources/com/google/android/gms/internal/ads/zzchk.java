package com.google.android.gms.internal.ads;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.net.Uri;
import android.view.Surface;
import android.view.TextureView;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzchk extends zzcfy implements TextureView.SurfaceTextureListener, zzcgi {
    private final zzcgs zzc;
    private final zzcgt zzd;
    private final zzcgr zze;
    private final zzdyq zzf;
    private zzcfx zzg;
    private Surface zzh;
    private zzcgj zzi;
    private String zzj;
    private String[] zzk;
    private boolean zzl;
    private int zzm;
    private zzcgq zzn;
    private final boolean zzo;
    private boolean zzp;
    private boolean zzq;
    private int zzr;
    private int zzs;
    private float zzt;

    public zzchk(Context context, zzcgt zzcgtVar, zzcgs zzcgsVar, boolean z, boolean z2, zzcgr zzcgrVar, zzdyq zzdyqVar) {
        super(context);
        this.zzm = 1;
        this.zzc = zzcgsVar;
        this.zzd = zzcgtVar;
        this.zzo = z;
        this.zze = zzcgrVar;
        zzcgtVar.zza(this);
        this.zzf = zzdyqVar;
    }

    private final boolean zzT() {
        zzcgj zzcgjVar = this.zzi;
        return (zzcgjVar == null || !zzcgjVar.zzB() || this.zzl) ? false : true;
    }

    private final boolean zzU() {
        return zzT() && this.zzm != 1;
    }

    private final void zzV(boolean z, Integer num) {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null && !z) {
            zzcgjVar.zzn(num);
            return;
        }
        if (this.zzj == null || this.zzh == null) {
            return;
        }
        if (z) {
            if (!zzT()) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("No valid ExoPlayerAdapter exists when switch source.");
                return;
            } else {
                zzcgjVar.zzw();
                zzW();
            }
        }
        if (this.zzj.startsWith("cache:")) {
            zzcif zzcifVarZzr = this.zzc.zzr(this.zzj);
            if (zzcifVarZzr instanceof zzcio) {
                zzcgj zzcgjVarZza = ((zzcio) zzcifVarZzr).zza();
                this.zzi = zzcgjVarZza;
                zzcgjVarZza.zzn(num);
                if (!this.zzi.zzB()) {
                    int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("Precached video player has been released.");
                    return;
                }
            } else {
                if (!(zzcifVarZzr instanceof zzcil)) {
                    String str = this.zzj;
                    String.valueOf(str);
                    String strValueOf = String.valueOf(str);
                    int i3 = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("Stream cache miss: ".concat(strValueOf));
                    return;
                }
                zzcil zzcilVar = (zzcil) zzcifVarZzr;
                String strZzF = zzF();
                ByteBuffer byteBufferZzu = zzcilVar.zzu();
                boolean zZzt = zzcilVar.zzt();
                String strZzs = zzcilVar.zzs();
                if (strZzs == null) {
                    int i4 = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("Stream cache URL is null.");
                    return;
                } else {
                    zzcgj zzcgjVarZzE = zzE(num);
                    this.zzi = zzcgjVarZzE;
                    zzcgjVarZzE.zzr(new Uri[]{Uri.parse(strZzs)}, strZzF, byteBufferZzu, zZzt);
                }
            }
        } else {
            this.zzi = zzE(num);
            String strZzF2 = zzF();
            Uri[] uriArr = new Uri[this.zzk.length];
            int i5 = 0;
            while (true) {
                String[] strArr = this.zzk;
                if (i5 >= strArr.length) {
                    break;
                }
                uriArr[i5] = Uri.parse(strArr[i5]);
                i5++;
            }
            this.zzi.zzq(uriArr, strZzF2);
        }
        this.zzi.zzs(this);
        zzX(this.zzh, false);
        if (this.zzi.zzB()) {
            int iZzC = this.zzi.zzC();
            this.zzm = iZzC;
            if (iZzC == 3) {
                zzY();
            }
        }
    }

    private final void zzW() {
        if (this.zzi != null) {
            zzX(null, true);
            zzcgj zzcgjVar = this.zzi;
            if (zzcgjVar != null) {
                zzcgjVar.zzs(null);
                this.zzi.zzt();
                this.zzi = null;
            }
            this.zzm = 1;
            this.zzl = false;
            this.zzp = false;
            this.zzq = false;
        }
    }

    private final void zzX(Surface surface, boolean z) {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Trying to set surface before player is initialized.");
            return;
        }
        try {
            zzcgjVar.zzu(surface, z);
        } catch (IOException e) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("", e);
        }
    }

    private final void zzY() {
        if (this.zzp) {
            return;
        }
        this.zzp = true;
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcgx
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzH();
            }
        });
        zzq();
        this.zzd.zzb();
        if (this.zzq) {
            zze();
        }
    }

    private static String zzZ(String str, Exception exc) {
        String canonicalName = exc.getClass().getCanonicalName();
        String message = exc.getMessage();
        int length = String.valueOf(canonicalName).length();
        StringBuilder sb = new StringBuilder(str.length() + 1 + length + 1 + String.valueOf(message).length());
        sb.append(str);
        sb.append("/");
        sb.append(canonicalName);
        sb.append(":");
        sb.append(message);
        return sb.toString();
    }

    private final void zzaa() {
        zzab(this.zzr, this.zzs);
    }

    private final void zzab(int i, int i2) {
        float f = i2 > 0 ? i / i2 : 1.0f;
        if (this.zzt != f) {
            this.zzt = f;
            requestLayout();
        }
    }

    private final void zzac() {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            zzcgjVar.zzM(true);
        }
    }

    private final void zzad() {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            zzcgjVar.zzM(false);
        }
    }

    @Override // android.view.TextureView, android.view.View
    protected final void onAttachedToWindow() {
        super.onAttachedToWindow();
        setSurfaceTextureListener(this);
    }

    @Override // android.view.View
    protected final void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int measuredWidth = getMeasuredWidth();
        int measuredHeight = getMeasuredHeight();
        float f = this.zzt;
        if (f != 0.0f && this.zzn == null) {
            float f2 = measuredWidth;
            float f3 = f2 / measuredHeight;
            if (f > f3) {
                measuredHeight = (int) (f2 / f);
            }
            if (f < f3) {
                measuredWidth = (int) (measuredHeight * f);
            }
        }
        setMeasuredDimension(measuredWidth, measuredHeight);
        zzcgq zzcgqVar = this.zzn;
        if (zzcgqVar != null) {
            zzcgqVar.zzc(measuredWidth, measuredHeight);
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
        zzdyq zzdyqVar;
        if (this.zzo) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoJ)).booleanValue() && (zzdyqVar = this.zzf) != null) {
                zzdyp zzdypVarZza = zzdyqVar.zza();
                zzdypVarZza.zzc("action", "svp_aepv");
                zzdypVarZza.zzd();
            }
            zzcgq zzcgqVar = new zzcgq(getContext());
            this.zzn = zzcgqVar;
            zzcgqVar.zzb(surfaceTexture, i, i2);
            zzcgq zzcgqVar2 = this.zzn;
            zzcgqVar2.start();
            SurfaceTexture surfaceTextureZze = zzcgqVar2.zze();
            if (surfaceTextureZze != null) {
                surfaceTexture = surfaceTextureZze;
            } else {
                this.zzn.zzd();
                this.zzn = null;
            }
        }
        Surface surface = new Surface(surfaceTexture);
        this.zzh = surface;
        if (this.zzi == null) {
            zzV(false, null);
        } else {
            zzX(surface, true);
            if (!this.zze.zza) {
                zzac();
            }
        }
        if (this.zzr == 0 || this.zzs == 0) {
            zzab(i, i2);
        } else {
            zzaa();
        }
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzche
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzM();
            }
        });
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        zzf();
        zzcgq zzcgqVar = this.zzn;
        if (zzcgqVar != null) {
            zzcgqVar.zzd();
            this.zzn = null;
        }
        if (this.zzi != null) {
            zzad();
            Surface surface = this.zzh;
            if (surface != null) {
                surface.release();
            }
            this.zzh = null;
            zzX(null, true);
        }
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzchg
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzO();
            }
        });
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, final int i, final int i2) {
        zzcgq zzcgqVar = this.zzn;
        if (zzcgqVar != null) {
            zzcgqVar.zzc(i, i2);
        }
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzchf
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzN(i, i2);
            }
        });
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
        this.zzd.zzd(this);
        this.zza.zzb(surfaceTexture, this.zzg);
    }

    @Override // android.view.View
    protected final void onWindowVisibilityChanged(final int i) {
        StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 46);
        sb.append("AdExoPlayerView3 window visibility changed to ");
        sb.append(i);
        com.google.android.gms.ads.internal.util.zze.zza(sb.toString());
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzchh
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzP(i);
            }
        });
        super.onWindowVisibilityChanged(i);
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzA(int i) {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            zzcgjVar.zzy(i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzB(int i) {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            zzcgjVar.zzz(i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzC(int i) {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            zzcgjVar.zzA(i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgi
    public final void zzD() {
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcgz
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzS();
            }
        });
    }

    final zzcgj zzE(Integer num) {
        zzcgr zzcgrVar = this.zze;
        zzcgs zzcgsVar = this.zzc;
        zzcjh zzcjhVar = new zzcjh(zzcgsVar.getContext(), zzcgrVar, zzcgsVar, num);
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzh("ExoPlayerAdapter initialized.");
        return zzcjhVar;
    }

    final String zzF() {
        zzcgs zzcgsVar = this.zzc;
        return com.google.android.gms.ads.internal.zzt.zzc().zze(zzcgsVar.getContext(), zzcgsVar.zzs().afmaVersion);
    }

    final /* synthetic */ void zzG() {
        float fZzc = this.zzb.zzc();
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Trying to set volume before player is initialized.");
            return;
        }
        try {
            zzcgjVar.zzv(fZzc, false);
        } catch (IOException e) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("", e);
        }
    }

    final /* synthetic */ void zzH() {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.zzb();
        }
    }

    final /* synthetic */ void zzI() {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.zze();
        }
    }

    final /* synthetic */ void zzJ(String str) {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.zzf("ExoPlayerAdapter error", str);
        }
    }

    final /* synthetic */ void zzK() {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.zzc();
        }
    }

    final /* synthetic */ void zzL() {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.zzd();
        }
    }

    final /* synthetic */ void zzM() {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.zza();
        }
    }

    final /* synthetic */ void zzN(int i, int i2) {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.zzj(i, i2);
        }
    }

    final /* synthetic */ void zzO() {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.zzh();
        }
    }

    final /* synthetic */ void zzP(int i) {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.onWindowVisibilityChanged(i);
        }
    }

    final /* synthetic */ void zzQ(boolean z, long j) {
        this.zzc.zzu(z, j);
    }

    final /* synthetic */ void zzR(String str) {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.zzg("ExoPlayerAdapter exception", str);
        }
    }

    final /* synthetic */ void zzS() {
        zzcfx zzcfxVar = this.zzg;
        if (zzcfxVar != null) {
            zzcfxVar.zzk();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final String zza() {
        return "ExoPlayer/2".concat(true != this.zzo ? "" : " spherical");
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzb(zzcfx zzcfxVar) {
        this.zzg = zzcfxVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzc(String str) {
        if (str != null) {
            zzx(str, null, null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzd() {
        if (zzT()) {
            this.zzi.zzw();
            zzW();
        }
        zzcgt zzcgtVar = this.zzd;
        zzcgtVar.zzf();
        this.zzb.zze();
        zzcgtVar.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zze() {
        if (!zzU()) {
            this.zzq = true;
            return;
        }
        if (this.zze.zza) {
            zzac();
        }
        this.zzi.zzE(true);
        this.zzd.zze();
        this.zzb.zzd();
        this.zza.zza();
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzchc
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzK();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzf() {
        if (zzU()) {
            if (this.zze.zza) {
                zzad();
            }
            this.zzi.zzE(false);
            this.zzd.zzf();
            this.zzb.zze();
            com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzchd
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzL();
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final int zzg() {
        if (zzU()) {
            return (int) this.zzi.zzH();
        }
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final int zzh() {
        if (zzU()) {
            return (int) this.zzi.zzD();
        }
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzi(int i) {
        if (zzU()) {
            this.zzi.zzx(i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzj(float f, float f2) {
        zzcgq zzcgqVar = this.zzn;
        if (zzcgqVar != null) {
            zzcgqVar.zzf(f, f2);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final int zzk() {
        return this.zzr;
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final int zzl() {
        return this.zzs;
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final long zzm() {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            return zzcgjVar.zzI();
        }
        return -1L;
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final long zzn() {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            return zzcgjVar.zzJ();
        }
        return -1L;
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final long zzo() {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            return zzcgjVar.zzK();
        }
        return -1L;
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final int zzp() {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            return zzcgjVar.zzL();
        }
        return -1;
    }

    @Override // com.google.android.gms.internal.ads.zzcfy, com.google.android.gms.internal.ads.zzcgv
    public final void zzq() {
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzchj
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzG();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzcgi
    public final void zzr(final boolean z, final long j) {
        if (this.zzc != null) {
            zzcew.zzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzchi
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzQ(z, j);
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgi
    public final void zzs(int i) {
        if (this.zzm != i) {
            this.zzm = i;
            if (i == 3) {
                zzY();
                return;
            }
            if (i != 4) {
                return;
            }
            if (this.zze.zza) {
                zzad();
            }
            this.zzd.zzf();
            this.zzb.zze();
            com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcha
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzI();
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcgi
    public final void zzt(int i, int i2) {
        this.zzr = i;
        this.zzs = i2;
        zzaa();
    }

    @Override // com.google.android.gms.internal.ads.zzcgi
    public final void zzu(String str, Exception exc) {
        final String strZzZ = zzZ(str, exc);
        String strConcat = "ExoPlayerAdapter error: ".concat(strZzZ);
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzi(strConcat);
        this.zzl = true;
        if (this.zze.zza) {
            zzad();
        }
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzchb
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzJ(strZzZ);
            }
        });
        com.google.android.gms.ads.internal.zzt.zzh().zzh(exc, "AdExoPlayerView.onError");
    }

    @Override // com.google.android.gms.internal.ads.zzcgi
    public final void zzv(String str, Exception exc) {
        final String strZzZ = zzZ("onLoadException", exc);
        String strConcat = "ExoPlayerAdapter exception: ".concat(strZzZ);
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzi(strConcat);
        com.google.android.gms.ads.internal.zzt.zzh().zzh(exc, "AdExoPlayerView.onException");
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcgy
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzR(strZzZ);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final Integer zzw() {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            return zzcgjVar.zzj();
        }
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzy(int i) {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            zzcgjVar.zzF(i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzz(int i) {
        zzcgj zzcgjVar = this.zzi;
        if (zzcgjVar != null) {
            zzcgjVar.zzG(i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfy
    public final void zzx(String str, String[] strArr, Integer num) {
        if (str == null) {
            return;
        }
        if (strArr == null) {
            this.zzk = new String[]{str};
        } else {
            this.zzk = (String[]) Arrays.copyOf(strArr, strArr.length);
        }
        String str2 = this.zzj;
        boolean z = false;
        if (this.zze.zzk && str2 != null && !str.equals(str2) && this.zzm == 4) {
            z = true;
        }
        this.zzj = str;
        zzV(z, num);
    }
}
