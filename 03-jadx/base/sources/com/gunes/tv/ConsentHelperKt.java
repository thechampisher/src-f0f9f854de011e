package com.gunes.tv;

import android.content.Context;
import android.util.Log;
import com.google.android.gms.ads.MobileAds;
import com.google.android.gms.ads.initialization.InitializationStatus;
import com.google.android.gms.ads.initialization.OnInitializationCompleteListener;
import com.google.android.ump.ConsentForm;
import com.google.android.ump.ConsentInformation;
import com.google.android.ump.ConsentRequestParameters;
import com.google.android.ump.FormError;
import com.google.android.ump.UserMessagingPlatform;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ConsentHelper.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00006\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u001a\f\u0010\u0007\u001a\u00020\b*\u00020\tH\u0001\u001a\f\u0010\n\u001a\u00020\b*\u00020\tH\u0001\u001a\u0010\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0000\u001a\u0014\u0010\u000f\u001a\u00020\b*\u00020\t2\u0006\u0010\u0010\u001a\u00020\u0011H\u0003\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0006X\u0082D¢\u0006\u0002\n\u0000¨\u0006\u0012"}, d2 = {"TAG", "", "isMobileAdsInitialized", "Ljava/util/concurrent/atomic/AtomicBoolean;", "TEST_DEVICE_HASH_ID", "TEST_GEOGRAPHY", "", "initConsent", "", "Lcom/gunes/tv/MainActivity;", "showPrivacyOptions", "isPrivacyOptionsRequired", "", "context", "Landroid/content/Context;", "startMobileAds", "consentInfo", "Lcom/google/android/ump/ConsentInformation;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class ConsentHelperKt {
    private static final String TAG = "Consent";
    private static final String TEST_DEVICE_HASH_ID = "";
    private static final AtomicBoolean isMobileAdsInitialized = new AtomicBoolean(false);
    private static final int TEST_GEOGRAPHY = 1;

    public static final void initConsent(final MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        final ConsentInformation consentInformation = UserMessagingPlatform.getConsentInformation(mainActivity);
        ConsentRequestParameters consentRequestParametersBuild = new ConsentRequestParameters.Builder().setTagForUnderAgeOfConsent(false).build();
        if (consentInformation.canRequestAds()) {
            Intrinsics.checkNotNull(consentInformation);
            startMobileAds(mainActivity, consentInformation);
        }
        consentInformation.requestConsentInfoUpdate(mainActivity, consentRequestParametersBuild, new ConsentInformation.OnConsentInfoUpdateSuccessListener() { // from class: com.gunes.tv.ConsentHelperKt$$ExternalSyntheticLambda2
            @Override // com.google.android.ump.ConsentInformation.OnConsentInfoUpdateSuccessListener
            public final void onConsentInfoUpdateSuccess() {
                ConsentHelperKt.initConsent$lambda$0(mainActivity, consentInformation);
            }
        }, new ConsentInformation.OnConsentInfoUpdateFailureListener() { // from class: com.gunes.tv.ConsentHelperKt$$ExternalSyntheticLambda3
            @Override // com.google.android.ump.ConsentInformation.OnConsentInfoUpdateFailureListener
            public final void onConsentInfoUpdateFailure(FormError formError) {
                ConsentHelperKt.initConsent$lambda$1(mainActivity, consentInformation, formError);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initConsent$lambda$0(final MainActivity mainActivity, final ConsentInformation consentInformation) {
        UserMessagingPlatform.loadAndShowConsentFormIfRequired(mainActivity, new ConsentForm.OnConsentFormDismissedListener() { // from class: com.gunes.tv.ConsentHelperKt$$ExternalSyntheticLambda0
            @Override // com.google.android.ump.ConsentForm.OnConsentFormDismissedListener
            public final void onConsentFormDismissed(FormError formError) {
                ConsentHelperKt.initConsent$lambda$0$0(mainActivity, consentInformation, formError);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initConsent$lambda$0$0(MainActivity mainActivity, ConsentInformation consentInformation, FormError formError) {
        if (formError != null) {
            Log.w(mainActivity.getTAG(), "Rıza formu hatası: " + formError.getMessage());
        }
        Intrinsics.checkNotNull(consentInformation);
        startMobileAds(mainActivity, consentInformation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initConsent$lambda$1(MainActivity mainActivity, ConsentInformation consentInformation, FormError formError) {
        Log.w(mainActivity.getTAG(), "Rıza bilgisi güncellenemedi: " + formError.getMessage());
        Intrinsics.checkNotNull(consentInformation);
        startMobileAds(mainActivity, consentInformation);
    }

    public static final void showPrivacyOptions(final MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        UserMessagingPlatform.showPrivacyOptionsForm(mainActivity, new ConsentForm.OnConsentFormDismissedListener() { // from class: com.gunes.tv.ConsentHelperKt$$ExternalSyntheticLambda4
            @Override // com.google.android.ump.ConsentForm.OnConsentFormDismissedListener
            public final void onConsentFormDismissed(FormError formError) {
                ConsentHelperKt.showPrivacyOptions$lambda$0(mainActivity, formError);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPrivacyOptions$lambda$0(MainActivity mainActivity, FormError formError) {
        if (formError != null) {
            Log.w(mainActivity.getTAG(), "Gizlilik tercihleri formu hatası: " + formError.getMessage());
        }
    }

    public static final boolean isPrivacyOptionsRequired(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return UserMessagingPlatform.getConsentInformation(context).getPrivacyOptionsRequirementStatus() == ConsentInformation.PrivacyOptionsRequirementStatus.REQUIRED;
    }

    private static final void startMobileAds(final MainActivity mainActivity, ConsentInformation consentInformation) {
        if (consentInformation.canRequestAds()) {
            if (!isMobileAdsInitialized.getAndSet(true)) {
                MobileAds.initialize(mainActivity, new OnInitializationCompleteListener() { // from class: com.gunes.tv.ConsentHelperKt$$ExternalSyntheticLambda1
                    @Override // com.google.android.gms.ads.initialization.OnInitializationCompleteListener
                    public final void onInitializationComplete(InitializationStatus initializationStatus) {
                        ConsentHelperKt.startMobileAds$lambda$0(mainActivity, initializationStatus);
                    }
                });
            } else {
                MainActivityAdsKt.loadMobileAds(mainActivity);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startMobileAds$lambda$0(MainActivity mainActivity, InitializationStatus it) {
        Intrinsics.checkNotNullParameter(it, "it");
        MobileAds.setAppMuted(true);
        MainActivityAdsKt.loadMobileAds(mainActivity);
    }
}
