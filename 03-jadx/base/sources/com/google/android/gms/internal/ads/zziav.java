package com.google.android.gms.internal.ads;

import java.io.Serializable;
import java.util.AbstractMap;
import java.util.Comparator;
import java.util.Map;
import java.util.Objects;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zziav extends AbstractMap implements Serializable {
    private static final Comparator zze = new zziao();
    zziau zza;
    int zzb;
    int zzc;
    final zziau zzd;
    private final Comparator zzf;
    private final boolean zzg;
    private zziaq zzh;
    private zzias zzi;

    public zziav() {
        this(zze, true);
    }

    private final void zzf(zziau zziauVar, zziau zziauVar2) {
        zziau zziauVar3 = zziauVar.zza;
        zziauVar.zza = null;
        if (zziauVar2 != null) {
            zziauVar2.zza = zziauVar3;
        }
        if (zziauVar3 == null) {
            this.zza = zziauVar2;
        } else if (zziauVar3.zzb == zziauVar) {
            zziauVar3.zzb = zziauVar2;
        } else {
            zziauVar3.zzc = zziauVar2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:60:0x0084 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:61:0x0084 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:64:0x0080 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:0x0080 A[SYNTHETIC] */
    private final void zzg(zziau zziauVar, boolean z) {
        while (zziauVar != null) {
            zziau zziauVar2 = zziauVar.zzb;
            zziau zziauVar3 = zziauVar.zzc;
            boolean z2 = false;
            int i = zziauVar2 != null ? zziauVar2.zzi : 0;
            int i2 = zziauVar3 != null ? zziauVar3.zzi : 0;
            int i3 = i - i2;
            boolean z3 = true;
            if (i3 == -2) {
                zziau zziauVar4 = zziauVar3.zzb;
                zziau zziauVar5 = zziauVar3.zzc;
                int i4 = (zziauVar4 != null ? zziauVar4.zzi : 0) - (zziauVar5 != null ? zziauVar5.zzi : 0);
                if (i4 != -1) {
                    if (i4 == 0) {
                        if (!z) {
                        }
                        if (z3) {
                            return;
                        }
                    } else {
                        z3 = z;
                    }
                    zzi(zziauVar3);
                    zzh(zziauVar);
                    if (z3) {
                        return;
                    }
                } else {
                    z2 = z;
                }
                zzh(zziauVar);
                z3 = z2;
                if (z3) {
                    return;
                }
            } else if (i3 == 2) {
                zziau zziauVar6 = zziauVar2.zzb;
                zziau zziauVar7 = zziauVar2.zzc;
                int i5 = (zziauVar6 != null ? zziauVar6.zzi : 0) - (zziauVar7 != null ? zziauVar7.zzi : 0);
                if (i5 != 1) {
                    if (i5 == 0) {
                        if (!z) {
                        }
                        if (z3) {
                            return;
                        }
                    } else {
                        z3 = z;
                    }
                    zzh(zziauVar2);
                    zzi(zziauVar);
                    if (z3) {
                        return;
                    }
                } else {
                    z2 = z;
                }
                zzi(zziauVar);
                z3 = z2;
                if (z3) {
                    return;
                }
            } else if (i3 == 0) {
                zziauVar.zzi = i + 1;
                if (z) {
                    return;
                }
            } else {
                zziauVar.zzi = Math.max(i, i2) + 1;
                if (!z) {
                    return;
                }
            }
            zziauVar = zziauVar.zza;
        }
    }

    private final void zzh(zziau zziauVar) {
        zziau zziauVar2 = zziauVar.zzb;
        zziau zziauVar3 = zziauVar.zzc;
        zziau zziauVar4 = zziauVar3.zzb;
        zziau zziauVar5 = zziauVar3.zzc;
        zziauVar.zzc = zziauVar4;
        if (zziauVar4 != null) {
            zziauVar4.zza = zziauVar;
        }
        zzf(zziauVar, zziauVar3);
        zziauVar3.zzb = zziauVar;
        zziauVar.zza = zziauVar3;
        int iMax = Math.max(zziauVar2 != null ? zziauVar2.zzi : 0, zziauVar4 != null ? zziauVar4.zzi : 0) + 1;
        zziauVar.zzi = iMax;
        zziauVar3.zzi = Math.max(iMax, zziauVar5 != null ? zziauVar5.zzi : 0) + 1;
    }

    private final void zzi(zziau zziauVar) {
        zziau zziauVar2 = zziauVar.zzb;
        zziau zziauVar3 = zziauVar.zzc;
        zziau zziauVar4 = zziauVar2.zzb;
        zziau zziauVar5 = zziauVar2.zzc;
        zziauVar.zzb = zziauVar5;
        if (zziauVar5 != null) {
            zziauVar5.zza = zziauVar;
        }
        zzf(zziauVar, zziauVar2);
        zziauVar2.zzc = zziauVar;
        zziauVar.zza = zziauVar2;
        int iMax = Math.max(zziauVar3 != null ? zziauVar3.zzi : 0, zziauVar5 != null ? zziauVar5.zzi : 0) + 1;
        zziauVar.zzi = iMax;
        zziauVar2.zzi = Math.max(iMax, zziauVar4 != null ? zziauVar4.zzi : 0) + 1;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final void clear() {
        this.zza = null;
        this.zzb = 0;
        this.zzc++;
        zziau zziauVar = this.zzd;
        zziauVar.zze = zziauVar;
        zziauVar.zzd = zziauVar;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean containsKey(Object obj) {
        return zzb(obj) != null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Set entrySet() {
        zziaq zziaqVar = this.zzh;
        if (zziaqVar != null) {
            return zziaqVar;
        }
        zziaq zziaqVar2 = new zziaq(this);
        this.zzh = zziaqVar2;
        return zziaqVar2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Object get(Object obj) {
        zziau zziauVarZzb = zzb(obj);
        if (zziauVarZzb != null) {
            return zziauVarZzb.zzh;
        }
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Set keySet() {
        zzias zziasVar = this.zzi;
        if (zziasVar != null) {
            return zziasVar;
        }
        zzias zziasVar2 = new zzias(this);
        this.zzi = zziasVar2;
        return zziasVar2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Object put(Object obj, Object obj2) {
        if (obj == null) {
            throw new NullPointerException("key == null");
        }
        if (obj2 == null && !this.zzg) {
            throw new NullPointerException("value == null");
        }
        zziau zziauVarZza = zza(obj, true);
        Object obj3 = zziauVarZza.zzh;
        zziauVarZza.zzh = obj2;
        return obj3;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Object remove(Object obj) {
        zziau zziauVarZze = zze(obj);
        if (zziauVarZze != null) {
            return zziauVarZze.zzh;
        }
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final int size() {
        return this.zzb;
    }

    final zziau zza(Object obj, boolean z) {
        int iCompareTo;
        zziau zziauVar;
        Comparator comparator = this.zzf;
        zziau zziauVar2 = this.zza;
        if (zziauVar2 != null) {
            Comparable comparable = comparator == zze ? (Comparable) obj : null;
            while (true) {
                iCompareTo = comparable != null ? comparable.compareTo(zziauVar2.zzf) : comparator.compare(obj, zziauVar2.zzf);
                if (iCompareTo == 0) {
                    return zziauVar2;
                }
                zziau zziauVar3 = iCompareTo < 0 ? zziauVar2.zzb : zziauVar2.zzc;
                if (zziauVar3 == null) {
                    break;
                }
                zziauVar2 = zziauVar3;
            }
        } else {
            iCompareTo = 0;
        }
        int i = iCompareTo;
        if (!z) {
            return null;
        }
        zziau zziauVar4 = this.zzd;
        if (zziauVar2 != null) {
            zziau zziauVar5 = zziauVar2;
            zziauVar = new zziau(this.zzg, zziauVar5, obj, zziauVar4, zziauVar4.zze);
            if (i < 0) {
                zziauVar5.zzb = zziauVar;
            } else {
                zziauVar5.zzc = zziauVar;
            }
            zzg(zziauVar5, true);
        } else {
            if (comparator == zze && !(obj instanceof Comparable)) {
                String name = obj.getClass().getName();
                String.valueOf(name);
                throw new ClassCastException(String.valueOf(name).concat(" is not Comparable"));
            }
            zziauVar = new zziau(this.zzg, null, obj, zziauVar4, zziauVar4.zze);
            this.zza = zziauVar;
        }
        this.zzb++;
        this.zzc++;
        return zziauVar;
    }

    final zziau zzb(Object obj) {
        if (obj != null) {
            try {
                return zza(obj, false);
            } catch (ClassCastException unused) {
            }
        }
        return null;
    }

    final zziau zzc(Map.Entry entry) {
        zziau zziauVarZzb = zzb(entry.getKey());
        if (zziauVarZzb == null || !Objects.equals(zziauVarZzb.zzh, entry.getValue())) {
            return null;
        }
        return zziauVarZzb;
    }

    final void zzd(zziau zziauVar, boolean z) {
        zziau zziauVar2;
        zziau zziauVar3;
        int i;
        if (z) {
            zziau zziauVar4 = zziauVar.zze;
            zziauVar4.zzd = zziauVar.zzd;
            zziauVar.zzd.zze = zziauVar4;
        }
        zziau zziauVar5 = zziauVar.zzb;
        zziau zziauVar6 = zziauVar.zzc;
        zziau zziauVar7 = zziauVar.zza;
        int i2 = 0;
        if (zziauVar5 == null || zziauVar6 == null) {
            if (zziauVar5 != null) {
                zzf(zziauVar, zziauVar5);
                zziauVar.zzb = null;
            } else if (zziauVar6 != null) {
                zzf(zziauVar, zziauVar6);
                zziauVar.zzc = null;
            } else {
                zzf(zziauVar, null);
            }
            zzg(zziauVar7, false);
            this.zzb--;
            this.zzc++;
            return;
        }
        if (zziauVar5.zzi > zziauVar6.zzi) {
            do {
                zziauVar3 = zziauVar5;
                zziauVar5 = zziauVar5.zzc;
            } while (zziauVar5 != null);
        } else {
            do {
                zziauVar2 = zziauVar6;
                zziauVar6 = zziauVar6.zzb;
            } while (zziauVar6 != null);
            zziauVar3 = zziauVar2;
        }
        zzd(zziauVar3, false);
        zziau zziauVar8 = zziauVar.zzb;
        if (zziauVar8 != null) {
            i = zziauVar8.zzi;
            zziauVar3.zzb = zziauVar8;
            zziauVar8.zza = zziauVar3;
            zziauVar.zzb = null;
        } else {
            i = 0;
        }
        zziau zziauVar9 = zziauVar.zzc;
        if (zziauVar9 != null) {
            i2 = zziauVar9.zzi;
            zziauVar3.zzc = zziauVar9;
            zziauVar9.zza = zziauVar3;
            zziauVar.zzc = null;
        }
        zziauVar3.zzi = Math.max(i, i2) + 1;
        zzf(zziauVar, zziauVar3);
    }

    final zziau zze(Object obj) {
        zziau zziauVarZzb = zzb(obj);
        if (zziauVarZzb != null) {
            zzd(zziauVarZzb, true);
        }
        return zziauVarZzb;
    }

    public zziav(Comparator comparator, boolean z) {
        this.zzb = 0;
        this.zzc = 0;
        this.zzf = comparator;
        this.zzg = z;
        this.zzd = new zziau(z);
    }

    public zziav(boolean z) {
        this(zze, false);
    }
}
