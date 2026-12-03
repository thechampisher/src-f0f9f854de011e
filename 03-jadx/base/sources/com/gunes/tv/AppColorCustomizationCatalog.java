package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;

/* JADX INFO: compiled from: AppColorPaletteManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0011\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u0017\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00180\u0017¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001a¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/AppColorCustomizationCatalog;", "", "<init>", "()V", "CHANNEL_CARD_BG", "", "CHANNEL_CARD_BORDER", "CHANNEL_CARD_TEXT", "LIST_CARD_BG", "LIST_CARD_BORDER", "LIST_CARD_TEXT", "ANNOUNCEMENT_BG", "ANNOUNCEMENT_BORDER", "ANNOUNCEMENT_TEXT", "ANNOUNCEMENT_BADGE_BG", "ANNOUNCEMENT_BADGE_TEXT", "BOTTOM_NAV_FOCUS", "BOTTOM_NAV_ACTIVE_TEXT", "BOTTOM_NAV_INACTIVE_TEXT", "CATEGORY_ACTION_ACTIVE_BG", "CATEGORY_ACTION_INACTIVE_BG", "CATEGORY_ACTION_TEXT", "settings", "", "Lcom/gunes/tv/AppColorSetting;", "getSettings", "()Ljava/util/List;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AppColorCustomizationCatalog {
    public static final AppColorCustomizationCatalog INSTANCE = new AppColorCustomizationCatalog();
    public static final String CHANNEL_CARD_BG = "channel_card_bg";
    public static final String CHANNEL_CARD_BORDER = "channel_card_border";
    public static final String CHANNEL_CARD_TEXT = "channel_card_text";
    public static final String LIST_CARD_BG = "list_card_bg";
    public static final String LIST_CARD_BORDER = "list_card_border";
    public static final String LIST_CARD_TEXT = "list_card_text";
    public static final String ANNOUNCEMENT_BG = "announcement_bg";
    public static final String ANNOUNCEMENT_BORDER = "announcement_border";
    public static final String ANNOUNCEMENT_TEXT = "announcement_text";
    public static final String ANNOUNCEMENT_BADGE_BG = "announcement_badge_bg";
    public static final String ANNOUNCEMENT_BADGE_TEXT = "announcement_badge_text";
    public static final String BOTTOM_NAV_FOCUS = "bottom_nav_focus";
    public static final String BOTTOM_NAV_ACTIVE_TEXT = "bottom_nav_active_text";
    public static final String BOTTOM_NAV_INACTIVE_TEXT = "bottom_nav_inactive_text";
    public static final String CATEGORY_ACTION_ACTIVE_BG = "category_action_active_bg";
    public static final String CATEGORY_ACTION_INACTIVE_BG = "category_action_inactive_bg";
    public static final String CATEGORY_ACTION_TEXT = "category_action_text";
    private static final List<AppColorSetting> settings = CollectionsKt.listOf((Object[]) new AppColorSetting[]{new AppColorSetting(CHANNEL_CARD_BG, R.string.settings_advanced_color_item_channel_card_background), new AppColorSetting(CHANNEL_CARD_BORDER, R.string.settings_advanced_color_item_channel_card_border), new AppColorSetting(CHANNEL_CARD_TEXT, R.string.settings_advanced_color_item_channel_card_text), new AppColorSetting(LIST_CARD_BG, R.string.settings_advanced_color_item_list_card_background), new AppColorSetting(LIST_CARD_BORDER, R.string.settings_advanced_color_item_list_card_border), new AppColorSetting(LIST_CARD_TEXT, R.string.settings_advanced_color_item_list_card_text), new AppColorSetting(ANNOUNCEMENT_BG, R.string.settings_advanced_color_item_announcement_background), new AppColorSetting(ANNOUNCEMENT_BORDER, R.string.settings_advanced_color_item_announcement_border), new AppColorSetting(ANNOUNCEMENT_TEXT, R.string.settings_advanced_color_item_announcement_text), new AppColorSetting(ANNOUNCEMENT_BADGE_BG, R.string.settings_advanced_color_item_announcement_badge_background), new AppColorSetting(ANNOUNCEMENT_BADGE_TEXT, R.string.settings_advanced_color_item_announcement_badge_text), new AppColorSetting(BOTTOM_NAV_FOCUS, R.string.settings_advanced_color_item_bottom_bar_focus), new AppColorSetting(BOTTOM_NAV_ACTIVE_TEXT, R.string.settings_advanced_color_item_bottom_bar_active_text), new AppColorSetting(BOTTOM_NAV_INACTIVE_TEXT, R.string.settings_advanced_color_item_bottom_bar_inactive_text), new AppColorSetting(CATEGORY_ACTION_ACTIVE_BG, R.string.settings_advanced_color_item_category_active_background), new AppColorSetting(CATEGORY_ACTION_INACTIVE_BG, R.string.settings_advanced_color_item_category_inactive_background), new AppColorSetting(CATEGORY_ACTION_TEXT, R.string.settings_advanced_color_item_category_text)});
    public static final int $stable = 8;

    private AppColorCustomizationCatalog() {
    }

    public final List<AppColorSetting> getSettings() {
        return settings;
    }
}
