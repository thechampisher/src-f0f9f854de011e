package com.gunes.tv;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.util.Log;
import com.android.billingclient.api.AcknowledgePurchaseParams;
import com.android.billingclient.api.AcknowledgePurchaseResponseListener;
import com.android.billingclient.api.BillingClient;
import com.android.billingclient.api.BillingClientStateListener;
import com.android.billingclient.api.BillingFlowParams;
import com.android.billingclient.api.BillingResult;
import com.android.billingclient.api.PendingPurchasesParams;
import com.android.billingclient.api.ProductDetails;
import com.android.billingclient.api.ProductDetailsResponseListener;
import com.android.billingclient.api.Purchase;
import com.android.billingclient.api.PurchasesResponseListener;
import com.android.billingclient.api.PurchasesUpdatedListener;
import com.android.billingclient.api.QueryProductDetailsParams;
import com.android.billingclient.api.QueryProductDetailsResult;
import com.android.billingclient.api.QueryPurchasesParams;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: BillingManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000x\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\u000e\b\u0007\u0018\u0000 62\u00020\u0001:\u0003456B\u0011\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0018\u0010\u0015\u001a\u00020\u00142\u0010\b\u0002\u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u0017J\u001e\u0010\u0018\u001a\u00020\u00142\u0016\b\u0002\u0010\u0019\u001a\u0010\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u001aJ$\u0010\u001b\u001a\u00020\u00142\b\b\u0002\u0010\u001c\u001a\u00020\u00112\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u001d\u0012\u0004\u0012\u00020\u00140\u001aJ.\u0010\u001e\u001a\u00020\u00142\b\b\u0002\u0010\u001f\u001a\u00020 2\u001c\u0010\u0019\u001a\u0018\u0012\u0006\u0012\u0004\u0018\u00010\u000f\u0012\u0006\u0012\u0004\u0018\u00010\u000e\u0012\u0004\u0012\u00020\u00140\u0013J4\u0010!\u001a\u00020\u00142\u0006\u0010\"\u001a\u00020#2\b\b\u0002\u0010\u001f\u001a\u00020 2\u001a\u0010\u0019\u001a\u0016\u0012\u0004\u0012\u00020\u0011\u0012\u0006\u0012\u0004\u0018\u00010\u000e\u0012\u0004\u0012\u00020\u00140\u0013J \u0010$\u001a\u00020\u00142\u0006\u0010%\u001a\u00020&2\u000e\u0010'\u001a\n\u0012\u0004\u0012\u00020)\u0018\u00010(H\u0016J\u0010\u0010*\u001a\u00020\u00142\u0006\u0010+\u001a\u00020)H\u0002J\u0010\u0010,\u001a\u00020\u00142\u0006\u0010-\u001a\u00020\u0011H\u0002J\u0018\u0010.\u001a\u00020\u00142\u0006\u0010/\u001a\u00020\u00112\u0006\u00100\u001a\u00020\u000eH\u0002J\b\u00101\u001a\u00020\u001dH\u0002J\u0014\u00102\u001a\u0004\u0018\u00010\u000e2\b\u00103\u001a\u0004\u0018\u00010\u000fH\u0002R\u0016\u0010\u0006\u001a\n \u0007*\u0004\u0018\u00010\u00030\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R$\u0010\u0012\u001a\u0018\u0012\u0004\u0012\u00020\u0011\u0012\u0006\u0012\u0004\u0018\u00010\u000e\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000¨\u00067"}, d2 = {"Lcom/gunes/tv/BillingManager;", "Lcom/android/billingclient/api/PurchasesUpdatedListener;", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "appContext", "kotlin.jvm.PlatformType", "scope", "Lkotlinx/coroutines/CoroutineScope;", "billingClient", "Lcom/android/billingclient/api/BillingClient;", "cachedProductDetailsMap", "", "", "Lcom/android/billingclient/api/ProductDetails;", "hasQueriedAllPlans", "", "onPurchaseResultListener", "Lkotlin/Function2;", "", "startConnection", "onConnected", "Lkotlin/Function0;", "checkSubscriptionStatus", "onResult", "Lkotlin/Function1;", "queryAllSubscriptionPlans", "forceRefresh", "Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;", "querySubscriptionProductDetails", "plan", "Lcom/gunes/tv/BillingManager$SubscriptionPlan;", "launchSubscriptionFlow", "activity", "Landroid/app/Activity;", "onPurchasesUpdated", "billingResult", "Lcom/android/billingclient/api/BillingResult;", "purchases", "", "Lcom/android/billingclient/api/Purchase;", "acknowledgePurchase", FirebaseAnalytics.Event.PURCHASE, "saveSubscriptionStatus", "isSubscribed", "notifyPurchaseResult", FirebaseAnalytics.Param.SUCCESS, "message", "buildPlansInfoFromCache", "getFormattedPrice", "productDetails", "SubscriptionPlan", "SubscriptionPlansInfo", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class BillingManager implements PurchasesUpdatedListener {
    private static volatile BillingManager INSTANCE = null;
    private static final String KEY_IS_SUBSCRIBED = "is_subscribed_remove_ads";
    private static final String KEY_LAST_CHECK_TIME = "subscription_last_check_time";
    private static final String PREFS_NAME = "ad_preferences";
    public static final String TAG = "BillingManager";
    private final Context appContext;
    private BillingClient billingClient;
    private final Map<String, ProductDetails> cachedProductDetailsMap;
    private boolean hasQueriedAllPlans;
    private Function2<? super Boolean, ? super String, Unit> onPurchaseResultListener;
    private final CoroutineScope scope;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    public static final String PRODUCT_ID_REMOVE_ADS_MONTHLY = "sub_remove_ads_monthly";
    public static final String PRODUCT_ID_REMOVE_ADS_YEARLY = "sub_remove_ads_yearly";
    private static final Set<String> ALL_SUBSCRIPTION_PRODUCT_IDS = SetsKt.setOf((Object[]) new String[]{PRODUCT_ID_REMOVE_ADS_MONTHLY, PRODUCT_ID_REMOVE_ADS_YEARLY});

    /* JADX INFO: compiled from: BillingManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[SubscriptionPlan.values().length];
            try {
                iArr[SubscriptionPlan.MONTHLY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[SubscriptionPlan.YEARLY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public /* synthetic */ BillingManager(Context context, DefaultConstructorMarker defaultConstructorMarker) {
        this(context);
    }

    private BillingManager(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.appContext = applicationContext;
        this.scope = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO());
        BillingClient billingClientBuild = BillingClient.newBuilder(applicationContext).setListener(this).enablePendingPurchases(PendingPurchasesParams.newBuilder().enableOneTimeProducts().enablePrepaidPlans().build()).build();
        Intrinsics.checkNotNullExpressionValue(billingClientBuild, "build(...)");
        this.billingClient = billingClientBuild;
        this.cachedProductDetailsMap = new LinkedHashMap();
    }

    /* JADX INFO: compiled from: BillingManager.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007j\u0002\b\bj\u0002\b\t¨\u0006\n"}, d2 = {"Lcom/gunes/tv/BillingManager$SubscriptionPlan;", "", "productId", "", "<init>", "(Ljava/lang/String;ILjava/lang/String;)V", "getProductId", "()Ljava/lang/String;", "MONTHLY", "YEARLY", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum SubscriptionPlan {
        MONTHLY(BillingManager.PRODUCT_ID_REMOVE_ADS_MONTHLY),
        YEARLY(BillingManager.PRODUCT_ID_REMOVE_ADS_YEARLY);

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
        private final String productId;

        public static EnumEntries<SubscriptionPlan> getEntries() {
            return $ENTRIES;
        }

        SubscriptionPlan(String str) {
            this.productId = str;
        }

        public final String getProductId() {
            return this.productId;
        }
    }

    /* JADX INFO: compiled from: BillingManager.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B/\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\b\u0010\tJ\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0005HÆ\u0003J9\u0010\u0014\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0005HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000bR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\r¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/BillingManager$SubscriptionPlansInfo;", "", "monthlyDetails", "Lcom/android/billingclient/api/ProductDetails;", "monthlyFormattedPrice", "", "yearlyDetails", "yearlyFormattedPrice", "<init>", "(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)V", "getMonthlyDetails", "()Lcom/android/billingclient/api/ProductDetails;", "getMonthlyFormattedPrice", "()Ljava/lang/String;", "getYearlyDetails", "getYearlyFormattedPrice", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class SubscriptionPlansInfo {
        public static final int $stable = 8;
        private final ProductDetails monthlyDetails;
        private final String monthlyFormattedPrice;
        private final ProductDetails yearlyDetails;
        private final String yearlyFormattedPrice;

        public static /* synthetic */ SubscriptionPlansInfo copy$default(SubscriptionPlansInfo subscriptionPlansInfo, ProductDetails productDetails, String str, ProductDetails productDetails2, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                productDetails = subscriptionPlansInfo.monthlyDetails;
            }
            if ((i & 2) != 0) {
                str = subscriptionPlansInfo.monthlyFormattedPrice;
            }
            if ((i & 4) != 0) {
                productDetails2 = subscriptionPlansInfo.yearlyDetails;
            }
            if ((i & 8) != 0) {
                str2 = subscriptionPlansInfo.yearlyFormattedPrice;
            }
            return subscriptionPlansInfo.copy(productDetails, str, productDetails2, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final ProductDetails getMonthlyDetails() {
            return this.monthlyDetails;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getMonthlyFormattedPrice() {
            return this.monthlyFormattedPrice;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final ProductDetails getYearlyDetails() {
            return this.yearlyDetails;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getYearlyFormattedPrice() {
            return this.yearlyFormattedPrice;
        }

        public final SubscriptionPlansInfo copy(ProductDetails monthlyDetails, String monthlyFormattedPrice, ProductDetails yearlyDetails, String yearlyFormattedPrice) {
            return new SubscriptionPlansInfo(monthlyDetails, monthlyFormattedPrice, yearlyDetails, yearlyFormattedPrice);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SubscriptionPlansInfo)) {
                return false;
            }
            SubscriptionPlansInfo subscriptionPlansInfo = (SubscriptionPlansInfo) other;
            return Intrinsics.areEqual(this.monthlyDetails, subscriptionPlansInfo.monthlyDetails) && Intrinsics.areEqual(this.monthlyFormattedPrice, subscriptionPlansInfo.monthlyFormattedPrice) && Intrinsics.areEqual(this.yearlyDetails, subscriptionPlansInfo.yearlyDetails) && Intrinsics.areEqual(this.yearlyFormattedPrice, subscriptionPlansInfo.yearlyFormattedPrice);
        }

        public int hashCode() {
            ProductDetails productDetails = this.monthlyDetails;
            int iHashCode = (productDetails == null ? 0 : productDetails.hashCode()) * 31;
            String str = this.monthlyFormattedPrice;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            ProductDetails productDetails2 = this.yearlyDetails;
            int iHashCode3 = (iHashCode2 + (productDetails2 == null ? 0 : productDetails2.hashCode())) * 31;
            String str2 = this.yearlyFormattedPrice;
            return iHashCode3 + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "SubscriptionPlansInfo(monthlyDetails=" + this.monthlyDetails + ", monthlyFormattedPrice=" + this.monthlyFormattedPrice + ", yearlyDetails=" + this.yearlyDetails + ", yearlyFormattedPrice=" + this.yearlyFormattedPrice + ")";
        }

        public SubscriptionPlansInfo(ProductDetails productDetails, String str, ProductDetails productDetails2, String str2) {
            this.monthlyDetails = productDetails;
            this.monthlyFormattedPrice = str;
            this.yearlyDetails = productDetails2;
            this.yearlyFormattedPrice = str2;
        }

        public final ProductDetails getMonthlyDetails() {
            return this.monthlyDetails;
        }

        public final String getMonthlyFormattedPrice() {
            return this.monthlyFormattedPrice;
        }

        public final ProductDetails getYearlyDetails() {
            return this.yearlyDetails;
        }

        public final String getYearlyFormattedPrice() {
            return this.yearlyFormattedPrice;
        }
    }

    /* JADX INFO: compiled from: BillingManager.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\"\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u0013J\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u0013J\u000e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0012\u001a\u00020\u0013R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u0017\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00050\t¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u000e\u0010\f\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/BillingManager$Companion;", "", "<init>", "()V", "TAG", "", "PRODUCT_ID_REMOVE_ADS_MONTHLY", "PRODUCT_ID_REMOVE_ADS_YEARLY", "ALL_SUBSCRIPTION_PRODUCT_IDS", "", "getALL_SUBSCRIPTION_PRODUCT_IDS", "()Ljava/util/Set;", "PREFS_NAME", "KEY_IS_SUBSCRIBED", "KEY_LAST_CHECK_TIME", "INSTANCE", "Lcom/gunes/tv/BillingManager;", "getInstance", "context", "Landroid/content/Context;", "isSubscribed", "", "openGooglePlaySubscriptions", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final Set<String> getALL_SUBSCRIPTION_PRODUCT_IDS() {
            return BillingManager.ALL_SUBSCRIPTION_PRODUCT_IDS;
        }

        public final BillingManager getInstance(Context context) {
            BillingManager billingManager;
            Intrinsics.checkNotNullParameter(context, "context");
            BillingManager billingManager2 = BillingManager.INSTANCE;
            if (billingManager2 != null) {
                return billingManager2;
            }
            synchronized (this) {
                billingManager = BillingManager.INSTANCE;
                if (billingManager == null) {
                    Context applicationContext = context.getApplicationContext();
                    Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                    billingManager = new BillingManager(applicationContext, null);
                    Companion companion = BillingManager.INSTANCE;
                    BillingManager.INSTANCE = billingManager;
                }
            }
            return billingManager;
        }

        public final boolean isSubscribed(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            return context.getSharedPreferences(BillingManager.PREFS_NAME, 0).getBoolean(BillingManager.KEY_IS_SUBSCRIBED, false);
        }

        public final void openGooglePlaySubscriptions(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            PackageManager packageManager = context.getPackageManager();
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("https://play.google.com/store/account/subscriptions?package=" + context.getPackageName()));
            if (intent.resolveActivity(packageManager) != null) {
                context.startActivity(intent);
            } else {
                context.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://play.google.com/store/account/subscriptions")));
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void startConnection$default(BillingManager billingManager, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            function0 = null;
        }
        billingManager.startConnection(function0);
    }

    public final void startConnection(final Function0<Unit> onConnected) {
        if (!this.billingClient.isReady()) {
            this.billingClient.startConnection(new BillingClientStateListener() { // from class: com.gunes.tv.BillingManager.startConnection.1
                @Override // com.android.billingclient.api.BillingClientStateListener
                public void onBillingSetupFinished(BillingResult billingResult) {
                    Intrinsics.checkNotNullParameter(billingResult, "billingResult");
                    if (billingResult.getResponseCode() == 0) {
                        Log.d(BillingManager.TAG, "Billing Service baglantisi basarili.");
                        Function0<Unit> function0 = onConnected;
                        if (function0 != null) {
                            function0.invoke();
                        }
                        BillingManager.checkSubscriptionStatus$default(this, null, 1, null);
                        return;
                    }
                    Log.w(BillingManager.TAG, "Billing Service baglantisi basarisiz: " + billingResult.getDebugMessage() + " (" + billingResult.getResponseCode() + ")");
                }

                @Override // com.android.billingclient.api.BillingClientStateListener
                public void onBillingServiceDisconnected() {
                    Log.w(BillingManager.TAG, "Billing Service baglantisi kesildi, tekrar deneniyor...");
                }
            });
        } else if (onConnected != null) {
            onConnected.invoke();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void checkSubscriptionStatus$default(BillingManager billingManager, Function1 function1, int i, Object obj) {
        if ((i & 1) != 0) {
            function1 = null;
        }
        billingManager.checkSubscriptionStatus(function1);
    }

    public final void checkSubscriptionStatus(final Function1<? super Boolean, Unit> onResult) {
        if (!this.billingClient.isReady()) {
            startConnection(new Function0() { // from class: com.gunes.tv.BillingManager$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return BillingManager.checkSubscriptionStatus$lambda$0(this.f$0, onResult);
                }
            });
            return;
        }
        QueryPurchasesParams queryPurchasesParamsBuild = QueryPurchasesParams.newBuilder().setProductType("subs").build();
        Intrinsics.checkNotNullExpressionValue(queryPurchasesParamsBuild, "build(...)");
        this.billingClient.queryPurchasesAsync(queryPurchasesParamsBuild, new PurchasesResponseListener() { // from class: com.gunes.tv.BillingManager$$ExternalSyntheticLambda3
            @Override // com.android.billingclient.api.PurchasesResponseListener
            public final void onQueryPurchasesResponse(BillingResult billingResult, List list) {
                BillingManager.checkSubscriptionStatus$lambda$1(this.f$0, onResult, billingResult, list);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit checkSubscriptionStatus$lambda$0(BillingManager billingManager, Function1 function1) {
        billingManager.checkSubscriptionStatus(function1);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void checkSubscriptionStatus$lambda$1(BillingManager billingManager, Function1 function1, BillingResult billingResult, List purchases) {
        Intrinsics.checkNotNullParameter(billingResult, "billingResult");
        Intrinsics.checkNotNullParameter(purchases, "purchases");
        if (billingResult.getResponseCode() == 0) {
            Ref.BooleanRef booleanRef = new Ref.BooleanRef();
            Iterator it = purchases.iterator();
            while (it.hasNext()) {
                Purchase purchase = (Purchase) it.next();
                List<String> products = purchase.getProducts();
                Intrinsics.checkNotNullExpressionValue(products, "getProducts(...)");
                List<String> list = products;
                if (!(list instanceof Collection) || !list.isEmpty()) {
                    Iterator<T> it2 = list.iterator();
                    while (it2.hasNext()) {
                        if (ALL_SUBSCRIPTION_PRODUCT_IDS.contains((String) it2.next())) {
                            if (purchase.getPurchaseState() != 1) {
                                break;
                            }
                            booleanRef.element = true;
                            if (!purchase.isAcknowledged()) {
                                Intrinsics.checkNotNull(purchase);
                                billingManager.acknowledgePurchase(purchase);
                                break;
                            }
                            break;
                        }
                    }
                }
            }
            billingManager.saveSubscriptionStatus(booleanRef.element);
            Log.d(TAG, "Abonelik durumu güncellendi: isSubscribed=" + booleanRef.element);
            BuildersKt__Builders_commonKt.launch$default(billingManager.scope, Dispatchers.getMain(), null, new BillingManager$checkSubscriptionStatus$2$1(function1, booleanRef, null), 2, null);
            return;
        }
        Log.w(TAG, "Abonelik sorgulanamadi: " + billingResult.getDebugMessage());
        Companion companion = INSTANCE;
        Context appContext = billingManager.appContext;
        Intrinsics.checkNotNullExpressionValue(appContext, "appContext");
        BuildersKt__Builders_commonKt.launch$default(billingManager.scope, Dispatchers.getMain(), null, new BillingManager$checkSubscriptionStatus$2$2(function1, companion.isSubscribed(appContext), null), 2, null);
    }

    public static /* synthetic */ void queryAllSubscriptionPlans$default(BillingManager billingManager, boolean z, Function1 function1, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        billingManager.queryAllSubscriptionPlans(z, function1);
    }

    public final void queryAllSubscriptionPlans(final boolean forceRefresh, final Function1<? super SubscriptionPlansInfo, Unit> onResult) {
        Intrinsics.checkNotNullParameter(onResult, "onResult");
        if (!forceRefresh && this.hasQueriedAllPlans && !this.cachedProductDetailsMap.isEmpty()) {
            onResult.invoke(buildPlansInfoFromCache());
        } else {
            if (!this.billingClient.isReady()) {
                startConnection(new Function0() { // from class: com.gunes.tv.BillingManager$$ExternalSyntheticLambda6
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return BillingManager.queryAllSubscriptionPlans$lambda$0(this.f$0, forceRefresh, onResult);
                    }
                });
                return;
            }
            QueryProductDetailsParams queryProductDetailsParamsBuild = QueryProductDetailsParams.newBuilder().setProductList(CollectionsKt.listOf((Object[]) new QueryProductDetailsParams.Product[]{QueryProductDetailsParams.Product.newBuilder().setProductId(PRODUCT_ID_REMOVE_ADS_MONTHLY).setProductType("subs").build(), QueryProductDetailsParams.Product.newBuilder().setProductId(PRODUCT_ID_REMOVE_ADS_YEARLY).setProductType("subs").build()})).build();
            Intrinsics.checkNotNullExpressionValue(queryProductDetailsParamsBuild, "build(...)");
            this.billingClient.queryProductDetailsAsync(queryProductDetailsParamsBuild, new ProductDetailsResponseListener() { // from class: com.gunes.tv.BillingManager$$ExternalSyntheticLambda7
                @Override // com.android.billingclient.api.ProductDetailsResponseListener
                public final void onProductDetailsResponse(BillingResult billingResult, QueryProductDetailsResult queryProductDetailsResult) {
                    BillingManager.queryAllSubscriptionPlans$lambda$1(this.f$0, onResult, billingResult, queryProductDetailsResult);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit queryAllSubscriptionPlans$lambda$0(BillingManager billingManager, boolean z, Function1 function1) {
        billingManager.queryAllSubscriptionPlans(z, function1);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void queryAllSubscriptionPlans$lambda$1(BillingManager billingManager, Function1 function1, BillingResult billingResult, QueryProductDetailsResult productDetailsResult) {
        Intrinsics.checkNotNullParameter(billingResult, "billingResult");
        Intrinsics.checkNotNullParameter(productDetailsResult, "productDetailsResult");
        BuildersKt__Builders_commonKt.launch$default(billingManager.scope, Dispatchers.getMain(), null, new BillingManager$queryAllSubscriptionPlans$2$1(productDetailsResult, billingResult, billingManager, function1, null), 2, null);
    }

    public static /* synthetic */ void querySubscriptionProductDetails$default(BillingManager billingManager, SubscriptionPlan subscriptionPlan, Function2 function2, int i, Object obj) {
        if ((i & 1) != 0) {
            subscriptionPlan = SubscriptionPlan.MONTHLY;
        }
        billingManager.querySubscriptionProductDetails(subscriptionPlan, function2);
    }

    public final void querySubscriptionProductDetails(final SubscriptionPlan plan, final Function2<? super ProductDetails, ? super String, Unit> onResult) {
        Intrinsics.checkNotNullParameter(plan, "plan");
        Intrinsics.checkNotNullParameter(onResult, "onResult");
        queryAllSubscriptionPlans$default(this, false, new Function1() { // from class: com.gunes.tv.BillingManager$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return BillingManager.querySubscriptionProductDetails$lambda$0(plan, onResult, (BillingManager.SubscriptionPlansInfo) obj);
            }
        }, 1, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit querySubscriptionProductDetails$lambda$0(SubscriptionPlan subscriptionPlan, Function2 function2, SubscriptionPlansInfo plans) {
        Intrinsics.checkNotNullParameter(plans, "plans");
        int i = WhenMappings.$EnumSwitchMapping$0[subscriptionPlan.ordinal()];
        if (i == 1) {
            function2.invoke(plans.getMonthlyDetails(), plans.getMonthlyFormattedPrice());
        } else {
            if (i != 2) {
                throw new NoWhenBranchMatchedException();
            }
            function2.invoke(plans.getYearlyDetails(), plans.getYearlyFormattedPrice());
        }
        return Unit.INSTANCE;
    }

    public static /* synthetic */ void launchSubscriptionFlow$default(BillingManager billingManager, Activity activity, SubscriptionPlan subscriptionPlan, Function2 function2, int i, Object obj) {
        if ((i & 2) != 0) {
            subscriptionPlan = SubscriptionPlan.MONTHLY;
        }
        billingManager.launchSubscriptionFlow(activity, subscriptionPlan, function2);
    }

    public final void launchSubscriptionFlow(final Activity activity, final SubscriptionPlan plan, final Function2<? super Boolean, ? super String, Unit> onResult) {
        Intrinsics.checkNotNullParameter(activity, "activity");
        Intrinsics.checkNotNullParameter(plan, "plan");
        Intrinsics.checkNotNullParameter(onResult, "onResult");
        this.onPurchaseResultListener = onResult;
        ProductDetails productDetails = this.cachedProductDetailsMap.get(plan.getProductId());
        final Function1 function1 = new Function1() { // from class: com.gunes.tv.BillingManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return BillingManager.launchSubscriptionFlow$lambda$0(onResult, this, activity, (ProductDetails) obj);
            }
        };
        if (productDetails != null) {
            function1.invoke(productDetails);
        } else {
            queryAllSubscriptionPlans(true, new Function1() { // from class: com.gunes.tv.BillingManager$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return BillingManager.launchSubscriptionFlow$lambda$1(plan, function1, (BillingManager.SubscriptionPlansInfo) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit launchSubscriptionFlow$lambda$0(Function2 function2, BillingManager billingManager, Activity activity, ProductDetails productDetails) {
        ProductDetails.SubscriptionOfferDetails subscriptionOfferDetails;
        if (productDetails == null) {
            function2.invoke(false, "Google Play üzerinde abonelik ürünü bulunamadı.");
        } else {
            List<ProductDetails.SubscriptionOfferDetails> subscriptionOfferDetails2 = productDetails.getSubscriptionOfferDetails();
            String offerToken = (subscriptionOfferDetails2 == null || (subscriptionOfferDetails = (ProductDetails.SubscriptionOfferDetails) CollectionsKt.firstOrNull((List) subscriptionOfferDetails2)) == null) ? null : subscriptionOfferDetails.getOfferToken();
            if (offerToken == null) {
                function2.invoke(false, "Google Play abonelik teklifi alınamadı.");
            } else {
                BillingFlowParams billingFlowParamsBuild = BillingFlowParams.newBuilder().setProductDetailsParamsList(CollectionsKt.listOf(BillingFlowParams.ProductDetailsParams.newBuilder().setProductDetails(productDetails).setOfferToken(offerToken).build())).build();
                Intrinsics.checkNotNullExpressionValue(billingFlowParamsBuild, "build(...)");
                BillingResult billingResultLaunchBillingFlow = billingManager.billingClient.launchBillingFlow(activity, billingFlowParamsBuild);
                Intrinsics.checkNotNullExpressionValue(billingResultLaunchBillingFlow, "launchBillingFlow(...)");
                if (billingResultLaunchBillingFlow.getResponseCode() != 0) {
                    function2.invoke(false, "Ödeme akışı başlatılamadı: " + billingResultLaunchBillingFlow.getDebugMessage());
                }
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit launchSubscriptionFlow$lambda$1(SubscriptionPlan subscriptionPlan, Function1 function1, SubscriptionPlansInfo plans) {
        ProductDetails monthlyDetails;
        Intrinsics.checkNotNullParameter(plans, "plans");
        int i = WhenMappings.$EnumSwitchMapping$0[subscriptionPlan.ordinal()];
        if (i == 1) {
            monthlyDetails = plans.getMonthlyDetails();
        } else {
            if (i != 2) {
                throw new NoWhenBranchMatchedException();
            }
            monthlyDetails = plans.getYearlyDetails();
        }
        function1.invoke(monthlyDetails);
        return Unit.INSTANCE;
    }

    @Override // com.android.billingclient.api.PurchasesUpdatedListener
    public void onPurchasesUpdated(BillingResult billingResult, List<Purchase> purchases) {
        Intrinsics.checkNotNullParameter(billingResult, "billingResult");
        if (billingResult.getResponseCode() == 0 && purchases != null) {
            for (Purchase purchase : purchases) {
                List<String> products = purchase.getProducts();
                Intrinsics.checkNotNullExpressionValue(products, "getProducts(...)");
                List<String> list = products;
                if (!(list instanceof Collection) || !list.isEmpty()) {
                    Iterator<T> it = list.iterator();
                    while (it.hasNext()) {
                        if (ALL_SUBSCRIPTION_PRODUCT_IDS.contains((String) it.next())) {
                            if (purchase.getPurchaseState() == 1) {
                                if (!purchase.isAcknowledged()) {
                                    acknowledgePurchase(purchase);
                                    break;
                                } else {
                                    saveSubscriptionStatus(true);
                                    notifyPurchaseResult(true, "Aboneliğiniz başarıyla aktif edildi!");
                                    break;
                                }
                            }
                            break;
                        }
                    }
                }
            }
            return;
        }
        if (billingResult.getResponseCode() == 1) {
            notifyPurchaseResult(false, "Satın alma işlemi iptal edildi.");
            return;
        }
        notifyPurchaseResult(false, "Satın alma hatası: " + billingResult.getDebugMessage());
    }

    private final void acknowledgePurchase(Purchase purchase) {
        AcknowledgePurchaseParams acknowledgePurchaseParamsBuild = AcknowledgePurchaseParams.newBuilder().setPurchaseToken(purchase.getPurchaseToken()).build();
        Intrinsics.checkNotNullExpressionValue(acknowledgePurchaseParamsBuild, "build(...)");
        this.billingClient.acknowledgePurchase(acknowledgePurchaseParamsBuild, new AcknowledgePurchaseResponseListener() { // from class: com.gunes.tv.BillingManager$$ExternalSyntheticLambda4
            @Override // com.android.billingclient.api.AcknowledgePurchaseResponseListener
            public final void onAcknowledgePurchaseResponse(BillingResult billingResult) {
                BillingManager.acknowledgePurchase$lambda$0(this.f$0, billingResult);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void acknowledgePurchase$lambda$0(BillingManager billingManager, BillingResult billingResult) {
        Intrinsics.checkNotNullParameter(billingResult, "billingResult");
        if (billingResult.getResponseCode() == 0) {
            Log.d(TAG, "Satin alma basariyla dogrulandi (acknowledged).");
            billingManager.saveSubscriptionStatus(true);
            billingManager.notifyPurchaseResult(true, "Tebrikler! Reklamlar başarıyla kapatıldı.");
        } else {
            Log.w(TAG, "Satin alma dogrulanamadi: " + billingResult.getDebugMessage());
        }
    }

    private final void saveSubscriptionStatus(boolean isSubscribed) {
        SharedPreferences sharedPreferences = this.appContext.getSharedPreferences(PREFS_NAME, 0);
        sharedPreferences.edit().putBoolean(KEY_IS_SUBSCRIBED, isSubscribed).putLong(KEY_LAST_CHECK_TIME, System.currentTimeMillis()).apply();
        sharedPreferences.edit().putBoolean("isAdsDisabled", isSubscribed).apply();
    }

    /* JADX INFO: renamed from: com.gunes.tv.BillingManager$notifyPurchaseResult$1, reason: invalid class name */
    /* JADX INFO: compiled from: BillingManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.BillingManager$notifyPurchaseResult$1", f = "BillingManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $message;
        final /* synthetic */ boolean $success;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(boolean z, String str, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$success = z;
            this.$message = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return BillingManager.this.new AnonymousClass1(this.$success, this.$message, continuation);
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
                Function2 function2 = BillingManager.this.onPurchaseResultListener;
                if (function2 != null) {
                    function2.invoke(Boxing.boxBoolean(this.$success), this.$message);
                }
                BillingManager.this.onPurchaseResultListener = null;
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    private final void notifyPurchaseResult(boolean success, String message) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getMain(), null, new AnonymousClass1(success, message, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final SubscriptionPlansInfo buildPlansInfoFromCache() {
        ProductDetails productDetails = this.cachedProductDetailsMap.get(PRODUCT_ID_REMOVE_ADS_MONTHLY);
        ProductDetails productDetails2 = this.cachedProductDetailsMap.get(PRODUCT_ID_REMOVE_ADS_YEARLY);
        return new SubscriptionPlansInfo(productDetails, getFormattedPrice(productDetails), productDetails2, getFormattedPrice(productDetails2));
    }

    private final String getFormattedPrice(ProductDetails productDetails) {
        List<ProductDetails.SubscriptionOfferDetails> subscriptionOfferDetails;
        ProductDetails.SubscriptionOfferDetails subscriptionOfferDetails2;
        ProductDetails.PricingPhases pricingPhases;
        List<ProductDetails.PricingPhase> pricingPhaseList;
        ProductDetails.PricingPhase pricingPhase = (productDetails == null || (subscriptionOfferDetails = productDetails.getSubscriptionOfferDetails()) == null || (subscriptionOfferDetails2 = (ProductDetails.SubscriptionOfferDetails) CollectionsKt.firstOrNull((List) subscriptionOfferDetails)) == null || (pricingPhases = subscriptionOfferDetails2.getPricingPhases()) == null || (pricingPhaseList = pricingPhases.getPricingPhaseList()) == null) ? null : (ProductDetails.PricingPhase) CollectionsKt.firstOrNull((List) pricingPhaseList);
        if (pricingPhase != null) {
            return pricingPhase.getFormattedPrice();
        }
        return null;
    }
}
