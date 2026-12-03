package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.TimeUnit;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: VodSourceCardMetadata.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J%\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u000e¢\u0006\u0002\u0010\u000fJ\u0016\u0010\u0010\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fJ\u0018\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\u0013J\u0012\u0010\u0014\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0015\u001a\u00020\u000eH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/VodSourceCardMetadataStore;", "", "<init>", "()V", "PREFS_NAME", "", "KEY_XTREAM_EXPIRY_PREFIX", "saveXtreamExpiryEpochSeconds", "", "context", "Landroid/content/Context;", "sourceId", "", "epochSeconds", "", "(Landroid/content/Context;ILjava/lang/Long;)V", "clearSource", "getBadgeText", "source", "Lcom/gunes/tv/VodSource;", "formatExpiryBadge", "expirySeconds", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodSourceCardMetadataStore {
    public static final int $stable = 0;
    public static final VodSourceCardMetadataStore INSTANCE = new VodSourceCardMetadataStore();
    private static final String KEY_XTREAM_EXPIRY_PREFIX = "xtream_expiry_";
    private static final String PREFS_NAME = "vod_source_card_meta";

    private VodSourceCardMetadataStore() {
    }

    public final void saveXtreamExpiryEpochSeconds(Context context, int sourceId, Long epochSeconds) {
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
        if (epochSeconds == null || epochSeconds.longValue() <= 0) {
            sharedPreferences.edit().remove(KEY_XTREAM_EXPIRY_PREFIX + sourceId).apply();
            return;
        }
        sharedPreferences.edit().putLong(KEY_XTREAM_EXPIRY_PREFIX + sourceId, epochSeconds.longValue()).apply();
    }

    public final void clearSource(Context context, int sourceId) {
        Intrinsics.checkNotNullParameter(context, "context");
        context.getSharedPreferences(PREFS_NAME, 0).edit().remove(KEY_XTREAM_EXPIRY_PREFIX + sourceId).apply();
    }

    public final String getBadgeText(Context context, VodSource source) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(source, "source");
        if (source.getSourceType() != VodSource.SourceType.XTREAM) {
            return null;
        }
        Long lValueOf = Long.valueOf(context.getSharedPreferences(PREFS_NAME, 0).getLong(KEY_XTREAM_EXPIRY_PREFIX + source.getId(), 0L));
        if (lValueOf.longValue() <= 0) {
            lValueOf = null;
        }
        if (lValueOf != null) {
            return formatExpiryBadge(lValueOf.longValue());
        }
        return null;
    }

    private final String formatExpiryBadge(long expirySeconds) {
        long j = expirySeconds * 1000;
        long jCurrentTimeMillis = j - System.currentTimeMillis();
        if (jCurrentTimeMillis <= 0) {
            return "Bitti";
        }
        long days = TimeUnit.MILLISECONDS.toDays(jCurrentTimeMillis);
        if (0 <= days && days < 8) {
            if (jCurrentTimeMillis < TimeUnit.DAYS.toMillis(1L)) {
                days = 1;
            }
            return days + " gun";
        }
        return new SimpleDateFormat("d MMM", new Locale("tr", "TR")).format(new Date(j));
    }
}
