package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: VodListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VodCategory;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodListFragment$refreshDisplayedVodContent$1$vodCategories$1", f = "VodListFragment.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {1021}, m = "invokeSuspend", n = {"$this$map$iv", "$this$mapTo$iv$iv", "destination$iv$iv", "item$iv$iv", "categoryName", "cacheKey", "$i$f$map", "$i$f$mapTo", "$i$a$-map-VodListFragment$refreshDisplayedVodContent$1$vodCategories$1$1"}, s = {"L$0", "L$2", "L$3", "L$5", "L$6", "L$7", "I$0", "I$1", "I$2"}, v = 1)
final class VodListFragment$refreshDisplayedVodContent$1$vodCategories$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends VodCategory>>, Object> {
    final /* synthetic */ List<String> $sortedCategoryNames;
    int I$0;
    int I$1;
    int I$2;
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    Object L$8;
    int label;
    final /* synthetic */ VodListFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodListFragment$refreshDisplayedVodContent$1$vodCategories$1(List<String> list, VodListFragment vodListFragment, Continuation<? super VodListFragment$refreshDisplayedVodContent$1$vodCategories$1> continuation) {
        super(2, continuation);
        this.$sortedCategoryNames = list;
        this.this$0 = vodListFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodListFragment$refreshDisplayedVodContent$1$vodCategories$1(this.$sortedCategoryNames, this.this$0, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends VodCategory>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<VodCategory>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<VodCategory>> continuation) {
        return ((VodListFragment$refreshDisplayedVodContent$1$vodCategories$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x006d  */
    /* JADX WARN: Code duplicated, block: B:13:0x00a6 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:14:0x00a7  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:14:0x00a7 -> B:15:0x00ae). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r17) {
        /*
            Method dump skipped, instruction units count: 205
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodListFragment$refreshDisplayedVodContent$1$vodCategories$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
