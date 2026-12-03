package com.google.android.gms.internal.ads;

import androidx.tvprovider.media.tv.TvContractCompat;
import java.io.IOException;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzice implements zzifb {
    private final zzicd zza;
    private int zzb;
    private int zzc;
    private int zzd = 0;

    private zzice(zzicd zzicdVar) {
        zzidq.zza(zzicdVar, TvContractCompat.PARAM_INPUT);
        this.zza = zzicdVar;
        zzicdVar.zzd = this;
    }

    private final void zzQ(int i) throws IOException {
        if ((this.zzb & 7) != i) {
            throw new zzidr("Protocol message tag had invalid wire type.");
        }
    }

    private final void zzR(Object obj, zzifg zzifgVar, zzicn zzicnVar) throws IOException {
        zzicd zzicdVar = this.zza;
        int iZzo = zzicdVar.zzo();
        zzicdVar.zzJ();
        int iZzB = zzicdVar.zzB(iZzo);
        zzicdVar.zza++;
        zzifgVar.zzg(obj, this, zzicnVar);
        zzicdVar.zzb(0);
        zzicdVar.zza--;
        zzicdVar.zzC(iZzB);
    }

    private final Object zzS(zzifg zzifgVar, zzicn zzicnVar) throws IOException {
        Object objZza = zzifgVar.zza();
        zzR(objZza, zzifgVar, zzicnVar);
        zzifgVar.zzk(objZza);
        return objZza;
    }

    private final void zzT(Object obj, zzifg zzifgVar, zzicn zzicnVar) throws IOException {
        int i = this.zzc;
        this.zzc = ((this.zzb >>> 3) << 3) | 4;
        try {
            zzifgVar.zzg(obj, this, zzicnVar);
            if (this.zzb != this.zzc) {
                throw new zzids("Failed to parse the message.");
            }
            this.zzc = i;
        } catch (Throwable th) {
            this.zzc = i;
            throw th;
        }
    }

    private final Object zzU(zzigg zziggVar, Class cls, zzicn zzicnVar) throws IOException {
        zzigg zziggVar2 = zzigg.DOUBLE;
        switch (zziggVar) {
            case DOUBLE:
                return Double.valueOf(zze());
            case FLOAT:
                return Float.valueOf(zzf());
            case INT64:
                return Long.valueOf(zzh());
            case UINT64:
                return Long.valueOf(zzg());
            case INT32:
                return Integer.valueOf(zzi());
            case FIXED64:
                return Long.valueOf(zzj());
            case FIXED32:
                return Integer.valueOf(zzk());
            case BOOL:
                return Boolean.valueOf(zzl());
            case STRING:
                return zzn();
            case GROUP:
            default:
                throw new IllegalArgumentException("unsupported field type.");
            case MESSAGE:
                zzQ(2);
                return zzS(zziey.zza().zzb(cls), zzicnVar);
            case BYTES:
                return zzq();
            case UINT32:
                return Integer.valueOf(zzr());
            case ENUM:
                return Integer.valueOf(zzs());
            case SFIXED32:
                return Integer.valueOf(zzt());
            case SFIXED64:
                return Long.valueOf(zzu());
            case SINT32:
                return Integer.valueOf(zzv());
            case SINT64:
                return Long.valueOf(zzw());
        }
    }

    private final void zzV(int i) throws IOException {
        if (this.zza.zzE() != i) {
            throw new zzids("While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length.");
        }
    }

    private static final void zzW(int i) throws IOException {
        if ((i & 3) != 0) {
            throw new zzids("Failed to parse the message.");
        }
    }

    private static final void zzX(int i) throws IOException {
        if ((i & 7) != 0) {
            throw new zzids("Failed to parse the message.");
        }
    }

    public static zzice zza(zzicd zzicdVar) {
        Object obj = zzicdVar.zzd;
        return obj != null ? (zzice) obj : new zzice(zzicdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzA(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zziec) {
            zziec zziecVar = (zziec) list;
            int i = this.zzb & 7;
            if (i != 0) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzE = zzicdVar.zzE() + zzicdVar.zzo();
                do {
                    zziecVar.zzd(zzicdVar.zzg());
                } while (zzicdVar.zzE() < iZzE);
                zzV(iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zziecVar.zzd(zzicdVar2.zzg());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 0) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzE2 = zzicdVar3.zzE() + zzicdVar3.zzo();
                do {
                    list.add(Long.valueOf(zzicdVar3.zzg()));
                } while (zzicdVar3.zzE() < iZzE2);
                zzV(iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Long.valueOf(zzicdVar4.zzg()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzB(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zzide) {
            zzide zzideVar = (zzide) list;
            int i = this.zzb & 7;
            if (i != 0) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzE = zzicdVar.zzE() + zzicdVar.zzo();
                do {
                    zzideVar.zzi(zzicdVar.zzh());
                } while (zzicdVar.zzE() < iZzE);
                zzV(iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zzideVar.zzi(zzicdVar2.zzh());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 0) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzE2 = zzicdVar3.zzE() + zzicdVar3.zzo();
                do {
                    list.add(Integer.valueOf(zzicdVar3.zzh()));
                } while (zzicdVar3.zzE() < iZzE2);
                zzV(iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Integer.valueOf(zzicdVar4.zzh()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzC(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zziec) {
            zziec zziecVar = (zziec) list;
            int i = this.zzb & 7;
            if (i != 1) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzo = zzicdVar.zzo();
                zzX(iZzo);
                int iZzE = zzicdVar.zzE() + iZzo;
                do {
                    zziecVar.zzd(zzicdVar.zzi());
                } while (zzicdVar.zzE() < iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zziecVar.zzd(zzicdVar2.zzi());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 1) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzo2 = zzicdVar3.zzo();
                zzX(iZzo2);
                int iZzE2 = zzicdVar3.zzE() + iZzo2;
                do {
                    list.add(Long.valueOf(zzicdVar3.zzi()));
                } while (zzicdVar3.zzE() < iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Long.valueOf(zzicdVar4.zzi()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzD(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zzide) {
            zzide zzideVar = (zzide) list;
            int i = this.zzb & 7;
            if (i == 2) {
                zzicd zzicdVar = this.zza;
                int iZzo = zzicdVar.zzo();
                zzW(iZzo);
                int iZzE = zzicdVar.zzE() + iZzo;
                do {
                    zzideVar.zzi(zzicdVar.zzj());
                } while (zzicdVar.zzE() < iZzE);
                return;
            }
            if (i != 5) {
                throw new zzidr("Protocol message tag had invalid wire type.");
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zzideVar.zzi(zzicdVar2.zzj());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 == 2) {
                zzicd zzicdVar3 = this.zza;
                int iZzo2 = zzicdVar3.zzo();
                zzW(iZzo2);
                int iZzE2 = zzicdVar3.zzE() + iZzo2;
                do {
                    list.add(Integer.valueOf(zzicdVar3.zzj()));
                } while (zzicdVar3.zzE() < iZzE2);
                return;
            }
            if (i2 != 5) {
                throw new zzidr("Protocol message tag had invalid wire type.");
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Integer.valueOf(zzicdVar4.zzj()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzE(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zzibp) {
            zzibp zzibpVar = (zzibp) list;
            int i = this.zzb & 7;
            if (i != 0) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzE = zzicdVar.zzE() + zzicdVar.zzo();
                do {
                    zzibpVar.zzg(zzicdVar.zzk());
                } while (zzicdVar.zzE() < iZzE);
                zzV(iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zzibpVar.zzg(zzicdVar2.zzk());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 0) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzE2 = zzicdVar3.zzE() + zzicdVar3.zzo();
                do {
                    list.add(Boolean.valueOf(zzicdVar3.zzk()));
                } while (zzicdVar3.zzE() < iZzE2);
                zzV(iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Boolean.valueOf(zzicdVar4.zzk()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    public final void zzF(List list, boolean z) throws IOException {
        int iZza;
        int iZza2;
        if ((this.zzb & 7) != 2) {
            throw new zzidr("Protocol message tag had invalid wire type.");
        }
        if ((list instanceof zzidz) && !z) {
            zzidz zzidzVar = (zzidz) list;
            do {
                zzq();
                zzidzVar.zzb();
                zzicd zzicdVar = this.zza;
                if (zzicdVar.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            do {
                list.add(z ? zzn() : zzm());
                zzicd zzicdVar2 = this.zza;
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar2.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzG(List list, zzifg zzifgVar, zzicn zzicnVar) throws IOException {
        int iZza;
        int i = this.zzb;
        if ((i & 7) != 2) {
            throw new zzidr("Protocol message tag had invalid wire type.");
        }
        do {
            list.add(zzS(zzifgVar, zzicnVar));
            zzicd zzicdVar = this.zza;
            if (zzicdVar.zzD() || this.zzd != 0) {
                return;
            } else {
                iZza = zzicdVar.zza();
            }
        } while (iZza == i);
        this.zzd = iZza;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    @Deprecated
    public final void zzH(List list, zzifg zzifgVar, zzicn zzicnVar) throws IOException {
        int iZza;
        int i = this.zzb;
        if ((i & 7) != 3) {
            throw new zzidr("Protocol message tag had invalid wire type.");
        }
        do {
            Object objZza = zzifgVar.zza();
            zzT(objZza, zzifgVar, zzicnVar);
            zzifgVar.zzk(objZza);
            list.add(objZza);
            zzicd zzicdVar = this.zza;
            if (zzicdVar.zzD() || this.zzd != 0) {
                return;
            } else {
                iZza = zzicdVar.zza();
            }
        } while (iZza == i);
        this.zzd = iZza;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzJ(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zzide) {
            zzide zzideVar = (zzide) list;
            int i = this.zzb & 7;
            if (i != 0) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzE = zzicdVar.zzE() + zzicdVar.zzo();
                do {
                    zzideVar.zzi(zzicdVar.zzo());
                } while (zzicdVar.zzE() < iZzE);
                zzV(iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zzideVar.zzi(zzicdVar2.zzo());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 0) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzE2 = zzicdVar3.zzE() + zzicdVar3.zzo();
                do {
                    list.add(Integer.valueOf(zzicdVar3.zzo()));
                } while (zzicdVar3.zzE() < iZzE2);
                zzV(iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Integer.valueOf(zzicdVar4.zzo()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzK(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zzide) {
            zzide zzideVar = (zzide) list;
            int i = this.zzb & 7;
            if (i != 0) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzE = zzicdVar.zzE() + zzicdVar.zzo();
                do {
                    zzideVar.zzi(zzicdVar.zzp());
                } while (zzicdVar.zzE() < iZzE);
                zzV(iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zzideVar.zzi(zzicdVar2.zzp());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 0) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzE2 = zzicdVar3.zzE() + zzicdVar3.zzo();
                do {
                    list.add(Integer.valueOf(zzicdVar3.zzp()));
                } while (zzicdVar3.zzE() < iZzE2);
                zzV(iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Integer.valueOf(zzicdVar4.zzp()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzL(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zzide) {
            zzide zzideVar = (zzide) list;
            int i = this.zzb & 7;
            if (i == 2) {
                zzicd zzicdVar = this.zza;
                int iZzo = zzicdVar.zzo();
                zzW(iZzo);
                int iZzE = zzicdVar.zzE() + iZzo;
                do {
                    zzideVar.zzi(zzicdVar.zzq());
                } while (zzicdVar.zzE() < iZzE);
                return;
            }
            if (i != 5) {
                throw new zzidr("Protocol message tag had invalid wire type.");
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zzideVar.zzi(zzicdVar2.zzq());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 == 2) {
                zzicd zzicdVar3 = this.zza;
                int iZzo2 = zzicdVar3.zzo();
                zzW(iZzo2);
                int iZzE2 = zzicdVar3.zzE() + iZzo2;
                do {
                    list.add(Integer.valueOf(zzicdVar3.zzq()));
                } while (zzicdVar3.zzE() < iZzE2);
                return;
            }
            if (i2 != 5) {
                throw new zzidr("Protocol message tag had invalid wire type.");
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Integer.valueOf(zzicdVar4.zzq()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzM(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zziec) {
            zziec zziecVar = (zziec) list;
            int i = this.zzb & 7;
            if (i != 1) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzo = zzicdVar.zzo();
                zzX(iZzo);
                int iZzE = zzicdVar.zzE() + iZzo;
                do {
                    zziecVar.zzd(zzicdVar.zzr());
                } while (zzicdVar.zzE() < iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zziecVar.zzd(zzicdVar2.zzr());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 1) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzo2 = zzicdVar3.zzo();
                zzX(iZzo2);
                int iZzE2 = zzicdVar3.zzE() + iZzo2;
                do {
                    list.add(Long.valueOf(zzicdVar3.zzr()));
                } while (zzicdVar3.zzE() < iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Long.valueOf(zzicdVar4.zzr()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzN(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zzide) {
            zzide zzideVar = (zzide) list;
            int i = this.zzb & 7;
            if (i != 0) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzE = zzicdVar.zzE() + zzicdVar.zzo();
                do {
                    zzideVar.zzi(zzicdVar.zzs());
                } while (zzicdVar.zzE() < iZzE);
                zzV(iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zzideVar.zzi(zzicdVar2.zzs());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 0) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzE2 = zzicdVar3.zzE() + zzicdVar3.zzo();
                do {
                    list.add(Integer.valueOf(zzicdVar3.zzs()));
                } while (zzicdVar3.zzE() < iZzE2);
                zzV(iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Integer.valueOf(zzicdVar4.zzs()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzO(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zziec) {
            zziec zziecVar = (zziec) list;
            int i = this.zzb & 7;
            if (i != 0) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzE = zzicdVar.zzE() + zzicdVar.zzo();
                do {
                    zziecVar.zzd(zzicdVar.zzt());
                } while (zzicdVar.zzE() < iZzE);
                zzV(iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zziecVar.zzd(zzicdVar2.zzt());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 0) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzE2 = zzicdVar3.zzE() + zzicdVar3.zzo();
                do {
                    list.add(Long.valueOf(zzicdVar3.zzt()));
                } while (zzicdVar3.zzE() < iZzE2);
                zzV(iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Long.valueOf(zzicdVar4.zzt()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzP(Map map, zzieg zziegVar, zzicn zzicnVar) throws IOException {
        zzQ(2);
        zzicd zzicdVar = this.zza;
        int iZzB = zzicdVar.zzB(zzicdVar.zzo());
        Object obj = zziegVar.zzd;
        Object objZzU = zziegVar.zzb;
        Object objZzU2 = obj;
        while (true) {
            try {
                int iZzb = zzb();
                if (iZzb == Integer.MAX_VALUE || zzicdVar.zzD()) {
                    break;
                }
                if (iZzb == 1) {
                    objZzU = zzU(zziegVar.zza, null, null);
                } else if (iZzb != 2) {
                    try {
                        if (!zzd()) {
                            throw new zzids("Unable to parse map entry.");
                        }
                    } catch (zzidr e) {
                        if (!zzd()) {
                            throw new zzids("Unable to parse map entry.", e);
                        }
                    }
                } else {
                    objZzU2 = zzU(zziegVar.zzc, obj.getClass(), zzicnVar);
                }
            } catch (Throwable th) {
                this.zza.zzC(iZzB);
                throw th;
            }
        }
        map.put(objZzU, objZzU2);
        this.zza.zzC(iZzB);
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final int zzb() throws IOException {
        int iZza = this.zzd;
        if (iZza != 0) {
            this.zzb = iZza;
            this.zzd = 0;
        } else {
            iZza = this.zza.zza();
            this.zzb = iZza;
        }
        if (iZza == 0 || iZza == this.zzc) {
            return Integer.MAX_VALUE;
        }
        return iZza >>> 3;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final int zzc() {
        return this.zzb;
    }

    public final boolean zzd() throws IOException {
        int i;
        zzicd zzicdVar = this.zza;
        if (zzicdVar.zzD() || (i = this.zzb) == this.zzc) {
            return false;
        }
        return zzicdVar.zzc(i);
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final double zze() throws IOException {
        zzQ(1);
        return this.zza.zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final float zzf() throws IOException {
        zzQ(5);
        return this.zza.zze();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final long zzg() throws IOException {
        zzQ(0);
        return this.zza.zzf();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final long zzh() throws IOException {
        zzQ(0);
        return this.zza.zzg();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final int zzi() throws IOException {
        zzQ(0);
        return this.zza.zzh();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final long zzj() throws IOException {
        zzQ(1);
        return this.zza.zzi();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final int zzk() throws IOException {
        zzQ(5);
        return this.zza.zzj();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final boolean zzl() throws IOException {
        zzQ(0);
        return this.zza.zzk();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final String zzm() throws IOException {
        zzQ(2);
        return this.zza.zzl();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final String zzn() throws IOException {
        zzQ(2);
        return this.zza.zzm();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzo(Object obj, zzifg zzifgVar, zzicn zzicnVar) throws IOException {
        zzQ(2);
        zzR(obj, zzifgVar, zzicnVar);
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzp(Object obj, zzifg zzifgVar, zzicn zzicnVar) throws IOException {
        zzQ(3);
        zzT(obj, zzifgVar, zzicnVar);
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final zzibz zzq() throws IOException {
        zzQ(2);
        return this.zza.zzn();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final int zzr() throws IOException {
        zzQ(0);
        return this.zza.zzo();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final int zzs() throws IOException {
        zzQ(0);
        return this.zza.zzp();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final int zzt() throws IOException {
        zzQ(5);
        return this.zza.zzq();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final long zzu() throws IOException {
        zzQ(1);
        return this.zza.zzr();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final int zzv() throws IOException {
        zzQ(0);
        return this.zza.zzs();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final long zzw() throws IOException {
        zzQ(0);
        return this.zza.zzt();
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzx(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zzick) {
            zzick zzickVar = (zzick) list;
            int i = this.zzb & 7;
            if (i != 1) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzo = zzicdVar.zzo();
                zzX(iZzo);
                int iZzE = zzicdVar.zzE() + iZzo;
                do {
                    zzickVar.zzg(zzicdVar.zzd());
                } while (zzicdVar.zzE() < iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zzickVar.zzg(zzicdVar2.zzd());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 1) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzo2 = zzicdVar3.zzo();
                zzX(iZzo2);
                int iZzE2 = zzicdVar3.zzE() + iZzo2;
                do {
                    list.add(Double.valueOf(zzicdVar3.zzd()));
                } while (zzicdVar3.zzE() < iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Double.valueOf(zzicdVar4.zzd()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzy(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zzicu) {
            zzicu zzicuVar = (zzicu) list;
            int i = this.zzb & 7;
            if (i == 2) {
                zzicd zzicdVar = this.zza;
                int iZzo = zzicdVar.zzo();
                zzW(iZzo);
                int iZzE = zzicdVar.zzE() + iZzo;
                do {
                    zzicuVar.zzg(zzicdVar.zze());
                } while (zzicdVar.zzE() < iZzE);
                return;
            }
            if (i != 5) {
                throw new zzidr("Protocol message tag had invalid wire type.");
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zzicuVar.zzg(zzicdVar2.zze());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 == 2) {
                zzicd zzicdVar3 = this.zza;
                int iZzo2 = zzicdVar3.zzo();
                zzW(iZzo2);
                int iZzE2 = zzicdVar3.zzE() + iZzo2;
                do {
                    list.add(Float.valueOf(zzicdVar3.zze()));
                } while (zzicdVar3.zzE() < iZzE2);
                return;
            }
            if (i2 != 5) {
                throw new zzidr("Protocol message tag had invalid wire type.");
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Float.valueOf(zzicdVar4.zze()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzz(List list) throws IOException {
        int iZza;
        int iZza2;
        if (list instanceof zziec) {
            zziec zziecVar = (zziec) list;
            int i = this.zzb & 7;
            if (i != 0) {
                if (i != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar = this.zza;
                int iZzE = zzicdVar.zzE() + zzicdVar.zzo();
                do {
                    zziecVar.zzd(zzicdVar.zzf());
                } while (zzicdVar.zzE() < iZzE);
                zzV(iZzE);
                return;
            }
            do {
                zzicd zzicdVar2 = this.zza;
                zziecVar.zzd(zzicdVar2.zzf());
                if (zzicdVar2.zzD()) {
                    return;
                } else {
                    iZza2 = zzicdVar2.zza();
                }
            } while (iZza2 == this.zzb);
        } else {
            int i2 = this.zzb & 7;
            if (i2 != 0) {
                if (i2 != 2) {
                    throw new zzidr("Protocol message tag had invalid wire type.");
                }
                zzicd zzicdVar3 = this.zza;
                int iZzE2 = zzicdVar3.zzE() + zzicdVar3.zzo();
                do {
                    list.add(Long.valueOf(zzicdVar3.zzf()));
                } while (zzicdVar3.zzE() < iZzE2);
                zzV(iZzE2);
                return;
            }
            do {
                zzicd zzicdVar4 = this.zza;
                list.add(Long.valueOf(zzicdVar4.zzf()));
                if (zzicdVar4.zzD()) {
                    return;
                } else {
                    iZza = zzicdVar4.zza();
                }
            } while (iZza == this.zzb);
            iZza2 = iZza;
        }
        this.zzd = iZza2;
    }

    @Override // com.google.android.gms.internal.ads.zzifb
    public final void zzI(List list) throws IOException {
        int iZza;
        if ((this.zzb & 7) != 2) {
            throw new zzidr("Protocol message tag had invalid wire type.");
        }
        do {
            list.add(zzq());
            zzicd zzicdVar = this.zza;
            if (zzicdVar.zzD()) {
                return;
            } else {
                iZza = zzicdVar.zza();
            }
        } while (iZza == this.zzb);
        this.zzd = iZza;
    }
}
