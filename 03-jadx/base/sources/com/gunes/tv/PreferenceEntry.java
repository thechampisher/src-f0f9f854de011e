package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\b$\b\u0082\b\u0018\u00002\u00020\u0001Be\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\f\u0012\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u000e\u0012\u0010\b\u0002\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0010¢\u0006\u0004\b\u0011\u0010\u0012J\t\u0010&\u001a\u00020\u0003HÆ\u0003J\t\u0010'\u001a\u00020\u0005HÆ\u0003J\u000b\u0010(\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010)\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0019J\u0010\u0010*\u001a\u0004\u0018\u00010\nHÆ\u0003¢\u0006\u0002\u0010\u001cJ\u0010\u0010+\u001a\u0004\u0018\u00010\fHÆ\u0003¢\u0006\u0002\u0010\u001fJ\u0010\u0010,\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010\"J\u0011\u0010-\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0010HÆ\u0003Jp\u0010.\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n2\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\f2\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0010\b\u0002\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0010HÆ\u0001¢\u0006\u0002\u0010/J\u0013\u00100\u001a\u00020\u000e2\b\u00101\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00102\u001a\u00020\bHÖ\u0001J\t\u00103\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0014R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u001a\u001a\u0004\b\u0018\u0010\u0019R\u0015\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\n\n\u0002\u0010\u001d\u001a\u0004\b\u001b\u0010\u001cR\u0015\u0010\u000b\u001a\u0004\u0018\u00010\f¢\u0006\n\n\u0002\u0010 \u001a\u0004\b\u001e\u0010\u001fR\u0015\u0010\r\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010#\u001a\u0004\b!\u0010\"R\u0019\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0010¢\u0006\b\n\u0000\u001a\u0004\b$\u0010%¨\u00064"}, d2 = {"Lcom/gunes/tv/PreferenceEntry;", "", "key", "", "type", "Lcom/gunes/tv/PreferenceType;", "stringValue", "intValue", "", "longValue", "", "floatValue", "", "booleanValue", "", "stringSetValue", "", "<init>", "(Ljava/lang/String;Lcom/gunes/tv/PreferenceType;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Long;Ljava/lang/Float;Ljava/lang/Boolean;Ljava/util/List;)V", "getKey", "()Ljava/lang/String;", "getType", "()Lcom/gunes/tv/PreferenceType;", "getStringValue", "getIntValue", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getLongValue", "()Ljava/lang/Long;", "Ljava/lang/Long;", "getFloatValue", "()Ljava/lang/Float;", "Ljava/lang/Float;", "getBooleanValue", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "getStringSetValue", "()Ljava/util/List;", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "(Ljava/lang/String;Lcom/gunes/tv/PreferenceType;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Long;Ljava/lang/Float;Ljava/lang/Boolean;Ljava/util/List;)Lcom/gunes/tv/PreferenceEntry;", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class PreferenceEntry {
    private final Boolean booleanValue;
    private final Float floatValue;
    private final Integer intValue;
    private final String key;
    private final Long longValue;
    private final List<String> stringSetValue;
    private final String stringValue;
    private final PreferenceType type;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ PreferenceEntry copy$default(PreferenceEntry preferenceEntry, String str, PreferenceType preferenceType, String str2, Integer num, Long l, Float f, Boolean bool, List list, int i, Object obj) {
        if ((i & 1) != 0) {
            str = preferenceEntry.key;
        }
        if ((i & 2) != 0) {
            preferenceType = preferenceEntry.type;
        }
        if ((i & 4) != 0) {
            str2 = preferenceEntry.stringValue;
        }
        if ((i & 8) != 0) {
            num = preferenceEntry.intValue;
        }
        if ((i & 16) != 0) {
            l = preferenceEntry.longValue;
        }
        if ((i & 32) != 0) {
            f = preferenceEntry.floatValue;
        }
        if ((i & 64) != 0) {
            bool = preferenceEntry.booleanValue;
        }
        if ((i & 128) != 0) {
            list = preferenceEntry.stringSetValue;
        }
        Boolean bool2 = bool;
        List list2 = list;
        Long l2 = l;
        Float f2 = f;
        return preferenceEntry.copy(str, preferenceType, str2, num, l2, f2, bool2, list2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getKey() {
        return this.key;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final PreferenceType getType() {
        return this.type;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getStringValue() {
        return this.stringValue;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final Integer getIntValue() {
        return this.intValue;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final Long getLongValue() {
        return this.longValue;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final Float getFloatValue() {
        return this.floatValue;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final Boolean getBooleanValue() {
        return this.booleanValue;
    }

    public final List<String> component8() {
        return this.stringSetValue;
    }

    public final PreferenceEntry copy(String key, PreferenceType type, String stringValue, Integer intValue, Long longValue, Float floatValue, Boolean booleanValue, List<String> stringSetValue) {
        Intrinsics.checkNotNullParameter(key, "key");
        Intrinsics.checkNotNullParameter(type, "type");
        return new PreferenceEntry(key, type, stringValue, intValue, longValue, floatValue, booleanValue, stringSetValue);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof PreferenceEntry)) {
            return false;
        }
        PreferenceEntry preferenceEntry = (PreferenceEntry) other;
        return Intrinsics.areEqual(this.key, preferenceEntry.key) && this.type == preferenceEntry.type && Intrinsics.areEqual(this.stringValue, preferenceEntry.stringValue) && Intrinsics.areEqual(this.intValue, preferenceEntry.intValue) && Intrinsics.areEqual(this.longValue, preferenceEntry.longValue) && Intrinsics.areEqual((Object) this.floatValue, (Object) preferenceEntry.floatValue) && Intrinsics.areEqual(this.booleanValue, preferenceEntry.booleanValue) && Intrinsics.areEqual(this.stringSetValue, preferenceEntry.stringSetValue);
    }

    public int hashCode() {
        int iHashCode = ((this.key.hashCode() * 31) + this.type.hashCode()) * 31;
        String str = this.stringValue;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        Integer num = this.intValue;
        int iHashCode3 = (iHashCode2 + (num == null ? 0 : num.hashCode())) * 31;
        Long l = this.longValue;
        int iHashCode4 = (iHashCode3 + (l == null ? 0 : l.hashCode())) * 31;
        Float f = this.floatValue;
        int iHashCode5 = (iHashCode4 + (f == null ? 0 : f.hashCode())) * 31;
        Boolean bool = this.booleanValue;
        int iHashCode6 = (iHashCode5 + (bool == null ? 0 : bool.hashCode())) * 31;
        List<String> list = this.stringSetValue;
        return iHashCode6 + (list != null ? list.hashCode() : 0);
    }

    public String toString() {
        return "PreferenceEntry(key=" + this.key + ", type=" + this.type + ", stringValue=" + this.stringValue + ", intValue=" + this.intValue + ", longValue=" + this.longValue + ", floatValue=" + this.floatValue + ", booleanValue=" + this.booleanValue + ", stringSetValue=" + this.stringSetValue + ")";
    }

    public PreferenceEntry(String key, PreferenceType type, String str, Integer num, Long l, Float f, Boolean bool, List<String> list) {
        Intrinsics.checkNotNullParameter(key, "key");
        Intrinsics.checkNotNullParameter(type, "type");
        this.key = key;
        this.type = type;
        this.stringValue = str;
        this.intValue = num;
        this.longValue = l;
        this.floatValue = f;
        this.booleanValue = bool;
        this.stringSetValue = list;
    }

    public /* synthetic */ PreferenceEntry(String str, PreferenceType preferenceType, String str2, Integer num, Long l, Float f, Boolean bool, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, preferenceType, (i & 4) != 0 ? null : str2, (i & 8) != 0 ? null : num, (i & 16) != 0 ? null : l, (i & 32) != 0 ? null : f, (i & 64) != 0 ? null : bool, (i & 128) != 0 ? null : list);
    }

    public final String getKey() {
        return this.key;
    }

    public final PreferenceType getType() {
        return this.type;
    }

    public final String getStringValue() {
        return this.stringValue;
    }

    public final Integer getIntValue() {
        return this.intValue;
    }

    public final Long getLongValue() {
        return this.longValue;
    }

    public final Float getFloatValue() {
        return this.floatValue;
    }

    public final Boolean getBooleanValue() {
        return this.booleanValue;
    }

    public final List<String> getStringSetValue() {
        return this.stringSetValue;
    }
}
