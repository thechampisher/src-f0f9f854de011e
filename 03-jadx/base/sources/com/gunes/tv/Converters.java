package com.gunes.tv;

import kotlin.Metadata;

/* JADX INFO: compiled from: Database.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0014\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0007J\u0014\u0010\b\u001a\u0004\u0018\u00010\u00072\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005H\u0007¨\u0006\t"}, d2 = {"Lcom/gunes/tv/Converters;", "", "<init>", "()V", "fromSourceType", "", "value", "Lcom/gunes/tv/VodSource$SourceType;", "toSourceType", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class Converters {
    public static final int $stable = 0;

    public final String fromSourceType(VodSource.SourceType value) {
        if (value != null) {
            return value.name();
        }
        return null;
    }

    public final VodSource.SourceType toSourceType(String value) {
        if (value == null) {
            return null;
        }
        try {
            return VodSource.SourceType.valueOf(value);
        } catch (IllegalArgumentException unused) {
            return null;
        }
    }
}
