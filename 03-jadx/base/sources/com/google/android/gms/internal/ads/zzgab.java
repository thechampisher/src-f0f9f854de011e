package com.google.android.gms.internal.ads;

import androidx.datastore.core.Serializer;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgab implements Serializer {
    public static final zzgab zza = new zzgab();
    private static final zzfzy zzb;

    static {
        zzfzy zzfzyVarZzd = zzfzy.zzd();
        Intrinsics.checkNotNullExpressionValue(zzfzyVarZzd, "getDefaultInstance(...)");
        zzb = zzfzyVarZzd;
    }

    private zzgab() {
    }

    @Override // androidx.datastore.core.Serializer
    public final /* synthetic */ Object getDefaultValue() {
        return zzb;
    }

    @Override // androidx.datastore.core.Serializer
    public final Object readFrom(InputStream inputStream, Continuation continuation) {
        try {
            zzfzy zzfzyVarZzc = zzfzy.zzc(inputStream);
            Intrinsics.checkNotNull(zzfzyVarZzc);
            return zzfzyVarZzc;
        } catch (Exception unused) {
            return zzb;
        }
    }

    @Override // androidx.datastore.core.Serializer
    public final /* synthetic */ Object writeTo(Object obj, OutputStream outputStream, Continuation continuation) throws IOException {
        ((zzfzy) obj).zzaO(outputStream);
        return Unit.INSTANCE;
    }
}
