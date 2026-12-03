package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
@Deprecated
public final class zzbib {
    public static final void zza(zzbia zzbiaVar, zzbhy zzbhyVar) {
        if (zzbhyVar.zzb() == null) {
            throw new IllegalArgumentException("Context can't be null. Please set up context in CsiConfiguration.");
        }
        if (TextUtils.isEmpty(zzbhyVar.zzc())) {
            throw new IllegalArgumentException("AfmaVersion can't be null or empty. Please set up afmaVersion in CsiConfiguration.");
        }
        zzbiaVar.zza(zzbhyVar.zzb(), zzbhyVar.zzc(), zzbhyVar.zza(), zzbhyVar.zzd());
    }
}
