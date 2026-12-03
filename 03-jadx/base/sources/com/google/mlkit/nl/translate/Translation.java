package com.google.mlkit.nl.translate;

import com.google.mlkit.common.sdkinternal.MlKitContext;
import com.google.mlkit.nl.translate.internal.TranslatorImpl;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes8.dex */
public class Translation {
    private Translation() {
    }

    public static Translator getClient(TranslatorOptions translatorOptions) {
        return ((TranslatorImpl.Factory) MlKitContext.getInstance().get(TranslatorImpl.Factory.class)).zza(translatorOptions);
    }
}
