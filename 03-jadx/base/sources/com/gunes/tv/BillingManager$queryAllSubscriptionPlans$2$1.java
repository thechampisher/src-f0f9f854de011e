package com.gunes.tv;

import android.util.Log;
import com.android.billingclient.api.BillingResult;
import com.android.billingclient.api.ProductDetails;
import com.android.billingclient.api.QueryProductDetailsResult;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: BillingManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.BillingManager$queryAllSubscriptionPlans$2$1", f = "BillingManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class BillingManager$queryAllSubscriptionPlans$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ BillingResult $billingResult;
    final /* synthetic */ Function1<BillingManager.SubscriptionPlansInfo, Unit> $onResult;
    final /* synthetic */ QueryProductDetailsResult $productDetailsResult;
    int label;
    final /* synthetic */ BillingManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    BillingManager$queryAllSubscriptionPlans$2$1(QueryProductDetailsResult queryProductDetailsResult, BillingResult billingResult, BillingManager billingManager, Function1<? super BillingManager.SubscriptionPlansInfo, Unit> function1, Continuation<? super BillingManager$queryAllSubscriptionPlans$2$1> continuation) {
        super(2, continuation);
        this.$productDetailsResult = queryProductDetailsResult;
        this.$billingResult = billingResult;
        this.this$0 = billingManager;
        this.$onResult = function1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new BillingManager$queryAllSubscriptionPlans$2$1(this.$productDetailsResult, this.$billingResult, this.this$0, this.$onResult, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((BillingManager$queryAllSubscriptionPlans$2$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        List<ProductDetails> productDetailsList = this.$productDetailsResult.getProductDetailsList();
        Intrinsics.checkNotNullExpressionValue(productDetailsList, "getProductDetailsList(...)");
        if (this.$billingResult.getResponseCode() != 0 || productDetailsList.isEmpty()) {
            Log.w(BillingManager.TAG, "Urun detaylari alinamadi: " + this.$billingResult.getDebugMessage());
            this.$onResult.invoke(this.this$0.buildPlansInfoFromCache());
        } else {
            BillingManager billingManager = this.this$0;
            for (ProductDetails productDetails : productDetailsList) {
                billingManager.cachedProductDetailsMap.put(productDetails.getProductId(), productDetails);
            }
            this.this$0.hasQueriedAllPlans = true;
            this.$onResult.invoke(this.this$0.buildPlansInfoFromCache());
        }
        return Unit.INSTANCE;
    }
}
