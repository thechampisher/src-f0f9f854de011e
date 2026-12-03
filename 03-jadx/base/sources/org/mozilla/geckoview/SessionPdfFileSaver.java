package org.mozilla.geckoview;

import android.util.Log;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import org.mozilla.gecko.util.GeckoBundle;

/* JADX INFO: loaded from: classes8.dex */
public final class SessionPdfFileSaver {
    private static final String LOGTAG = "GeckoPdfFileSaver";
    private final GeckoSession mSession;

    SessionPdfFileSaver(GeckoSession geckoSession) {
        this.mSession = geckoSession;
    }

    public GeckoResult<WebResponse> save() {
        final GeckoResult<WebResponse> geckoResult = new GeckoResult<>();
        this.mSession.getEventDispatcher().queryBundle("GeckoView:PDFSave", null).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.SessionPdfFileSaver$$ExternalSyntheticLambda0
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return this.f$0.lambda$save$0(geckoResult, (GeckoBundle) obj);
            }
        });
        return geckoResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Object lambda$save$0(GeckoResult geckoResult, GeckoBundle geckoBundle) throws Throwable {
        geckoResult.completeFrom(createResponse(this.mSession, geckoBundle.getString(ImagesContract.URL), geckoBundle.getString("filename"), geckoBundle.getString("originalUrl"), true, false));
        return null;
    }

    public static GeckoResult<WebResponse> createResponse(GeckoSession geckoSession, final String str, final String str2, final String str3, final boolean z, final boolean z2) {
        try {
            return new GeckoWebExecutor(geckoSession.getRuntime()).fetch(new WebRequest(str)).then(new GeckoResult.OnValueListener<WebResponse, WebResponse>() { // from class: org.mozilla.geckoview.SessionPdfFileSaver.1
                @Override // org.mozilla.geckoview.GeckoResult.OnValueListener
                public GeckoResult<WebResponse> onValue(WebResponse webResponse) {
                    return GeckoResult.fromValue(new WebResponse.Builder(str3.startsWith("content://") ? str : str3).statusCode(webResponse.statusCode != 0 ? webResponse.statusCode : 200).body(webResponse.body).skipConfirmation(z).requestExternalApp(z2).addHeader("Content-Type", "application/pdf").addHeader(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + str2 + "\"").build());
                }
            });
        } catch (Exception e) {
            Log.d(LOGTAG, e.getMessage());
            return null;
        }
    }
}
