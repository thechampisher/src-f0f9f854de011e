package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.GridLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.google.android.material.textfield.TextInputEditText;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentAddVodSourceBinding implements ViewBinding {
    public final ScrollView addVodScrollView;
    public final Button btnAddDizipal;
    public final Button btnAddM3u8;
    public final Button btnAddMacVod;
    public final Button btnAddMediaHubVod;
    public final Button btnAddXtream;
    public final Button btnBulkAddVod;
    public final Button btnClipboardDetectVod;
    public final Button btnPlayDirectMedia;
    public final Button btnSelectDirectMediaFile;
    public final Button btnSelectDizipalFile;
    public final Button btnSelectM3u8FileVod;
    public final LinearLayout btnToggleOptionalHeaders;
    public final MaterialCardView cardActiveFormVod;
    public final MaterialCardView cardSourceBulkVod;
    public final MaterialCardView cardSourceDirectVod;
    public final MaterialCardView cardSourceM3uVod;
    public final MaterialCardView cardSourceMacVod;
    public final MaterialCardView cardSourceMediahubVod;
    public final MaterialCardView cardSourceXtreamVod;
    public final TextView chipFormatHtmlVod;
    public final TextView chipFormatJsonVod;
    public final TextView chipFormatM3uVod;
    public final LinearLayout contentBulkVod;
    public final LinearLayout contentDirectMedia;
    public final LinearLayout contentDizipal;
    public final LinearLayout contentM3u;
    public final LinearLayout contentMacVod;
    public final LinearLayout contentMediaHubVod;
    public final LinearLayout contentXtream;
    public final TextInputEditText etBulkUserVod;
    public final TextInputEditText etDirectMediaName;
    public final TextInputEditText etDirectMediaUrl;
    public final EditText etDizipalName;
    public final EditText etDizipalUrl;
    public final TextInputEditText etM3u8Name;
    public final TextInputEditText etM3u8Url;
    public final TextInputEditText etMacVodAddress;
    public final TextInputEditText etMacVodName;
    public final TextInputEditText etMacVodPortalUrl;
    public final TextInputEditText etMediaHubVodName;
    public final TextInputEditText etMediaHubVodUrl;
    public final TextInputEditText etOrigin;
    public final TextInputEditText etPosterUrl;
    public final TextInputEditText etReferer;
    public final TextInputEditText etUserAgent;
    public final TextInputEditText etXtreamName;
    public final TextInputEditText etXtreamPassword;
    public final TextInputEditText etXtreamServer;
    public final TextInputEditText etXtreamUsername;
    public final GridLayout gridSourceCardsVod;
    public final TextView headerBulkVod;
    public final TextView headerDirectMedia;
    public final TextView headerDizipal;
    public final TextView headerM3u8;
    public final TextView headerMacVod;
    public final TextView headerMediaHubVod;
    public final TextView headerXtream;
    public final TextView headersChevron;
    public final LinearLayout layoutOptionalHeaders;
    public final LinearLayout optionalHeadersBox;
    private final ScrollView rootView;
    public final TextView tvStatusBulkVod;
    public final TextView tvStatusDirectVod;
    public final TextView tvStatusM3uVod;
    public final TextView tvStatusMacVod;
    public final TextView tvStatusMediahubVod;
    public final TextView tvStatusXtreamVod;
    public final TextView tvTopBannerSubtitleVod;
    public final TextView tvTopBannerTitleVod;

    private FragmentAddVodSourceBinding(ScrollView rootView, ScrollView addVodScrollView, Button btnAddDizipal, Button btnAddM3u8, Button btnAddMacVod, Button btnAddMediaHubVod, Button btnAddXtream, Button btnBulkAddVod, Button btnClipboardDetectVod, Button btnPlayDirectMedia, Button btnSelectDirectMediaFile, Button btnSelectDizipalFile, Button btnSelectM3u8FileVod, LinearLayout btnToggleOptionalHeaders, MaterialCardView cardActiveFormVod, MaterialCardView cardSourceBulkVod, MaterialCardView cardSourceDirectVod, MaterialCardView cardSourceM3uVod, MaterialCardView cardSourceMacVod, MaterialCardView cardSourceMediahubVod, MaterialCardView cardSourceXtreamVod, TextView chipFormatHtmlVod, TextView chipFormatJsonVod, TextView chipFormatM3uVod, LinearLayout contentBulkVod, LinearLayout contentDirectMedia, LinearLayout contentDizipal, LinearLayout contentM3u, LinearLayout contentMacVod, LinearLayout contentMediaHubVod, LinearLayout contentXtream, TextInputEditText etBulkUserVod, TextInputEditText etDirectMediaName, TextInputEditText etDirectMediaUrl, EditText etDizipalName, EditText etDizipalUrl, TextInputEditText etM3u8Name, TextInputEditText etM3u8Url, TextInputEditText etMacVodAddress, TextInputEditText etMacVodName, TextInputEditText etMacVodPortalUrl, TextInputEditText etMediaHubVodName, TextInputEditText etMediaHubVodUrl, TextInputEditText etOrigin, TextInputEditText etPosterUrl, TextInputEditText etReferer, TextInputEditText etUserAgent, TextInputEditText etXtreamName, TextInputEditText etXtreamPassword, TextInputEditText etXtreamServer, TextInputEditText etXtreamUsername, GridLayout gridSourceCardsVod, TextView headerBulkVod, TextView headerDirectMedia, TextView headerDizipal, TextView headerM3u8, TextView headerMacVod, TextView headerMediaHubVod, TextView headerXtream, TextView headersChevron, LinearLayout layoutOptionalHeaders, LinearLayout optionalHeadersBox, TextView tvStatusBulkVod, TextView tvStatusDirectVod, TextView tvStatusM3uVod, TextView tvStatusMacVod, TextView tvStatusMediahubVod, TextView tvStatusXtreamVod, TextView tvTopBannerSubtitleVod, TextView tvTopBannerTitleVod) {
        this.rootView = rootView;
        this.addVodScrollView = addVodScrollView;
        this.btnAddDizipal = btnAddDizipal;
        this.btnAddM3u8 = btnAddM3u8;
        this.btnAddMacVod = btnAddMacVod;
        this.btnAddMediaHubVod = btnAddMediaHubVod;
        this.btnAddXtream = btnAddXtream;
        this.btnBulkAddVod = btnBulkAddVod;
        this.btnClipboardDetectVod = btnClipboardDetectVod;
        this.btnPlayDirectMedia = btnPlayDirectMedia;
        this.btnSelectDirectMediaFile = btnSelectDirectMediaFile;
        this.btnSelectDizipalFile = btnSelectDizipalFile;
        this.btnSelectM3u8FileVod = btnSelectM3u8FileVod;
        this.btnToggleOptionalHeaders = btnToggleOptionalHeaders;
        this.cardActiveFormVod = cardActiveFormVod;
        this.cardSourceBulkVod = cardSourceBulkVod;
        this.cardSourceDirectVod = cardSourceDirectVod;
        this.cardSourceM3uVod = cardSourceM3uVod;
        this.cardSourceMacVod = cardSourceMacVod;
        this.cardSourceMediahubVod = cardSourceMediahubVod;
        this.cardSourceXtreamVod = cardSourceXtreamVod;
        this.chipFormatHtmlVod = chipFormatHtmlVod;
        this.chipFormatJsonVod = chipFormatJsonVod;
        this.chipFormatM3uVod = chipFormatM3uVod;
        this.contentBulkVod = contentBulkVod;
        this.contentDirectMedia = contentDirectMedia;
        this.contentDizipal = contentDizipal;
        this.contentM3u = contentM3u;
        this.contentMacVod = contentMacVod;
        this.contentMediaHubVod = contentMediaHubVod;
        this.contentXtream = contentXtream;
        this.etBulkUserVod = etBulkUserVod;
        this.etDirectMediaName = etDirectMediaName;
        this.etDirectMediaUrl = etDirectMediaUrl;
        this.etDizipalName = etDizipalName;
        this.etDizipalUrl = etDizipalUrl;
        this.etM3u8Name = etM3u8Name;
        this.etM3u8Url = etM3u8Url;
        this.etMacVodAddress = etMacVodAddress;
        this.etMacVodName = etMacVodName;
        this.etMacVodPortalUrl = etMacVodPortalUrl;
        this.etMediaHubVodName = etMediaHubVodName;
        this.etMediaHubVodUrl = etMediaHubVodUrl;
        this.etOrigin = etOrigin;
        this.etPosterUrl = etPosterUrl;
        this.etReferer = etReferer;
        this.etUserAgent = etUserAgent;
        this.etXtreamName = etXtreamName;
        this.etXtreamPassword = etXtreamPassword;
        this.etXtreamServer = etXtreamServer;
        this.etXtreamUsername = etXtreamUsername;
        this.gridSourceCardsVod = gridSourceCardsVod;
        this.headerBulkVod = headerBulkVod;
        this.headerDirectMedia = headerDirectMedia;
        this.headerDizipal = headerDizipal;
        this.headerM3u8 = headerM3u8;
        this.headerMacVod = headerMacVod;
        this.headerMediaHubVod = headerMediaHubVod;
        this.headerXtream = headerXtream;
        this.headersChevron = headersChevron;
        this.layoutOptionalHeaders = layoutOptionalHeaders;
        this.optionalHeadersBox = optionalHeadersBox;
        this.tvStatusBulkVod = tvStatusBulkVod;
        this.tvStatusDirectVod = tvStatusDirectVod;
        this.tvStatusM3uVod = tvStatusM3uVod;
        this.tvStatusMacVod = tvStatusMacVod;
        this.tvStatusMediahubVod = tvStatusMediahubVod;
        this.tvStatusXtreamVod = tvStatusXtreamVod;
        this.tvTopBannerSubtitleVod = tvTopBannerSubtitleVod;
        this.tvTopBannerTitleVod = tvTopBannerTitleVod;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static FragmentAddVodSourceBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentAddVodSourceBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_add_vod_source, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentAddVodSourceBinding bind(View rootView) {
        ScrollView scrollView = (ScrollView) rootView;
        int i = R.id.btnAddDizipal;
        Button button = (Button) ViewBindings.findChildViewById(rootView, i);
        if (button != null) {
            i = R.id.btnAddM3u8;
            Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
            if (button2 != null) {
                i = R.id.btnAddMacVod;
                Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                if (button3 != null) {
                    i = R.id.btnAddMediaHubVod;
                    Button button4 = (Button) ViewBindings.findChildViewById(rootView, i);
                    if (button4 != null) {
                        i = R.id.btnAddXtream;
                        Button button5 = (Button) ViewBindings.findChildViewById(rootView, i);
                        if (button5 != null) {
                            i = R.id.btnBulkAddVod;
                            Button button6 = (Button) ViewBindings.findChildViewById(rootView, i);
                            if (button6 != null) {
                                i = R.id.btn_clipboard_detect_vod;
                                Button button7 = (Button) ViewBindings.findChildViewById(rootView, i);
                                if (button7 != null) {
                                    i = R.id.btnPlayDirectMedia;
                                    Button button8 = (Button) ViewBindings.findChildViewById(rootView, i);
                                    if (button8 != null) {
                                        i = R.id.btnSelectDirectMediaFile;
                                        Button button9 = (Button) ViewBindings.findChildViewById(rootView, i);
                                        if (button9 != null) {
                                            i = R.id.btnSelectDizipalFile;
                                            Button button10 = (Button) ViewBindings.findChildViewById(rootView, i);
                                            if (button10 != null) {
                                                i = R.id.btnSelectM3u8FileVod;
                                                Button button11 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                if (button11 != null) {
                                                    i = R.id.btnToggleOptionalHeaders;
                                                    LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                    if (linearLayout != null) {
                                                        i = R.id.card_active_form_vod;
                                                        MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                        if (materialCardView != null) {
                                                            i = R.id.card_source_bulk_vod;
                                                            MaterialCardView materialCardView2 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                            if (materialCardView2 != null) {
                                                                i = R.id.card_source_direct_vod;
                                                                MaterialCardView materialCardView3 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                if (materialCardView3 != null) {
                                                                    i = R.id.card_source_m3u_vod;
                                                                    MaterialCardView materialCardView4 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                    if (materialCardView4 != null) {
                                                                        i = R.id.card_source_mac_vod;
                                                                        MaterialCardView materialCardView5 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                        if (materialCardView5 != null) {
                                                                            i = R.id.card_source_mediahub_vod;
                                                                            MaterialCardView materialCardView6 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                            if (materialCardView6 != null) {
                                                                                i = R.id.card_source_xtream_vod;
                                                                                MaterialCardView materialCardView7 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                                if (materialCardView7 != null) {
                                                                                    i = R.id.chipFormatHtmlVod;
                                                                                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (textView != null) {
                                                                                        i = R.id.chipFormatJsonVod;
                                                                                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (textView2 != null) {
                                                                                            i = R.id.chipFormatM3uVod;
                                                                                            TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (textView3 != null) {
                                                                                                i = R.id.contentBulkVod;
                                                                                                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (linearLayout2 != null) {
                                                                                                    i = R.id.contentDirectMedia;
                                                                                                    LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (linearLayout3 != null) {
                                                                                                        i = R.id.contentDizipal;
                                                                                                        LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                        if (linearLayout4 != null) {
                                                                                                            i = R.id.contentM3u;
                                                                                                            LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                            if (linearLayout5 != null) {
                                                                                                                i = R.id.contentMacVod;
                                                                                                                LinearLayout linearLayout6 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                if (linearLayout6 != null) {
                                                                                                                    i = R.id.contentMediaHubVod;
                                                                                                                    LinearLayout linearLayout7 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                    if (linearLayout7 != null) {
                                                                                                                        i = R.id.contentXtream;
                                                                                                                        LinearLayout linearLayout8 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                        if (linearLayout8 != null) {
                                                                                                                            i = R.id.etBulkUserVod;
                                                                                                                            TextInputEditText textInputEditText = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                            if (textInputEditText != null) {
                                                                                                                                i = R.id.etDirectMediaName;
                                                                                                                                TextInputEditText textInputEditText2 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                if (textInputEditText2 != null) {
                                                                                                                                    i = R.id.etDirectMediaUrl;
                                                                                                                                    TextInputEditText textInputEditText3 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                    if (textInputEditText3 != null) {
                                                                                                                                        i = R.id.etDizipalName;
                                                                                                                                        EditText editText = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                        if (editText != null) {
                                                                                                                                            i = R.id.etDizipalUrl;
                                                                                                                                            EditText editText2 = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                            if (editText2 != null) {
                                                                                                                                                i = R.id.etM3u8Name;
                                                                                                                                                TextInputEditText textInputEditText4 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                if (textInputEditText4 != null) {
                                                                                                                                                    i = R.id.etM3u8Url;
                                                                                                                                                    TextInputEditText textInputEditText5 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                    if (textInputEditText5 != null) {
                                                                                                                                                        i = R.id.etMacVodAddress;
                                                                                                                                                        TextInputEditText textInputEditText6 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                        if (textInputEditText6 != null) {
                                                                                                                                                            i = R.id.etMacVodName;
                                                                                                                                                            TextInputEditText textInputEditText7 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                            if (textInputEditText7 != null) {
                                                                                                                                                                i = R.id.etMacVodPortalUrl;
                                                                                                                                                                TextInputEditText textInputEditText8 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                if (textInputEditText8 != null) {
                                                                                                                                                                    i = R.id.etMediaHubVodName;
                                                                                                                                                                    TextInputEditText textInputEditText9 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                    if (textInputEditText9 != null) {
                                                                                                                                                                        i = R.id.etMediaHubVodUrl;
                                                                                                                                                                        TextInputEditText textInputEditText10 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                        if (textInputEditText10 != null) {
                                                                                                                                                                            i = R.id.etOrigin;
                                                                                                                                                                            TextInputEditText textInputEditText11 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                            if (textInputEditText11 != null) {
                                                                                                                                                                                i = R.id.etPosterUrl;
                                                                                                                                                                                TextInputEditText textInputEditText12 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                if (textInputEditText12 != null) {
                                                                                                                                                                                    i = R.id.etReferer;
                                                                                                                                                                                    TextInputEditText textInputEditText13 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                    if (textInputEditText13 != null) {
                                                                                                                                                                                        i = R.id.etUserAgent;
                                                                                                                                                                                        TextInputEditText textInputEditText14 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                        if (textInputEditText14 != null) {
                                                                                                                                                                                            i = R.id.etXtreamName;
                                                                                                                                                                                            TextInputEditText textInputEditText15 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                            if (textInputEditText15 != null) {
                                                                                                                                                                                                i = R.id.etXtreamPassword;
                                                                                                                                                                                                TextInputEditText textInputEditText16 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                if (textInputEditText16 != null) {
                                                                                                                                                                                                    i = R.id.etXtreamServer;
                                                                                                                                                                                                    TextInputEditText textInputEditText17 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                    if (textInputEditText17 != null) {
                                                                                                                                                                                                        i = R.id.etXtreamUsername;
                                                                                                                                                                                                        TextInputEditText textInputEditText18 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                        if (textInputEditText18 != null) {
                                                                                                                                                                                                            i = R.id.grid_source_cards_vod;
                                                                                                                                                                                                            GridLayout gridLayout = (GridLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                            if (gridLayout != null) {
                                                                                                                                                                                                                i = R.id.headerBulkVod;
                                                                                                                                                                                                                TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                if (textView4 != null) {
                                                                                                                                                                                                                    i = R.id.headerDirectMedia;
                                                                                                                                                                                                                    TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                    if (textView5 != null) {
                                                                                                                                                                                                                        i = R.id.headerDizipal;
                                                                                                                                                                                                                        TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                        if (textView6 != null) {
                                                                                                                                                                                                                            i = R.id.headerM3u8;
                                                                                                                                                                                                                            TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                            if (textView7 != null) {
                                                                                                                                                                                                                                i = R.id.headerMacVod;
                                                                                                                                                                                                                                TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                if (textView8 != null) {
                                                                                                                                                                                                                                    i = R.id.headerMediaHubVod;
                                                                                                                                                                                                                                    TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                    if (textView9 != null) {
                                                                                                                                                                                                                                        i = R.id.headerXtream;
                                                                                                                                                                                                                                        TextView textView10 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                        if (textView10 != null) {
                                                                                                                                                                                                                                            i = R.id.headersChevron;
                                                                                                                                                                                                                                            TextView textView11 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                            if (textView11 != null) {
                                                                                                                                                                                                                                                i = R.id.layoutOptionalHeaders;
                                                                                                                                                                                                                                                LinearLayout linearLayout9 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                if (linearLayout9 != null) {
                                                                                                                                                                                                                                                    i = R.id.optionalHeadersBox;
                                                                                                                                                                                                                                                    LinearLayout linearLayout10 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                    if (linearLayout10 != null) {
                                                                                                                                                                                                                                                        i = R.id.tv_status_bulk_vod;
                                                                                                                                                                                                                                                        TextView textView12 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                        if (textView12 != null) {
                                                                                                                                                                                                                                                            i = R.id.tv_status_direct_vod;
                                                                                                                                                                                                                                                            TextView textView13 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                            if (textView13 != null) {
                                                                                                                                                                                                                                                                i = R.id.tv_status_m3u_vod;
                                                                                                                                                                                                                                                                TextView textView14 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                if (textView14 != null) {
                                                                                                                                                                                                                                                                    i = R.id.tv_status_mac_vod;
                                                                                                                                                                                                                                                                    TextView textView15 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                    if (textView15 != null) {
                                                                                                                                                                                                                                                                        i = R.id.tv_status_mediahub_vod;
                                                                                                                                                                                                                                                                        TextView textView16 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                        if (textView16 != null) {
                                                                                                                                                                                                                                                                            i = R.id.tv_status_xtream_vod;
                                                                                                                                                                                                                                                                            TextView textView17 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                            if (textView17 != null) {
                                                                                                                                                                                                                                                                                i = R.id.tv_top_banner_subtitle_vod;
                                                                                                                                                                                                                                                                                TextView textView18 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                if (textView18 != null) {
                                                                                                                                                                                                                                                                                    i = R.id.tv_top_banner_title_vod;
                                                                                                                                                                                                                                                                                    TextView textView19 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                    if (textView19 != null) {
                                                                                                                                                                                                                                                                                        return new FragmentAddVodSourceBinding(scrollView, scrollView, button, button2, button3, button4, button5, button6, button7, button8, button9, button10, button11, linearLayout, materialCardView, materialCardView2, materialCardView3, materialCardView4, materialCardView5, materialCardView6, materialCardView7, textView, textView2, textView3, linearLayout2, linearLayout3, linearLayout4, linearLayout5, linearLayout6, linearLayout7, linearLayout8, textInputEditText, textInputEditText2, textInputEditText3, editText, editText2, textInputEditText4, textInputEditText5, textInputEditText6, textInputEditText7, textInputEditText8, textInputEditText9, textInputEditText10, textInputEditText11, textInputEditText12, textInputEditText13, textInputEditText14, textInputEditText15, textInputEditText16, textInputEditText17, textInputEditText18, gridLayout, textView4, textView5, textView6, textView7, textView8, textView9, textView10, textView11, linearLayout9, linearLayout10, textView12, textView13, textView14, textView15, textView16, textView17, textView18, textView19);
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
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
