package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.text.Editable;
import android.text.InputFilter;
import android.text.method.PasswordTransformationMethod;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.fragment.app.Fragment;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: HiddenCategoryPinManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000B\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\u001a\u001a\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00010\u0004H\u0000\u001a\"\u0010\u0005\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u00072\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00010\u0004H\u0002\u001a\"\u0010\b\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u00072\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00010\u0004H\u0002\u001a\u0018\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0002\u001a\u0012\u0010\u000f\u001a\u00020\u00102\b\b\u0002\u0010\u0011\u001a\u00020\u000eH\u0002\u001a\u0010\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0002¨\u0006\u0016"}, d2 = {"requireHiddenCategoryPinAccess", "", "Landroidx/fragment/app/Fragment;", "onVerified", "Lkotlin/Function0;", "showHiddenCategoryPinSetupDialog", "pinManager", "Lcom/gunes/tv/HiddenCategoryPinManager;", "showHiddenCategoryPinVerifyDialog", "createPinEditText", "Landroid/widget/EditText;", "context", "Landroid/content/Context;", "hintRes", "", "defaultDialogLayoutParams", "Landroid/widget/LinearLayout$LayoutParams;", "topMargin", "isValidPin", "", "pin", "", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class HiddenCategoryPinManagerKt {
    public static final void requireHiddenCategoryPinAccess(Fragment fragment, Function0<Unit> onVerified) {
        Intrinsics.checkNotNullParameter(fragment, "<this>");
        Intrinsics.checkNotNullParameter(onVerified, "onVerified");
        Context contextRequireContext = fragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        HiddenCategoryPinManager hiddenCategoryPinManager = new HiddenCategoryPinManager(contextRequireContext);
        if (hiddenCategoryPinManager.hasPin()) {
            showHiddenCategoryPinVerifyDialog(fragment, hiddenCategoryPinManager, onVerified);
        } else {
            showHiddenCategoryPinSetupDialog(fragment, hiddenCategoryPinManager, onVerified);
        }
    }

    private static final void showHiddenCategoryPinSetupDialog(Fragment fragment, final HiddenCategoryPinManager hiddenCategoryPinManager, final Function0<Unit> function0) {
        final Context contextRequireContext = fragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        final EditText editTextCreatePinEditText = createPinEditText(contextRequireContext, R.string.hidden_category_pin_new_hint);
        final EditText editTextCreatePinEditText2 = createPinEditText(contextRequireContext, R.string.hidden_category_pin_confirm_hint);
        LinearLayout linearLayout = new LinearLayout(contextRequireContext);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(48, 24, 48, 0);
        linearLayout.addView(editTextCreatePinEditText, defaultDialogLayoutParams$default(0, 1, null));
        linearLayout.addView(editTextCreatePinEditText2, defaultDialogLayoutParams(24));
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(contextRequireContext).setTitle(R.string.hidden_category_pin_setup_title).setMessage(R.string.hidden_category_pin_setup_message).setView(linearLayout).setPositiveButton(R.string.hidden_category_pin_save, (DialogInterface.OnClickListener) null).setNegativeButton(R.string.hidden_category_pin_cancel, (DialogInterface.OnClickListener) null).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.HiddenCategoryPinManagerKt$$ExternalSyntheticLambda3
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                HiddenCategoryPinManagerKt.showHiddenCategoryPinSetupDialog$lambda$1(alertDialogCreate, editTextCreatePinEditText, editTextCreatePinEditText2, contextRequireContext, hiddenCategoryPinManager, function0, dialogInterface);
            }
        });
        alertDialogCreate.show();
        editTextCreatePinEditText.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHiddenCategoryPinSetupDialog$lambda$1(final AlertDialog alertDialog, final EditText editText, final EditText editText2, final Context context, final HiddenCategoryPinManager hiddenCategoryPinManager, final Function0 function0, DialogInterface dialogInterface) {
        Button button = alertDialog.getButton(-1);
        if (button != null) {
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HiddenCategoryPinManagerKt$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    HiddenCategoryPinManagerKt.showHiddenCategoryPinSetupDialog$lambda$1$0(editText, editText2, context, hiddenCategoryPinManager, alertDialog, function0, view);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHiddenCategoryPinSetupDialog$lambda$1$0(EditText editText, EditText editText2, Context context, HiddenCategoryPinManager hiddenCategoryPinManager, AlertDialog alertDialog, Function0 function0, View view) {
        Editable text = editText.getText();
        String string = text != null ? text.toString() : null;
        if (string == null) {
            string = "";
        }
        String string2 = StringsKt.trim((CharSequence) string).toString();
        Editable text2 = editText2.getText();
        String string3 = text2 != null ? text2.toString() : null;
        String string4 = StringsKt.trim((CharSequence) (string3 != null ? string3 : "")).toString();
        if (!isValidPin(string2)) {
            Toast.makeText(context, R.string.hidden_category_pin_invalid, 0).show();
            return;
        }
        if (!Intrinsics.areEqual(string2, string4)) {
            Toast.makeText(context, R.string.hidden_category_pin_mismatch, 0).show();
            return;
        }
        hiddenCategoryPinManager.savePin(string2);
        alertDialog.dismiss();
        Toast.makeText(context, R.string.hidden_category_pin_created, 0).show();
        function0.invoke();
    }

    private static final void showHiddenCategoryPinVerifyDialog(Fragment fragment, final HiddenCategoryPinManager hiddenCategoryPinManager, final Function0<Unit> function0) {
        final Context contextRequireContext = fragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        final EditText editTextCreatePinEditText = createPinEditText(contextRequireContext, R.string.hidden_category_pin_enter_hint);
        LinearLayout linearLayout = new LinearLayout(contextRequireContext);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(48, 24, 48, 0);
        linearLayout.addView(editTextCreatePinEditText, defaultDialogLayoutParams$default(0, 1, null));
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(contextRequireContext).setTitle(R.string.hidden_category_pin_verify_title).setView(linearLayout).setPositiveButton(R.string.hidden_category_pin_confirm, (DialogInterface.OnClickListener) null).setNegativeButton(R.string.hidden_category_pin_cancel, (DialogInterface.OnClickListener) null).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.HiddenCategoryPinManagerKt$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                HiddenCategoryPinManagerKt.showHiddenCategoryPinVerifyDialog$lambda$1(alertDialogCreate, editTextCreatePinEditText, hiddenCategoryPinManager, contextRequireContext, function0, dialogInterface);
            }
        });
        alertDialogCreate.show();
        editTextCreatePinEditText.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHiddenCategoryPinVerifyDialog$lambda$1(final AlertDialog alertDialog, final EditText editText, final HiddenCategoryPinManager hiddenCategoryPinManager, final Context context, final Function0 function0, DialogInterface dialogInterface) {
        Button button = alertDialog.getButton(-1);
        if (button != null) {
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.HiddenCategoryPinManagerKt$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    HiddenCategoryPinManagerKt.showHiddenCategoryPinVerifyDialog$lambda$1$0(editText, hiddenCategoryPinManager, context, alertDialog, function0, view);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHiddenCategoryPinVerifyDialog$lambda$1$0(EditText editText, HiddenCategoryPinManager hiddenCategoryPinManager, Context context, AlertDialog alertDialog, Function0 function0, View view) {
        Editable text = editText.getText();
        String string = text != null ? text.toString() : null;
        if (string == null) {
            string = "";
        }
        if (!hiddenCategoryPinManager.verifyPin(StringsKt.trim((CharSequence) string).toString())) {
            Toast.makeText(context, R.string.hidden_category_pin_wrong, 0).show();
        } else {
            alertDialog.dismiss();
            function0.invoke();
        }
    }

    private static final EditText createPinEditText(Context context, int i) {
        EditText editText = new EditText(context);
        editText.setHint(context.getString(i));
        editText.setInputType(18);
        editText.setTransformationMethod(PasswordTransformationMethod.getInstance());
        editText.setFilters(new InputFilter.LengthFilter[]{new InputFilter.LengthFilter(8)});
        editText.setSingleLine(true);
        return editText;
    }

    static /* synthetic */ LinearLayout.LayoutParams defaultDialogLayoutParams$default(int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 0;
        }
        return defaultDialogLayoutParams(i);
    }

    private static final LinearLayout.LayoutParams defaultDialogLayoutParams(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        if (i > 0) {
            layoutParams.topMargin = i;
        }
        return layoutParams;
    }

    private static final boolean isValidPin(String str) {
        if (str.length() >= 4) {
            String str2 = str;
            for (int i = 0; i < str2.length(); i++) {
                if (Character.isDigit(str2.charAt(i))) {
                }
            }
            return true;
        }
        return false;
    }
}
