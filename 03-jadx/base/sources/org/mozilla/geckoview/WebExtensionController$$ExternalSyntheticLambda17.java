package org.mozilla.geckoview;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes8.dex */
public final /* synthetic */ class WebExtensionController$$ExternalSyntheticLambda17 implements GeckoResult.OnValueMapper {
    public final /* synthetic */ WebExtensionController f$0;

    public /* synthetic */ WebExtensionController$$ExternalSyntheticLambda17(WebExtensionController webExtensionController) {
        this.f$0 = webExtensionController;
    }

    @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
    public final Object onValue(Object obj) {
        return this.f$0.registerWebExtension((WebExtension) obj);
    }
}
