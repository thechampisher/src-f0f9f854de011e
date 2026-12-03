package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.common.util.Predicate;
import fi.iki.elonen.NanoHTTPD;
import java.util.Objects;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzbsc implements zzbru, zzbrs {
    private zzcjz zza;

    public zzbsc(Context context, VersionInfoParcel versionInfoParcel, zzazz zzazzVar, com.google.android.gms.ads.internal.zza zzaVar) throws zzcko {
        com.google.android.gms.ads.internal.zzt.zzd();
        zzcjz zzcjzVarZza = zzckp.zza(context, zzcmj.zzb(), "", false, false, null, null, versionInfoParcel, null, null, null, zzbgu.zza(), null, null, null, null, null);
        this.zza = zzcjzVarZza;
        zzcjzVarZza.zzE().setWillNotDraw(true);
    }

    private static final void zzs(Runnable runnable) {
        com.google.android.gms.ads.internal.client.zzay.zza();
        if (com.google.android.gms.ads.internal.util.client.zzf.zzB()) {
            com.google.android.gms.ads.internal.util.zze.zza("runOnUiThread > the UI thread is the main thread, the runnable will be run now");
            runnable.run();
        } else {
            com.google.android.gms.ads.internal.util.zze.zza("runOnUiThread > the UI thread is not the main thread, the runnable will be added to the message queue");
            if (com.google.android.gms.ads.internal.util.zzs.zza.post(runnable)) {
                return;
            }
            com.google.android.gms.ads.internal.util.client.zzo.zzi("runOnUiThread > the runnable could not be placed to the message queue");
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbsd
    public final void zza(final String str) {
        com.google.android.gms.ads.internal.util.zze.zza("invokeJavascript on adWebView from js");
        zzs(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbsb
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzo(str);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzbru
    public final void zzf(String str) {
        String.valueOf(str);
        com.google.android.gms.ads.internal.util.zze.zza("loadJavascript on adWebView from path: ".concat(String.valueOf(str)));
        final String str2 = String.format("<!DOCTYPE html><html><head><script src=\"%s\"></script></head><body></body></html>", str);
        zzs(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbrx
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzp(str2);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzbru
    public final void zzg(final String str) {
        String.valueOf(str);
        com.google.android.gms.ads.internal.util.zze.zza("loadHtmlWrapper on adWebView from path: ".concat(String.valueOf(str)));
        zzs(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbrz
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzr(str);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzbru
    public final void zzh(final String str) {
        com.google.android.gms.ads.internal.util.zze.zza("loadHtml on adWebView from html");
        zzs(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbry
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzq(str);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzbru
    public final void zzi(final zzbrt zzbrtVar) {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzclx zzclxVarZzP = zzcjzVar.zzP();
            Objects.requireNonNull(zzbrtVar);
            zzclxVarZzP.zzH(new zzclw() { // from class: com.google.android.gms.internal.ads.zzbrw
                @Override // com.google.android.gms.internal.ads.zzclw
                public final /* synthetic */ void zza() {
                    zzbrtVar.zza();
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbru
    public final void zzj() {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzcjzVar.destroy();
            this.zza = null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbru
    public final boolean zzk() {
        zzcjz zzcjzVar = this.zza;
        return zzcjzVar == null || zzcjzVar.zzX();
    }

    @Override // com.google.android.gms.internal.ads.zzbru
    public final zzbtb zzl() {
        return new zzbtb(this);
    }

    @Override // com.google.android.gms.internal.ads.zzbta
    public final void zzm(String str, zzbov zzbovVar) {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzcjzVar.zzab(str, new zzbrv(this, zzbovVar));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbta
    public final void zzn(String str, final zzbov zzbovVar) {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzcjzVar.zzad(str, new Predicate() { // from class: com.google.android.gms.internal.ads.zzbsa
                @Override // com.google.android.gms.common.util.Predicate
                public final /* synthetic */ boolean apply(Object obj) {
                    zzbov zzbovVar2 = (zzbov) obj;
                    if (zzbovVar2 instanceof zzbrv) {
                        return ((zzbrv) zzbovVar2).zzb().equals(zzbovVar);
                    }
                    return false;
                }
            });
        }
    }

    final /* synthetic */ void zzo(String str) {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzcjzVar.zza(str);
        }
    }

    final /* synthetic */ void zzp(String str) {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzcjzVar.loadData(str, NanoHTTPD.MIME_HTML, "UTF-8");
        }
    }

    final /* synthetic */ void zzq(String str) {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzcjzVar.loadData(str, NanoHTTPD.MIME_HTML, "UTF-8");
        }
    }

    final /* synthetic */ void zzr(String str) {
        zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            zzcjzVar.loadUrl(str);
        }
    }
}
