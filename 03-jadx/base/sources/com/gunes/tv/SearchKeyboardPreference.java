package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SearchKeyboardPreference.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u000bJ\u000e\u0010\f\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000bJ\u0016\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/SearchKeyboardPreference;", "", "<init>", "()V", "PREFS_NAME", "", "KEY_KEYBOARD_TYPE", "TYPE_APP", "TYPE_SYSTEM", "getKeyboardType", "context", "Landroid/content/Context;", "isSystemKeyboard", "", "setKeyboardType", "", "type", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SearchKeyboardPreference {
    public static final int $stable = 0;
    public static final SearchKeyboardPreference INSTANCE = new SearchKeyboardPreference();
    private static final String KEY_KEYBOARD_TYPE = "search_keyboard_type";
    private static final String PREFS_NAME = "AppSettings";
    public static final String TYPE_APP = "app";
    public static final String TYPE_SYSTEM = "system";

    private SearchKeyboardPreference() {
    }

    public final String getKeyboardType(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        String string = sharedPreferences.getString(KEY_KEYBOARD_TYPE, TYPE_APP);
        return string == null ? TYPE_APP : string;
    }

    public final boolean isSystemKeyboard(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return Intrinsics.areEqual(getKeyboardType(context), "system");
    }

    public final void setKeyboardType(Context context, String type) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(type, "type");
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        sharedPreferences.edit().putString(KEY_KEYBOARD_TYPE, type).apply();
    }
}
