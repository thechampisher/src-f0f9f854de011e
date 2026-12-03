package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogPlaybackSpeedBinding implements ViewBinding {
    public final ImageButton btnCloseSpeedDialog;
    public final Button btnPreset05;
    public final Button btnPreset075;
    public final Button btnPreset10;
    public final Button btnPreset110;
    public final Button btnPreset115;
    public final Button btnPreset120;
    public final Button btnPreset125;
    public final Button btnPreset150;
    public final Button btnPreset175;
    public final Button btnPreset20;
    public final ImageButton btnSpeedMinus;
    public final ImageButton btnSpeedPlus;
    public final Button btnSpeedReset;
    private final ScrollView rootView;
    public final SeekBar sbSpeed;
    public final TextView tvDialogTitle;
    public final TextView tvHeroSpeedBadge;
    public final TextView tvHeroSpeedDesc;
    public final TextView tvHeroSpeedValue;

    private DialogPlaybackSpeedBinding(ScrollView rootView, ImageButton btnCloseSpeedDialog, Button btnPreset05, Button btnPreset075, Button btnPreset10, Button btnPreset110, Button btnPreset115, Button btnPreset120, Button btnPreset125, Button btnPreset150, Button btnPreset175, Button btnPreset20, ImageButton btnSpeedMinus, ImageButton btnSpeedPlus, Button btnSpeedReset, SeekBar sbSpeed, TextView tvDialogTitle, TextView tvHeroSpeedBadge, TextView tvHeroSpeedDesc, TextView tvHeroSpeedValue) {
        this.rootView = rootView;
        this.btnCloseSpeedDialog = btnCloseSpeedDialog;
        this.btnPreset05 = btnPreset05;
        this.btnPreset075 = btnPreset075;
        this.btnPreset10 = btnPreset10;
        this.btnPreset110 = btnPreset110;
        this.btnPreset115 = btnPreset115;
        this.btnPreset120 = btnPreset120;
        this.btnPreset125 = btnPreset125;
        this.btnPreset150 = btnPreset150;
        this.btnPreset175 = btnPreset175;
        this.btnPreset20 = btnPreset20;
        this.btnSpeedMinus = btnSpeedMinus;
        this.btnSpeedPlus = btnSpeedPlus;
        this.btnSpeedReset = btnSpeedReset;
        this.sbSpeed = sbSpeed;
        this.tvDialogTitle = tvDialogTitle;
        this.tvHeroSpeedBadge = tvHeroSpeedBadge;
        this.tvHeroSpeedDesc = tvHeroSpeedDesc;
        this.tvHeroSpeedValue = tvHeroSpeedValue;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static DialogPlaybackSpeedBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogPlaybackSpeedBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_playback_speed, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogPlaybackSpeedBinding bind(View rootView) {
        int i = R.id.btn_close_speed_dialog;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.btn_preset_0_5;
            Button button = (Button) ViewBindings.findChildViewById(rootView, i);
            if (button != null) {
                i = R.id.btn_preset_0_75;
                Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
                if (button2 != null) {
                    i = R.id.btn_preset_1_0;
                    Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                    if (button3 != null) {
                        i = R.id.btn_preset_1_10;
                        Button button4 = (Button) ViewBindings.findChildViewById(rootView, i);
                        if (button4 != null) {
                            i = R.id.btn_preset_1_15;
                            Button button5 = (Button) ViewBindings.findChildViewById(rootView, i);
                            if (button5 != null) {
                                i = R.id.btn_preset_1_20;
                                Button button6 = (Button) ViewBindings.findChildViewById(rootView, i);
                                if (button6 != null) {
                                    i = R.id.btn_preset_1_25;
                                    Button button7 = (Button) ViewBindings.findChildViewById(rootView, i);
                                    if (button7 != null) {
                                        i = R.id.btn_preset_1_50;
                                        Button button8 = (Button) ViewBindings.findChildViewById(rootView, i);
                                        if (button8 != null) {
                                            i = R.id.btn_preset_1_75;
                                            Button button9 = (Button) ViewBindings.findChildViewById(rootView, i);
                                            if (button9 != null) {
                                                i = R.id.btn_preset_2_0;
                                                Button button10 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                if (button10 != null) {
                                                    i = R.id.btn_speed_minus;
                                                    ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                    if (imageButton2 != null) {
                                                        i = R.id.btn_speed_plus;
                                                        ImageButton imageButton3 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                        if (imageButton3 != null) {
                                                            i = R.id.btn_speed_reset;
                                                            Button button11 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                            if (button11 != null) {
                                                                i = R.id.sb_speed;
                                                                SeekBar seekBar = (SeekBar) ViewBindings.findChildViewById(rootView, i);
                                                                if (seekBar != null) {
                                                                    i = R.id.tv_dialog_title;
                                                                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                    if (textView != null) {
                                                                        i = R.id.tv_hero_speed_badge;
                                                                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                        if (textView2 != null) {
                                                                            i = R.id.tv_hero_speed_desc;
                                                                            TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                            if (textView3 != null) {
                                                                                i = R.id.tv_hero_speed_value;
                                                                                TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                if (textView4 != null) {
                                                                                    return new DialogPlaybackSpeedBinding((ScrollView) rootView, imageButton, button, button2, button3, button4, button5, button6, button7, button8, button9, button10, imageButton2, imageButton3, button11, seekBar, textView, textView2, textView3, textView4);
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
