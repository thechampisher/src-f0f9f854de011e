package com.gunes.tv;

import android.content.Context;
import android.util.TypedValue;
import androidx.core.internal.view.SupportMenu;
import com.google.firebase.analytics.FirebaseAnalytics;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppColorPaletteManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b%\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J$\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\b\b\u0001\u0010\b\u001a\u00020\u00052\b\b\u0001\u0010\t\u001a\u00020\u0005H\u0007J\"\u0010\n\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\f2\b\b\u0001\u0010\r\u001a\u00020\u0005H\u0003J\u0010\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0013\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0014\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0015\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0016\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0019\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u001a\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u001b\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u001c\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u001f\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010 \u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010!\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\"\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010#\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010$\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010%\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010&\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010'\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010(\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010)\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010*\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010+\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010,\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010-\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010.\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010/\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007J\u0018\u00100\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\fH\u0007¨\u00061"}, d2 = {"Lcom/gunes/tv/AppColors;", "", "<init>", "()V", "resolve", "", "context", "Landroid/content/Context;", "attrRes", "fallback", "custom", "key", "", "defaultColor", "background", "surface", "surfaceAlt", "surfaceOverlay", "text", "textMuted", "textHint", "textInverse", "accent", "accentContrast", "accentSoft", "focus", "border", FirebaseAnalytics.Param.SUCCESS, "warning", "danger", "scrim", "channelCardBackground", "channelCardBorder", "channelCardText", "listCardBackground", "listCardBorder", "listCardText", "announcementBackground", "announcementBorder", "announcementText", "announcementBadgeBackground", "announcementBadgeText", "bottomNavFocus", "bottomNavActiveText", "bottomNavInactiveText", "categoryActionActiveBackground", "categoryActionInactiveBackground", "categoryActionText", "defaultForCustomization", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AppColors {
    public static final int $stable = 0;
    public static final AppColors INSTANCE = new AppColors();

    private AppColors() {
    }

    public final int resolve(Context context, int attrRes, int fallback) {
        Intrinsics.checkNotNullParameter(context, "context");
        TypedValue typedValue = new TypedValue();
        if (!context.getTheme().resolveAttribute(attrRes, typedValue, true)) {
            return fallback;
        }
        if (typedValue.resourceId != 0) {
            return context.getColor(typedValue.resourceId);
        }
        return typedValue.data;
    }

    private final int custom(Context context, String key, int defaultColor) {
        return AppColorCustomizationPrefs.INSTANCE.getColor(context, key, defaultColor);
    }

    public final int background(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appBackgroundColor, -15724528);
    }

    public final int surface(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appSurfaceColor, -13882324);
    }

    public final int surfaceAlt(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appSurfaceAltColor, -14342875);
    }

    public final int surfaceOverlay(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appSurfaceOverlayColor, -872415232);
    }

    public final int text(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appTextColor, -1);
    }

    public final int textMuted(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appTextMutedColor, -5197648);
    }

    public final int textHint(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appTextHintColor, -8355712);
    }

    public final int textInverse(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appTextInverseColor, -16777216);
    }

    public final int accent(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appAccentColor, -27392);
    }

    public final int accentContrast(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appAccentContrastColor, -16777216);
    }

    public final int accentSoft(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appAccentSoftColor, -705009876);
    }

    public final int focus(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appFocusColor, -16524603);
    }

    public final int border(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appBorderColor, 1308622847);
    }

    public final int success(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appSuccessColor, -11751600);
    }

    public final int warning(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appWarningColor, -26624);
    }

    public final int danger(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appDangerColor, SupportMenu.CATEGORY_MASK);
    }

    public final int scrim(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return resolve(context, R.attr.appScrimColor, 1711276032);
    }

    public final int channelCardBackground(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.CHANNEL_CARD_BG, surfaceAlt(context));
    }

    public final int channelCardBorder(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.CHANNEL_CARD_BORDER, accentSoft(context));
    }

    public final int channelCardText(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.CHANNEL_CARD_TEXT, text(context));
    }

    public final int listCardBackground(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.LIST_CARD_BG, surface(context));
    }

    public final int listCardBorder(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.LIST_CARD_BORDER, focus(context));
    }

    public final int listCardText(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.LIST_CARD_TEXT, text(context));
    }

    public final int announcementBackground(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.ANNOUNCEMENT_BG, surfaceAlt(context));
    }

    public final int announcementBorder(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.ANNOUNCEMENT_BORDER, accent(context));
    }

    public final int announcementText(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.ANNOUNCEMENT_TEXT, text(context));
    }

    public final int announcementBadgeBackground(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.ANNOUNCEMENT_BADGE_BG, accent(context));
    }

    public final int announcementBadgeText(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.ANNOUNCEMENT_BADGE_TEXT, accentContrast(context));
    }

    public final int bottomNavFocus(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.BOTTOM_NAV_FOCUS, accentSoft(context));
    }

    public final int bottomNavActiveText(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.BOTTOM_NAV_ACTIVE_TEXT, accent(context));
    }

    public final int bottomNavInactiveText(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.BOTTOM_NAV_INACTIVE_TEXT, textMuted(context));
    }

    public final int categoryActionActiveBackground(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.CATEGORY_ACTION_ACTIVE_BG, accent(context));
    }

    public final int categoryActionInactiveBackground(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.CATEGORY_ACTION_INACTIVE_BG, surface(context));
    }

    public final int categoryActionText(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return custom(context, AppColorCustomizationCatalog.CATEGORY_ACTION_TEXT, text(context));
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final int defaultForCustomization(Context context, String key) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(key, "key");
        switch (key.hashCode()) {
            case -2114429615:
                if (key.equals(AppColorCustomizationCatalog.BOTTOM_NAV_INACTIVE_TEXT)) {
                    return bottomNavInactiveText(context);
                }
                break;
            case -1570575717:
                if (key.equals(AppColorCustomizationCatalog.LIST_CARD_TEXT)) {
                    return listCardText(context);
                }
                break;
            case -1557300618:
                if (key.equals(AppColorCustomizationCatalog.CATEGORY_ACTION_ACTIVE_BG)) {
                    return categoryActionActiveBackground(context);
                }
                break;
            case -1474592811:
                if (key.equals(AppColorCustomizationCatalog.CATEGORY_ACTION_TEXT)) {
                    return categoryActionText(context);
                }
                break;
            case -979383144:
                if (key.equals(AppColorCustomizationCatalog.CHANNEL_CARD_BG)) {
                    return channelCardBackground(context);
                }
                break;
            case -588825408:
                if (key.equals(AppColorCustomizationCatalog.CHANNEL_CARD_TEXT)) {
                    return channelCardText(context);
                }
                break;
            case -503893775:
                if (key.equals(AppColorCustomizationCatalog.CATEGORY_ACTION_INACTIVE_BG)) {
                    return categoryActionInactiveBackground(context);
                }
                break;
            case -363645645:
                if (key.equals(AppColorCustomizationCatalog.LIST_CARD_BG)) {
                    return listCardBackground(context);
                }
                break;
            case -244783835:
                if (key.equals(AppColorCustomizationCatalog.ANNOUNCEMENT_TEXT)) {
                    return announcementText(context);
                }
                break;
            case 479655460:
                if (key.equals(AppColorCustomizationCatalog.ANNOUNCEMENT_BORDER)) {
                    return announcementBorder(context);
                }
                break;
            case 568185599:
                if (key.equals(AppColorCustomizationCatalog.CHANNEL_CARD_BORDER)) {
                    return channelCardBorder(context);
                }
                break;
            case 582719382:
                if (key.equals(AppColorCustomizationCatalog.BOTTOM_NAV_ACTIVE_TEXT)) {
                    return bottomNavActiveText(context);
                }
                break;
            case 977720744:
                if (key.equals(AppColorCustomizationCatalog.BOTTOM_NAV_FOCUS)) {
                    return bottomNavFocus(context);
                }
                break;
            case 1106638401:
                if (key.equals(AppColorCustomizationCatalog.ANNOUNCEMENT_BADGE_TEXT)) {
                    return announcementBadgeText(context);
                }
                break;
            case 1449194073:
                if (key.equals(AppColorCustomizationCatalog.ANNOUNCEMENT_BADGE_BG)) {
                    return announcementBadgeBackground(context);
                }
                break;
            case 1998943770:
                if (key.equals(AppColorCustomizationCatalog.LIST_CARD_BORDER)) {
                    return listCardBorder(context);
                }
                break;
            case 2060077629:
                if (key.equals(AppColorCustomizationCatalog.ANNOUNCEMENT_BG)) {
                    return announcementBackground(context);
                }
                break;
        }
        return text(context);
    }
}
