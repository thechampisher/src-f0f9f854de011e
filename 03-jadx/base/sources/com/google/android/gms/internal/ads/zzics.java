package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzics {
    private static final zzics zzd = new zzics(true);
    final zzifn zza = new zzifj();
    boolean zzb;
    boolean zzc;

    private zzics() {
    }

    public static zzics zza() {
        return zzd;
    }

    static void zzf(zzici zziciVar, zzigg zziggVar, int i, Object obj) throws IOException {
        if (zziggVar == zzigg.GROUP) {
            zziciVar.zzb(i, 3);
            ((zzieo) obj).zzcX(zziciVar);
            zziciVar.zzb(i, 4);
            return;
        }
        zziciVar.zzb(i, zziggVar.zzb());
        zzigh zzighVar = zzigh.INT;
        switch (zziggVar) {
            case DOUBLE:
                zziciVar.zzu(Double.doubleToRawLongBits(((Double) obj).doubleValue()));
                break;
            case FLOAT:
                zziciVar.zzs(Float.floatToRawIntBits(((Float) obj).floatValue()));
                break;
            case INT64:
                zziciVar.zzt(((Long) obj).longValue());
                break;
            case UINT64:
                zziciVar.zzt(((Long) obj).longValue());
                break;
            case INT32:
                zziciVar.zzq(((Integer) obj).intValue());
                break;
            case FIXED64:
                zziciVar.zzu(((Long) obj).longValue());
                break;
            case FIXED32:
                zziciVar.zzs(((Integer) obj).intValue());
                break;
            case BOOL:
                zziciVar.zzp(((Boolean) obj).booleanValue() ? (byte) 1 : (byte) 0);
                break;
            case STRING:
                if (!(obj instanceof zzibz)) {
                    zziciVar.zzw((String) obj);
                } else {
                    zziciVar.zzk((zzibz) obj);
                }
                break;
            case GROUP:
                ((zzieo) obj).zzcX(zziciVar);
                break;
            case MESSAGE:
                zziciVar.zzo((zzieo) obj);
                break;
            case BYTES:
                if (!(obj instanceof zzibz)) {
                    byte[] bArr = (byte[]) obj;
                    zziciVar.zzl(bArr, 0, bArr.length);
                } else {
                    zziciVar.zzk((zzibz) obj);
                }
                break;
            case UINT32:
                zziciVar.zzr(((Integer) obj).intValue());
                break;
            case ENUM:
                if (!(obj instanceof zzidh)) {
                    zziciVar.zzq(((Integer) obj).intValue());
                } else {
                    zziciVar.zzq(((zzidh) obj).zza());
                }
                break;
            case SFIXED32:
                zziciVar.zzs(((Integer) obj).intValue());
                break;
            case SFIXED64:
                zziciVar.zzu(((Long) obj).longValue());
                break;
            case SINT32:
                int iIntValue = ((Integer) obj).intValue();
                zziciVar.zzr((iIntValue >> 31) ^ (iIntValue + iIntValue));
                break;
            case SINT64:
                long jLongValue = ((Long) obj).longValue();
                zziciVar.zzt((jLongValue >> 63) ^ (jLongValue + jLongValue));
                break;
        }
    }

    static int zzh(zzigg zziggVar, int i, Object obj) {
        int iZzF = zzici.zzF(i << 3);
        if (zziggVar == zzigg.GROUP) {
            iZzF += iZzF;
        }
        return iZzF + zzi(zziggVar, obj);
    }

    static int zzi(zzigg zziggVar, Object obj) {
        int iZzc;
        int iZzF;
        zzigg zziggVar2 = zzigg.DOUBLE;
        zzigh zzighVar = zzigh.INT;
        switch (zziggVar) {
            case DOUBLE:
                ((Double) obj).doubleValue();
                int i = zzici.zzb;
                return 8;
            case FLOAT:
                ((Float) obj).floatValue();
                int i2 = zzici.zzb;
                return 4;
            case INT64:
                return zzici.zzG(((Long) obj).longValue());
            case UINT64:
                return zzici.zzG(((Long) obj).longValue());
            case INT32:
                return zzici.zzG(((Integer) obj).intValue());
            case FIXED64:
                ((Long) obj).longValue();
                int i3 = zzici.zzb;
                return 8;
            case FIXED32:
                ((Integer) obj).intValue();
                int i4 = zzici.zzb;
                return 4;
            case BOOL:
                ((Boolean) obj).booleanValue();
                int i5 = zzici.zzb;
                return 1;
            case STRING:
                if (!(obj instanceof zzibz)) {
                    int i6 = zzici.zzb;
                    iZzc = zzigf.zzc((String) obj);
                    iZzF = zzici.zzF(iZzc);
                } else {
                    int i7 = zzici.zzb;
                    iZzc = ((zzibz) obj).zzb();
                    iZzF = zzici.zzF(iZzc);
                }
                break;
            case GROUP:
                return ((zzieo) obj).zzbr();
            case MESSAGE:
                if (!(obj instanceof zzidx)) {
                    return zzici.zzH((zzieo) obj);
                }
                iZzc = ((zzidx) obj).zzb();
                iZzF = zzici.zzF(iZzc);
                break;
                break;
            case BYTES:
                if (!(obj instanceof zzibz)) {
                    int i8 = zzici.zzb;
                    iZzc = ((byte[]) obj).length;
                    iZzF = zzici.zzF(iZzc);
                } else {
                    int i9 = zzici.zzb;
                    iZzc = ((zzibz) obj).zzb();
                    iZzF = zzici.zzF(iZzc);
                }
                break;
            case UINT32:
                return zzici.zzF(((Integer) obj).intValue());
            case ENUM:
                return obj instanceof zzidh ? zzici.zzG(((zzidh) obj).zza()) : zzici.zzG(((Integer) obj).intValue());
            case SFIXED32:
                ((Integer) obj).intValue();
                int i10 = zzici.zzb;
                return 4;
            case SFIXED64:
                ((Long) obj).longValue();
                int i11 = zzici.zzb;
                return 8;
            case SINT32:
                int iIntValue = ((Integer) obj).intValue();
                return zzici.zzF((iIntValue >> 31) ^ (iIntValue + iIntValue));
            case SINT64:
                long jLongValue = ((Long) obj).longValue();
                return zzici.zzG((jLongValue >> 63) ^ (jLongValue + jLongValue));
            default:
                throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
        }
        return iZzF + iZzc;
    }

    public static int zzj(zzicr zzicrVar, Object obj) {
        zzigg zziggVarZzb = zzicrVar.zzb();
        int iZza = zzicrVar.zza();
        if (!zzicrVar.zzd()) {
            return zzh(zziggVarZzb, iZza, obj);
        }
        List list = (List) obj;
        int size = list.size();
        int i = 0;
        if (!zzicrVar.zze()) {
            int iZzh = 0;
            while (i < size) {
                iZzh += zzh(zziggVarZzb, iZza, list.get(i));
                i++;
            }
            return iZzh;
        }
        if (list.isEmpty()) {
            return 0;
        }
        int iZzi = 0;
        while (i < size) {
            iZzi += zzi(zziggVarZzb, list.get(i));
            i++;
        }
        return zzici.zzF(iZza << 3) + iZzi + zzici.zzF(iZzi);
    }

    private static boolean zzk(Map.Entry entry) {
        zzicr zzicrVar = (zzicr) entry.getKey();
        if (zzicrVar.zzc() != zzigh.MESSAGE) {
            return true;
        }
        if (!zzicrVar.zzd()) {
            return zzl(entry.getValue());
        }
        List list = (List) entry.getValue();
        int size = list.size();
        for (int i = 0; i < size; i++) {
            if (!zzl(list.get(i))) {
                return false;
            }
        }
        return true;
    }

    private static boolean zzl(Object obj) {
        if (obj instanceof zziep) {
            return ((zziep) obj).zzbi();
        }
        if (obj instanceof zzidx) {
            return true;
        }
        throw new IllegalArgumentException("Wrong object type used with protocol message reflection.");
    }

    private static final int zzm(Map.Entry entry) {
        int i;
        int iZzF;
        int iZzF2;
        zzicr zzicrVar = (zzicr) entry.getKey();
        Object value = entry.getValue();
        if (zzicrVar.zzc() != zzigh.MESSAGE || zzicrVar.zzd() || zzicrVar.zze()) {
            return zzj(zzicrVar, value);
        }
        if (value instanceof zzidx) {
            int iZza = ((zzicr) entry.getKey()).zza();
            int iZzF3 = zzici.zzF(8);
            i = iZzF3 + iZzF3;
            iZzF = zzici.zzF(16) + zzici.zzF(iZza);
            int iZzF4 = zzici.zzF(24);
            int iZzb = ((zzidx) value).zzb();
            iZzF2 = iZzF4 + zzici.zzF(iZzb) + iZzb;
        } else {
            int iZza2 = ((zzicr) entry.getKey()).zza();
            int iZzF5 = zzici.zzF(8);
            i = iZzF5 + iZzF5;
            iZzF = zzici.zzF(16) + zzici.zzF(iZza2);
            iZzF2 = zzici.zzF(24) + zzici.zzH((zzieo) value);
        }
        return i + iZzF + iZzF2;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:32:? A[RETURN, SYNTHETIC] */
    private static final void zzn(zzicr zzicrVar, Object obj) {
        boolean z;
        zzicrVar.zzb();
        byte[] bArr = zzidq.zzb;
        obj.getClass();
        zzigg zziggVar = zzigg.DOUBLE;
        zzigh zzighVar = zzigh.INT;
        switch (r0.zza()) {
            case INT:
                z = obj instanceof Integer;
                if (z) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(zzicrVar.zza()), zzicrVar.zzb().zza(), obj.getClass().getName()));
            case LONG:
                z = obj instanceof Long;
                if (z) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(zzicrVar.zza()), zzicrVar.zzb().zza(), obj.getClass().getName()));
            case FLOAT:
                z = obj instanceof Float;
                if (z) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(zzicrVar.zza()), zzicrVar.zzb().zza(), obj.getClass().getName()));
            case DOUBLE:
                z = obj instanceof Double;
                if (z) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(zzicrVar.zza()), zzicrVar.zzb().zza(), obj.getClass().getName()));
            case BOOLEAN:
                z = obj instanceof Boolean;
                if (z) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(zzicrVar.zza()), zzicrVar.zzb().zza(), obj.getClass().getName()));
            case STRING:
                z = obj instanceof String;
                if (z) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(zzicrVar.zza()), zzicrVar.zzb().zza(), obj.getClass().getName()));
            case BYTE_STRING:
                if ((obj instanceof zzibz) || (obj instanceof byte[])) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(zzicrVar.zza()), zzicrVar.zzb().zza(), obj.getClass().getName()));
            case ENUM:
                if ((obj instanceof Integer) || (obj instanceof zzidh)) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(zzicrVar.zza()), zzicrVar.zzb().zza(), obj.getClass().getName()));
            case MESSAGE:
                if ((obj instanceof zzieo) || (obj instanceof zzidx)) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(zzicrVar.zza()), zzicrVar.zzb().zza(), obj.getClass().getName()));
            default:
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(zzicrVar.zza()), zzicrVar.zzb().zza(), obj.getClass().getName()));
        }
    }

    public final /* bridge */ /* synthetic */ Object clone() throws CloneNotSupportedException {
        zzics zzicsVar = new zzics();
        zzifn zzifnVar = this.zza;
        int iZzc = zzifnVar.zzc();
        for (int i = 0; i < iZzc; i++) {
            Map.Entry entryZzd = zzifnVar.zzd(i);
            zzicsVar.zzd((zzicr) ((zzifk) entryZzd).zza(), entryZzd.getValue());
        }
        for (Map.Entry entry : zzifnVar.zze()) {
            zzicsVar.zzd((zzicr) entry.getKey(), entry.getValue());
        }
        zzicsVar.zzc = this.zzc;
        return zzicsVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof zzics) {
            return this.zza.equals(((zzics) obj).zza);
        }
        return false;
    }

    public final int hashCode() {
        return this.zza.hashCode();
    }

    public final void zzb() {
        if (this.zzb) {
            return;
        }
        zzifn zzifnVar = this.zza;
        int iZzc = zzifnVar.zzc();
        for (int i = 0; i < iZzc; i++) {
            Object value = zzifnVar.zzd(i).getValue();
            if (value instanceof zzidd) {
                ((zzidd) value).zzbm();
            }
        }
        Iterator it = zzifnVar.zze().iterator();
        while (it.hasNext()) {
            Object value2 = ((Map.Entry) it.next()).getValue();
            if (value2 instanceof zzidd) {
                ((zzidd) value2).zzbm();
            }
        }
        zzifnVar.zza();
        this.zzb = true;
    }

    public final Iterator zzc() {
        zzifn zzifnVar = this.zza;
        if (zzifnVar.isEmpty()) {
            return Collections.emptyIterator();
        }
        return this.zzc ? new zzidw(zzifnVar.entrySet().iterator()) : zzifnVar.entrySet().iterator();
    }

    public final void zzd(zzicr zzicrVar, Object obj) {
        if (!zzicrVar.zzd()) {
            zzn(zzicrVar, obj);
        } else {
            if (!(obj instanceof List)) {
                throw new IllegalArgumentException("Wrong object type used with protocol message reflection.");
            }
            List list = (List) obj;
            int size = list.size();
            ArrayList arrayList = new ArrayList(size);
            for (int i = 0; i < size; i++) {
                Object obj2 = list.get(i);
                zzn(zzicrVar, obj2);
                arrayList.add(obj2);
            }
            obj = arrayList;
        }
        if (obj instanceof zzidx) {
            this.zzc = true;
        }
        this.zza.put(zzicrVar, obj);
    }

    public final boolean zze() {
        zzifn zzifnVar = this.zza;
        int iZzc = zzifnVar.zzc();
        for (int i = 0; i < iZzc; i++) {
            if (!zzk(zzifnVar.zzd(i))) {
                return false;
            }
        }
        Iterator it = zzifnVar.zze().iterator();
        while (it.hasNext()) {
            if (!zzk((Map.Entry) it.next())) {
                return false;
            }
        }
        return true;
    }

    public final int zzg() {
        zzifn zzifnVar = this.zza;
        int iZzc = zzifnVar.zzc();
        int iZzm = 0;
        for (int i = 0; i < iZzc; i++) {
            iZzm += zzm(zzifnVar.zzd(i));
        }
        Iterator it = zzifnVar.zze().iterator();
        while (it.hasNext()) {
            iZzm += zzm((Map.Entry) it.next());
        }
        return iZzm;
    }

    private zzics(boolean z) {
        zzb();
        zzb();
    }
}
