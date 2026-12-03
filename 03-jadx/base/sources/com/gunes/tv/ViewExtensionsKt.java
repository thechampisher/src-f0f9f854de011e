package com.gunes.tv;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewParent;
import android.view.ViewPropertyAnimator;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.AlphaAnimation;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.card.MaterialCardView;
import com.google.android.material.textfield.TextInputLayout;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ViewExtensions.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000P\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0012\u0010\u0006\u001a\u00020\u0007*\u00020\b2\u0006\u0010\t\u001a\u00020\n\u001a\u001a\u0010\u000b\u001a\u00020\u0007*\u00020\b2\u000e\b\u0002\u0010\f\u001a\b\u0012\u0004\u0012\u00020\n0\r\u001aT\u0010\u000e\u001a\u00020\u0007*\u00020\b2\b\b\u0002\u0010\u000f\u001a\u00020\b2\b\b\u0002\u0010\u0010\u001a\u00020\b2\b\b\u0002\u0010\u0011\u001a\u00020\b2\b\b\u0002\u0010\u0012\u001a\u00020\u00012\b\b\u0002\u0010\u0013\u001a\u00020\u00012\u0016\b\u0002\u0010\u0014\u001a\u0010\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0015\u001a@\u0010\u0016\u001a\u00020\u0007*\u00020\u00172\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\n0\r2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001a2\b\b\u0002\u0010\u001c\u001a\u00020\u001a2\f\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u00070\r\u001a\u001e\u0010\u001e\u001a\u00020\u0007*\u00020\b2\b\b\u0002\u0010\u001f\u001a\u00020\u00012\b\b\u0002\u0010 \u001a\u00020\u001a\u001a&\u0010!\u001a\u00020\u0007*\u00020\"2\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\n0\r2\f\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u00070\r\u001a\"\u0010#\u001a\u00020\u0007*\u00020$2\u0016\b\u0002\u0010%\u001a\u0010\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0015\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u0006&"}, d2 = {"CARD_FOCUS_SCALE", "", "CARD_FOCUS_TRANSLATION_Z", "CARD_FOCUS_TRANSITION_DURATION_MS", "", "CARD_FOCUS_PULSE_DURATION_MS", "applyVodStyle", "", "Landroid/view/View;", "isActive", "", "setupFocusEffect", "isSelectedLogic", "Lkotlin/Function0;", "setupCardFocusPulse", "scaleTarget", "pulseTarget", "liftTarget", "focusedScale", "focusedTranslationZ", "onFocusChanged", "Lkotlin/Function1;", "setupTvSourceCardFocus", "Lcom/google/android/material/card/MaterialCardView;", "isSelected", "activeStrokeColor", "", "inactiveStrokeColor", "focusStrokeColor", "onActivate", "setupTvButtonFocus", "scale", "focusBorderColor", "setupTvChipFocus", "Landroid/widget/TextView;", "setupTvInputFocus", "Landroid/widget/EditText;", "onFocused", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class ViewExtensionsKt {
    private static final long CARD_FOCUS_PULSE_DURATION_MS = 760;
    private static final float CARD_FOCUS_SCALE = 1.04f;
    private static final long CARD_FOCUS_TRANSITION_DURATION_MS = 170;
    private static final float CARD_FOCUS_TRANSLATION_Z = 18.0f;

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupFocusEffect$lambda$0() {
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x003d  */
    public static final void applyVodStyle(View view, boolean z) {
        boolean z2;
        int iSurface;
        Intrinsics.checkNotNullParameter(view, "<this>");
        AppColorCustomizationPrefs appColorCustomizationPrefs = AppColorCustomizationPrefs.INSTANCE;
        Context context = view.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        if (appColorCustomizationPrefs.hasColor(context, AppColorCustomizationCatalog.CATEGORY_ACTION_ACTIVE_BG)) {
            z2 = true;
        } else {
            AppColorCustomizationPrefs appColorCustomizationPrefs2 = AppColorCustomizationPrefs.INSTANCE;
            Context context2 = view.getContext();
            Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
            if (appColorCustomizationPrefs2.hasColor(context2, AppColorCustomizationCatalog.CATEGORY_ACTION_INACTIVE_BG)) {
                z2 = true;
            } else {
                AppColorCustomizationPrefs appColorCustomizationPrefs3 = AppColorCustomizationPrefs.INSTANCE;
                Context context3 = view.getContext();
                Intrinsics.checkNotNullExpressionValue(context3, "getContext(...)");
                if (appColorCustomizationPrefs3.hasColor(context3, AppColorCustomizationCatalog.CATEGORY_ACTION_TEXT)) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
        }
        if (z2) {
            if (z) {
                AppColors appColors = AppColors.INSTANCE;
                Context context4 = view.getContext();
                Intrinsics.checkNotNullExpressionValue(context4, "getContext(...)");
                iSurface = appColors.categoryActionActiveBackground(context4);
            } else {
                AppColors appColors2 = AppColors.INSTANCE;
                Context context5 = view.getContext();
                Intrinsics.checkNotNullExpressionValue(context5, "getContext(...)");
                iSurface = appColors2.categoryActionInactiveBackground(context5);
            }
        } else if (z) {
            AppColors appColors3 = AppColors.INSTANCE;
            Context context6 = view.getContext();
            Intrinsics.checkNotNullExpressionValue(context6, "getContext(...)");
            iSurface = appColors3.accent(context6);
        } else {
            AppColors appColors4 = AppColors.INSTANCE;
            Context context7 = view.getContext();
            Intrinsics.checkNotNullExpressionValue(context7, "getContext(...)");
            iSurface = appColors4.surface(context7);
        }
        view.setBackgroundTintList(ColorStateList.valueOf(iSurface));
        if (z2) {
            AppColors appColors5 = AppColors.INSTANCE;
            Context context8 = view.getContext();
            Intrinsics.checkNotNullExpressionValue(context8, "getContext(...)");
            int iCategoryActionText = appColors5.categoryActionText(context8);
            if (view instanceof TextView) {
                ((TextView) view).setTextColor(iCategoryActionText);
            }
            if (view instanceof ImageView) {
                ((ImageView) view).setImageTintList(ColorStateList.valueOf(iCategoryActionText));
            }
            if (view instanceof MaterialButton) {
                ((MaterialButton) view).setIconTint(ColorStateList.valueOf(iCategoryActionText));
            }
        }
    }

    public static /* synthetic */ void setupFocusEffect$default(View view, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            function0 = new Function0() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda12
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return Boolean.valueOf(ViewExtensionsKt.setupFocusEffect$lambda$0());
                }
            };
        }
        setupFocusEffect(view, function0);
    }

    public static final void setupFocusEffect(final View view, final Function0<Boolean> isSelectedLogic) {
        Intrinsics.checkNotNullParameter(view, "<this>");
        Intrinsics.checkNotNullParameter(isSelectedLogic, "isSelectedLogic");
        view.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda11
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view2, boolean z) {
                ViewExtensionsKt.setupFocusEffect$lambda$1(isSelectedLogic, view, view2, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupFocusEffect$lambda$1(Function0 function0, View view, View view2, boolean z) {
        if (((Boolean) function0.invoke()).booleanValue()) {
            applyVodStyle(view, true);
        } else {
            applyVodStyle(view, z);
        }
    }

    public static /* synthetic */ void setupCardFocusPulse$default(View view, View view2, View view3, View view4, float f, float f2, Function1 function1, int i, Object obj) {
        if ((i & 1) != 0) {
            view2 = view;
        }
        if ((i & 2) != 0) {
            view3 = view2;
        }
        if ((i & 4) != 0) {
            view4 = view2;
        }
        if ((i & 8) != 0) {
            f = CARD_FOCUS_SCALE;
        }
        if ((i & 16) != 0) {
            f2 = CARD_FOCUS_TRANSLATION_Z;
        }
        if ((i & 32) != 0) {
            function1 = null;
        }
        setupCardFocusPulse(view, view2, view3, view4, f, f2, function1);
    }

    public static final void setupCardFocusPulse(View view, final View scaleTarget, final View pulseTarget, final View liftTarget, final float f, final float f2, final Function1<? super Boolean, Unit> function1) {
        Intrinsics.checkNotNullParameter(view, "<this>");
        Intrinsics.checkNotNullParameter(scaleTarget, "scaleTarget");
        Intrinsics.checkNotNullParameter(pulseTarget, "pulseTarget");
        Intrinsics.checkNotNullParameter(liftTarget, "liftTarget");
        final AccelerateDecelerateInterpolator accelerateDecelerateInterpolator = new AccelerateDecelerateInterpolator();
        view.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda10
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view2, boolean z) {
                ViewExtensionsKt.setupCardFocusPulse$lambda$1(function1, scaleTarget, liftTarget, pulseTarget, f, accelerateDecelerateInterpolator, f2, view2, z);
            }
        });
        setupCardFocusPulse$applyFocusState(scaleTarget, liftTarget, pulseTarget, f, accelerateDecelerateInterpolator, f2, view.isFocused());
    }

    private static final void setupCardFocusPulse$applyFocusState(View view, View view2, View view3, float f, AccelerateDecelerateInterpolator accelerateDecelerateInterpolator, float f2, boolean z) {
        view.animate().cancel();
        view2.animate().cancel();
        view3.clearAnimation();
        ViewPropertyAnimator viewPropertyAnimatorScaleX = view.animate().scaleX(z ? f : 1.0f);
        if (!z) {
            f = 1.0f;
        }
        ViewPropertyAnimator duration = viewPropertyAnimatorScaleX.scaleY(f).setDuration(CARD_FOCUS_TRANSITION_DURATION_MS);
        AccelerateDecelerateInterpolator accelerateDecelerateInterpolator2 = accelerateDecelerateInterpolator;
        duration.setInterpolator(accelerateDecelerateInterpolator2).start();
        ViewPropertyAnimator viewPropertyAnimatorAnimate = view2.animate();
        if (!z) {
            f2 = 0.0f;
        }
        viewPropertyAnimatorAnimate.translationZ(f2).setDuration(CARD_FOCUS_TRANSITION_DURATION_MS).setInterpolator(accelerateDecelerateInterpolator2).start();
        view3.setAlpha(1.0f);
        if (z) {
            AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 0.82f);
            alphaAnimation.setDuration(CARD_FOCUS_PULSE_DURATION_MS);
            alphaAnimation.setRepeatMode(2);
            alphaAnimation.setRepeatCount(-1);
            alphaAnimation.setInterpolator(accelerateDecelerateInterpolator);
            view3.startAnimation(alphaAnimation);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupCardFocusPulse$lambda$1(Function1 function1, View view, View view2, View view3, float f, AccelerateDecelerateInterpolator accelerateDecelerateInterpolator, float f2, View view4, boolean z) {
        setupCardFocusPulse$applyFocusState(view, view2, view3, f, accelerateDecelerateInterpolator, f2, z);
        if (function1 != null) {
            function1.invoke(Boolean.valueOf(z));
        }
    }

    public static /* synthetic */ void setupTvSourceCardFocus$default(MaterialCardView materialCardView, Function0 function0, int i, int i2, int i3, Function0 function1, int i4, Object obj) {
        if ((i4 & 8) != 0) {
            i3 = Color.parseColor("#FFD54F");
        }
        setupTvSourceCardFocus(materialCardView, function0, i, i2, i3, function1);
    }

    public static final void setupTvSourceCardFocus(final MaterialCardView materialCardView, final Function0<Boolean> isSelected, final int i, final int i2, final int i3, final Function0<Unit> onActivate) {
        Intrinsics.checkNotNullParameter(materialCardView, "<this>");
        Intrinsics.checkNotNullParameter(isSelected, "isSelected");
        Intrinsics.checkNotNullParameter(onActivate, "onActivate");
        materialCardView.setFocusable(true);
        materialCardView.setFocusableInTouchMode(false);
        materialCardView.setClickable(true);
        final float f = materialCardView.getResources().getDisplayMetrics().density;
        final int i4 = (int) (1.0f * f);
        final int i5 = (int) (2.5f * f);
        final int i6 = (int) (3.5f * f);
        materialCardView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda1
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                ViewExtensionsKt.setupTvSourceCardFocus$updateAppearance(materialCardView, f, i6, i3, isSelected, i5, i4, i, i2, z);
            }
        });
        materialCardView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                onActivate.invoke();
            }
        });
        materialCardView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda3
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i7, KeyEvent keyEvent) {
                return ViewExtensionsKt.setupTvSourceCardFocus$lambda$2(onActivate, view, i7, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTvSourceCardFocus$updateAppearance(MaterialCardView materialCardView, float f, int i, int i2, Function0<Boolean> function0, int i3, int i4, int i5, int i6, boolean z) {
        materialCardView.animate().cancel();
        if (z) {
            materialCardView.animate().scaleX(1.05f).scaleY(1.05f).translationZ(f * 16.0f).setDuration(150L).start();
            materialCardView.setStrokeWidth(i);
            materialCardView.setStrokeColor(i2);
            return;
        }
        materialCardView.animate().scaleX(1.0f).scaleY(1.0f).translationZ(0.0f).setDuration(150L).start();
        boolean zBooleanValue = function0.invoke().booleanValue();
        if (!zBooleanValue) {
            i3 = i4;
        }
        materialCardView.setStrokeWidth(i3);
        if (!zBooleanValue) {
            i5 = i6;
        }
        materialCardView.setStrokeColor(i5);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupTvSourceCardFocus$lambda$2(Function0 function0, View view, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (i != 23 && i != 66) {
            return false;
        }
        function0.invoke();
        return true;
    }

    public static /* synthetic */ void setupTvButtonFocus$default(View view, float f, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            f = 1.05f;
        }
        if ((i2 & 2) != 0) {
            i = Color.parseColor("#FFD54F");
        }
        setupTvButtonFocus(view, f, i);
    }

    public static final void setupTvButtonFocus(View view, final float f, final int i) {
        Intrinsics.checkNotNullParameter(view, "<this>");
        view.setFocusable(true);
        view.setFocusableInTouchMode(false);
        view.setClickable(true);
        final float f2 = view.getResources().getDisplayMetrics().density;
        final float translationZ = view.getTranslationZ();
        view.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda6
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view2, boolean z) {
                ViewExtensionsKt.setupTvButtonFocus$lambda$0(f, translationZ, f2, i, view2, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTvButtonFocus$lambda$0(float f, float f2, float f3, int i, View view, boolean z) {
        view.animate().cancel();
        if (z) {
            view.animate().scaleX(f).scaleY(f).translationZ(f2 + (12.0f * f3)).setDuration(150L).start();
            if (view instanceof MaterialButton) {
                MaterialButton materialButton = (MaterialButton) view;
                materialButton.setStrokeWidth((int) (f3 * 2.5f));
                materialButton.setStrokeColor(ColorStateList.valueOf(i));
                return;
            } else {
                if (view instanceof MaterialCardView) {
                    MaterialCardView materialCardView = (MaterialCardView) view;
                    materialCardView.setStrokeWidth((int) (f3 * 3.0f));
                    materialCardView.setStrokeColor(i);
                    return;
                }
                return;
            }
        }
        view.animate().scaleX(1.0f).scaleY(1.0f).translationZ(f2).setDuration(150L).start();
        if (view instanceof MaterialButton) {
            ((MaterialButton) view).setStrokeWidth(0);
        } else if (view instanceof MaterialCardView) {
            ((MaterialCardView) view).setStrokeWidth((int) (f3 * 1.0f));
        }
    }

    public static final void setupTvChipFocus(TextView textView, Function0<Boolean> isSelected, final Function0<Unit> onActivate) {
        Intrinsics.checkNotNullParameter(textView, "<this>");
        Intrinsics.checkNotNullParameter(isSelected, "isSelected");
        Intrinsics.checkNotNullParameter(onActivate, "onActivate");
        textView.setFocusable(true);
        textView.setFocusableInTouchMode(false);
        textView.setClickable(true);
        final float f = textView.getResources().getDisplayMetrics().density;
        final int i = (int) (2.5f * f);
        final int color = Color.parseColor("#FFD54F");
        final float f2 = 16.0f * f;
        textView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda0
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                ViewExtensionsKt.setupTvChipFocus$lambda$0(f, i, color, f2, view, z);
            }
        });
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                onActivate.invoke();
            }
        });
        textView.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda5
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i2, KeyEvent keyEvent) {
                return ViewExtensionsKt.setupTvChipFocus$lambda$2(onActivate, view, i2, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTvChipFocus$lambda$0(float f, int i, int i2, float f2, View view, boolean z) {
        view.animate().cancel();
        if (z) {
            view.animate().scaleX(1.08f).scaleY(1.08f).translationZ(f * 12.0f).setDuration(150L).start();
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(0);
            gradientDrawable.setStroke(i, i2);
            gradientDrawable.setCornerRadius(f2);
            view.setForeground(gradientDrawable);
            return;
        }
        view.animate().scaleX(1.0f).scaleY(1.0f).translationZ(0.0f).setDuration(150L).start();
        view.setForeground(null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupTvChipFocus$lambda$2(Function0 function0, View view, int i, KeyEvent keyEvent) {
        if (i != 23 && i != 66) {
            return false;
        }
        if (keyEvent.getAction() == 1) {
            function0.invoke();
        }
        return true;
    }

    public static /* synthetic */ void setupTvInputFocus$default(EditText editText, Function1 function1, int i, Object obj) {
        if ((i & 1) != 0) {
            function1 = null;
        }
        setupTvInputFocus(editText, function1);
    }

    public static final void setupTvInputFocus(final EditText editText, final Function1<? super View, Unit> function1) {
        Intrinsics.checkNotNullParameter(editText, "<this>");
        MainActivity.Companion companion = MainActivity.INSTANCE;
        Context context = editText.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        final boolean zIsTvDevice = companion.isTvDevice(context);
        editText.setFocusable(true);
        editText.setFocusableInTouchMode(true);
        editText.setShowSoftInputOnFocus(!zIsTvDevice);
        final float f = editText.getResources().getDisplayMetrics().density;
        final int color = Color.parseColor("#FFD54F");
        AppColors appColors = AppColors.INSTANCE;
        Context context2 = editText.getContext();
        Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
        final int iBorder = appColors.border(context2);
        ViewParent parent = editText.getParent();
        while (parent != null && !(parent instanceof TextInputLayout)) {
            parent = parent.getParent();
        }
        final TextInputLayout textInputLayout = parent instanceof TextInputLayout ? (TextInputLayout) parent : null;
        editText.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda7
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                ViewExtensionsKt.setupTvInputFocus$lambda$0(textInputLayout, f, color, function1, zIsTvDevice, editText, iBorder, view, z);
            }
        });
        editText.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ViewExtensionsKt.setupTvInputFocus$lambda$1(editText, view);
            }
        });
        editText.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ViewExtensionsKt$$ExternalSyntheticLambda9
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return ViewExtensionsKt.setupTvInputFocus$lambda$2(editText, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTvInputFocus$lambda$0(TextInputLayout textInputLayout, float f, int i, Function1 function1, boolean z, EditText editText, int i2, View view, boolean z2) {
        InputMethodManager inputMethodManager;
        ViewPropertyAnimator viewPropertyAnimatorTranslationZ;
        ViewPropertyAnimator duration;
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        ViewPropertyAnimator viewPropertyAnimatorScaleX;
        ViewPropertyAnimator viewPropertyAnimatorScaleY;
        ViewPropertyAnimator viewPropertyAnimatorTranslationZ2;
        ViewPropertyAnimator duration2;
        ViewPropertyAnimator viewPropertyAnimatorTranslationZ3;
        ViewPropertyAnimator duration3;
        ViewPropertyAnimator viewPropertyAnimatorAnimate2;
        ViewPropertyAnimator viewPropertyAnimatorScaleX2;
        ViewPropertyAnimator viewPropertyAnimatorScaleY2;
        ViewPropertyAnimator viewPropertyAnimatorTranslationZ4;
        ViewPropertyAnimator duration4;
        if (z2) {
            if (textInputLayout != null) {
                textInputLayout.setBoxStrokeWidth((int) (3.0f * f));
            }
            if (textInputLayout != null) {
                textInputLayout.setBoxStrokeColor(i);
            }
            if (textInputLayout != null && (viewPropertyAnimatorAnimate2 = textInputLayout.animate()) != null && (viewPropertyAnimatorScaleX2 = viewPropertyAnimatorAnimate2.scaleX(1.01f)) != null && (viewPropertyAnimatorScaleY2 = viewPropertyAnimatorScaleX2.scaleY(1.01f)) != null && (viewPropertyAnimatorTranslationZ4 = viewPropertyAnimatorScaleY2.translationZ(f * 8.0f)) != null && (duration4 = viewPropertyAnimatorTranslationZ4.setDuration(150L)) != null) {
                duration4.start();
            }
            ViewPropertyAnimator viewPropertyAnimatorAnimate3 = view.animate();
            if (viewPropertyAnimatorAnimate3 != null && (viewPropertyAnimatorTranslationZ3 = viewPropertyAnimatorAnimate3.translationZ(f * 8.0f)) != null && (duration3 = viewPropertyAnimatorTranslationZ3.setDuration(150L)) != null) {
                duration3.start();
            }
            if (function1 != null) {
                Intrinsics.checkNotNull(view);
                function1.invoke(view);
            }
            if (z) {
                return;
            }
            Object systemService = editText.getContext().getSystemService("input_method");
            inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
            if (inputMethodManager != null) {
                inputMethodManager.showSoftInput(view, 1);
                return;
            }
            return;
        }
        if (textInputLayout != null) {
            textInputLayout.setBoxStrokeWidth((int) (f * 1.0f));
        }
        if (textInputLayout != null) {
            textInputLayout.setBoxStrokeColor(i2);
        }
        if (textInputLayout != null && (viewPropertyAnimatorAnimate = textInputLayout.animate()) != null && (viewPropertyAnimatorScaleX = viewPropertyAnimatorAnimate.scaleX(1.0f)) != null && (viewPropertyAnimatorScaleY = viewPropertyAnimatorScaleX.scaleY(1.0f)) != null && (viewPropertyAnimatorTranslationZ2 = viewPropertyAnimatorScaleY.translationZ(0.0f)) != null && (duration2 = viewPropertyAnimatorTranslationZ2.setDuration(150L)) != null) {
            duration2.start();
        }
        ViewPropertyAnimator viewPropertyAnimatorAnimate4 = view.animate();
        if (viewPropertyAnimatorAnimate4 != null && (viewPropertyAnimatorTranslationZ = viewPropertyAnimatorAnimate4.translationZ(0.0f)) != null && (duration = viewPropertyAnimatorTranslationZ.setDuration(150L)) != null) {
            duration.start();
        }
        Object systemService2 = editText.getContext().getSystemService("input_method");
        inputMethodManager = systemService2 instanceof InputMethodManager ? (InputMethodManager) systemService2 : null;
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(view.getWindowToken(), 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTvInputFocus$lambda$1(EditText editText, View view) {
        Object systemService = editText.getContext().getSystemService("input_method");
        InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
        if (inputMethodManager != null) {
            inputMethodManager.showSoftInput(view, 2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupTvInputFocus$lambda$2(EditText editText, View view, int i, KeyEvent keyEvent) {
        if (i == 23) {
            if (keyEvent.getAction() == 1) {
                Object systemService = editText.getContext().getSystemService("input_method");
                InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
                if (inputMethodManager != null) {
                    inputMethodManager.showSoftInput(view, 2);
                }
            }
            return true;
        }
        if (i == 19 && keyEvent.getAction() == 0 && editText.getNextFocusUpId() != -1) {
            View rootView = editText.getRootView();
            View viewFindViewById = rootView != null ? rootView.findViewById(editText.getNextFocusUpId()) : null;
            if (viewFindViewById == null || !viewFindViewById.isFocusable()) {
                return false;
            }
            viewFindViewById.requestFocus();
            return true;
        }
        if (i == 66 && keyEvent.getAction() == 1) {
            Object systemService2 = editText.getContext().getSystemService("input_method");
            InputMethodManager inputMethodManager2 = systemService2 instanceof InputMethodManager ? (InputMethodManager) systemService2 : null;
            if (inputMethodManager2 != null) {
                inputMethodManager2.showSoftInput(view, 2);
            }
        }
        return false;
    }
}
