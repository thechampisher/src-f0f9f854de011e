package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.RemoteException;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgqr {
    public static final /* synthetic */ int zzb = 0;
    private static final zzgrj zzc = new zzgrj("OverlayDisplayService");
    private static final Intent zzd = new Intent("com.google.android.play.core.lmd.BIND_OVERLAY_DISPLAY_SERVICE").setPackage("com.android.vending");
    final zzgri zza;
    private final String zze;

    zzgqr(Context context) {
        if (zzgrl.zza(context)) {
            this.zza = new zzgri(context.getApplicationContext(), zzc, "OverlayDisplayService", zzd, zzgqc.zza);
        } else {
            this.zza = null;
        }
        this.zze = context.getPackageName();
    }

    private static boolean zzh(String str) {
        return zzgta.zza(str).trim().isEmpty();
    }

    private static void zzi(String str, zzgqq zzgqqVar) {
        if (zzh(str)) {
            return;
        }
        str.getClass();
        zzgqqVar.zza(str.trim());
    }

    private static boolean zzj(zzgqw zzgqwVar, String str, List list) {
        Iterator it = list.iterator();
        while (it.hasNext()) {
            if (!zzh((String) it.next())) {
                return true;
            }
        }
        zzc.zzc(str, new Object[0]);
        zzgqu zzgquVarZzd = zzgqv.zzd();
        zzgquVarZzd.zzc(0);
        zzgquVarZzd.zza(8160);
        zzgqwVar.zza(zzgquVarZzd.zzd());
        return false;
    }

    final void zza(final zzgqt zzgqtVar, final zzgqw zzgqwVar) {
        zzgri zzgriVar = this.zza;
        if (zzgriVar == null) {
            zzc.zzc("error: %s", "Play Store not found.");
        } else if (zzj(zzgqwVar, "Failed to apply OverlayDisplayShowRequest: missing appId and sessionToken.", Arrays.asList(null, zzgqtVar.zzb()))) {
            zzgriVar.zza(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgqo
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zze(zzgqtVar, zzgqwVar);
                }
            });
        }
    }

    final void zzb(final zzgpy zzgpyVar, final zzgqw zzgqwVar) {
        zzgri zzgriVar = this.zza;
        if (zzgriVar == null) {
            zzc.zzc("error: %s", "Play Store not found.");
        } else if (zzj(zzgqwVar, "Failed to apply OverlayDisplayDismissRequest: missing appId and sessionToken.", Arrays.asList(zzgpyVar.zza(), zzgpyVar.zzb()))) {
            zzgriVar.zza(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgqd
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzf(zzgpyVar, zzgqwVar);
                }
            });
        }
    }

    final void zzc(final zzgqy zzgqyVar, final zzgqw zzgqwVar, final int i) {
        zzgri zzgriVar = this.zza;
        if (zzgriVar == null) {
            zzc.zzc("error: %s", "Play Store not found.");
        } else if (zzj(zzgqwVar, "Failed to apply OverlayDisplayUpdateRequest: missing appId and sessionToken.", Arrays.asList(zzgqyVar.zza(), zzgqyVar.zzb()))) {
            zzgriVar.zza(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgqf
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzg(zzgqyVar, i, zzgqwVar);
                }
            });
        }
    }

    final void zzd() {
        zzgri zzgriVar = this.zza;
        if (zzgriVar == null) {
            return;
        }
        zzc.zza("unbind LMD display overlay service", new Object[0]);
        zzgriVar.zzb();
    }

    final /* synthetic */ void zze(zzgqt zzgqtVar, zzgqw zzgqwVar) {
        try {
            zzgri zzgriVar = this.zza;
            if (zzgriVar == null) {
                throw null;
            }
            zzgpm zzgpmVar = (zzgpm) zzgriVar.zzc();
            if (zzgpmVar == null) {
                return;
            }
            String str = this.zze;
            final Bundle bundle = new Bundle();
            bundle.putString("callerPackage", str);
            bundle.putBinder("windowToken", zzgqtVar.zza());
            zzi(zzgqtVar.zzj(), new zzgqq() { // from class: com.google.android.gms.internal.ads.zzgqg
                @Override // com.google.android.gms.internal.ads.zzgqq
                public final /* synthetic */ void zza(String str2) {
                    int i = zzgqr.zzb;
                    bundle.putString("adFieldEnifd", str2);
                }
            });
            bundle.putInt("layoutGravity", zzgqtVar.zzc());
            bundle.putFloat("layoutVerticalMargin", zzgqtVar.zzd());
            bundle.putInt("displayMode", 0);
            bundle.putInt("triggerMode", 0);
            bundle.putInt("windowWidthPx", zzgqtVar.zzh());
            zzi(null, new zzgqq() { // from class: com.google.android.gms.internal.ads.zzgqh
                @Override // com.google.android.gms.internal.ads.zzgqq
                public final /* synthetic */ void zza(String str2) {
                    int i = zzgqr.zzb;
                    bundle.putString("deeplinkUrl", str2);
                }
            });
            zzi(null, new zzgqq() { // from class: com.google.android.gms.internal.ads.zzgqi
                @Override // com.google.android.gms.internal.ads.zzgqq
                public final /* synthetic */ void zza(String str2) {
                    int i = zzgqr.zzb;
                    bundle.putString("sessionToken", str2);
                }
            });
            zzi(zzgqtVar.zzb(), new zzgqq() { // from class: com.google.android.gms.internal.ads.zzgqj
                @Override // com.google.android.gms.internal.ads.zzgqq
                public final /* synthetic */ void zza(String str2) {
                    int i = zzgqr.zzb;
                    bundle.putString(RemoteConfigConstants.RequestFieldKey.APP_ID, str2);
                }
            });
            zzi(null, new zzgqq() { // from class: com.google.android.gms.internal.ads.zzgqk
                @Override // com.google.android.gms.internal.ads.zzgqq
                public final /* synthetic */ void zza(String str2) {
                    int i = zzgqr.zzb;
                    bundle.putString("thirdPartyAuthCallerId", str2);
                }
            });
            bundle.putBoolean("stableSessionToken", true);
            zzgpmVar.zze(str, bundle, new zzgqp(this, zzgqwVar));
        } catch (RemoteException e) {
            zzc.zzd(e, "show overlay display from: %s", this.zze);
        }
    }

    final /* synthetic */ void zzf(zzgpy zzgpyVar, zzgqw zzgqwVar) {
        try {
            zzgri zzgriVar = this.zza;
            if (zzgriVar == null) {
                throw null;
            }
            zzgpm zzgpmVar = (zzgpm) zzgriVar.zzc();
            if (zzgpmVar == null) {
                return;
            }
            String str = this.zze;
            final Bundle bundle = new Bundle();
            bundle.putString("callerPackage", str);
            zzi(zzgpyVar.zza(), new zzgqq() { // from class: com.google.android.gms.internal.ads.zzgql
                @Override // com.google.android.gms.internal.ads.zzgqq
                public final /* synthetic */ void zza(String str2) {
                    int i = zzgqr.zzb;
                    bundle.putString("sessionToken", str2);
                }
            });
            zzi(zzgpyVar.zzb(), new zzgqq() { // from class: com.google.android.gms.internal.ads.zzgqm
                @Override // com.google.android.gms.internal.ads.zzgqq
                public final /* synthetic */ void zza(String str2) {
                    int i = zzgqr.zzb;
                    bundle.putString(RemoteConfigConstants.RequestFieldKey.APP_ID, str2);
                }
            });
            zzgpmVar.zzf(bundle, new zzgqp(this, zzgqwVar));
        } catch (RemoteException e) {
            zzc.zzd(e, "dismiss overlay display from: %s", this.zze);
        }
    }

    final /* synthetic */ void zzg(zzgqy zzgqyVar, int i, zzgqw zzgqwVar) {
        try {
            zzgri zzgriVar = this.zza;
            if (zzgriVar == null) {
                throw null;
            }
            zzgpm zzgpmVar = (zzgpm) zzgriVar.zzc();
            if (zzgpmVar == null) {
                return;
            }
            String str = this.zze;
            final Bundle bundle = new Bundle();
            bundle.putString("callerPackage", str);
            bundle.putInt("displayMode", i);
            zzi(zzgqyVar.zza(), new zzgqq() { // from class: com.google.android.gms.internal.ads.zzgqn
                @Override // com.google.android.gms.internal.ads.zzgqq
                public final /* synthetic */ void zza(String str2) {
                    int i2 = zzgqr.zzb;
                    bundle.putString("sessionToken", str2);
                }
            });
            zzi(zzgqyVar.zzb(), new zzgqq() { // from class: com.google.android.gms.internal.ads.zzgqe
                @Override // com.google.android.gms.internal.ads.zzgqq
                public final /* synthetic */ void zza(String str2) {
                    int i2 = zzgqr.zzb;
                    bundle.putString(RemoteConfigConstants.RequestFieldKey.APP_ID, str2);
                }
            });
            zzgpmVar.zzg(bundle, new zzgqp(this, zzgqwVar));
        } catch (RemoteException e) {
            zzc.zzd(e, "switchDisplayMode overlay display to %d from: %s", Integer.valueOf(i), this.zze);
        }
    }
}
