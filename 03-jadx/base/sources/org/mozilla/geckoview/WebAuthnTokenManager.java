package org.mozilla.geckoview;

import android.app.PendingIntent;
import android.content.Intent;
import android.credentials.PrepareGetCredentialResponse;
import android.net.Uri;
import android.os.Build;
import android.util.Log;
import com.google.android.gms.fido.Fido;
import com.google.android.gms.fido.fido2.api.common.Algorithm;
import com.google.android.gms.fido.fido2.api.common.Attachment;
import com.google.android.gms.fido.fido2.api.common.AttestationConveyancePreference;
import com.google.android.gms.fido.fido2.api.common.AuthenticationExtensions;
import com.google.android.gms.fido.fido2.api.common.AuthenticatorAssertionResponse;
import com.google.android.gms.fido.fido2.api.common.AuthenticatorAttestationResponse;
import com.google.android.gms.fido.fido2.api.common.AuthenticatorErrorResponse;
import com.google.android.gms.fido.fido2.api.common.AuthenticatorResponse;
import com.google.android.gms.fido.fido2.api.common.AuthenticatorSelectionCriteria;
import com.google.android.gms.fido.fido2.api.common.BrowserPublicKeyCredentialCreationOptions;
import com.google.android.gms.fido.fido2.api.common.BrowserPublicKeyCredentialRequestOptions;
import com.google.android.gms.fido.fido2.api.common.EC2Algorithm;
import com.google.android.gms.fido.fido2.api.common.FidoAppIdExtension;
import com.google.android.gms.fido.fido2.api.common.FidoCredentialDetails;
import com.google.android.gms.fido.fido2.api.common.PublicKeyCredential;
import com.google.android.gms.fido.fido2.api.common.PublicKeyCredentialCreationOptions;
import com.google.android.gms.fido.fido2.api.common.PublicKeyCredentialDescriptor;
import com.google.android.gms.fido.fido2.api.common.PublicKeyCredentialParameters;
import com.google.android.gms.fido.fido2.api.common.PublicKeyCredentialRequestOptions;
import com.google.android.gms.fido.fido2.api.common.PublicKeyCredentialRpEntity;
import com.google.android.gms.fido.fido2.api.common.PublicKeyCredentialType;
import com.google.android.gms.fido.fido2.api.common.PublicKeyCredentialUserEntity;
import com.google.android.gms.fido.fido2.api.common.RSAAlgorithm;
import com.google.android.gms.fido.fido2.api.common.ResidentKeyRequirement;
import com.google.android.gms.tasks.OnFailureListener;
import com.google.android.gms.tasks.OnSuccessListener;
import com.google.android.gms.tasks.Task;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import org.mozilla.gecko.GeckoAppShell;
import org.mozilla.gecko.WebAuthnCredentialManager;
import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.gecko.util.GeckoBundle;
import org.mozilla.gecko.util.WebAuthnUtils;

/* JADX INFO: loaded from: classes8.dex */
class WebAuthnTokenManager {
    private static final boolean DEBUG = false;
    private static final String LOGTAG = "WebAuthnTokenManager";
    private static final Algorithm[] SUPPORTED_ALGORITHMS = {EC2Algorithm.ES256, EC2Algorithm.ES384, EC2Algorithm.ES512, EC2Algorithm.ED256, EC2Algorithm.ED512, RSAAlgorithm.PS256, RSAAlgorithm.PS384, RSAAlgorithm.PS512, RSAAlgorithm.RS256, RSAAlgorithm.RS384, RSAAlgorithm.RS512};

    WebAuthnTokenManager() {
    }

    private static PublicKeyCredentialCreationOptions getRequestOptionsForMakeCredential(GeckoBundle geckoBundle, byte[] bArr, byte[] bArr2, WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr, GeckoBundle geckoBundle2, GeckoBundle geckoBundle3) {
        WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr2 = webAuthnPublicCredentialArr;
        PublicKeyCredentialCreationOptions.Builder builder = new PublicKeyCredentialCreationOptions.Builder();
        ArrayList arrayList = new ArrayList();
        int i = 0;
        for (Algorithm algorithm : SUPPORTED_ALGORITHMS) {
            arrayList.add(new PublicKeyCredentialParameters(PublicKeyCredentialType.PUBLIC_KEY.toString(), algorithm.getAlgoValue()));
        }
        GeckoBundle bundle = geckoBundle.getBundle("user");
        PublicKeyCredentialUserEntity publicKeyCredentialUserEntity = new PublicKeyCredentialUserEntity(bArr, bundle.getString("name", ""), "", bundle.getString("displayName", ""));
        AttestationConveyancePreference attestationConveyancePreference = AttestationConveyancePreference.NONE;
        String string = geckoBundle.getString("attestation", "NONE");
        if (string.equalsIgnoreCase(AttestationConveyancePreference.DIRECT.name())) {
            attestationConveyancePreference = AttestationConveyancePreference.DIRECT;
        } else if (string.equalsIgnoreCase(AttestationConveyancePreference.INDIRECT.name())) {
            attestationConveyancePreference = AttestationConveyancePreference.INDIRECT;
        }
        AuthenticatorSelectionCriteria.Builder builder2 = new AuthenticatorSelectionCriteria.Builder();
        String string2 = geckoBundle2.getString("authenticatorAttachment", "");
        if (string2.equals("platform")) {
            builder2.setAttachment(Attachment.PLATFORM);
        } else if (string2.equals("cross-platform")) {
            builder2.setAttachment(Attachment.CROSS_PLATFORM);
        }
        String string3 = geckoBundle2.getString("residentKey", "");
        if (string3.equals("required")) {
            builder2.setRequireResidentKey(true).setResidentKeyRequirement(ResidentKeyRequirement.RESIDENT_KEY_REQUIRED);
        } else if (string3.equals("preferred")) {
            builder2.setRequireResidentKey(false).setResidentKeyRequirement(ResidentKeyRequirement.RESIDENT_KEY_PREFERRED);
        } else if (string3.equals("discouraged")) {
            builder2.setRequireResidentKey(false).setResidentKeyRequirement(ResidentKeyRequirement.RESIDENT_KEY_DISCOURAGED);
        }
        AuthenticatorSelectionCriteria authenticatorSelectionCriteriaBuild = builder2.build();
        AuthenticationExtensions.Builder builder3 = new AuthenticationExtensions.Builder();
        if (geckoBundle3.containsKey("fidoAppId")) {
            builder3.setFido2Extension(new FidoAppIdExtension(geckoBundle3.getString("fidoAppId")));
        }
        AuthenticationExtensions authenticationExtensionsBuild = builder3.build();
        ArrayList arrayList2 = new ArrayList();
        int length = webAuthnPublicCredentialArr2.length;
        while (i < length) {
            WebAuthnUtils.WebAuthnPublicCredential webAuthnPublicCredential = webAuthnPublicCredentialArr2[i];
            arrayList2.add(new PublicKeyCredentialDescriptor(PublicKeyCredentialType.PUBLIC_KEY.toString(), webAuthnPublicCredential.id, WebAuthnUtils.getTransportsForByte(webAuthnPublicCredential.transports)));
            i++;
            webAuthnPublicCredentialArr2 = webAuthnPublicCredentialArr;
        }
        GeckoBundle bundle2 = geckoBundle.getBundle("rp");
        return builder.setUser(publicKeyCredentialUserEntity).setAttestationConveyancePreference(attestationConveyancePreference).setAuthenticatorSelection(authenticatorSelectionCriteriaBuild).setAuthenticationExtensions(authenticationExtensionsBuild).setChallenge(bArr2).setRp(new PublicKeyCredentialRpEntity(bundle2.getString("id"), bundle2.getString("name", ""), "")).setParameters(arrayList).setTimeoutSeconds(Double.valueOf(geckoBundle.getLong("timeout") / 1000.0d)).setExcludeList(arrayList2).build();
    }

    public static GeckoResult<WebAuthnUtils.MakeCredentialResponse> makeCredential(GeckoBundle geckoBundle, byte[] bArr, byte[] bArr2, WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr, GeckoBundle geckoBundle2, GeckoBundle geckoBundle3) {
        if (!geckoBundle.containsKey("isWebAuthn")) {
            return GeckoResult.fromException(new WebAuthnUtils.Exception("NOT_SUPPORTED_ERR"));
        }
        final GeckoResult<WebAuthnUtils.MakeCredentialResponse> geckoResult = new GeckoResult<>();
        try {
            PublicKeyCredentialCreationOptions requestOptionsForMakeCredential = getRequestOptionsForMakeCredential(geckoBundle, bArr, bArr2, webAuthnPublicCredentialArr, geckoBundle2, geckoBundle3);
            Task<PendingIntent> registerPendingIntent = Fido.getFido2PrivilegedApiClient(GeckoAppShell.getApplicationContext()).getRegisterPendingIntent(new BrowserPublicKeyCredentialCreationOptions.Builder().setPublicKeyCredentialCreationOptions(requestOptionsForMakeCredential).setOrigin(Uri.parse(geckoBundle.getString("origin"))).build());
            registerPendingIntent.addOnSuccessListener(new OnSuccessListener() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda12
                @Override // com.google.android.gms.tasks.OnSuccessListener
                public final void onSuccess(Object obj) {
                    GeckoResult geckoResult2 = geckoResult;
                    GeckoRuntime.getInstance().startActivityForResult((PendingIntent) obj).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda20
                        @Override // org.mozilla.geckoview.GeckoResult.Consumer
                        public final void accept(Object obj2) {
                            WebAuthnTokenManager.lambda$makeCredential$0(geckoResult2, (Intent) obj2);
                        }
                    }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda21
                        @Override // org.mozilla.geckoview.GeckoResult.Consumer
                        public final void accept(Object obj2) {
                            WebAuthnTokenManager.lambda$makeCredential$1(geckoResult2, (Throwable) obj2);
                        }
                    });
                }
            });
            registerPendingIntent.addOnFailureListener(new OnFailureListener() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda13
                @Override // com.google.android.gms.tasks.OnFailureListener
                public final void onFailure(Exception exc) {
                    WebAuthnTokenManager.lambda$makeCredential$3(geckoResult, exc);
                }
            });
            return geckoResult;
        } catch (Exception e) {
            Log.w(LOGTAG, "Couldn't make credential", e);
            return GeckoResult.fromException(new WebAuthnUtils.Exception("UNKNOWN_ERR"));
        }
    }

    static /* synthetic */ void lambda$makeCredential$0(GeckoResult geckoResult, Intent intent) {
        if (!intent.hasExtra(Fido.FIDO2_KEY_CREDENTIAL_EXTRA)) {
            Log.w(LOGTAG, "Failed to get credential data in FIDO intent");
            geckoResult.completeExceptionally(new WebAuthnUtils.Exception("UNKNOWN_ERR"));
            return;
        }
        PublicKeyCredential publicKeyCredentialDeserializeFromBytes = PublicKeyCredential.deserializeFromBytes(intent.getByteArrayExtra(Fido.FIDO2_KEY_CREDENTIAL_EXTRA));
        AuthenticatorResponse response = publicKeyCredentialDeserializeFromBytes.getResponse();
        WebAuthnUtils.Exception errorResponse = parseErrorResponse(response);
        if (errorResponse != null) {
            geckoResult.completeExceptionally(errorResponse);
            return;
        }
        if (!(response instanceof AuthenticatorAttestationResponse)) {
            Log.w(LOGTAG, "Failed to get attestation response in FIDO intent");
            geckoResult.completeExceptionally(new WebAuthnUtils.Exception("UNKNOWN_ERR"));
            return;
        }
        AuthenticatorAttestationResponse authenticatorAttestationResponse = (AuthenticatorAttestationResponse) response;
        WebAuthnUtils.MakeCredentialResponse makeCredentialResponseBuild = new WebAuthnUtils.MakeCredentialResponse.Builder().setKeyHandle(publicKeyCredentialDeserializeFromBytes.getRawId()).setAuthenticatorAttachment(publicKeyCredentialDeserializeFromBytes.getAuthenticatorAttachment()).setClientDataJson(authenticatorAttestationResponse.getClientDataJSON()).setAttestationObject(authenticatorAttestationResponse.getAttestationObject()).setTransports(authenticatorAttestationResponse.getTransports()).build();
        Log.d(LOGTAG, "MakeCredentialResponse: " + makeCredentialResponseBuild.toString());
        geckoResult.complete(makeCredentialResponseBuild);
    }

    static /* synthetic */ void lambda$makeCredential$1(GeckoResult geckoResult, Throwable th) {
        Log.w(LOGTAG, "Failed to launch activity: ", th);
        geckoResult.completeExceptionally(new WebAuthnUtils.Exception("ABORT_ERR"));
    }

    static /* synthetic */ void lambda$makeCredential$3(GeckoResult geckoResult, Exception exc) {
        Log.w(LOGTAG, "Failed to get FIDO intent", exc);
        geckoResult.completeExceptionally(new WebAuthnUtils.Exception("ABORT_ERR"));
    }

    @WrapForJNI(calledFrom = "gecko")
    private static GeckoResult<WebAuthnUtils.MakeCredentialResponse> webAuthnMakeCredential(final GeckoBundle geckoBundle, ByteBuffer byteBuffer, ByteBuffer byteBuffer2, Object[] objArr, ByteBuffer byteBuffer3, final GeckoBundle geckoBundle2, final GeckoBundle geckoBundle3, int[] iArr, ByteBuffer byteBuffer4) {
        final byte[] bArr = new byte[byteBuffer2.remaining()];
        final byte[] bArr2 = new byte[byteBuffer.remaining()];
        byte[] bArr3 = new byte[byteBuffer4.remaining()];
        try {
            byteBuffer2.get(bArr);
            byteBuffer.get(bArr2);
            byteBuffer4.get(bArr3);
            ArrayList<WebAuthnUtils.WebAuthnPublicCredential> arrayListCombineBuffers = WebAuthnUtils.WebAuthnPublicCredential.CombineBuffers(objArr, byteBuffer3);
            final WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr = new WebAuthnUtils.WebAuthnPublicCredential[objArr.length];
            arrayListCombineBuffers.toArray(webAuthnPublicCredentialArr);
            final GeckoResult<WebAuthnUtils.MakeCredentialResponse> geckoResult = new GeckoResult<>();
            WebAuthnCredentialManager.makeCredential(geckoBundle, bArr2, bArr, iArr, webAuthnPublicCredentialArr, geckoBundle2, bArr3).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda4
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.complete((WebAuthnUtils.MakeCredentialResponse) obj);
                }
            }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda5
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    WebAuthnTokenManager.lambda$webAuthnMakeCredential$7(geckoResult, geckoBundle, bArr2, bArr, webAuthnPublicCredentialArr, geckoBundle2, geckoBundle3, (Throwable) obj);
                }
            });
            return geckoResult;
        } catch (RuntimeException e) {
            Log.w(LOGTAG, "Couldn't extract nio byte arrays!", e);
            return GeckoResult.fromException(new WebAuthnUtils.Exception("UNKNOWN_ERR"));
        }
    }

    static /* synthetic */ void lambda$webAuthnMakeCredential$7(final GeckoResult geckoResult, GeckoBundle geckoBundle, byte[] bArr, byte[] bArr2, WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr, GeckoBundle geckoBundle2, GeckoBundle geckoBundle3, Throwable th) {
        if (!th.getMessage().equals("NOT_SUPPORTED_ERR")) {
            geckoResult.completeExceptionally(th);
        } else {
            makeCredential(geckoBundle, bArr, bArr2, webAuthnPublicCredentialArr, geckoBundle2, geckoBundle3).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda14
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.complete((WebAuthnUtils.MakeCredentialResponse) obj);
                }
            }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda15
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.completeExceptionally((Throwable) obj);
                }
            });
        }
    }

    private static WebAuthnUtils.Exception parseErrorResponse(AuthenticatorResponse authenticatorResponse) {
        if (!(authenticatorResponse instanceof AuthenticatorErrorResponse)) {
            return null;
        }
        AuthenticatorErrorResponse authenticatorErrorResponse = (AuthenticatorErrorResponse) authenticatorResponse;
        Log.e(LOGTAG, "errorCode.name: " + authenticatorErrorResponse.getErrorCode());
        Log.e(LOGTAG, "errorMessage: " + authenticatorErrorResponse.getErrorMessage());
        return new WebAuthnUtils.Exception(authenticatorErrorResponse.getErrorCode().name());
    }

    private static PublicKeyCredentialRequestOptions getRequestOptionsForGetAssertion(byte[] bArr, WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr, GeckoBundle geckoBundle, GeckoBundle geckoBundle2) {
        ArrayList arrayList = new ArrayList();
        for (WebAuthnUtils.WebAuthnPublicCredential webAuthnPublicCredential : webAuthnPublicCredentialArr) {
            arrayList.add(new PublicKeyCredentialDescriptor(PublicKeyCredentialType.PUBLIC_KEY.toString(), webAuthnPublicCredential.id, WebAuthnUtils.getTransportsForByte(webAuthnPublicCredential.transports)));
        }
        AuthenticationExtensions.Builder builder = new AuthenticationExtensions.Builder();
        if (geckoBundle2.containsKey("fidoAppId")) {
            builder.setFido2Extension(new FidoAppIdExtension(geckoBundle2.getString("fidoAppId")));
        }
        return new PublicKeyCredentialRequestOptions.Builder().setChallenge(bArr).setAllowList(arrayList).setTimeoutSeconds(Double.valueOf(geckoBundle.getLong("timeout") / 1000.0d)).setRpId(geckoBundle.getString("rpId")).setAuthenticationExtensions(builder.build()).build();
    }

    private static GeckoResult<WebAuthnUtils.GetAssertionResponse> getAssertion(byte[] bArr, WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr, GeckoBundle geckoBundle, GeckoBundle geckoBundle2) {
        if (!geckoBundle.containsKey("isWebAuthn")) {
            return GeckoResult.fromException(new WebAuthnUtils.Exception("NOT_SUPPORTED_ERR"));
        }
        final GeckoResult<WebAuthnUtils.GetAssertionResponse> geckoResult = new GeckoResult<>();
        try {
            PublicKeyCredentialRequestOptions requestOptionsForGetAssertion = getRequestOptionsForGetAssertion(bArr, webAuthnPublicCredentialArr, geckoBundle, geckoBundle2);
            Fido.getFido2PrivilegedApiClient(GeckoAppShell.getApplicationContext()).getSignPendingIntent(new BrowserPublicKeyCredentialRequestOptions.Builder().setPublicKeyCredentialRequestOptions(requestOptionsForGetAssertion).setOrigin(Uri.parse(geckoBundle.getString("origin"))).build()).addOnSuccessListener(new OnSuccessListener() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda8
                @Override // com.google.android.gms.tasks.OnSuccessListener
                public final void onSuccess(Object obj) {
                    GeckoResult geckoResult2 = geckoResult;
                    GeckoRuntime.getInstance().startActivityForResult((PendingIntent) obj).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda6
                        @Override // org.mozilla.geckoview.GeckoResult.Consumer
                        public final void accept(Object obj2) {
                            WebAuthnTokenManager.lambda$getAssertion$8(geckoResult2, (Intent) obj2);
                        }
                    }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda7
                        @Override // org.mozilla.geckoview.GeckoResult.Consumer
                        public final void accept(Object obj2) {
                            WebAuthnTokenManager.lambda$getAssertion$9(geckoResult2, (Throwable) obj2);
                        }
                    });
                }
            });
            return geckoResult;
        } catch (Exception e) {
            Log.w(LOGTAG, "Couldn't make credential", e);
            return GeckoResult.fromException(new WebAuthnUtils.Exception("UNKNOWN_ERR"));
        }
    }

    static /* synthetic */ void lambda$getAssertion$8(GeckoResult geckoResult, Intent intent) {
        if (!intent.hasExtra(Fido.FIDO2_KEY_CREDENTIAL_EXTRA)) {
            Log.w(LOGTAG, "Failed to get credential data in FIDO intent");
            geckoResult.completeExceptionally(new WebAuthnUtils.Exception("UNKNOWN_ERR"));
            return;
        }
        PublicKeyCredential publicKeyCredentialDeserializeFromBytes = PublicKeyCredential.deserializeFromBytes(intent.getByteArrayExtra(Fido.FIDO2_KEY_CREDENTIAL_EXTRA));
        AuthenticatorResponse response = publicKeyCredentialDeserializeFromBytes.getResponse();
        WebAuthnUtils.Exception errorResponse = parseErrorResponse(response);
        if (errorResponse != null) {
            geckoResult.completeExceptionally(errorResponse);
            return;
        }
        if (!(response instanceof AuthenticatorAssertionResponse)) {
            Log.w(LOGTAG, "Failed to get assertion response in FIDO intent");
            geckoResult.completeExceptionally(new WebAuthnUtils.Exception("UNKNOWN_ERR"));
            return;
        }
        AuthenticatorAssertionResponse authenticatorAssertionResponse = (AuthenticatorAssertionResponse) response;
        WebAuthnUtils.GetAssertionResponse getAssertionResponseBuild = new WebAuthnUtils.GetAssertionResponse.Builder().setClientDataJson(authenticatorAssertionResponse.getClientDataJSON()).setKeyHandle(publicKeyCredentialDeserializeFromBytes.getRawId()).setAuthData(authenticatorAssertionResponse.getAuthenticatorData()).setSignature(authenticatorAssertionResponse.getSignature()).setUserHandle(authenticatorAssertionResponse.getUserHandle()).setAuthenticatorAttachment(publicKeyCredentialDeserializeFromBytes.getAuthenticatorAttachment()).build();
        Log.d(LOGTAG, "GetAssertionResponse: " + getAssertionResponseBuild.toString());
        geckoResult.complete(getAssertionResponseBuild);
    }

    static /* synthetic */ void lambda$getAssertion$9(GeckoResult geckoResult, Throwable th) {
        Log.w(LOGTAG, "Failed to get FIDO intent", th);
        geckoResult.completeExceptionally(new WebAuthnUtils.Exception("UNKNOWN_ERR"));
    }

    @WrapForJNI(calledFrom = "gecko")
    private static GeckoResult<WebAuthnUtils.GetAssertionResponse> webAuthnGetAssertion(ByteBuffer byteBuffer, Object[] objArr, ByteBuffer byteBuffer2, final GeckoBundle geckoBundle, final GeckoBundle geckoBundle2, ByteBuffer byteBuffer3) {
        final byte[] bArr = new byte[byteBuffer.remaining()];
        final byte[] bArr2 = new byte[byteBuffer3.remaining()];
        try {
            byteBuffer.get(bArr);
            byteBuffer3.get(bArr2);
            ArrayList<WebAuthnUtils.WebAuthnPublicCredential> arrayListCombineBuffers = WebAuthnUtils.WebAuthnPublicCredential.CombineBuffers(objArr, byteBuffer2);
            final WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr = new WebAuthnUtils.WebAuthnPublicCredential[objArr.length];
            arrayListCombineBuffers.toArray(webAuthnPublicCredentialArr);
            final GeckoResult<WebAuthnUtils.GetAssertionResponse> geckoResult = new GeckoResult<>();
            hasCredentialInGMS(geckoBundle.getString("rpId"), webAuthnPublicCredentialArr).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda22
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    WebAuthnTokenManager.lambda$webAuthnGetAssertion$19(bArr, webAuthnPublicCredentialArr, geckoBundle, geckoBundle2, geckoResult, bArr2, (Boolean) obj);
                }
            });
            return geckoResult;
        } catch (RuntimeException e) {
            Log.w(LOGTAG, "Couldn't extract nio byte arrays!", e);
            return GeckoResult.fromException(new WebAuthnUtils.Exception("UNKNOWN_ERR"));
        }
    }

    static /* synthetic */ void lambda$webAuthnGetAssertion$19(final byte[] bArr, final WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr, final GeckoBundle geckoBundle, final GeckoBundle geckoBundle2, final GeckoResult geckoResult, byte[] bArr2, Boolean bool) {
        if (bool.booleanValue()) {
            getAssertion(bArr, webAuthnPublicCredentialArr, geckoBundle, geckoBundle2).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda0
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.complete((WebAuthnUtils.GetAssertionResponse) obj);
                }
            }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda11
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.completeExceptionally((Throwable) obj);
                }
            });
        } else {
            WebAuthnCredentialManager.prepareGetAssertion(bArr, webAuthnPublicCredentialArr, geckoBundle, geckoBundle2, bArr2).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda16
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    WebAuthnTokenManager.lambda$webAuthnGetAssertion$17(geckoResult, bArr, webAuthnPublicCredentialArr, geckoBundle, geckoBundle2, (PrepareGetCredentialResponse.PendingGetCredentialHandle) obj);
                }
            }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda17
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.completeExceptionally((Throwable) obj);
                }
            });
        }
    }

    static /* synthetic */ void lambda$webAuthnGetAssertion$17(final GeckoResult geckoResult, byte[] bArr, WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr, GeckoBundle geckoBundle, GeckoBundle geckoBundle2, PrepareGetCredentialResponse.PendingGetCredentialHandle pendingGetCredentialHandle) {
        if (pendingGetCredentialHandle != null) {
            WebAuthnCredentialManager.getAssertion(pendingGetCredentialHandle).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda23
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.complete((WebAuthnUtils.GetAssertionResponse) obj);
                }
            }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda1
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.completeExceptionally((Throwable) obj);
                }
            });
        } else {
            getAssertion(bArr, webAuthnPublicCredentialArr, geckoBundle, geckoBundle2).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda2
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.complete((WebAuthnUtils.GetAssertionResponse) obj);
                }
            }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda3
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.completeExceptionally((Throwable) obj);
                }
            });
        }
    }

    @WrapForJNI(calledFrom = "gecko")
    private static GeckoResult<Boolean> webAuthnIsUserVerifyingPlatformAuthenticatorAvailable() {
        Task<Boolean> taskIsUserVerifyingPlatformAuthenticatorAvailable = Fido.getFido2PrivilegedApiClient(GeckoAppShell.getApplicationContext()).isUserVerifyingPlatformAuthenticatorAvailable();
        final GeckoResult<Boolean> geckoResult = new GeckoResult<>();
        taskIsUserVerifyingPlatformAuthenticatorAvailable.addOnSuccessListener(new OnSuccessListener() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda18
            @Override // com.google.android.gms.tasks.OnSuccessListener
            public final void onSuccess(Object obj) {
                geckoResult.complete((Boolean) obj);
            }
        });
        taskIsUserVerifyingPlatformAuthenticatorAvailable.addOnFailureListener(new OnFailureListener() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda19
            @Override // com.google.android.gms.tasks.OnFailureListener
            public final void onFailure(Exception exc) {
                WebAuthnTokenManager.lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$21(geckoResult, exc);
            }
        });
        return geckoResult;
    }

    static /* synthetic */ void lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$21(GeckoResult geckoResult, Exception exc) {
        Log.w(LOGTAG, "isUserVerifyingPlatformAuthenticatorAvailable is failed", exc);
        geckoResult.complete(false);
    }

    private static GeckoResult<Boolean> hasCredentialInGMS(String str, final WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr) {
        if (Build.VERSION.SDK_INT < 34) {
            return GeckoResult.fromValue(true);
        }
        final GeckoResult<Boolean> geckoResult = new GeckoResult<>();
        try {
            Task<List<FidoCredentialDetails>> credentialList = Fido.getFido2PrivilegedApiClient(GeckoAppShell.getApplicationContext()).getCredentialList(str);
            credentialList.addOnSuccessListener(new OnSuccessListener() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda9
                @Override // com.google.android.gms.tasks.OnSuccessListener
                public final void onSuccess(Object obj) {
                    WebAuthnTokenManager.lambda$hasCredentialInGMS$22(webAuthnPublicCredentialArr, geckoResult, (List) obj);
                }
            });
            credentialList.addOnFailureListener(new OnFailureListener() { // from class: org.mozilla.geckoview.WebAuthnTokenManager$$ExternalSyntheticLambda10
                @Override // com.google.android.gms.tasks.OnFailureListener
                public final void onFailure(Exception exc) {
                    geckoResult.complete(false);
                }
            });
            return geckoResult;
        } catch (Exception unused) {
            return GeckoResult.fromValue(false);
        }
    }

    static /* synthetic */ void lambda$hasCredentialInGMS$22(WebAuthnUtils.WebAuthnPublicCredential[] webAuthnPublicCredentialArr, GeckoResult geckoResult, List list) {
        Iterator it = list.iterator();
        while (true) {
            if (it.hasNext()) {
                FidoCredentialDetails fidoCredentialDetails = (FidoCredentialDetails) it.next();
                if (!fidoCredentialDetails.getIsDiscoverable()) {
                    for (WebAuthnUtils.WebAuthnPublicCredential webAuthnPublicCredential : webAuthnPublicCredentialArr) {
                        if (Arrays.equals(fidoCredentialDetails.getCredentialId(), webAuthnPublicCredential.id)) {
                            geckoResult.complete(true);
                            return;
                        }
                    }
                }
            } else {
                geckoResult.complete(false);
                return;
            }
        }
    }
}
