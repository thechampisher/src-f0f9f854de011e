package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public enum zzigg {
    DOUBLE(zzigh.DOUBLE, 1),
    FLOAT(zzigh.FLOAT, 5),
    INT64(zzigh.LONG, 0),
    UINT64(zzigh.LONG, 0),
    INT32(zzigh.INT, 0),
    FIXED64(zzigh.LONG, 1),
    FIXED32(zzigh.INT, 5),
    BOOL(zzigh.BOOLEAN, 0),
    STRING(zzigh.STRING, 2),
    GROUP(zzigh.MESSAGE, 3),
    MESSAGE(zzigh.MESSAGE, 2),
    BYTES(zzigh.BYTE_STRING, 2),
    UINT32(zzigh.INT, 0),
    ENUM(zzigh.ENUM, 0),
    SFIXED32(zzigh.INT, 5),
    SFIXED64(zzigh.LONG, 1),
    SINT32(zzigh.INT, 0),
    SINT64(zzigh.LONG, 0);

    private final zzigh zzs;
    private final int zzt;

    zzigg(zzigh zzighVar, int i) {
        this.zzs = zzighVar;
        this.zzt = i;
    }

    public final zzigh zza() {
        return this.zzs;
    }

    public final int zzb() {
        return this.zzt;
    }
}
