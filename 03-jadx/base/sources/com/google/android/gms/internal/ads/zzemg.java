package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import android.view.View;
import com.google.android.gms.dynamic.ObjectWrapper;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.ExecutionException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzemg implements zzeld {
    private final Context zza;
    private final zzcvv zzb;
    private View zzc;
    private zzbuq zzd;

    public zzemg(Context context, zzcvv zzcvvVar) {
        this.zza = context;
        this.zzb = zzcvvVar;
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        try {
            zzbwg zzbwgVar = (zzbwg) zzelaVar.zzb;
            zzbwgVar.zzo(zzfjkVar.zzZ);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziZ)).booleanValue() && zzfjkVar.zzag) {
                String str = zzfjkVar.zzU;
                String string = zzfjkVar.zzv.toString();
                zzfkd zzfkdVar = zzfjvVar.zza.zza;
                zzbwgVar.zzq(str, string, zzfkdVar.zzd, ObjectWrapper.wrap(this.zza), new zzemf(this, zzelaVar, null), (zzbun) zzelaVar.zzc, zzfkdVar.zzf);
                return;
            }
            String str2 = zzfjkVar.zzU;
            String string2 = zzfjkVar.zzv.toString();
            zzfkd zzfkdVar2 = zzfjvVar.zza.zza;
            zzbwgVar.zzi(str2, string2, zzfkdVar2.zzd, ObjectWrapper.wrap(this.zza), new zzemf(this, zzelaVar, null), (zzbun) zzelaVar.zzc, zzfkdVar2.zzf);
        } catch (RemoteException e) {
            throw new zzfkk(e);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, final zzfjk zzfjkVar, final zzela zzelaVar) throws zzfkk, zzeom {
        final View view;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziZ)).booleanValue() && zzfjkVar.zzag) {
            try {
                view = (View) ObjectWrapper.unwrap(this.zzd.zze());
                boolean zZzf = this.zzd.zzf();
                if (view == null) {
                    throw new zzfkk(new Exception("BannerRtbAdapterWrapper interscrollerView should not be null"));
                }
                if (zZzf) {
                    try {
                        view = (View) zzhav.zzj(zzhav.zza(null), new zzhad() { // from class: com.google.android.gms.internal.ads.zzemd
                            @Override // com.google.android.gms.internal.ads.zzhad
                            public final /* synthetic */ ListenableFuture zza(Object obj) {
                                return this.zza.zzc(view, zzfjkVar, obj);
                            }
                        }, zzcew.zzf).get();
                    } catch (InterruptedException | ExecutionException e) {
                        throw new zzfkk(e);
                    }
                }
            } catch (RemoteException e2) {
                throw new zzfkk(e2);
            }
        } else {
            view = this.zzc;
        }
        zzcur zzcurVarZzf = this.zzb.zzf(new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza), new zzcux(view, null, new zzcww() { // from class: com.google.android.gms.internal.ads.zzeme
            @Override // com.google.android.gms.internal.ads.zzcww
            public final /* synthetic */ com.google.android.gms.ads.internal.client.zzea zza() throws zzfkk {
                try {
                    return ((zzbwg) zzelaVar.zzb).zzh();
                } catch (RemoteException e3) {
                    throw new zzfkk(e3);
                }
            }
        }, (zzfjl) zzfjkVar.zzu.get(0)));
        zzcurVarZzf.zzk().zza(view);
        ((zzemm) zzelaVar.zzc).zzc(zzcurVarZzf.zzg());
        return zzcurVarZzf.zzi();
    }

    final /* synthetic */ ListenableFuture zzc(View view, zzfjk zzfjkVar, Object obj) {
        return zzhav.zza(zzcwk.zza(this.zza, view, zzfjkVar));
    }

    final /* synthetic */ void zzd(View view) {
        this.zzc = view;
    }

    final /* synthetic */ void zze(zzbuq zzbuqVar) {
        this.zzd = zzbuqVar;
    }
}
