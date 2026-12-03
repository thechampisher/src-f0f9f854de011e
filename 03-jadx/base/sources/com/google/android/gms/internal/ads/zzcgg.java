package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.NotificationCompat;
import androidx.core.internal.view.SupportMenu;
import androidx.core.view.InputDeviceCompat;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import com.google.android.gms.ads.impl.R;
import com.google.android.gms.common.internal.Preconditions;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.HashMap;
import java.util.Objects;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzcgg extends FrameLayout implements zzcfx {
    final zzcgu zza;
    private final zzcgs zzb;
    private final FrameLayout zzc;
    private final View zzd;
    private final zzbik zze;
    private final long zzf;
    private final zzcfy zzg;
    private boolean zzh;
    private boolean zzi;
    private boolean zzj;
    private boolean zzk;
    private long zzl;
    private long zzm;
    private String zzn;
    private String[] zzo;
    private Bitmap zzp;
    private final ImageView zzq;
    private boolean zzr;

    public zzcgg(Context context, zzcgs zzcgsVar, int i, boolean z, zzbik zzbikVar, zzcgr zzcgrVar, zzdyq zzdyqVar) {
        zzcfy zzcfwVar;
        zzbik zzbikVar2;
        zzcfy zzcjoVar;
        super(context);
        this.zzb = zzcgsVar;
        this.zze = zzbikVar;
        FrameLayout frameLayout = new FrameLayout(context);
        this.zzc = frameLayout;
        addView(frameLayout, new FrameLayout.LayoutParams(-1, -1));
        Preconditions.checkNotNull(zzcgsVar.zzk());
        zzcfz zzcfzVar = zzcgsVar.zzk().zza;
        zzcgt zzcgtVar = new zzcgt(context, zzcgsVar.zzs(), zzcgsVar.zzm(), zzbikVar, zzcgsVar.zzi());
        if (i == 3) {
            zzcjoVar = new zzcjo(context, zzcgtVar);
            zzbikVar2 = zzbikVar;
        } else {
            if (i == 2) {
                zzcfwVar = new zzchk(context, zzcgtVar, zzcgsVar, z, zzcgk.zza(zzcgsVar), zzcgrVar, zzdyqVar);
                zzbikVar2 = zzbikVar;
            } else {
                zzbikVar2 = zzbikVar;
                zzcfwVar = new zzcfw(context, zzcgsVar, z, zzcgk.zza(zzcgsVar), zzcgrVar, new zzcgt(context, zzcgsVar.zzs(), zzcgsVar.zzm(), zzbikVar, zzcgsVar.zzi()), zzdyqVar);
            }
            zzcjoVar = zzcfwVar;
        }
        this.zzg = zzcjoVar;
        View view = new View(context);
        this.zzd = view;
        view.setBackgroundColor(0);
        frameLayout.addView(zzcjoVar, new FrameLayout.LayoutParams(-1, -1, 17));
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzau)).booleanValue()) {
            frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
            frameLayout.bringChildToFront(view);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzar)).booleanValue()) {
            zzD();
        }
        this.zzq = new ImageView(context);
        this.zzf = ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzaw)).longValue();
        boolean zBooleanValue = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzat)).booleanValue();
        this.zzk = zBooleanValue;
        if (zzbikVar2 != null) {
            zzbikVar2.zzd("spinner_used", true != zBooleanValue ? SessionDescription.SUPPORTED_SDP_VERSION : "1");
        }
        this.zza = new zzcgu(this);
        zzcjoVar.zzb(this);
    }

    private final boolean zzJ() {
        return this.zzq.getParent() != null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzK, reason: merged with bridge method [inline-methods] */
    public final void zzI(String str, String... strArr) {
        HashMap map = new HashMap();
        Integer numZzl = zzl();
        if (numZzl != null) {
            map.put("playerId", numZzl.toString());
        }
        map.put(NotificationCompat.CATEGORY_EVENT, str);
        String str2 = null;
        for (String str3 : strArr) {
            if (str2 == null) {
                str2 = str3;
            } else {
                map.put(str2, str3);
                str2 = null;
            }
        }
        this.zzb.zze("onVideoEvent", map);
    }

    private final void zzL() {
        zzcgs zzcgsVar = this.zzb;
        if (zzcgsVar.zzj() == null || !this.zzi || this.zzj) {
            return;
        }
        zzcgsVar.zzj().getWindow().clearFlags(128);
        this.zzi = false;
    }

    public final void finalize() throws Throwable {
        try {
            this.zza.zza();
            final zzcfy zzcfyVar = this.zzg;
            if (zzcfyVar != null) {
                zzhbf zzhbfVar = zzcew.zzf;
                Objects.requireNonNull(zzcfyVar);
                zzhbfVar.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcgd
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        zzcfyVar.zzd();
                    }
                });
            }
        } finally {
            super.finalize();
        }
    }

    @Override // android.view.View
    public final void onWindowFocusChanged(final boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            this.zza.zzb();
        } else {
            this.zza.zza();
            this.zzm = this.zzl;
        }
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcgf
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzG(z);
            }
        });
    }

    @Override // android.view.View, com.google.android.gms.internal.ads.zzcfx
    public final void onWindowVisibilityChanged(int i) {
        boolean z;
        super.onWindowVisibilityChanged(i);
        if (i == 0) {
            this.zza.zzb();
            z = true;
        } else {
            this.zza.zza();
            this.zzm = this.zzl;
            z = false;
        }
        com.google.android.gms.ads.internal.util.zzs.zza.post(new zzcgc(this, z));
    }

    public final void zzA(int i) {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zzB(i);
    }

    public final void zzB(int i) {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zzC(i);
    }

    public final void zzC(MotionEvent motionEvent) {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.dispatchTouchEvent(motionEvent);
    }

    public final void zzD() {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        TextView textView = new TextView(zzcfyVar.getContext());
        Resources resourcesZzf = com.google.android.gms.ads.internal.zzt.zzh().zzf();
        String string = resourcesZzf == null ? "AdMob - " : resourcesZzf.getString(R.string.watermark_label_prefix);
        String strZza = zzcfyVar.zza();
        String.valueOf(string);
        textView.setText(String.valueOf(string).concat(strZza));
        textView.setTextColor(SupportMenu.CATEGORY_MASK);
        textView.setBackgroundColor(InputDeviceCompat.SOURCE_ANY);
        FrameLayout frameLayout = this.zzc;
        frameLayout.addView(textView, new FrameLayout.LayoutParams(-2, -2, 17));
        frameLayout.bringChildToFront(textView);
    }

    public final void zzE() {
        this.zza.zza();
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar != null) {
            zzcfyVar.zzd();
        }
        zzL();
    }

    final void zzF() {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        long jZzh = zzcfyVar.zzh();
        if (this.zzl == jZzh || jZzh <= 0) {
            return;
        }
        float f = jZzh / 1000.0f;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcB)).booleanValue()) {
            zzI("timeupdate", "time", String.valueOf(f), "totalBytes", String.valueOf(zzcfyVar.zzo()), "qoeCachedBytes", String.valueOf(zzcfyVar.zzn()), "qoeLoadedBytes", String.valueOf(zzcfyVar.zzm()), "droppedFrames", String.valueOf(zzcfyVar.zzp()), "reportTime", String.valueOf(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis()));
        } else {
            zzI("timeupdate", "time", String.valueOf(f));
        }
        this.zzl = jZzh;
    }

    final /* synthetic */ void zzG(boolean z) {
        zzI("windowFocusChanged", "hasWindowFocus", String.valueOf(z));
    }

    final /* synthetic */ void zzH() {
        zzI("firstFrameRendered", new String[0]);
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zza() {
        this.zza.zzb();
        com.google.android.gms.ads.internal.util.zzs.zza.post(new zzcga(this));
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zzb() {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar != null && this.zzm == 0) {
            zzI("canplaythrough", TypedValues.TransitionType.S_DURATION, String.valueOf(zzcfyVar.zzg() / 1000.0f), "videoWidth", String.valueOf(zzcfyVar.zzk()), "videoHeight", String.valueOf(zzcfyVar.zzl()));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zzc() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcD)).booleanValue()) {
            this.zza.zzb();
        }
        zzcgs zzcgsVar = this.zzb;
        if (zzcgsVar.zzj() != null && !this.zzi) {
            boolean z = (zzcgsVar.zzj().getWindow().getAttributes().flags & 128) != 0;
            this.zzj = z;
            if (!z) {
                zzcgsVar.zzj().getWindow().addFlags(128);
                this.zzi = true;
            }
        }
        this.zzh = true;
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zzd() {
        zzI("pause", new String[0]);
        zzL();
        this.zzh = false;
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zze() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcD)).booleanValue()) {
            this.zza.zza();
        }
        zzI("ended", new String[0]);
        zzL();
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zzf(String str, String str2) {
        zzI("error", "what", str, "extra", str2);
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zzg(String str, String str2) {
        zzI("exception", "what", "ExoPlayerAdapter exception", "extra", str2);
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zzh() {
        if (this.zzr && this.zzp != null && !zzJ()) {
            ImageView imageView = this.zzq;
            imageView.setImageBitmap(this.zzp);
            imageView.invalidate();
            FrameLayout frameLayout = this.zzc;
            frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
            frameLayout.bringChildToFront(imageView);
        }
        this.zza.zza();
        this.zzm = this.zzl;
        com.google.android.gms.ads.internal.util.zzs.zza.post(new zzcgb(this));
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zzi() {
        if (this.zzh && zzJ()) {
            this.zzc.removeView(this.zzq);
        }
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null || this.zzp == null) {
            return;
        }
        long jElapsedRealtime = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime();
        if (zzcfyVar.getBitmap(this.zzp) != null) {
            this.zzr = true;
        }
        long jElapsedRealtime2 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
        if (com.google.android.gms.ads.internal.util.zze.zzc()) {
            StringBuilder sb = new StringBuilder(String.valueOf(jElapsedRealtime2).length() + 26);
            sb.append("Spinner frame grab took ");
            sb.append(jElapsedRealtime2);
            sb.append(TranslateLanguage.MALAY);
            com.google.android.gms.ads.internal.util.zze.zza(sb.toString());
        }
        if (jElapsedRealtime2 > this.zzf) {
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Spinner frame grab crossed jank threshold! Suspending spinner.");
            this.zzk = false;
            this.zzp = null;
            zzbik zzbikVar = this.zze;
            if (zzbikVar != null) {
                zzbikVar.zzd("spinner_jank", Long.toString(jElapsedRealtime2));
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zzj(int i, int i2) {
        if (this.zzk) {
            zzbhm zzbhmVar = zzbhv.zzav;
            int iMax = Math.max(i / ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).intValue(), 1);
            int iMax2 = Math.max(i2 / ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).intValue(), 1);
            Bitmap bitmap = this.zzp;
            if (bitmap != null && bitmap.getWidth() == iMax && this.zzp.getHeight() == iMax2) {
                return;
            }
            this.zzp = Bitmap.createBitmap(iMax, iMax2, Bitmap.Config.ARGB_8888);
            this.zzr = false;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcfx
    public final void zzk() {
        this.zzd.setVisibility(4);
        com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcge
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzH();
            }
        });
    }

    public final Integer zzl() {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar != null) {
            return zzcfyVar.zzw();
        }
        return null;
    }

    public final void zzm(int i) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzau)).booleanValue()) {
            this.zzc.setBackgroundColor(i);
            this.zzd.setBackgroundColor(i);
        }
    }

    public final void zzn(int i, int i2, int i3, int i4) {
        if (com.google.android.gms.ads.internal.util.zze.zzc()) {
            int length = String.valueOf(i).length();
            StringBuilder sb = new StringBuilder(length + 25 + String.valueOf(i2).length() + 3 + String.valueOf(i3).length() + 3 + String.valueOf(i4).length());
            sb.append("Set video bounds to x:");
            sb.append(i);
            sb.append(";y:");
            sb.append(i2);
            sb.append(";w:");
            sb.append(i3);
            sb.append(";h:");
            sb.append(i4);
            com.google.android.gms.ads.internal.util.zze.zza(sb.toString());
        }
        if (i3 == 0 || i4 == 0) {
            return;
        }
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(i3, i4);
        layoutParams.setMargins(i, i2, 0, 0);
        this.zzc.setLayoutParams(layoutParams);
        requestLayout();
    }

    public final void zzo(String str, String[] strArr) {
        this.zzn = str;
        this.zzo = strArr;
    }

    public final void zzp(float f, float f2) {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar != null) {
            zzcfyVar.zzj(f, f2);
        }
    }

    public final void zzq(Integer num) {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        if (TextUtils.isEmpty(this.zzn)) {
            zzI("no_src", new String[0]);
        } else {
            zzcfyVar.zzx(this.zzn, this.zzo, num);
        }
    }

    public final void zzr() {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zzf();
    }

    public final void zzs() {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zze();
    }

    public final void zzt(int i) {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zzi(i);
    }

    public final void zzu() {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zzb.zza(true);
        zzcfyVar.zzq();
    }

    public final void zzv() {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zzb.zza(false);
        zzcfyVar.zzq();
    }

    public final void zzw(float f) {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zzb.zzb(f);
        zzcfyVar.zzq();
    }

    public final void zzx(int i) {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zzy(i);
    }

    public final void zzy(int i) {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zzz(i);
    }

    public final void zzz(int i) {
        zzcfy zzcfyVar = this.zzg;
        if (zzcfyVar == null) {
            return;
        }
        zzcfyVar.zzA(i);
    }
}
