package com.gunes.tv;

import java.util.concurrent.TimeUnit;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import okhttp3.OkHttpClient;

/* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u001b\u0010\u0004\u001a\u00020\u00058FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\b\u0010\t\u001a\u0004\b\u0006\u0010\u0007R\u001b\u0010\n\u001a\u00020\u00058FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\f\u0010\t\u001a\u0004\b\u000b\u0010\u0007¨\u0006\r"}, d2 = {"Lcom/gunes/tv/AiSubtitleHttpClient;", "", "<init>", "()V", "client", "Lokhttp3/OkHttpClient;", "getClient", "()Lokhttp3/OkHttpClient;", "client$delegate", "Lkotlin/Lazy;", "fastGeminiAttemptClient", "getFastGeminiAttemptClient", "fastGeminiAttemptClient$delegate", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AiSubtitleHttpClient {
    public static final AiSubtitleHttpClient INSTANCE = new AiSubtitleHttpClient();

    /* JADX INFO: renamed from: client$delegate, reason: from kotlin metadata */
    private static final Lazy client = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AiSubtitleHttpClient$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return AiSubtitleHttpClient.client_delegate$lambda$0();
        }
    });

    /* JADX INFO: renamed from: fastGeminiAttemptClient$delegate, reason: from kotlin metadata */
    private static final Lazy fastGeminiAttemptClient = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AiSubtitleHttpClient$$ExternalSyntheticLambda1
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return AiSubtitleHttpClient.fastGeminiAttemptClient_delegate$lambda$0();
        }
    });
    public static final int $stable = 8;

    private AiSubtitleHttpClient() {
    }

    public final OkHttpClient getClient() {
        return (OkHttpClient) client.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient client_delegate$lambda$0() {
        return new OkHttpClient.Builder().connectTimeout(10L, TimeUnit.SECONDS).writeTimeout(20L, TimeUnit.SECONDS).readTimeout(25L, TimeUnit.SECONDS).build();
    }

    public final OkHttpClient getFastGeminiAttemptClient() {
        return (OkHttpClient) fastGeminiAttemptClient.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient fastGeminiAttemptClient_delegate$lambda$0() {
        return INSTANCE.getClient().newBuilder().callTimeout(14L, TimeUnit.SECONDS).readTimeout(13L, TimeUnit.SECONDS).build();
    }
}
