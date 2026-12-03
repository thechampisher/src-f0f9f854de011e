package com.google.android.gms.internal.ads;

import com.google.android.gms.internal.ads.zzicx;
import com.google.android.gms.internal.ads.zzidd;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzidd<MessageType extends zzidd<MessageType, BuilderType>, BuilderType extends zzicx<MessageType, BuilderType>> extends zzibi<MessageType, BuilderType> {
    private static final int zza = Integer.MIN_VALUE;
    private static final int zzb = Integer.MAX_VALUE;
    private static Map<Class<?>, zzidd<?, ?>> zzd = new ConcurrentHashMap();
    static final int zzr = Integer.MAX_VALUE;
    static final int zzs = 0;
    private int zzc = -1;
    protected zzifu zzt = zzifu.zza();

    static Method zzbA(Class cls, String str, Class... clsArr) {
        try {
            return cls.getMethod(str, clsArr);
        } catch (NoSuchMethodException e) {
            String name = cls.getName();
            StringBuilder sb = new StringBuilder(String.valueOf(name).length() + 43 + String.valueOf(str).length() + 2);
            sb.append("Generated message class \"");
            sb.append(name);
            sb.append("\" missing method \"");
            sb.append(str);
            sb.append("\".");
            throw new RuntimeException(sb.toString(), e);
        }
    }

    static Object zzbB(Method method, Object obj, Object... objArr) {
        try {
            return method.invoke(obj, objArr);
        } catch (IllegalAccessException e) {
            throw new RuntimeException("Couldn't use Java reflection to implement protocol message reflection.", e);
        } catch (InvocationTargetException e2) {
            Throwable cause = e2.getCause();
            if (cause instanceof RuntimeException) {
                throw ((RuntimeException) cause);
            }
            if (cause instanceof Error) {
                throw ((Error) cause);
            }
            throw new RuntimeException("Unexpected exception thrown by generated accessor method.", cause);
        }
    }

    protected static zzidl zzbC() {
        return zzide.zzd();
    }

    protected static zzidl zzbD(zzidl zzidlVar) {
        int size = zzidlVar.size();
        return zzidlVar.zzh(size + size);
    }

    protected static zzido zzbE() {
        return zziec.zzg();
    }

    protected static zzido zzbF(zzido zzidoVar) {
        int size = zzidoVar.size();
        return zzidoVar.zzh(size + size);
    }

    protected static zzidk zzbG() {
        return zzicu.zzd();
    }

    protected static zzidk zzbH(zzidk zzidkVar) {
        int size = zzidkVar.size();
        return zzidkVar.zzh(size + size);
    }

    protected static zzidg zzbI() {
        return zzick.zzd();
    }

    protected static zzidg zzbJ(zzidg zzidgVar) {
        int size = zzidgVar.size();
        return zzidgVar.zzh(size + size);
    }

    protected static zzidf zzbK() {
        return zzibp.zzd();
    }

    protected static zzidf zzbL(zzidf zzidfVar) {
        int size = zzidfVar.size();
        return zzidfVar.zzh(size + size);
    }

    protected static <E> zzidp<E> zzbM() {
        return zziez.zzd();
    }

    protected static <E> zzidp<E> zzbN(zzidp<E> zzidpVar) {
        int size = zzidpVar.size();
        return zzidpVar.zzh(size + size);
    }

    static <T extends zzidd<T, ?>> T zzbO(T t, zzicd zzicdVar, zzicn zzicnVar) throws zzids {
        T t2 = (T) t.zzbg();
        try {
            zzifg zzifgVarZzb = zziey.zza().zzb(t2.getClass());
            zzifgVarZzb.zzg(t2, zzice.zza(zzicdVar), zzicnVar);
            zzifgVarZzb.zzk(t2);
            return t2;
        } catch (zzids e) {
            if (e.zzb()) {
                throw new zzids(e);
            }
            throw e;
        } catch (zzifs e2) {
            throw e2.zza();
        } catch (IOException e3) {
            if (e3.getCause() instanceof zzids) {
                throw ((zzids) e3.getCause());
            }
            throw new zzids(e3);
        } catch (RuntimeException e4) {
            if (e4.getCause() instanceof zzids) {
                throw ((zzids) e4.getCause());
            }
            throw e4;
        }
    }

    protected static <T extends zzidd<T, ?>> T zzbP(T t, zzicd zzicdVar) throws zzids {
        int i = zzicn.zzb;
        int i2 = zzibm.zza;
        return (T) zzbO(t, zzicdVar, zzicn.zza);
    }

    protected static <T extends zzidd<T, ?>> T zzbQ(T t, ByteBuffer byteBuffer, zzicn zzicnVar) throws zzids {
        zzicd zzicdVarZzI;
        int i = zzicd.zze;
        if (byteBuffer.hasArray()) {
            zzicdVarZzI = zzicd.zzI(byteBuffer.array(), byteBuffer.arrayOffset() + byteBuffer.position(), byteBuffer.remaining(), false);
        } else {
            int iRemaining = byteBuffer.remaining();
            byte[] bArr = new byte[iRemaining];
            byteBuffer.duplicate().get(bArr);
            zzicdVarZzI = zzicd.zzI(bArr, 0, iRemaining, true);
        }
        T t2 = (T) zzbZ(t, zzicdVarZzI, zzicnVar);
        zzi(t2);
        return t2;
    }

    protected static <T extends zzidd<T, ?>> T zzbR(T t, ByteBuffer byteBuffer) throws zzids {
        int i = zzicn.zzb;
        int i2 = zzibm.zza;
        return (T) zzbQ(t, byteBuffer, zzicn.zza);
    }

    protected static <T extends zzidd<T, ?>> T zzbS(T t, zzibz zzibzVar) throws zzids {
        int i = zzicn.zzb;
        int i2 = zzibm.zza;
        T t2 = (T) zzbT(t, zzibzVar, zzicn.zza);
        zzi(t2);
        return t2;
    }

    protected static <T extends zzidd<T, ?>> T zzbT(T t, zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        T t2 = (T) zzj(t, zzibzVar, zzicnVar);
        zzi(t2);
        return t2;
    }

    protected static <T extends zzidd<T, ?>> T zzbU(T t, byte[] bArr) throws zzids {
        int length = bArr.length;
        int i = zzicn.zzb;
        int i2 = zzibm.zza;
        T t2 = (T) zzh(t, bArr, 0, length, zzicn.zza);
        zzi(t2);
        return t2;
    }

    protected static <T extends zzidd<T, ?>> T zzbV(T t, byte[] bArr, zzicn zzicnVar) throws zzids {
        T t2 = (T) zzh(t, bArr, 0, bArr.length, zzicnVar);
        zzi(t2);
        return t2;
    }

    protected static <T extends zzidd<T, ?>> T zzbW(T t, InputStream inputStream) throws zzids {
        zzicd zzicdVarZzH = zzicd.zzH(inputStream, 4096);
        int i = zzicn.zzb;
        int i2 = zzibm.zza;
        T t2 = (T) zzbO(t, zzicdVarZzH, zzicn.zza);
        zzi(t2);
        return t2;
    }

    protected static <T extends zzidd<T, ?>> T zzbX(T t, InputStream inputStream, zzicn zzicnVar) throws zzids {
        T t2 = (T) zzbO(t, zzicd.zzH(inputStream, 4096), zzicnVar);
        zzi(t2);
        return t2;
    }

    protected static <T extends zzidd<T, ?>> T zzbY(T t, zzicd zzicdVar) throws zzids {
        int i = zzicn.zzb;
        int i2 = zzibm.zza;
        return (T) zzbZ(t, zzicdVar, zzicn.zza);
    }

    protected static <T extends zzidd<T, ?>> T zzbZ(T t, zzicd zzicdVar, zzicn zzicnVar) throws zzids {
        T t2 = (T) zzbO(t, zzicdVar, zzicnVar);
        zzi(t2);
        return t2;
    }

    static <T extends zzidd> T zzbt(Class<T> cls) {
        zzidd<?, ?> zziddVar = zzd.get(cls);
        if (zziddVar == null) {
            try {
                Class.forName(cls.getName(), true, cls.getClassLoader());
                zziddVar = zzd.get(cls);
            } catch (ClassNotFoundException e) {
                throw new IllegalStateException("Class initialization cannot fail.", e);
            }
        }
        if (zziddVar != null) {
            return zziddVar;
        }
        zzidd<?, ?> zziddVarZzbw = ((zzidd) zziga.zzc(cls)).zzbw();
        if (zziddVarZzbw == null) {
            throw new IllegalStateException();
        }
        zzd.put(cls, zziddVarZzbw);
        return zziddVarZzbw;
    }

    protected static <T extends zzidd> void zzbu(Class<T> cls, T t) {
        t.zzaY();
        zzd.put(cls, t);
    }

    protected static Object zzbv(zzieo zzieoVar, String str, Object[] objArr) {
        return new zzifa(zzieoVar, str, objArr);
    }

    public static <ContainingType extends zzieo, Type> zzidb<ContainingType, Type> zzby(ContainingType containingtype, Type type, zzieo zzieoVar, zzidi zzidiVar, int i, zzigg zziggVar, Class cls) {
        return new zzidb<>(containingtype, type, zzieoVar, new zzida(zzidiVar, i, zziggVar, false, false), cls);
    }

    public static <ContainingType extends zzieo, Type> zzidb<ContainingType, Type> zzbz(ContainingType containingtype, zzieo zzieoVar, zzidi zzidiVar, int i, zzigg zziggVar, boolean z, Class cls) {
        return new zzidb<>(containingtype, zziez.zzd(), zzieoVar, new zzida(zzidiVar, i, zziggVar, true, z), cls);
    }

    private void zzc() {
        if (this.zzt == zzifu.zza()) {
            this.zzt = zzifu.zzb();
        }
    }

    protected static <T extends zzidd<T, ?>> T zzca(T t, InputStream inputStream) throws zzids {
        int i = zzicn.zzb;
        int i2 = zzibm.zza;
        T t2 = (T) zzk(t, inputStream, zzicn.zza);
        zzi(t2);
        return t2;
    }

    protected static <T extends zzidd<T, ?>> T zzcb(T t, InputStream inputStream, zzicn zzicnVar) throws zzids {
        T t2 = (T) zzk(t, inputStream, zzicnVar);
        zzi(t2);
        return t2;
    }

    private int zzd(zzifg<?> zzifgVar) {
        if (zzifgVar != null) {
            return zzifgVar.zze(this);
        }
        return zziey.zza().zzb(getClass()).zze(this);
    }

    private static <MessageType extends zzicz<MessageType, BuilderType>, BuilderType, T> zzidb<MessageType, T> zze(zzicl<MessageType, T> zziclVar) {
        return (zzidb) zziclVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final <T extends zzidd<T, ?>> boolean zzg(T t, boolean z) {
        byte bByteValue = ((Byte) t.zzdc(zzidc.GET_MEMOIZED_IS_INITIALIZED, null, null)).byteValue();
        if (bByteValue == 1) {
            return true;
        }
        if (bByteValue == 0) {
            return false;
        }
        boolean zZzl = zziey.zza().zzb(t.getClass()).zzl(t);
        if (z) {
            t.zzdc(zzidc.SET_MEMOIZED_IS_INITIALIZED, true != zZzl ? null : t, null);
        }
        return zZzl;
    }

    private static <T extends zzidd<T, ?>> T zzh(T t, byte[] bArr, int i, int i2, zzicn zzicnVar) throws zzids {
        if (i2 == 0) {
            return t;
        }
        T t2 = (T) t.zzbg();
        try {
            zzifg zzifgVarZzb = zziey.zza().zzb(t2.getClass());
            zzifgVarZzb.zzj(t2, bArr, i, i + i2, new zzibn(zzicnVar));
            zzifgVarZzb.zzk(t2);
            return t2;
        } catch (zzids e) {
            if (e.zzb()) {
                throw new zzids(e);
            }
            throw e;
        } catch (zzifs e2) {
            throw e2.zza();
        } catch (IOException e3) {
            if (e3.getCause() instanceof zzids) {
                throw ((zzids) e3.getCause());
            }
            throw new zzids(e3);
        } catch (IndexOutOfBoundsException unused) {
            throw new zzids("While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length.");
        }
    }

    private static <T extends zzidd<T, ?>> T zzi(T t) throws zzids {
        if (t == null || t.zzbi()) {
            return t;
        }
        throw t.zzaU().zza();
    }

    private static <T extends zzidd<T, ?>> T zzj(T t, zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        zzicd zzicdVarZzl = zzibzVar.zzl();
        T t2 = (T) zzbO(t, zzicdVarZzl, zzicnVar);
        zzicdVarZzl.zzb(0);
        return t2;
    }

    private static <T extends zzidd<T, ?>> T zzk(T t, InputStream inputStream, zzicn zzicnVar) throws zzids {
        try {
            int i = inputStream.read();
            if (i == -1) {
                return null;
            }
            zzicd zzicdVarZzH = zzicd.zzH(new zzibg(inputStream, zzicd.zzO(i, inputStream)), 4096);
            T t2 = (T) zzbO(t, zzicdVarZzH, zzicnVar);
            zzicdVarZzH.zzb(0);
            return t2;
        } catch (zzids e) {
            if (e.zzb()) {
                throw new zzids(e);
            }
            throw e;
        } catch (IOException e2) {
            throw new zzids(e2);
        }
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return zziey.zza().zzb(getClass()).zzb(this, (zzidd) obj);
    }

    public int hashCode() {
        if (zzaX()) {
            return zzbh();
        }
        if (zzbc()) {
            zzba(zzbh());
        }
        return zzaZ();
    }

    public String toString() {
        return zzieq.zza(this, super.toString());
    }

    @Override // com.google.android.gms.internal.ads.zzibi
    int zzaQ() {
        return this.zzc & Integer.MAX_VALUE;
    }

    @Override // com.google.android.gms.internal.ads.zzibi
    void zzaR(int i) {
        if (i >= 0) {
            this.zzc = i | (this.zzc & Integer.MIN_VALUE);
            return;
        }
        StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 42);
        sb.append("serialized size must be non-negative, was ");
        sb.append(i);
        throw new IllegalStateException(sb.toString());
    }

    @Override // com.google.android.gms.internal.ads.zzibi
    int zzaT(zzifg zzifgVar) {
        if (!zzaX()) {
            if (zzaQ() != Integer.MAX_VALUE) {
                return zzaQ();
            }
            int iZzd = zzd(zzifgVar);
            zzaR(iZzd);
            return iZzd;
        }
        int iZzd2 = zzd(zzifgVar);
        if (iZzd2 >= 0) {
            return iZzd2;
        }
        StringBuilder sb = new StringBuilder(String.valueOf(iZzd2).length() + 42);
        sb.append("serialized size must be non-negative, was ");
        sb.append(iZzd2);
        throw new IllegalStateException(sb.toString());
    }

    boolean zzaX() {
        return (this.zzc & Integer.MIN_VALUE) != 0;
    }

    void zzaY() {
        this.zzc &= Integer.MAX_VALUE;
    }

    int zzaZ() {
        return this.zzq;
    }

    void zzba(int i) {
        this.zzq = i;
    }

    void zzbb() {
        this.zzq = 0;
    }

    boolean zzbc() {
        return zzaZ() == 0;
    }

    @Override // com.google.android.gms.internal.ads.zzieo
    public final zziew<MessageType> zzbd() {
        return (zziew) zzdc(zzidc.GET_PARSER, null, null);
    }

    @Override // com.google.android.gms.internal.ads.zziep
    /* JADX INFO: renamed from: zzbe, reason: merged with bridge method [inline-methods] */
    public final MessageType zzbw() {
        return (MessageType) zzdc(zzidc.GET_DEFAULT_INSTANCE, null, null);
    }

    @Override // com.google.android.gms.internal.ads.zzieo
    /* JADX INFO: renamed from: zzbf, reason: merged with bridge method [inline-methods] */
    public final BuilderType zzcY() {
        return (BuilderType) zzdc(zzidc.NEW_BUILDER, null, null);
    }

    MessageType zzbg() {
        return (MessageType) zzdc(zzidc.NEW_MUTABLE_INSTANCE, null, null);
    }

    int zzbh() {
        return zziey.zza().zzb(getClass()).zzc(this);
    }

    @Override // com.google.android.gms.internal.ads.zziep
    public final boolean zzbi() {
        return zzg(this, true);
    }

    protected boolean zzbj(int i, zzicd zzicdVar) throws IOException {
        if ((i & 7) == 4) {
            return false;
        }
        zzc();
        return this.zzt.zzl(i, zzicdVar);
    }

    protected void zzbk(int i, int i2) {
        zzc();
        zzifu zzifuVar = this.zzt;
        zzifuVar.zze();
        if (i == 0) {
            throw new IllegalArgumentException("Zero is not a valid field number.");
        }
        zzifuVar.zzk(i << 3, Long.valueOf(i2));
    }

    protected void zzbl(int i, zzibz zzibzVar) {
        zzc();
        zzifu zzifuVar = this.zzt;
        zzifuVar.zze();
        if (i == 0) {
            throw new IllegalArgumentException("Zero is not a valid field number.");
        }
        zzifuVar.zzk((i << 3) | 2, zzibzVar);
    }

    protected void zzbm() {
        zziey.zza().zzb(getClass()).zzk(this);
        zzaY();
    }

    protected final <MessageType2 extends zzidd<MessageType2, BuilderType2>, BuilderType2 extends zzicx<MessageType2, BuilderType2>> BuilderType2 zzbn() {
        return (BuilderType2) zzdc(zzidc.NEW_BUILDER, null, null);
    }

    protected final <MessageType2 extends zzidd<MessageType2, BuilderType2>, BuilderType2 extends zzicx<MessageType2, BuilderType2>> BuilderType2 zzbo(MessageType2 messagetype2) {
        BuilderType2 buildertype2 = (BuilderType2) zzbn();
        buildertype2.zzbo(messagetype2);
        return buildertype2;
    }

    /* JADX INFO: renamed from: zzbp, reason: merged with bridge method [inline-methods] */
    public final BuilderType zzcc() {
        BuilderType buildertype = (BuilderType) zzdc(zzidc.NEW_BUILDER, null, null);
        buildertype.zzbo(this);
        return buildertype;
    }

    void zzbq() {
        zzaR(Integer.MAX_VALUE);
    }

    @Override // com.google.android.gms.internal.ads.zzieo
    public int zzbr() {
        return zzaT(null);
    }

    Object zzbs() throws Exception {
        return zzdc(zzidc.BUILD_MESSAGE_INFO, null, null);
    }

    protected final void zzbx(zzifu zzifuVar) {
        this.zzt = zzifu.zzc(this.zzt, zzifuVar);
    }

    @Override // com.google.android.gms.internal.ads.zzieo
    public void zzcX(zzici zziciVar) throws IOException {
        zziey.zza().zzb(getClass()).zzf(this, zzicj.zza(zziciVar));
    }

    protected abstract Object zzdc(zzidc zzidcVar, Object obj, Object obj2);
}
