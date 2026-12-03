package com.google.android.gms.internal.cast;

/* JADX INFO: compiled from: com.google.android.gms:play-services-cast@@22.3.1 */
/* JADX INFO: loaded from: classes7.dex */
public enum zzaap {
    DOUBLE(zzaaq.DOUBLE, 1),
    FLOAT(zzaaq.FLOAT, 5),
    INT64(zzaaq.LONG, 0),
    UINT64(zzaaq.LONG, 0),
    INT32(zzaaq.INT, 0),
    FIXED64(zzaaq.LONG, 1),
    FIXED32(zzaaq.INT, 5),
    BOOL(zzaaq.BOOLEAN, 0),
    STRING(zzaaq.STRING, 2),
    GROUP(zzaaq.MESSAGE, 3),
    MESSAGE(zzaaq.MESSAGE, 2),
    BYTES(zzaaq.BYTE_STRING, 2),
    UINT32(zzaaq.INT, 0),
    ENUM(zzaaq.ENUM, 0),
    SFIXED32(zzaaq.INT, 5),
    SFIXED64(zzaaq.LONG, 1),
    SINT32(zzaaq.INT, 0),
    SINT64(zzaaq.LONG, 0);

    private final zzaaq zzs;

    zzaap(zzaaq zzaaqVar, int i) {
        this.zzs = zzaaqVar;
    }

    public final zzaaq zza() {
        return this.zzs;
    }
}
