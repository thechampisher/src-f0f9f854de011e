package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentWebBrowserBinding implements ViewBinding {
    public final ProgressBar browserProgressBar;
    public final FrameLayout browserRoot;
    public final LinearLayout browserTopBar;
    public final FrameLayout browserWebviewContainer;
    public final ImageButton btnAddBrowserTab;
    public final AppCompatButton btnAddShortcutChip;
    public final ImageButton btnBrowserAdblock;
    public final ImageButton btnBrowserBack;
    public final ImageButton btnBrowserBookmark;
    public final ImageButton btnBrowserBookmarksList;
    public final ImageButton btnBrowserDesktopToggle;
    public final TextView btnBrowserDownloadAction;
    public final ImageButton btnBrowserDownloadCancel;
    public final ImageButton btnBrowserForward;
    public final ImageButton btnBrowserFullscreen;
    public final ImageButton btnBrowserGo;
    public final ImageButton btnBrowserHistory;
    public final ImageButton btnBrowserHome;
    public final ImageButton btnBrowserIncognito;
    public final LinearLayout btnBrowserMouse;
    public final ImageButton btnBrowserQuickActions;
    public final ImageButton btnBrowserRefresh;
    public final TextView btnBrowserZoom;
    public final Button btnCancelExtract;
    public final ImageButton btnClearUrl;
    public final ImageView btnDownloadInFab;
    public final ImageButton btnExitFullscreen;
    public final LinearLayout btnPlayInPlayer;
    public final View dividerFabDownload;
    public final EditText etBrowserUrl;
    public final ImageView ivBrowserDownloadIcon;
    public final ImageView ivBrowserGlobe;
    public final ImageView ivBrowserMouseIcon;
    public final ImageView ivMouseCursor;
    public final ImageView ivPlayIcon;
    public final LinearLayout layoutActionButtons;
    public final LinearLayout layoutBrowserDownloadInfo;
    public final LinearLayout layoutBrowserDownloadStrip;
    public final LinearLayout layoutBrowserTabs;
    public final FrameLayout layoutBtnBrowserTabs;
    public final FrameLayout layoutExtractingOverlay;
    public final LinearLayout layoutMouseHud;
    public final FrameLayout layoutMouseOverlay;
    public final LinearLayout layoutNavButtons;
    public final LinearLayout layoutPlayInFab;
    public final LinearLayout layoutPortraitButtonsHost;
    public final LinearLayout layoutShortcutChips;
    public final LinearLayout layoutTabBarRow;
    public final LinearLayout layoutTopBarPortraitRow;
    public final LinearLayout layoutTopBarSingleRow;
    public final LinearLayout layoutUrlBarContainer;
    public final ProgressBar pbBrowserDownload;
    private final FrameLayout rootView;
    public final HorizontalScrollView scrollBrowserTabs;
    public final HorizontalScrollView scrollPortraitButtons;
    public final FrameLayout slotUrlBarLandscape;
    public final FrameLayout slotUrlBarPortrait;
    public final TextView tvBrowserDownloadStats;
    public final TextView tvBrowserDownloadTitle;
    public final TextView tvBrowserMouseLabel;
    public final TextView tvBrowserTabCount;
    public final TextView tvDetectedBadge;
    public final TextView tvExtractingSubtitle;
    public final TextView tvExtractingTitle;
    public final TextView tvIncognitoBadge;
    public final TextView tvPlayButtonText;

    private FragmentWebBrowserBinding(FrameLayout rootView, ProgressBar browserProgressBar, FrameLayout browserRoot, LinearLayout browserTopBar, FrameLayout browserWebviewContainer, ImageButton btnAddBrowserTab, AppCompatButton btnAddShortcutChip, ImageButton btnBrowserAdblock, ImageButton btnBrowserBack, ImageButton btnBrowserBookmark, ImageButton btnBrowserBookmarksList, ImageButton btnBrowserDesktopToggle, TextView btnBrowserDownloadAction, ImageButton btnBrowserDownloadCancel, ImageButton btnBrowserForward, ImageButton btnBrowserFullscreen, ImageButton btnBrowserGo, ImageButton btnBrowserHistory, ImageButton btnBrowserHome, ImageButton btnBrowserIncognito, LinearLayout btnBrowserMouse, ImageButton btnBrowserQuickActions, ImageButton btnBrowserRefresh, TextView btnBrowserZoom, Button btnCancelExtract, ImageButton btnClearUrl, ImageView btnDownloadInFab, ImageButton btnExitFullscreen, LinearLayout btnPlayInPlayer, View dividerFabDownload, EditText etBrowserUrl, ImageView ivBrowserDownloadIcon, ImageView ivBrowserGlobe, ImageView ivBrowserMouseIcon, ImageView ivMouseCursor, ImageView ivPlayIcon, LinearLayout layoutActionButtons, LinearLayout layoutBrowserDownloadInfo, LinearLayout layoutBrowserDownloadStrip, LinearLayout layoutBrowserTabs, FrameLayout layoutBtnBrowserTabs, FrameLayout layoutExtractingOverlay, LinearLayout layoutMouseHud, FrameLayout layoutMouseOverlay, LinearLayout layoutNavButtons, LinearLayout layoutPlayInFab, LinearLayout layoutPortraitButtonsHost, LinearLayout layoutShortcutChips, LinearLayout layoutTabBarRow, LinearLayout layoutTopBarPortraitRow, LinearLayout layoutTopBarSingleRow, LinearLayout layoutUrlBarContainer, ProgressBar pbBrowserDownload, HorizontalScrollView scrollBrowserTabs, HorizontalScrollView scrollPortraitButtons, FrameLayout slotUrlBarLandscape, FrameLayout slotUrlBarPortrait, TextView tvBrowserDownloadStats, TextView tvBrowserDownloadTitle, TextView tvBrowserMouseLabel, TextView tvBrowserTabCount, TextView tvDetectedBadge, TextView tvExtractingSubtitle, TextView tvExtractingTitle, TextView tvIncognitoBadge, TextView tvPlayButtonText) {
        this.rootView = rootView;
        this.browserProgressBar = browserProgressBar;
        this.browserRoot = browserRoot;
        this.browserTopBar = browserTopBar;
        this.browserWebviewContainer = browserWebviewContainer;
        this.btnAddBrowserTab = btnAddBrowserTab;
        this.btnAddShortcutChip = btnAddShortcutChip;
        this.btnBrowserAdblock = btnBrowserAdblock;
        this.btnBrowserBack = btnBrowserBack;
        this.btnBrowserBookmark = btnBrowserBookmark;
        this.btnBrowserBookmarksList = btnBrowserBookmarksList;
        this.btnBrowserDesktopToggle = btnBrowserDesktopToggle;
        this.btnBrowserDownloadAction = btnBrowserDownloadAction;
        this.btnBrowserDownloadCancel = btnBrowserDownloadCancel;
        this.btnBrowserForward = btnBrowserForward;
        this.btnBrowserFullscreen = btnBrowserFullscreen;
        this.btnBrowserGo = btnBrowserGo;
        this.btnBrowserHistory = btnBrowserHistory;
        this.btnBrowserHome = btnBrowserHome;
        this.btnBrowserIncognito = btnBrowserIncognito;
        this.btnBrowserMouse = btnBrowserMouse;
        this.btnBrowserQuickActions = btnBrowserQuickActions;
        this.btnBrowserRefresh = btnBrowserRefresh;
        this.btnBrowserZoom = btnBrowserZoom;
        this.btnCancelExtract = btnCancelExtract;
        this.btnClearUrl = btnClearUrl;
        this.btnDownloadInFab = btnDownloadInFab;
        this.btnExitFullscreen = btnExitFullscreen;
        this.btnPlayInPlayer = btnPlayInPlayer;
        this.dividerFabDownload = dividerFabDownload;
        this.etBrowserUrl = etBrowserUrl;
        this.ivBrowserDownloadIcon = ivBrowserDownloadIcon;
        this.ivBrowserGlobe = ivBrowserGlobe;
        this.ivBrowserMouseIcon = ivBrowserMouseIcon;
        this.ivMouseCursor = ivMouseCursor;
        this.ivPlayIcon = ivPlayIcon;
        this.layoutActionButtons = layoutActionButtons;
        this.layoutBrowserDownloadInfo = layoutBrowserDownloadInfo;
        this.layoutBrowserDownloadStrip = layoutBrowserDownloadStrip;
        this.layoutBrowserTabs = layoutBrowserTabs;
        this.layoutBtnBrowserTabs = layoutBtnBrowserTabs;
        this.layoutExtractingOverlay = layoutExtractingOverlay;
        this.layoutMouseHud = layoutMouseHud;
        this.layoutMouseOverlay = layoutMouseOverlay;
        this.layoutNavButtons = layoutNavButtons;
        this.layoutPlayInFab = layoutPlayInFab;
        this.layoutPortraitButtonsHost = layoutPortraitButtonsHost;
        this.layoutShortcutChips = layoutShortcutChips;
        this.layoutTabBarRow = layoutTabBarRow;
        this.layoutTopBarPortraitRow = layoutTopBarPortraitRow;
        this.layoutTopBarSingleRow = layoutTopBarSingleRow;
        this.layoutUrlBarContainer = layoutUrlBarContainer;
        this.pbBrowserDownload = pbBrowserDownload;
        this.scrollBrowserTabs = scrollBrowserTabs;
        this.scrollPortraitButtons = scrollPortraitButtons;
        this.slotUrlBarLandscape = slotUrlBarLandscape;
        this.slotUrlBarPortrait = slotUrlBarPortrait;
        this.tvBrowserDownloadStats = tvBrowserDownloadStats;
        this.tvBrowserDownloadTitle = tvBrowserDownloadTitle;
        this.tvBrowserMouseLabel = tvBrowserMouseLabel;
        this.tvBrowserTabCount = tvBrowserTabCount;
        this.tvDetectedBadge = tvDetectedBadge;
        this.tvExtractingSubtitle = tvExtractingSubtitle;
        this.tvExtractingTitle = tvExtractingTitle;
        this.tvIncognitoBadge = tvIncognitoBadge;
        this.tvPlayButtonText = tvPlayButtonText;
    }

    @Override // androidx.viewbinding.ViewBinding
    public FrameLayout getRoot() {
        return this.rootView;
    }

    public static FragmentWebBrowserBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentWebBrowserBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_web_browser, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentWebBrowserBinding bind(View rootView) {
        View viewFindChildViewById;
        int i = R.id.browser_progress_bar;
        ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
        if (progressBar != null) {
            FrameLayout frameLayout = (FrameLayout) rootView;
            i = R.id.browser_top_bar;
            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
            if (linearLayout != null) {
                i = R.id.browser_webview_container;
                FrameLayout frameLayout2 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                if (frameLayout2 != null) {
                    i = R.id.btn_add_browser_tab;
                    ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                    if (imageButton != null) {
                        i = R.id.btn_add_shortcut_chip;
                        AppCompatButton appCompatButton = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
                        if (appCompatButton != null) {
                            i = R.id.btn_browser_adblock;
                            ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                            if (imageButton2 != null) {
                                i = R.id.btn_browser_back;
                                ImageButton imageButton3 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                if (imageButton3 != null) {
                                    i = R.id.btn_browser_bookmark;
                                    ImageButton imageButton4 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                    if (imageButton4 != null) {
                                        i = R.id.btn_browser_bookmarks_list;
                                        ImageButton imageButton5 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                        if (imageButton5 != null) {
                                            i = R.id.btn_browser_desktop_toggle;
                                            ImageButton imageButton6 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                            if (imageButton6 != null) {
                                                i = R.id.btn_browser_download_action;
                                                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                if (textView != null) {
                                                    i = R.id.btn_browser_download_cancel;
                                                    ImageButton imageButton7 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                    if (imageButton7 != null) {
                                                        i = R.id.btn_browser_forward;
                                                        ImageButton imageButton8 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                        if (imageButton8 != null) {
                                                            i = R.id.btn_browser_fullscreen;
                                                            ImageButton imageButton9 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                            if (imageButton9 != null) {
                                                                i = R.id.btn_browser_go;
                                                                ImageButton imageButton10 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                if (imageButton10 != null) {
                                                                    i = R.id.btn_browser_history;
                                                                    ImageButton imageButton11 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                    if (imageButton11 != null) {
                                                                        i = R.id.btn_browser_home;
                                                                        ImageButton imageButton12 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                        if (imageButton12 != null) {
                                                                            i = R.id.btn_browser_incognito;
                                                                            ImageButton imageButton13 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                            if (imageButton13 != null) {
                                                                                i = R.id.btn_browser_mouse;
                                                                                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                if (linearLayout2 != null) {
                                                                                    i = R.id.btn_browser_quick_actions;
                                                                                    ImageButton imageButton14 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (imageButton14 != null) {
                                                                                        i = R.id.btn_browser_refresh;
                                                                                        ImageButton imageButton15 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (imageButton15 != null) {
                                                                                            i = R.id.btn_browser_zoom;
                                                                                            TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (textView2 != null) {
                                                                                                i = R.id.btn_cancel_extract;
                                                                                                Button button = (Button) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (button != null) {
                                                                                                    i = R.id.btn_clear_url;
                                                                                                    ImageButton imageButton16 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (imageButton16 != null) {
                                                                                                        i = R.id.btn_download_in_fab;
                                                                                                        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                        if (imageView != null) {
                                                                                                            i = R.id.btn_exit_fullscreen;
                                                                                                            ImageButton imageButton17 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                                                            if (imageButton17 != null) {
                                                                                                                i = R.id.btn_play_in_player;
                                                                                                                LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                if (linearLayout3 != null && (viewFindChildViewById = ViewBindings.findChildViewById(rootView, (i = R.id.divider_fab_download))) != null) {
                                                                                                                    i = R.id.et_browser_url;
                                                                                                                    EditText editText = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                    if (editText != null) {
                                                                                                                        i = R.id.iv_browser_download_icon;
                                                                                                                        ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                        if (imageView2 != null) {
                                                                                                                            i = R.id.iv_browser_globe;
                                                                                                                            ImageView imageView3 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                            if (imageView3 != null) {
                                                                                                                                i = R.id.iv_browser_mouse_icon;
                                                                                                                                ImageView imageView4 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                if (imageView4 != null) {
                                                                                                                                    i = R.id.iv_mouse_cursor;
                                                                                                                                    ImageView imageView5 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                    if (imageView5 != null) {
                                                                                                                                        i = R.id.iv_play_icon;
                                                                                                                                        ImageView imageView6 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                        if (imageView6 != null) {
                                                                                                                                            i = R.id.layout_action_buttons;
                                                                                                                                            LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                            if (linearLayout4 != null) {
                                                                                                                                                i = R.id.layout_browser_download_info;
                                                                                                                                                LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                if (linearLayout5 != null) {
                                                                                                                                                    i = R.id.layout_browser_download_strip;
                                                                                                                                                    LinearLayout linearLayout6 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                    if (linearLayout6 != null) {
                                                                                                                                                        i = R.id.layout_browser_tabs;
                                                                                                                                                        LinearLayout linearLayout7 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                        if (linearLayout7 != null) {
                                                                                                                                                            i = R.id.layout_btn_browser_tabs;
                                                                                                                                                            FrameLayout frameLayout3 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                            if (frameLayout3 != null) {
                                                                                                                                                                i = R.id.layout_extracting_overlay;
                                                                                                                                                                FrameLayout frameLayout4 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                if (frameLayout4 != null) {
                                                                                                                                                                    i = R.id.layout_mouse_hud;
                                                                                                                                                                    LinearLayout linearLayout8 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                    if (linearLayout8 != null) {
                                                                                                                                                                        i = R.id.layout_mouse_overlay;
                                                                                                                                                                        FrameLayout frameLayout5 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                        if (frameLayout5 != null) {
                                                                                                                                                                            i = R.id.layout_nav_buttons;
                                                                                                                                                                            LinearLayout linearLayout9 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                            if (linearLayout9 != null) {
                                                                                                                                                                                i = R.id.layout_play_in_fab;
                                                                                                                                                                                LinearLayout linearLayout10 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                if (linearLayout10 != null) {
                                                                                                                                                                                    i = R.id.layout_portrait_buttons_host;
                                                                                                                                                                                    LinearLayout linearLayout11 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                    if (linearLayout11 != null) {
                                                                                                                                                                                        i = R.id.layout_shortcut_chips;
                                                                                                                                                                                        LinearLayout linearLayout12 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                        if (linearLayout12 != null) {
                                                                                                                                                                                            i = R.id.layout_tab_bar_row;
                                                                                                                                                                                            LinearLayout linearLayout13 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                            if (linearLayout13 != null) {
                                                                                                                                                                                                i = R.id.layout_top_bar_portrait_row;
                                                                                                                                                                                                LinearLayout linearLayout14 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                if (linearLayout14 != null) {
                                                                                                                                                                                                    i = R.id.layout_top_bar_single_row;
                                                                                                                                                                                                    LinearLayout linearLayout15 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                    if (linearLayout15 != null) {
                                                                                                                                                                                                        i = R.id.layout_url_bar_container;
                                                                                                                                                                                                        LinearLayout linearLayout16 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                        if (linearLayout16 != null) {
                                                                                                                                                                                                            i = R.id.pb_browser_download;
                                                                                                                                                                                                            ProgressBar progressBar2 = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                            if (progressBar2 != null) {
                                                                                                                                                                                                                i = R.id.scroll_browser_tabs;
                                                                                                                                                                                                                HorizontalScrollView horizontalScrollView = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                if (horizontalScrollView != null) {
                                                                                                                                                                                                                    i = R.id.scroll_portrait_buttons;
                                                                                                                                                                                                                    HorizontalScrollView horizontalScrollView2 = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                    if (horizontalScrollView2 != null) {
                                                                                                                                                                                                                        i = R.id.slot_url_bar_landscape;
                                                                                                                                                                                                                        FrameLayout frameLayout6 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                        if (frameLayout6 != null) {
                                                                                                                                                                                                                            i = R.id.slot_url_bar_portrait;
                                                                                                                                                                                                                            FrameLayout frameLayout7 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                            if (frameLayout7 != null) {
                                                                                                                                                                                                                                i = R.id.tv_browser_download_stats;
                                                                                                                                                                                                                                TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                if (textView3 != null) {
                                                                                                                                                                                                                                    i = R.id.tv_browser_download_title;
                                                                                                                                                                                                                                    TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                    if (textView4 != null) {
                                                                                                                                                                                                                                        i = R.id.tv_browser_mouse_label;
                                                                                                                                                                                                                                        TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                        if (textView5 != null) {
                                                                                                                                                                                                                                            i = R.id.tv_browser_tab_count;
                                                                                                                                                                                                                                            TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                            if (textView6 != null) {
                                                                                                                                                                                                                                                i = R.id.tv_detected_badge;
                                                                                                                                                                                                                                                TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                if (textView7 != null) {
                                                                                                                                                                                                                                                    i = R.id.tv_extracting_subtitle;
                                                                                                                                                                                                                                                    TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                    if (textView8 != null) {
                                                                                                                                                                                                                                                        i = R.id.tv_extracting_title;
                                                                                                                                                                                                                                                        TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                        if (textView9 != null) {
                                                                                                                                                                                                                                                            i = R.id.tv_incognito_badge;
                                                                                                                                                                                                                                                            TextView textView10 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                            if (textView10 != null) {
                                                                                                                                                                                                                                                                i = R.id.tv_play_button_text;
                                                                                                                                                                                                                                                                TextView textView11 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                if (textView11 != null) {
                                                                                                                                                                                                                                                                    return new FragmentWebBrowserBinding(frameLayout, progressBar, frameLayout, linearLayout, frameLayout2, imageButton, appCompatButton, imageButton2, imageButton3, imageButton4, imageButton5, imageButton6, textView, imageButton7, imageButton8, imageButton9, imageButton10, imageButton11, imageButton12, imageButton13, linearLayout2, imageButton14, imageButton15, textView2, button, imageButton16, imageView, imageButton17, linearLayout3, viewFindChildViewById, editText, imageView2, imageView3, imageView4, imageView5, imageView6, linearLayout4, linearLayout5, linearLayout6, linearLayout7, frameLayout3, frameLayout4, linearLayout8, frameLayout5, linearLayout9, linearLayout10, linearLayout11, linearLayout12, linearLayout13, linearLayout14, linearLayout15, linearLayout16, progressBar2, horizontalScrollView, horizontalScrollView2, frameLayout6, frameLayout7, textView3, textView4, textView5, textView6, textView7, textView8, textView9, textView10, textView11);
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
