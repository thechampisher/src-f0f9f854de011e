package com.gunes.tv;

import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: VodCategoryAdapter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$9", f = "VodCategoryAdapter.kt", i = {1}, l = {281, 282}, m = "invokeSuspend", n = {FirebaseAnalytics.Param.ITEMS}, s = {"L$0"}, v = 1)
final class VodCategoryAdapter$VodCategoryViewHolder$bind$9 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ String $newKey;
    final /* synthetic */ VodCategory $vodCategory;
    Object L$0;
    int label;
    final /* synthetic */ VodCategoryAdapter this$0;
    final /* synthetic */ VodCategoryAdapter.VodCategoryViewHolder this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodCategoryAdapter$VodCategoryViewHolder$bind$9(VodCategoryAdapter vodCategoryAdapter, VodCategory vodCategory, VodCategoryAdapter.VodCategoryViewHolder vodCategoryViewHolder, String str, Continuation<? super VodCategoryAdapter$VodCategoryViewHolder$bind$9> continuation) {
        super(2, continuation);
        this.this$0 = vodCategoryAdapter;
        this.$vodCategory = vodCategory;
        this.this$1 = vodCategoryViewHolder;
        this.$newKey = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodCategoryAdapter$VodCategoryViewHolder$bind$9(this.this$0, this.$vodCategory, this.this$1, this.$newKey, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((VodCategoryAdapter$VodCategoryViewHolder$bind$9) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x0062, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$9.AnonymousClass1(r10.this$1, r10.$vodCategory, r6, r10.this$0, r10.$newKey, null), r10) == r0) goto L15;
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r11) {
        /*
            r10 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r10.label
            r2 = 2
            r3 = 1
            if (r1 == 0) goto L22
            if (r1 == r3) goto L1e
            if (r1 != r2) goto L16
            java.lang.Object r0 = r10.L$0
            java.util.List r0 = (java.util.List) r0
            kotlin.ResultKt.throwOnFailure(r11)
            goto L65
        L16:
            java.lang.IllegalStateException r11 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r11.<init>(r0)
            throw r11
        L1e:
            kotlin.ResultKt.throwOnFailure(r11)
            goto L3a
        L22:
            kotlin.ResultKt.throwOnFailure(r11)
            com.gunes.tv.VodCategoryAdapter r11 = r10.this$0
            kotlin.jvm.functions.Function2 r11 = com.gunes.tv.VodCategoryAdapter.access$getOnLoadItems$p(r11)
            com.gunes.tv.VodCategory r1 = r10.$vodCategory
            java.lang.String r1 = r1.getName()
            r10.label = r3
            java.lang.Object r11 = r11.invoke(r1, r10)
            if (r11 != r0) goto L3a
            goto L64
        L3a:
            r6 = r11
            java.util.List r6 = (java.util.List) r6
            kotlinx.coroutines.MainCoroutineDispatcher r11 = kotlinx.coroutines.Dispatchers.getMain()
            kotlin.coroutines.CoroutineContext r11 = (kotlin.coroutines.CoroutineContext) r11
            com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$9$1 r3 = new com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$9$1
            com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder r4 = r10.this$1
            com.gunes.tv.VodCategory r5 = r10.$vodCategory
            com.gunes.tv.VodCategoryAdapter r7 = r10.this$0
            java.lang.String r8 = r10.$newKey
            r9 = 0
            r3.<init>(r4, r5, r6, r7, r8, r9)
            kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
            r1 = r10
            kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
            java.lang.Object r4 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r6)
            r10.L$0 = r4
            r10.label = r2
            java.lang.Object r11 = kotlinx.coroutines.BuildersKt.withContext(r11, r3, r1)
            if (r11 != r0) goto L65
        L64:
            return r0
        L65:
            kotlin.Unit r11 = kotlin.Unit.INSTANCE
            return r11
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$9.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$9$1, reason: invalid class name */
    /* JADX INFO: compiled from: VodCategoryAdapter.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$9$1", f = "VodCategoryAdapter.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ List<VodListSummary> $items;
        final /* synthetic */ String $newKey;
        final /* synthetic */ VodCategory $vodCategory;
        int label;
        final /* synthetic */ VodCategoryAdapter.VodCategoryViewHolder this$0;
        final /* synthetic */ VodCategoryAdapter this$1;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(VodCategoryAdapter.VodCategoryViewHolder vodCategoryViewHolder, VodCategory vodCategory, List<VodListSummary> list, VodCategoryAdapter vodCategoryAdapter, String str, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.this$0 = vodCategoryViewHolder;
            this.$vodCategory = vodCategory;
            this.$items = list;
            this.this$1 = vodCategoryAdapter;
            this.$newKey = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.this$0, this.$vodCategory, this.$items, this.this$1, this.$newKey, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                if (Intrinsics.areEqual(this.this$0.lastBoundCategoryName, this.$vodCategory.getName()) && !this.$items.isEmpty()) {
                    VodAdapter vodAdapter = this.this$0.innerVodAdapter;
                    if (vodAdapter != null) {
                        vodAdapter.updateProgressMap(this.this$1.getProgressMap());
                    }
                    VodAdapter vodAdapter2 = this.this$0.innerVodAdapter;
                    if (vodAdapter2 != null) {
                        List<VodListSummary> list = this.$items;
                        final VodCategoryAdapter.VodCategoryViewHolder vodCategoryViewHolder = this.this$0;
                        final String str = this.$newKey;
                        vodAdapter2.updateItems(list, new Function0() { // from class: com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$9$1$$ExternalSyntheticLambda0
                            @Override // kotlin.jvm.functions.Function0
                            public final Object invoke() {
                                return VodCategoryAdapter$VodCategoryViewHolder$bind$9.AnonymousClass1.invokeSuspend$lambda$0(vodCategoryViewHolder, str);
                            }
                        });
                    }
                    this.this$0.isLoaded = true;
                    this.this$1.onDataLoaded.invoke(this.$vodCategory.getCacheKey(), this.$items);
                }
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$0(VodCategoryAdapter.VodCategoryViewHolder vodCategoryViewHolder, String str) {
            vodCategoryViewHolder.restoreScrollState(str);
            return Unit.INSTANCE;
        }
    }
}
