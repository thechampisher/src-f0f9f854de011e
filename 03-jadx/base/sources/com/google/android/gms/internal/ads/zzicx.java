package com.google.android.gms.internal.ads;

import com.google.android.gms.internal.ads.zzicx;
import com.google.android.gms.internal.ads.zzidd;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzicx<MessageType extends zzidd<MessageType, BuilderType>, BuilderType extends zzicx<MessageType, BuilderType>> extends zzibh<MessageType, BuilderType> {
    protected MessageType zza;
    private final MessageType zzb;

    protected zzicx(MessageType messagetype) {
        this.zzb = messagetype;
        if (messagetype.zzaX()) {
            throw new IllegalArgumentException("Default instance must be immutable.");
        }
        this.zza = (MessageType) zza();
    }

    private MessageType zza() {
        return (MessageType) this.zzb.zzbg();
    }

    private static <MessageType> void zzb(MessageType messagetype, MessageType messagetype2) {
        zziey.zza().zzb(messagetype.getClass()).zzd(messagetype, messagetype2);
    }

    @Override // com.google.android.gms.internal.ads.zzibh
    /* JADX INFO: renamed from: zzaE */
    public /* bridge */ /* synthetic */ zzibh zzbd(zzicd zzicdVar, zzicn zzicnVar) throws IOException {
        zzbr(zzicdVar, zzicnVar);
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzibh
    /* JADX INFO: renamed from: zzaI */
    public /* bridge */ /* synthetic */ zzibh zzaZ(byte[] bArr, int i, int i2) throws zzids {
        zzbq(bArr, i, i2);
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzibh
    /* JADX INFO: renamed from: zzaK */
    public /* bridge */ /* synthetic */ zzibh zzaX(byte[] bArr, int i, int i2, zzicn zzicnVar) throws zzids {
        zzbp(bArr, i, i2, zzicnVar);
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzibh
    protected /* bridge */ /* synthetic */ zzibh zzaQ(zzibi zzibiVar) {
        zzbn((zzidd) zzibiVar);
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzibh
    public /* bridge */ /* synthetic */ zzien zzaX(byte[] bArr, int i, int i2, zzicn zzicnVar) throws zzids {
        zzbp(bArr, i, i2, zzicnVar);
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzibh
    public /* bridge */ /* synthetic */ zzien zzaZ(byte[] bArr, int i, int i2) throws zzids {
        zzbq(bArr, i, i2);
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzibh
    public /* bridge */ /* synthetic */ zzien zzbd(zzicd zzicdVar, zzicn zzicnVar) throws IOException {
        zzbr(zzicdVar, zzicnVar);
        return this;
    }

    protected final void zzbg() {
        if (this.zza.zzaX()) {
            return;
        }
        zzbh();
    }

    protected void zzbh() {
        MessageType messagetype = (MessageType) zza();
        zzb(messagetype, this.zza);
        this.zza = messagetype;
    }

    @Override // com.google.android.gms.internal.ads.zziep
    public final boolean zzbi() {
        return zzidd.zzg(this.zza, false);
    }

    public final BuilderType zzbj() {
        if (this.zzb.zzaX()) {
            throw new IllegalArgumentException("Default instance must be immutable.");
        }
        this.zza = (MessageType) zza();
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzibh
    /* JADX INFO: renamed from: zzbk, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public BuilderType zzbf() {
        BuilderType buildertype = (BuilderType) zzbw().zzcY();
        buildertype.zza = (MessageType) zzbt();
        return buildertype;
    }

    @Override // com.google.android.gms.internal.ads.zzien
    /* JADX INFO: renamed from: zzbl, reason: merged with bridge method [inline-methods] */
    public MessageType zzbt() {
        if (!this.zza.zzaX()) {
            return this.zza;
        }
        this.zza.zzbm();
        return this.zza;
    }

    /* JADX INFO: renamed from: zzbm, reason: merged with bridge method [inline-methods] */
    public final MessageType zzbu() {
        MessageType messagetype = (MessageType) zzbt();
        if (messagetype.zzbi()) {
            return messagetype;
        }
        throw zzaR(messagetype);
    }

    protected BuilderType zzbn(MessageType messagetype) {
        zzbo(messagetype);
        return this;
    }

    public BuilderType zzbo(MessageType messagetype) {
        if (zzbw().equals(messagetype)) {
            return this;
        }
        zzbg();
        zzb(this.zza, messagetype);
        return this;
    }

    public BuilderType zzbp(byte[] bArr, int i, int i2, zzicn zzicnVar) throws zzids {
        zzbg();
        try {
            zziey.zza().zzb(this.zza.getClass()).zzj(this.zza, bArr, i, i + i2, new zzibn(zzicnVar));
            return this;
        } catch (zzids e) {
            throw e;
        } catch (IOException e2) {
            throw new RuntimeException("Reading from byte array should not throw IOException.", e2);
        } catch (IndexOutOfBoundsException unused) {
            throw new zzids("While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length.");
        }
    }

    public BuilderType zzbq(byte[] bArr, int i, int i2) throws zzids {
        int i3 = zzicn.zzb;
        int i4 = zzibm.zza;
        zzbp(bArr, i, i2, zzicn.zza);
        return this;
    }

    public BuilderType zzbr(zzicd zzicdVar, zzicn zzicnVar) throws IOException {
        zzbg();
        try {
            zziey.zza().zzb(this.zza.getClass()).zzg(this.zza, zzice.zza(zzicdVar), zzicnVar);
            return this;
        } catch (RuntimeException e) {
            if (e.getCause() instanceof IOException) {
                throw ((IOException) e.getCause());
            }
            throw e;
        }
    }

    @Override // com.google.android.gms.internal.ads.zziep
    /* JADX INFO: renamed from: zzbs, reason: merged with bridge method [inline-methods] */
    public MessageType zzbw() {
        return this.zzb;
    }

    public /* bridge */ /* synthetic */ zzien zzbv() {
        zzbj();
        return this;
    }
}
