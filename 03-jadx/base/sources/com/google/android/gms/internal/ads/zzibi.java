package com.google.android.gms.internal.ads;

import com.google.android.gms.internal.ads.zzibh;
import com.google.android.gms.internal.ads.zzibi;
import java.io.IOException;
import java.io.OutputStream;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzibi<MessageType extends zzibi<MessageType, BuilderType>, BuilderType extends zzibh<MessageType, BuilderType>> implements zzieo {
    protected transient int zzq = 0;

    protected static void zzaV(zzibz zzibzVar) throws IllegalArgumentException {
        if (!zzibzVar.zzh()) {
            throw new IllegalArgumentException("Byte string is not UTF-8.");
        }
    }

    protected static <T> void zzaW(Iterable<T> iterable, List<? super T> list) {
        zzibh.zzaT(iterable, list);
    }

    private String zzdV(String str) {
        String name = getClass().getName();
        StringBuilder sb = new StringBuilder(String.valueOf(name).length() + 18 + String.valueOf(str).length() + 44);
        sb.append("Serializing ");
        sb.append(name);
        sb.append(" to a ");
        sb.append(str);
        sb.append(" threw an IOException (should never happen).");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzieo
    public zzibz zzaM() {
        try {
            int iZzbr = zzbr();
            zzibz zzibzVar = zzibz.zza;
            byte[] bArr = new byte[iZzbr];
            int i = zzici.zzb;
            zzicf zzicfVar = new zzicf(bArr, 0, iZzbr);
            zzcX(zzicfVar);
            return zzibv.zza(zzicfVar, bArr);
        } catch (IOException e) {
            throw new RuntimeException(zzdV("ByteString"), e);
        }
    }

    public byte[] zzaN() {
        try {
            int iZzbr = zzbr();
            byte[] bArr = new byte[iZzbr];
            int i = zzici.zzb;
            zzicf zzicfVar = new zzicf(bArr, 0, iZzbr);
            zzcX(zzicfVar);
            zzicfVar.zzI();
            return bArr;
        } catch (IOException e) {
            throw new RuntimeException(zzdV("byte array"), e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzieo
    public void zzaO(OutputStream outputStream) throws IOException {
        zzich zzichVar = new zzich(outputStream, zzici.zzE(zzbr()));
        zzcX(zzichVar);
        zzichVar.zzx();
    }

    public void zzaP(OutputStream outputStream) throws IOException {
        int iZzbr = zzbr();
        zzich zzichVar = new zzich(outputStream, zzici.zzE(zzici.zzF(iZzbr) + iZzbr));
        zzichVar.zzr(iZzbr);
        zzcX(zzichVar);
        zzichVar.zzx();
    }

    int zzaQ() {
        throw new UnsupportedOperationException();
    }

    void zzaR(int i) {
        throw new UnsupportedOperationException();
    }

    public zziet zzaS() {
        throw new UnsupportedOperationException("mutableCopy() is not implemented.");
    }

    int zzaT(zzifg zzifgVar) {
        return zzaQ();
    }

    zzifs zzaU() {
        return new zzifs(this);
    }
}
