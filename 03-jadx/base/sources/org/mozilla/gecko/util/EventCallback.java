package org.mozilla.gecko.util;

import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.geckoview.GeckoResult;

/* JADX INFO: loaded from: classes8.dex */
@WrapForJNI(calledFrom = "gecko")
public interface EventCallback {
    void sendError(Object obj);

    void sendSuccess(Object obj);

    default <T> void resolveTo(GeckoResult<T> geckoResult) {
        if (geckoResult == null) {
            sendSuccess(null);
        } else {
            geckoResult.accept(new GeckoResult.Consumer() { // from class: org.mozilla.gecko.util.EventCallback$$ExternalSyntheticLambda0
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    this.f$0.sendSuccess(obj);
                }
            }, new GeckoResult.Consumer() { // from class: org.mozilla.gecko.util.EventCallback$$ExternalSyntheticLambda1
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    this.f$0.lambda$resolveTo$0((Throwable) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* synthetic */ default void lambda$resolveTo$0(Throwable th) {
        if (!(th instanceof Exception)) {
            throw new GeckoResult.UncaughtException(th);
        }
        sendError(th.getMessage());
    }
}
