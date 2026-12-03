package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.airbnb.lottie.LottieAnimationView;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.switchmaterial.SwitchMaterial;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentSettingsBinding implements ViewBinding {
    public final MaterialButton btnAdvancedColorCustomize;
    public final MaterialButton btnBackupExport;
    public final MaterialButton btnBackupImport;
    public final MaterialButton btnDnsTest;
    public final MaterialButton btnEarlyAccess;
    public final MaterialButton btnHomeSectionsConfig;
    public final MaterialButton btnKeyboardSelect;
    public final MaterialButton btnLanguageSelect;
    public final MaterialButton btnQuickBackup;
    public final Button btnSendEmailFeedback;
    public final MaterialButton btnSpeedTest;
    public final MaterialButton btnSubscribeRemoveAds;
    public final MaterialButton btnSubscribeRemoveAdsYearly;
    public final Button btnSupport;
    public final MaterialButton btnThemeSelect;
    public final Button btnUsageGuide;
    public final MaterialButton btnWifiTransfer;
    public final TextView chipCatAbout;
    public final TextView chipCatAppearance;
    public final TextView chipCatBackup;
    public final TextView chipCatInput;
    public final TextView chipCatSecurity;
    public final TextView headerCatAbout;
    public final TextView headerCatAppearance;
    public final TextView headerCatBackup;
    public final TextView headerCatInput;
    public final TextView headerCatSecurity;
    private final FrameLayout rootView;
    public final HorizontalScrollView scrollSettingsCategories;
    public final ScrollView settingsScrollView;
    public final LottieAnimationView supporterCrownAnimation;
    public final TextView tvAppVersion;
    public final TextView tvPrivacyOptions;
    public final TextView tvPrivacyPolicy;
    public final TextView tvSupporterThanks;
    public final SwitchMaterial vpnSwitch;

    private FragmentSettingsBinding(FrameLayout rootView, MaterialButton btnAdvancedColorCustomize, MaterialButton btnBackupExport, MaterialButton btnBackupImport, MaterialButton btnDnsTest, MaterialButton btnEarlyAccess, MaterialButton btnHomeSectionsConfig, MaterialButton btnKeyboardSelect, MaterialButton btnLanguageSelect, MaterialButton btnQuickBackup, Button btnSendEmailFeedback, MaterialButton btnSpeedTest, MaterialButton btnSubscribeRemoveAds, MaterialButton btnSubscribeRemoveAdsYearly, Button btnSupport, MaterialButton btnThemeSelect, Button btnUsageGuide, MaterialButton btnWifiTransfer, TextView chipCatAbout, TextView chipCatAppearance, TextView chipCatBackup, TextView chipCatInput, TextView chipCatSecurity, TextView headerCatAbout, TextView headerCatAppearance, TextView headerCatBackup, TextView headerCatInput, TextView headerCatSecurity, HorizontalScrollView scrollSettingsCategories, ScrollView settingsScrollView, LottieAnimationView supporterCrownAnimation, TextView tvAppVersion, TextView tvPrivacyOptions, TextView tvPrivacyPolicy, TextView tvSupporterThanks, SwitchMaterial vpnSwitch) {
        this.rootView = rootView;
        this.btnAdvancedColorCustomize = btnAdvancedColorCustomize;
        this.btnBackupExport = btnBackupExport;
        this.btnBackupImport = btnBackupImport;
        this.btnDnsTest = btnDnsTest;
        this.btnEarlyAccess = btnEarlyAccess;
        this.btnHomeSectionsConfig = btnHomeSectionsConfig;
        this.btnKeyboardSelect = btnKeyboardSelect;
        this.btnLanguageSelect = btnLanguageSelect;
        this.btnQuickBackup = btnQuickBackup;
        this.btnSendEmailFeedback = btnSendEmailFeedback;
        this.btnSpeedTest = btnSpeedTest;
        this.btnSubscribeRemoveAds = btnSubscribeRemoveAds;
        this.btnSubscribeRemoveAdsYearly = btnSubscribeRemoveAdsYearly;
        this.btnSupport = btnSupport;
        this.btnThemeSelect = btnThemeSelect;
        this.btnUsageGuide = btnUsageGuide;
        this.btnWifiTransfer = btnWifiTransfer;
        this.chipCatAbout = chipCatAbout;
        this.chipCatAppearance = chipCatAppearance;
        this.chipCatBackup = chipCatBackup;
        this.chipCatInput = chipCatInput;
        this.chipCatSecurity = chipCatSecurity;
        this.headerCatAbout = headerCatAbout;
        this.headerCatAppearance = headerCatAppearance;
        this.headerCatBackup = headerCatBackup;
        this.headerCatInput = headerCatInput;
        this.headerCatSecurity = headerCatSecurity;
        this.scrollSettingsCategories = scrollSettingsCategories;
        this.settingsScrollView = settingsScrollView;
        this.supporterCrownAnimation = supporterCrownAnimation;
        this.tvAppVersion = tvAppVersion;
        this.tvPrivacyOptions = tvPrivacyOptions;
        this.tvPrivacyPolicy = tvPrivacyPolicy;
        this.tvSupporterThanks = tvSupporterThanks;
        this.vpnSwitch = vpnSwitch;
    }

    @Override // androidx.viewbinding.ViewBinding
    public FrameLayout getRoot() {
        return this.rootView;
    }

    public static FragmentSettingsBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentSettingsBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_settings, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentSettingsBinding bind(View rootView) {
        int i = R.id.btn_advanced_color_customize;
        MaterialButton materialButton = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
        if (materialButton != null) {
            i = R.id.btn_backup_export;
            MaterialButton materialButton2 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
            if (materialButton2 != null) {
                i = R.id.btn_backup_import;
                MaterialButton materialButton3 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                if (materialButton3 != null) {
                    i = R.id.btn_dns_test;
                    MaterialButton materialButton4 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                    if (materialButton4 != null) {
                        i = R.id.btn_early_access;
                        MaterialButton materialButton5 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                        if (materialButton5 != null) {
                            i = R.id.btn_home_sections_config;
                            MaterialButton materialButton6 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                            if (materialButton6 != null) {
                                i = R.id.btn_keyboard_select;
                                MaterialButton materialButton7 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                if (materialButton7 != null) {
                                    i = R.id.btn_language_select;
                                    MaterialButton materialButton8 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                    if (materialButton8 != null) {
                                        i = R.id.btn_quick_backup;
                                        MaterialButton materialButton9 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                        if (materialButton9 != null) {
                                            i = R.id.btn_send_email_feedback;
                                            Button button = (Button) ViewBindings.findChildViewById(rootView, i);
                                            if (button != null) {
                                                i = R.id.btn_speed_test;
                                                MaterialButton materialButton10 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                                if (materialButton10 != null) {
                                                    i = R.id.btn_subscribe_remove_ads;
                                                    MaterialButton materialButton11 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                                    if (materialButton11 != null) {
                                                        i = R.id.btn_subscribe_remove_ads_yearly;
                                                        MaterialButton materialButton12 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                                        if (materialButton12 != null) {
                                                            i = R.id.btn_support;
                                                            Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                            if (button2 != null) {
                                                                i = R.id.btn_theme_select;
                                                                MaterialButton materialButton13 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                                                if (materialButton13 != null) {
                                                                    i = R.id.btn_usage_guide;
                                                                    Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                                    if (button3 != null) {
                                                                        i = R.id.btn_wifi_transfer;
                                                                        MaterialButton materialButton14 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                                                        if (materialButton14 != null) {
                                                                            i = R.id.chip_cat_about;
                                                                            TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                            if (textView != null) {
                                                                                i = R.id.chip_cat_appearance;
                                                                                TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                if (textView2 != null) {
                                                                                    i = R.id.chip_cat_backup;
                                                                                    TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (textView3 != null) {
                                                                                        i = R.id.chip_cat_input;
                                                                                        TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (textView4 != null) {
                                                                                            i = R.id.chip_cat_security;
                                                                                            TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (textView5 != null) {
                                                                                                i = R.id.header_cat_about;
                                                                                                TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (textView6 != null) {
                                                                                                    i = R.id.header_cat_appearance;
                                                                                                    TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (textView7 != null) {
                                                                                                        i = R.id.header_cat_backup;
                                                                                                        TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                        if (textView8 != null) {
                                                                                                            i = R.id.header_cat_input;
                                                                                                            TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                            if (textView9 != null) {
                                                                                                                i = R.id.header_cat_security;
                                                                                                                TextView textView10 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                if (textView10 != null) {
                                                                                                                    i = R.id.scroll_settings_categories;
                                                                                                                    HorizontalScrollView horizontalScrollView = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                    if (horizontalScrollView != null) {
                                                                                                                        i = R.id.settings_scroll_view;
                                                                                                                        ScrollView scrollView = (ScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                        if (scrollView != null) {
                                                                                                                            i = R.id.supporter_crown_animation;
                                                                                                                            LottieAnimationView lottieAnimationView = (LottieAnimationView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                            if (lottieAnimationView != null) {
                                                                                                                                i = R.id.tv_app_version;
                                                                                                                                TextView textView11 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                if (textView11 != null) {
                                                                                                                                    i = R.id.tv_privacy_options;
                                                                                                                                    TextView textView12 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                    if (textView12 != null) {
                                                                                                                                        i = R.id.tv_privacy_policy;
                                                                                                                                        TextView textView13 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                        if (textView13 != null) {
                                                                                                                                            i = R.id.tv_supporter_thanks;
                                                                                                                                            TextView textView14 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                            if (textView14 != null) {
                                                                                                                                                i = R.id.vpn_switch;
                                                                                                                                                SwitchMaterial switchMaterial = (SwitchMaterial) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                if (switchMaterial != null) {
                                                                                                                                                    return new FragmentSettingsBinding((FrameLayout) rootView, materialButton, materialButton2, materialButton3, materialButton4, materialButton5, materialButton6, materialButton7, materialButton8, materialButton9, button, materialButton10, materialButton11, materialButton12, button2, materialButton13, button3, materialButton14, textView, textView2, textView3, textView4, textView5, textView6, textView7, textView8, textView9, textView10, horizontalScrollView, scrollView, lottieAnimationView, textView11, textView12, textView13, textView14, switchMaterial);
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
