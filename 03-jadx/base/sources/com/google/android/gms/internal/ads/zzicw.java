package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzicw implements zziem {
    private static final zzicw zza = new zzicw();

    private zzicw() {
    }

    public static zzicw zza() {
        return zza;
    }

    @Override // com.google.android.gms.internal.ads.zziem
    public final boolean zzb(Class cls) {
        return zzidd.class.isAssignableFrom(cls);
    }

    @Override // com.google.android.gms.internal.ads.zziem
    public final zziel zzc(Class cls) {
        if (!zzidd.class.isAssignableFrom(cls)) {
            String name = cls.getName();
            String.valueOf(name);
            throw new IllegalArgumentException("Unsupported message type: ".concat(String.valueOf(name)));
        }
        try {
            return (zziel) zzidd.zzbt(cls.asSubclass(zzidd.class)).zzbs();
        } catch (Exception e) {
            String name2 = cls.getName();
            String.valueOf(name2);
            throw new RuntimeException("Unable to get message info for ".concat(String.valueOf(name2)), e);
        }
    }
}
