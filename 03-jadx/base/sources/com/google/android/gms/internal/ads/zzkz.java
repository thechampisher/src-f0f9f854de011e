package com.google.android.gms.internal.ads;

import android.content.Context;
import java.lang.ref.WeakReference;
import java.util.Objects;
import java.util.concurrent.Executor;
import java.util.function.IntConsumer;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzkz {
    final /* synthetic */ zzla zza;
    private final WeakReference zzb;
    private final IntConsumer zzc;

    /* synthetic */ zzkz(zzla zzlaVar, Context context, byte[] bArr) {
        Objects.requireNonNull(zzlaVar);
        this.zza = zzlaVar;
        this.zzb = new WeakReference(context);
        IntConsumer intConsumer = new IntConsumer() { // from class: com.google.android.gms.internal.ads.zzkx
            @Override // java.util.function.IntConsumer
            public final /* synthetic */ void accept(int i) {
                zzla zzlaVar2 = this.zza.zza;
                if (zzlaVar2.zzae()) {
                    return;
                }
                zzlaVar2.zzT(1, 19, Integer.valueOf(i));
            }
        };
        this.zzc = intConsumer;
        final zzdy zzdyVarZzd = zzlaVar.zzX().zzd(zzlaVar.zzW(), null);
        Objects.requireNonNull(zzdyVarZzd);
        context.registerDeviceIdChangeListener(new Executor() { // from class: com.google.android.gms.internal.ads.zzky
            @Override // java.util.concurrent.Executor
            public final /* synthetic */ void execute(Runnable runnable) {
                zzdyVarZzd.zzm(runnable);
            }
        }, intConsumer);
    }

    final /* synthetic */ void zza() {
        Context context = (Context) this.zzb.get();
        if (context == null) {
            return;
        }
        context.unregisterDeviceIdChangeListener(this.zzc);
    }
}
