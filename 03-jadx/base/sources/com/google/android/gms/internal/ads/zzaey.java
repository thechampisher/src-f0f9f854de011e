package com.google.android.gms.internal.ads;

import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzaey implements zzaez {
    static final /* synthetic */ zzaey zza = new zzaey();

    private /* synthetic */ zzaey() {
    }

    @Override // com.google.android.gms.internal.ads.zzaez
    public final /* synthetic */ Constructor zza() throws IllegalAccessException, InvocationTargetException {
        int i = zzafb.zza;
        if (Boolean.TRUE.equals(Class.forName("androidx.media3.decoder.flac.FlacLibrary").getMethod("isAvailable", null).invoke(null, null))) {
            return Class.forName("androidx.media3.decoder.flac.FlacExtractor").asSubclass(zzaff.class).getConstructor(Integer.TYPE);
        }
        return null;
    }
}
