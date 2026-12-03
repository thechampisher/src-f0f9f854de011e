package com.gunes.tv;

import android.content.Context;
import androidx.media3.datasource.DataSource;
import androidx.media3.datasource.DefaultDataSource;
import androidx.media3.datasource.okhttp.OkHttpDataSource;
import androidx.media3.exoplayer.upstream.DefaultBandwidthMeter;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import okhttp3.Call;
import okhttp3.OkHttpClient;

/* JADX INFO: compiled from: ConfiguredDataSourceFactory.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u0000 \u00102\u00020\u0001:\u0001\u0010B;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0014\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\b\b\u0002\u0010\t\u001a\u00020\n¢\u0006\u0004\b\u000b\u0010\fJ\b\u0010\u000e\u001a\u00020\u000fH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010\u0007\u001a\u0004\u0018\u00010\bX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\rR\u000e\u0010\t\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/ConfiguredDataSourceFactory;", "Landroidx/media3/datasource/DataSource$Factory;", "context", "Landroid/content/Context;", "initialHeaders", "", "", "playbackRequestId", "", "isPreviewExtractor", "", "<init>", "(Landroid/content/Context;Ljava/util/Map;Ljava/lang/Long;Z)V", "Ljava/lang/Long;", "createDataSource", "Landroidx/media3/datasource/DataSource;", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ConfiguredDataSourceFactory implements DataSource.Factory {
    public static final String TAG = "ConfiguredDSFactory";
    private final Context context;
    private final Map<String, String> initialHeaders;
    private final boolean isPreviewExtractor;
    private final Long playbackRequestId;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static final OkHttpClient httpClient = AppHttpSecurityKt.newAppOkHttpBuilder().connectTimeout(15, TimeUnit.SECONDS).readTimeout(25, TimeUnit.SECONDS).followRedirects(true).followSslRedirects(true).addInterceptor(new HlsPlaylistTimeoutInterceptor()).addInterceptor(new CronetBridgeInterceptor(0 == true ? 1 : 0, 1, 0 == true ? 1 : 0)).build();
    private static final Call.Factory playbackCallFactory = AppHttpSecurityKt.buildTrustedResolverScopedCallFactory(new Function1() { // from class: com.gunes.tv.ConfiguredDataSourceFactory$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function1
        public final Object invoke(Object obj) {
            return ConfiguredDataSourceFactory.playbackCallFactory$lambda$0((OkHttpClient.Builder) obj);
        }
    });
    private static final Set<String> DISALLOWED_REQUEST_HEADERS = SetsKt.setOf((Object[]) new String[]{"host", "connection", "content-length", "transfer-encoding", "upgrade", "accept-encoding"});

    public ConfiguredDataSourceFactory(Context context, Map<String, String> map, Long l, boolean z) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.initialHeaders = map;
        this.playbackRequestId = l;
        this.isPreviewExtractor = z;
    }

    public /* synthetic */ ConfiguredDataSourceFactory(Context context, Map map, Long l, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, map, (i & 4) != 0 ? null : l, (i & 8) != 0 ? false : z);
    }

    /* JADX INFO: compiled from: ConfiguredDataSourceFactory.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J*\u0010\u000e\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u000f2\u0014\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u000fR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u00050\rX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;", "", "<init>", "()V", "TAG", "", "httpClient", "Lokhttp3/OkHttpClient;", "getHttpClient", "()Lokhttp3/OkHttpClient;", "playbackCallFactory", "Lokhttp3/Call$Factory;", "DISALLOWED_REQUEST_HEADERS", "", "sanitizeHeaders", "", "headers", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final OkHttpClient getHttpClient() {
            return ConfiguredDataSourceFactory.httpClient;
        }

        public final Map<String, String> sanitizeHeaders(Map<String, String> headers) {
            if (headers == null || headers.isEmpty()) {
                return headers;
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (Map.Entry<String, String> entry : headers.entrySet()) {
                String key = entry.getKey();
                Set set = ConfiguredDataSourceFactory.DISALLOWED_REQUEST_HEADERS;
                String lowerCase = StringsKt.trim((CharSequence) key).toString().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (!set.contains(lowerCase)) {
                    linkedHashMap.put(entry.getKey(), entry.getValue());
                }
            }
            LinkedHashMap linkedHashMap2 = linkedHashMap;
            if (linkedHashMap2.isEmpty()) {
                return null;
            }
            return linkedHashMap2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final Unit playbackCallFactory$lambda$0(OkHttpClient.Builder buildTrustedResolverScopedCallFactory) {
        Intrinsics.checkNotNullParameter(buildTrustedResolverScopedCallFactory, "$this$buildTrustedResolverScopedCallFactory");
        buildTrustedResolverScopedCallFactory.connectTimeout(15L, TimeUnit.SECONDS);
        buildTrustedResolverScopedCallFactory.readTimeout(25L, TimeUnit.SECONDS);
        buildTrustedResolverScopedCallFactory.followRedirects(true);
        buildTrustedResolverScopedCallFactory.followSslRedirects(true);
        buildTrustedResolverScopedCallFactory.addInterceptor(new HlsPlaylistTimeoutInterceptor());
        buildTrustedResolverScopedCallFactory.addInterceptor(new ObfuscatedPngHlsInterceptor());
        buildTrustedResolverScopedCallFactory.addInterceptor(new CronetBridgeInterceptor(null, 1, 0 == true ? 1 : 0));
        return Unit.INSTANCE;
    }

    @Override // androidx.media3.datasource.DataSource.Factory
    public DataSource createDataSource() {
        Map<String, String> mapSanitizeHeaders = INSTANCE.sanitizeHeaders(this.initialHeaders);
        DefaultBandwidthMeter singletonInstance = DefaultBandwidthMeter.getSingletonInstance(this.context);
        Intrinsics.checkNotNullExpressionValue(singletonInstance, "getSingletonInstance(...)");
        DefaultBandwidthMeter defaultBandwidthMeter = singletonInstance;
        OkHttpDataSource.Factory transferListener = new OkHttpDataSource.Factory(playbackCallFactory).setTransferListener(defaultBandwidthMeter);
        Intrinsics.checkNotNullExpressionValue(transferListener, "setTransferListener(...)");
        if (mapSanitizeHeaders != null && !mapSanitizeHeaders.isEmpty()) {
            transferListener.setDefaultRequestProperties(mapSanitizeHeaders);
        }
        DefaultDataSource defaultDataSourceCreateDataSource = new DefaultDataSource.Factory(this.context, transferListener).setTransferListener(defaultBandwidthMeter).createDataSource();
        Intrinsics.checkNotNullExpressionValue(defaultDataSourceCreateDataSource, "createDataSource(...)");
        return new SharedSegmentCachingDataSource(new SmartCronetDataSource(defaultDataSourceCreateDataSource, mapSanitizeHeaders, this.playbackRequestId), this.isPreviewExtractor);
    }
}
