package com.google.android.gms.internal.ads;

import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgas extends SuspendLambda implements Function2 {
    /* synthetic */ Object zza;
    final /* synthetic */ zzfzu zzb;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzgas(zzfzu zzfzuVar, Continuation continuation) {
        super(2, continuation);
        this.zzb = zzfzuVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        zzgas zzgasVar = new zzgas(this.zzb, continuation);
        zzgasVar.zza = obj;
        return zzgasVar;
    }

    @Override // kotlin.jvm.functions.Function2
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        return ((zzgas) create((zzfzy) obj, (Continuation) obj2)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        ResultKt.throwOnFailure(obj);
        zzgaa zzgaaVarZza = zzfzz.zza((zzfzw) ((zzfzy) this.zza).zzcc());
        zzigj zzigjVarZzb = zzgaaVarZza.zzb();
        zzfzu zzfzuVar = this.zzb;
        String strZza = zzfzuVar.zza();
        Intrinsics.checkNotNullExpressionValue(strZza, "getGwsQueryId(...)");
        zzgaaVarZza.zzc(zzigjVarZzb, strZza, zzfzuVar);
        return zzgaaVarZza.zza();
    }
}
