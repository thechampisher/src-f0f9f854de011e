package com.google.android.gms.internal.ads;

import android.R;
import com.google.android.gms.internal.ads.zzibh;
import com.google.android.gms.internal.ads.zzibi;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.RandomAccess;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzibh<MessageType extends zzibi<MessageType, BuilderType>, BuilderType extends zzibh<MessageType, BuilderType>> implements zzien {
    private String zza(String str) {
        String name = getClass().getName();
        StringBuilder sb = new StringBuilder(String.valueOf(name).length() + 16 + String.valueOf(str).length() + 44);
        sb.append("Reading ");
        sb.append(name);
        sb.append(" from a ");
        sb.append(str);
        sb.append(" threw an IOException (should never happen).");
        return sb.toString();
    }

    protected static zzifs zzaR(zzieo zzieoVar) {
        return new zzifs(zzieoVar);
    }

    @Deprecated
    protected static <T> void zzaS(Iterable<T> iterable, Collection<? super T> collection) {
        zzaT(iterable, (List) collection);
    }

    protected static <T> void zzaT(Iterable<T> iterable, List<? super T> list) {
        byte[] bArr = zzidq.zzb;
        iterable.getClass();
        if (!(iterable instanceof zzidz)) {
            if (iterable instanceof zziex) {
                list.addAll((Collection) iterable);
                return;
            } else {
                zzb(iterable, list);
                return;
            }
        }
        List listZza = ((zzidz) iterable).zza();
        zzidz zzidzVar = (zzidz) list;
        int size = list.size();
        for (Object obj : listZza) {
            if (obj == null) {
                int size2 = zzidzVar.size() - size;
                StringBuilder sb = new StringBuilder(String.valueOf(size2).length() + 26);
                sb.append("Element at index ");
                sb.append(size2);
                sb.append(" is null.");
                String string = sb.toString();
                int size3 = zzidzVar.size();
                while (true) {
                    size3--;
                    if (size3 < size) {
                        throw new NullPointerException(string);
                    }
                    zzidzVar.remove(size3);
                }
            } else if (obj instanceof zzibz) {
                zzidzVar.zzb();
            } else if (obj instanceof byte[]) {
                byte[] bArr2 = (byte[]) obj;
                zzibz.zzs(bArr2, 0, bArr2.length);
                zzidzVar.zzb();
            } else {
                zzidzVar.add((String) obj);
            }
        }
    }

    private static <T> void zzb(Iterable<T> iterable, List<? super T> list) {
        if (iterable instanceof Collection) {
            int size = ((Collection) iterable).size();
            if (list instanceof ArrayList) {
                ((ArrayList) list).ensureCapacity(list.size() + size);
            } else if (list instanceof zziez) {
                ((zziez) list).zze(list.size() + size);
            }
        }
        int size2 = list.size();
        if (!(iterable instanceof List) || !(iterable instanceof RandomAccess)) {
            for (Object obj : iterable) {
                if (obj == null) {
                    zzc(list, size2);
                }
                list.add(obj);
            }
            return;
        }
        List list2 = (List) iterable;
        int size3 = list2.size();
        for (int i = 0; i < size3; i++) {
            R.anim animVar = (Object) list2.get(i);
            if (animVar == null) {
                zzc(list, size2);
            }
            list.add(animVar);
        }
    }

    private static void zzc(List<?> list, int i) {
        int size = list.size() - i;
        StringBuilder sb = new StringBuilder(String.valueOf(size).length() + 26);
        sb.append("Element at index ");
        sb.append(size);
        sb.append(" is null.");
        String string = sb.toString();
        int size2 = list.size();
        while (true) {
            size2--;
            if (size2 < i) {
                throw new NullPointerException(string);
            }
            list.remove(size2);
        }
    }

    @Override // 
    public abstract BuilderType zzbf();

    /* JADX INFO: renamed from: zzaD, reason: merged with bridge method [inline-methods] */
    public BuilderType zzbe(zzicd zzicdVar) throws IOException {
        int i = zzicn.zzb;
        int i2 = zzibm.zza;
        return (BuilderType) zzbd(zzicdVar, zzicn.zza);
    }

    @Override // 
    /* JADX INFO: renamed from: zzaE, reason: merged with bridge method [inline-methods] */
    public abstract BuilderType zzbd(zzicd zzicdVar, zzicn zzicnVar) throws IOException;

    public BuilderType zzaF(zzibz zzibzVar) throws zzids {
        try {
            zzicd zzicdVarZzl = zzibzVar.zzl();
            zzbe(zzicdVarZzl);
            zzicdVarZzl.zzb(0);
            return this;
        } catch (zzids e) {
            throw e;
        } catch (IOException e2) {
            throw new RuntimeException(zza("ByteString"), e2);
        }
    }

    public BuilderType zzaG(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        try {
            zzicd zzicdVarZzl = zzibzVar.zzl();
            zzbd(zzicdVarZzl, zzicnVar);
            zzicdVarZzl.zzb(0);
            return this;
        } catch (zzids e) {
            throw e;
        } catch (IOException e2) {
            throw new RuntimeException(zza("ByteString"), e2);
        }
    }

    /* JADX INFO: renamed from: zzaH, reason: merged with bridge method [inline-methods] */
    public BuilderType zzba(byte[] bArr) throws zzids {
        return (BuilderType) zzaZ(bArr, 0, bArr.length);
    }

    @Override // 
    /* JADX INFO: renamed from: zzaI, reason: merged with bridge method [inline-methods] */
    public BuilderType zzaZ(byte[] bArr, int i, int i2) throws zzids {
        try {
            zzicd zzicdVarZzI = zzicd.zzI(bArr, i, i2, false);
            zzbe(zzicdVarZzI);
            zzicdVarZzI.zzb(0);
            return this;
        } catch (zzids e) {
            throw e;
        } catch (IOException e2) {
            throw new RuntimeException(zza("byte array"), e2);
        }
    }

    /* JADX INFO: renamed from: zzaJ, reason: merged with bridge method [inline-methods] */
    public BuilderType zzaY(byte[] bArr, zzicn zzicnVar) throws zzids {
        return (BuilderType) zzaX(bArr, 0, bArr.length, zzicnVar);
    }

    @Override // 
    /* JADX INFO: renamed from: zzaK, reason: merged with bridge method [inline-methods] */
    public BuilderType zzaX(byte[] bArr, int i, int i2, zzicn zzicnVar) throws zzids {
        try {
            zzicd zzicdVarZzI = zzicd.zzI(bArr, i, i2, false);
            zzbd(zzicdVarZzI, zzicnVar);
            zzicdVarZzI.zzb(0);
            return this;
        } catch (zzids e) {
            throw e;
        } catch (IOException e2) {
            throw new RuntimeException(zza("byte array"), e2);
        }
    }

    public BuilderType zzaL(InputStream inputStream) throws IOException {
        zzicd zzicdVarZzH = zzicd.zzH(inputStream, 4096);
        zzbe(zzicdVarZzH);
        zzicdVarZzH.zzb(0);
        return this;
    }

    public BuilderType zzaM(InputStream inputStream, zzicn zzicnVar) throws IOException {
        zzicd zzicdVarZzH = zzicd.zzH(inputStream, 4096);
        zzbd(zzicdVarZzH, zzicnVar);
        zzicdVarZzH.zzb(0);
        return this;
    }

    public boolean zzaN(InputStream inputStream, zzicn zzicnVar) throws IOException {
        int i = inputStream.read();
        if (i == -1) {
            return false;
        }
        zzaM(new zzibg(inputStream, zzicd.zzO(i, inputStream)), zzicnVar);
        return true;
    }

    public boolean zzaO(InputStream inputStream) throws IOException {
        int i = zzicn.zzb;
        int i2 = zzibm.zza;
        return zzaN(inputStream, zzicn.zza);
    }

    /* JADX INFO: renamed from: zzaP, reason: merged with bridge method [inline-methods] */
    public BuilderType zzaU(zzieo zzieoVar) {
        if (zzbw().getClass().isInstance(zzieoVar)) {
            return (BuilderType) zzaQ((zzibi) zzieoVar);
        }
        throw new IllegalArgumentException("mergeFrom(MessageLite) can only merge messages of the same type.");
    }

    protected abstract BuilderType zzaQ(MessageType messagetype);

    public /* bridge */ /* synthetic */ zzien zzaV(InputStream inputStream, zzicn zzicnVar) throws IOException {
        zzaM(inputStream, zzicnVar);
        return this;
    }

    public /* bridge */ /* synthetic */ zzien zzaW(InputStream inputStream) throws IOException {
        zzaL(inputStream);
        return this;
    }

    public /* bridge */ /* synthetic */ zzien zzbb(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        zzaG(zzibzVar, zzicnVar);
        return this;
    }

    public /* bridge */ /* synthetic */ zzien zzbc(zzibz zzibzVar) throws zzids {
        zzaF(zzibzVar);
        return this;
    }
}
