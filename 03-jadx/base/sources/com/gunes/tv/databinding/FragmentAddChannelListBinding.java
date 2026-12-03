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
public final class FragmentAddChannelListBinding implements ViewBinding {
    public final ScrollView addChannelScrollView;
    public final Button btnAddHtml;
    public final Button btnAddJson;
    public final Button btnAddM3u8;
    public final Button btnAddMac;
    public final Button btnAddMediaHub;
    public final Button btnAddXtream;
    public final Button btnBulkAdd;
    public final Button btnClearEpg;
    public final Button btnClipboardDetect;
    public final Button btnExtractXtreamFromM3u;
    public final Button btnPickEpgFile;
    public final Button btnPlayDirectMedia;
    public final Button btnSelectDirectMediaFile;
    public final Button btnSelectJsonFile;
    public final Button btnSelectM3u8File;
    public final LinearLayout btnToggleOptionalHeaders;
    public final MaterialCardView cardActiveForm;
    public final MaterialCardView cardSourceBulk;
    public final MaterialCardView cardSourceDirect;
    public final MaterialCardView cardSourceM3u;
    public final MaterialCardView cardSourceMac;
    public final MaterialCardView cardSourceMediahub;
    public final MaterialCardView cardSourceXtream;
    public final TextView chipFormatHtml;
    public final TextView chipFormatJson;
    public final TextView chipFormatM3u;
    public final LinearLayout contentBulk;
    public final LinearLayout contentDirectMedia;
    public final LinearLayout contentHtml;
    public final LinearLayout contentJson;
    public final LinearLayout contentM3u;
    public final LinearLayout contentM3u8;
    public final LinearLayout contentMac;
    public final LinearLayout contentMediaHub;
    public final LinearLayout contentXtream;
    public final TextInputEditText etBulkUser;
    public final TextInputEditText etDirectMediaName;
    public final TextInputEditText etDirectMediaUrl;
    public final TextInputEditText etEpgSource;
    public final EditText etHtmlName;
    public final EditText etHtmlUrl;
    public final EditText etJsonName;
    public final EditText etJsonUrl;
    public final TextInputEditText etM3u8Name;
    public final TextInputEditText etM3u8Url;
    public final TextInputEditText etMacAddress;
    public final TextInputEditText etMacName;
    public final TextInputEditText etMacPassword;
    public final TextInputEditText etMacPortalUrl;
    public final TextInputEditText etMacUsername;
    public final TextInputEditText etMediaHubName;
    public final TextInputEditText etMediaHubUrl;
    public final TextInputEditText etOrigin;
    public final TextInputEditText etPosterUrl;
    public final TextInputEditText etReferer;
    public final TextInputEditText etUserAgent;
    public final TextInputEditText etXtreamName;
    public final TextInputEditText etXtreamPassword;
    public final TextInputEditText etXtreamServer;
    public final TextInputEditText etXtreamUsername;
    public final GridLayout gridSourceCards;
    public final TextView headerBulk;
    public final TextView headerDirectMedia;
    public final TextView headerHtml;
    public final TextView headerJson;
    public final TextView headerM3u8;
    public final TextView headerMac;
    public final TextView headerMediaHub;
    public final TextView headerXtream;
    public final TextView headersChevron;
    public final LinearLayout layoutOptionalHeaders;
    public final LinearLayout optionalHeadersBox;
    private final ScrollView rootView;
    public final TextView tvStatusBulk;
    public final TextView tvStatusDirect;
    public final TextView tvStatusM3u;
    public final TextView tvStatusMac;
    public final TextView tvStatusMediahub;
    public final TextView tvStatusXtream;
    public final TextView tvTopBannerSubtitle;
    public final TextView tvTopBannerTitle;

    private FragmentAddChannelListBinding(ScrollView rootView, ScrollView addChannelScrollView, Button btnAddHtml, Button btnAddJson, Button btnAddM3u8, Button btnAddMac, Button btnAddMediaHub, Button btnAddXtream, Button btnBulkAdd, Button btnClearEpg, Button btnClipboardDetect, Button btnExtractXtreamFromM3u, Button btnPickEpgFile, Button btnPlayDirectMedia, Button btnSelectDirectMediaFile, Button btnSelectJsonFile, Button btnSelectM3u8File, LinearLayout btnToggleOptionalHeaders, MaterialCardView cardActiveForm, MaterialCardView cardSourceBulk, MaterialCardView cardSourceDirect, MaterialCardView cardSourceM3u, MaterialCardView cardSourceMac, MaterialCardView cardSourceMediahub, MaterialCardView cardSourceXtream, TextView chipFormatHtml, TextView chipFormatJson, TextView chipFormatM3u, LinearLayout contentBulk, LinearLayout contentDirectMedia, LinearLayout contentHtml, LinearLayout contentJson, LinearLayout contentM3u, LinearLayout contentM3u8, LinearLayout contentMac, LinearLayout contentMediaHub, LinearLayout contentXtream, TextInputEditText etBulkUser, TextInputEditText etDirectMediaName, TextInputEditText etDirectMediaUrl, TextInputEditText etEpgSource, EditText etHtmlName, EditText etHtmlUrl, EditText etJsonName, EditText etJsonUrl, TextInputEditText etM3u8Name, TextInputEditText etM3u8Url, TextInputEditText etMacAddress, TextInputEditText etMacName, TextInputEditText etMacPassword, TextInputEditText etMacPortalUrl, TextInputEditText etMacUsername, TextInputEditText etMediaHubName, TextInputEditText etMediaHubUrl, TextInputEditText etOrigin, TextInputEditText etPosterUrl, TextInputEditText etReferer, TextInputEditText etUserAgent, TextInputEditText etXtreamName, TextInputEditText etXtreamPassword, TextInputEditText etXtreamServer, TextInputEditText etXtreamUsername, GridLayout gridSourceCards, TextView headerBulk, TextView headerDirectMedia, TextView headerHtml, TextView headerJson, TextView headerM3u8, TextView headerMac, TextView headerMediaHub, TextView headerXtream, TextView headersChevron, LinearLayout layoutOptionalHeaders, LinearLayout optionalHeadersBox, TextView tvStatusBulk, TextView tvStatusDirect, TextView tvStatusM3u, TextView tvStatusMac, TextView tvStatusMediahub, TextView tvStatusXtream, TextView tvTopBannerSubtitle, TextView tvTopBannerTitle) {
        this.rootView = rootView;
        this.addChannelScrollView = addChannelScrollView;
        this.btnAddHtml = btnAddHtml;
        this.btnAddJson = btnAddJson;
        this.btnAddM3u8 = btnAddM3u8;
        this.btnAddMac = btnAddMac;
        this.btnAddMediaHub = btnAddMediaHub;
        this.btnAddXtream = btnAddXtream;
        this.btnBulkAdd = btnBulkAdd;
        this.btnClearEpg = btnClearEpg;
        this.btnClipboardDetect = btnClipboardDetect;
        this.btnExtractXtreamFromM3u = btnExtractXtreamFromM3u;
        this.btnPickEpgFile = btnPickEpgFile;
        this.btnPlayDirectMedia = btnPlayDirectMedia;
        this.btnSelectDirectMediaFile = btnSelectDirectMediaFile;
        this.btnSelectJsonFile = btnSelectJsonFile;
        this.btnSelectM3u8File = btnSelectM3u8File;
        this.btnToggleOptionalHeaders = btnToggleOptionalHeaders;
        this.cardActiveForm = cardActiveForm;
        this.cardSourceBulk = cardSourceBulk;
        this.cardSourceDirect = cardSourceDirect;
        this.cardSourceM3u = cardSourceM3u;
        this.cardSourceMac = cardSourceMac;
        this.cardSourceMediahub = cardSourceMediahub;
        this.cardSourceXtream = cardSourceXtream;
        this.chipFormatHtml = chipFormatHtml;
        this.chipFormatJson = chipFormatJson;
        this.chipFormatM3u = chipFormatM3u;
        this.contentBulk = contentBulk;
        this.contentDirectMedia = contentDirectMedia;
        this.contentHtml = contentHtml;
        this.contentJson = contentJson;
        this.contentM3u = contentM3u;
        this.contentM3u8 = contentM3u8;
        this.contentMac = contentMac;
        this.contentMediaHub = contentMediaHub;
        this.contentXtream = contentXtream;
        this.etBulkUser = etBulkUser;
        this.etDirectMediaName = etDirectMediaName;
        this.etDirectMediaUrl = etDirectMediaUrl;
        this.etEpgSource = etEpgSource;
        this.etHtmlName = etHtmlName;
        this.etHtmlUrl = etHtmlUrl;
        this.etJsonName = etJsonName;
        this.etJsonUrl = etJsonUrl;
        this.etM3u8Name = etM3u8Name;
        this.etM3u8Url = etM3u8Url;
        this.etMacAddress = etMacAddress;
        this.etMacName = etMacName;
        this.etMacPassword = etMacPassword;
        this.etMacPortalUrl = etMacPortalUrl;
        this.etMacUsername = etMacUsername;
        this.etMediaHubName = etMediaHubName;
        this.etMediaHubUrl = etMediaHubUrl;
        this.etOrigin = etOrigin;
        this.etPosterUrl = etPosterUrl;
        this.etReferer = etReferer;
        this.etUserAgent = etUserAgent;
        this.etXtreamName = etXtreamName;
        this.etXtreamPassword = etXtreamPassword;
        this.etXtreamServer = etXtreamServer;
        this.etXtreamUsername = etXtreamUsername;
        this.gridSourceCards = gridSourceCards;
        this.headerBulk = headerBulk;
        this.headerDirectMedia = headerDirectMedia;
        this.headerHtml = headerHtml;
        this.headerJson = headerJson;
        this.headerM3u8 = headerM3u8;
        this.headerMac = headerMac;
        this.headerMediaHub = headerMediaHub;
        this.headerXtream = headerXtream;
        this.headersChevron = headersChevron;
        this.layoutOptionalHeaders = layoutOptionalHeaders;
        this.optionalHeadersBox = optionalHeadersBox;
        this.tvStatusBulk = tvStatusBulk;
        this.tvStatusDirect = tvStatusDirect;
        this.tvStatusM3u = tvStatusM3u;
        this.tvStatusMac = tvStatusMac;
        this.tvStatusMediahub = tvStatusMediahub;
        this.tvStatusXtream = tvStatusXtream;
        this.tvTopBannerSubtitle = tvTopBannerSubtitle;
        this.tvTopBannerTitle = tvTopBannerTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static FragmentAddChannelListBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentAddChannelListBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_add_channel_list, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentAddChannelListBinding bind(View rootView) {
        ScrollView scrollView = (ScrollView) rootView;
        int i = R.id.btnAddHtml;
        Button button = (Button) ViewBindings.findChildViewById(rootView, i);
        if (button != null) {
            i = R.id.btnAddJson;
            Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
            if (button2 != null) {
                i = R.id.btnAddM3u8;
                Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                if (button3 != null) {
                    i = R.id.btnAddMac;
                    Button button4 = (Button) ViewBindings.findChildViewById(rootView, i);
                    if (button4 != null) {
                        i = R.id.btnAddMediaHub;
                        Button button5 = (Button) ViewBindings.findChildViewById(rootView, i);
                        if (button5 != null) {
                            i = R.id.btnAddXtream;
                            Button button6 = (Button) ViewBindings.findChildViewById(rootView, i);
                            if (button6 != null) {
                                i = R.id.btnBulkAdd;
                                Button button7 = (Button) ViewBindings.findChildViewById(rootView, i);
                                if (button7 != null) {
                                    i = R.id.btnClearEpg;
                                    Button button8 = (Button) ViewBindings.findChildViewById(rootView, i);
                                    if (button8 != null) {
                                        i = R.id.btn_clipboard_detect;
                                        Button button9 = (Button) ViewBindings.findChildViewById(rootView, i);
                                        if (button9 != null) {
                                            i = R.id.btnExtractXtreamFromM3u;
                                            Button button10 = (Button) ViewBindings.findChildViewById(rootView, i);
                                            if (button10 != null) {
                                                i = R.id.btnPickEpgFile;
                                                Button button11 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                if (button11 != null) {
                                                    i = R.id.btnPlayDirectMedia;
                                                    Button button12 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                    if (button12 != null) {
                                                        i = R.id.btnSelectDirectMediaFile;
                                                        Button button13 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                        if (button13 != null) {
                                                            i = R.id.btnSelectJsonFile;
                                                            Button button14 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                            if (button14 != null) {
                                                                i = R.id.btnSelectM3u8File;
                                                                Button button15 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                                if (button15 != null) {
                                                                    i = R.id.btnToggleOptionalHeaders;
                                                                    LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                    if (linearLayout != null) {
                                                                        i = R.id.card_active_form;
                                                                        MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                        if (materialCardView != null) {
                                                                            i = R.id.card_source_bulk;
                                                                            MaterialCardView materialCardView2 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                            if (materialCardView2 != null) {
                                                                                i = R.id.card_source_direct;
                                                                                MaterialCardView materialCardView3 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                                if (materialCardView3 != null) {
                                                                                    i = R.id.card_source_m3u;
                                                                                    MaterialCardView materialCardView4 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (materialCardView4 != null) {
                                                                                        i = R.id.card_source_mac;
                                                                                        MaterialCardView materialCardView5 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (materialCardView5 != null) {
                                                                                            i = R.id.card_source_mediahub;
                                                                                            MaterialCardView materialCardView6 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (materialCardView6 != null) {
                                                                                                i = R.id.card_source_xtream;
                                                                                                MaterialCardView materialCardView7 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (materialCardView7 != null) {
                                                                                                    i = R.id.chipFormatHtml;
                                                                                                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (textView != null) {
                                                                                                        i = R.id.chipFormatJson;
                                                                                                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                        if (textView2 != null) {
                                                                                                            i = R.id.chipFormatM3u;
                                                                                                            TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                            if (textView3 != null) {
                                                                                                                i = R.id.contentBulk;
                                                                                                                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                if (linearLayout2 != null) {
                                                                                                                    i = R.id.contentDirectMedia;
                                                                                                                    LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                    if (linearLayout3 != null) {
                                                                                                                        i = R.id.contentHtml;
                                                                                                                        LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                        if (linearLayout4 != null) {
                                                                                                                            i = R.id.contentJson;
                                                                                                                            LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                            if (linearLayout5 != null) {
                                                                                                                                i = R.id.contentM3u;
                                                                                                                                LinearLayout linearLayout6 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                if (linearLayout6 != null) {
                                                                                                                                    i = R.id.contentM3u8;
                                                                                                                                    LinearLayout linearLayout7 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                    if (linearLayout7 != null) {
                                                                                                                                        i = R.id.contentMac;
                                                                                                                                        LinearLayout linearLayout8 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                        if (linearLayout8 != null) {
                                                                                                                                            i = R.id.contentMediaHub;
                                                                                                                                            LinearLayout linearLayout9 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                            if (linearLayout9 != null) {
                                                                                                                                                i = R.id.contentXtream;
                                                                                                                                                LinearLayout linearLayout10 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                if (linearLayout10 != null) {
                                                                                                                                                    i = R.id.etBulkUser;
                                                                                                                                                    TextInputEditText textInputEditText = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                    if (textInputEditText != null) {
                                                                                                                                                        i = R.id.etDirectMediaName;
                                                                                                                                                        TextInputEditText textInputEditText2 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                        if (textInputEditText2 != null) {
                                                                                                                                                            i = R.id.etDirectMediaUrl;
                                                                                                                                                            TextInputEditText textInputEditText3 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                            if (textInputEditText3 != null) {
                                                                                                                                                                i = R.id.etEpgSource;
                                                                                                                                                                TextInputEditText textInputEditText4 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                if (textInputEditText4 != null) {
                                                                                                                                                                    i = R.id.etHtmlName;
                                                                                                                                                                    EditText editText = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                    if (editText != null) {
                                                                                                                                                                        i = R.id.etHtmlUrl;
                                                                                                                                                                        EditText editText2 = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                        if (editText2 != null) {
                                                                                                                                                                            i = R.id.etJsonName;
                                                                                                                                                                            EditText editText3 = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                            if (editText3 != null) {
                                                                                                                                                                                i = R.id.etJsonUrl;
                                                                                                                                                                                EditText editText4 = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                if (editText4 != null) {
                                                                                                                                                                                    i = R.id.etM3u8Name;
                                                                                                                                                                                    TextInputEditText textInputEditText5 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                    if (textInputEditText5 != null) {
                                                                                                                                                                                        i = R.id.etM3u8Url;
                                                                                                                                                                                        TextInputEditText textInputEditText6 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                        if (textInputEditText6 != null) {
                                                                                                                                                                                            i = R.id.etMacAddress;
                                                                                                                                                                                            TextInputEditText textInputEditText7 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                            if (textInputEditText7 != null) {
                                                                                                                                                                                                i = R.id.etMacName;
                                                                                                                                                                                                TextInputEditText textInputEditText8 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                if (textInputEditText8 != null) {
                                                                                                                                                                                                    i = R.id.etMacPassword;
                                                                                                                                                                                                    TextInputEditText textInputEditText9 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                    if (textInputEditText9 != null) {
                                                                                                                                                                                                        i = R.id.etMacPortalUrl;
                                                                                                                                                                                                        TextInputEditText textInputEditText10 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                        if (textInputEditText10 != null) {
                                                                                                                                                                                                            i = R.id.etMacUsername;
                                                                                                                                                                                                            TextInputEditText textInputEditText11 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                            if (textInputEditText11 != null) {
                                                                                                                                                                                                                i = R.id.etMediaHubName;
                                                                                                                                                                                                                TextInputEditText textInputEditText12 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                if (textInputEditText12 != null) {
                                                                                                                                                                                                                    i = R.id.etMediaHubUrl;
                                                                                                                                                                                                                    TextInputEditText textInputEditText13 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                    if (textInputEditText13 != null) {
                                                                                                                                                                                                                        i = R.id.etOrigin;
                                                                                                                                                                                                                        TextInputEditText textInputEditText14 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                        if (textInputEditText14 != null) {
                                                                                                                                                                                                                            i = R.id.etPosterUrl;
                                                                                                                                                                                                                            TextInputEditText textInputEditText15 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                            if (textInputEditText15 != null) {
                                                                                                                                                                                                                                i = R.id.etReferer;
                                                                                                                                                                                                                                TextInputEditText textInputEditText16 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                if (textInputEditText16 != null) {
                                                                                                                                                                                                                                    i = R.id.etUserAgent;
                                                                                                                                                                                                                                    TextInputEditText textInputEditText17 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                    if (textInputEditText17 != null) {
                                                                                                                                                                                                                                        i = R.id.etXtreamName;
                                                                                                                                                                                                                                        TextInputEditText textInputEditText18 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                        if (textInputEditText18 != null) {
                                                                                                                                                                                                                                            i = R.id.etXtreamPassword;
                                                                                                                                                                                                                                            TextInputEditText textInputEditText19 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                            if (textInputEditText19 != null) {
                                                                                                                                                                                                                                                i = R.id.etXtreamServer;
                                                                                                                                                                                                                                                TextInputEditText textInputEditText20 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                if (textInputEditText20 != null) {
                                                                                                                                                                                                                                                    i = R.id.etXtreamUsername;
                                                                                                                                                                                                                                                    TextInputEditText textInputEditText21 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                    if (textInputEditText21 != null) {
                                                                                                                                                                                                                                                        i = R.id.grid_source_cards;
                                                                                                                                                                                                                                                        GridLayout gridLayout = (GridLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                        if (gridLayout != null) {
                                                                                                                                                                                                                                                            i = R.id.headerBulk;
                                                                                                                                                                                                                                                            TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                            if (textView4 != null) {
                                                                                                                                                                                                                                                                i = R.id.headerDirectMedia;
                                                                                                                                                                                                                                                                TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                if (textView5 != null) {
                                                                                                                                                                                                                                                                    i = R.id.headerHtml;
                                                                                                                                                                                                                                                                    TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                    if (textView6 != null) {
                                                                                                                                                                                                                                                                        i = R.id.headerJson;
                                                                                                                                                                                                                                                                        TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                        if (textView7 != null) {
                                                                                                                                                                                                                                                                            i = R.id.headerM3u8;
                                                                                                                                                                                                                                                                            TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                            if (textView8 != null) {
                                                                                                                                                                                                                                                                                i = R.id.headerMac;
                                                                                                                                                                                                                                                                                TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                if (textView9 != null) {
                                                                                                                                                                                                                                                                                    i = R.id.headerMediaHub;
                                                                                                                                                                                                                                                                                    TextView textView10 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                    if (textView10 != null) {
                                                                                                                                                                                                                                                                                        i = R.id.headerXtream;
                                                                                                                                                                                                                                                                                        TextView textView11 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                        if (textView11 != null) {
                                                                                                                                                                                                                                                                                            i = R.id.headersChevron;
                                                                                                                                                                                                                                                                                            TextView textView12 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                            if (textView12 != null) {
                                                                                                                                                                                                                                                                                                i = R.id.layoutOptionalHeaders;
                                                                                                                                                                                                                                                                                                LinearLayout linearLayout11 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                if (linearLayout11 != null) {
                                                                                                                                                                                                                                                                                                    i = R.id.optionalHeadersBox;
                                                                                                                                                                                                                                                                                                    LinearLayout linearLayout12 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                    if (linearLayout12 != null) {
                                                                                                                                                                                                                                                                                                        i = R.id.tv_status_bulk;
                                                                                                                                                                                                                                                                                                        TextView textView13 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                        if (textView13 != null) {
                                                                                                                                                                                                                                                                                                            i = R.id.tv_status_direct;
                                                                                                                                                                                                                                                                                                            TextView textView14 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                            if (textView14 != null) {
                                                                                                                                                                                                                                                                                                                i = R.id.tv_status_m3u;
                                                                                                                                                                                                                                                                                                                TextView textView15 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                if (textView15 != null) {
                                                                                                                                                                                                                                                                                                                    i = R.id.tv_status_mac;
                                                                                                                                                                                                                                                                                                                    TextView textView16 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                    if (textView16 != null) {
                                                                                                                                                                                                                                                                                                                        i = R.id.tv_status_mediahub;
                                                                                                                                                                                                                                                                                                                        TextView textView17 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                        if (textView17 != null) {
                                                                                                                                                                                                                                                                                                                            i = R.id.tv_status_xtream;
                                                                                                                                                                                                                                                                                                                            TextView textView18 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                            if (textView18 != null) {
                                                                                                                                                                                                                                                                                                                                i = R.id.tv_top_banner_subtitle;
                                                                                                                                                                                                                                                                                                                                TextView textView19 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                if (textView19 != null) {
                                                                                                                                                                                                                                                                                                                                    i = R.id.tv_top_banner_title;
                                                                                                                                                                                                                                                                                                                                    TextView textView20 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                    if (textView20 != null) {
                                                                                                                                                                                                                                                                                                                                        return new FragmentAddChannelListBinding(scrollView, scrollView, button, button2, button3, button4, button5, button6, button7, button8, button9, button10, button11, button12, button13, button14, button15, linearLayout, materialCardView, materialCardView2, materialCardView3, materialCardView4, materialCardView5, materialCardView6, materialCardView7, textView, textView2, textView3, linearLayout2, linearLayout3, linearLayout4, linearLayout5, linearLayout6, linearLayout7, linearLayout8, linearLayout9, linearLayout10, textInputEditText, textInputEditText2, textInputEditText3, textInputEditText4, editText, editText2, editText3, editText4, textInputEditText5, textInputEditText6, textInputEditText7, textInputEditText8, textInputEditText9, textInputEditText10, textInputEditText11, textInputEditText12, textInputEditText13, textInputEditText14, textInputEditText15, textInputEditText16, textInputEditText17, textInputEditText18, textInputEditText19, textInputEditText20, textInputEditText21, gridLayout, textView4, textView5, textView6, textView7, textView8, textView9, textView10, textView11, textView12, linearLayout11, linearLayout12, textView13, textView14, textView15, textView16, textView17, textView18, textView19, textView20);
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
