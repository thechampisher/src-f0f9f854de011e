package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.messaging.Constants;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;

/* JADX INFO: compiled from: ChannelActionMenu.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000H\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a&\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007H\u0002\u001aT\u0010\t\u001a\u00020\b*\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u00052\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000f\u001a\u00020\u00102\u0012\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\b0\u00122\u000e\b\u0002\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00150\u0014H\u0001\u001a(\u0010\u0016\u001a\u00020\b*\u00020\u00172\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u00052\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u0005H\u0001¨\u0006\u0018"}, d2 = {"createActionButton", "Landroid/widget/Button;", "context", "Landroid/content/Context;", Constants.ScionAnalytics.PARAM_LABEL, "", "onClick", "Lkotlin/Function0;", "", "showLiveChannelActionMenu", "Landroidx/fragment/app/Fragment;", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "contentType", "sourceProviderId", "isFavorite", "", "onFavoriteToggle", "Lkotlin/Function1;", "extraActions", "", "Lcom/gunes/tv/ChannelActionMenuExtra;", "openAddChannelToUserListEditor", "Lcom/gunes/tv/MainActivity;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class ChannelActionMenuKt {
    private static final Button createActionButton(Context context, String str, final Function0<Unit> function0) {
        Button button = new Button(context);
        button.setText(str);
        button.setBackground(context.getDrawable(R.drawable.channel_card_selector));
        button.setAllCaps(false);
        button.setTextSize(14.0f);
        button.setTextColor(AppColors.INSTANCE.text(context));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                function0.invoke();
            }
        });
        return button;
    }

    public static /* synthetic */ void showLiveChannelActionMenu$default(Fragment fragment, Channel channel, String str, String str2, boolean z, Function1 function1, List list, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = null;
        }
        String str3 = str2;
        if ((i & 32) != 0) {
            list = CollectionsKt.emptyList();
        }
        showLiveChannelActionMenu(fragment, channel, str, str3, z, function1, list);
    }

    public static final void showLiveChannelActionMenu(final Fragment fragment, final Channel channel, final String contentType, final String str, final boolean z, final Function1<? super Boolean, Unit> onFavoriteToggle, List<ChannelActionMenuExtra> extraActions) {
        String string;
        Intrinsics.checkNotNullParameter(fragment, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        Intrinsics.checkNotNullParameter(onFavoriteToggle, "onFavoriteToggle");
        Intrinsics.checkNotNullParameter(extraActions, "extraActions");
        final Context context = fragment.getContext();
        if (context == null) {
            return;
        }
        FragmentActivity activity = fragment.getActivity();
        final MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setTitle(channel.getName()).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        float f = fragment.getResources().getDisplayMetrics().density;
        final LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        int i = (int) (24 * f);
        int i2 = (int) (12 * f);
        linearLayout.setPadding(i, i2, i, i2);
        if (z) {
            string = fragment.getString(R.string.channel_action_remove_from_favorites);
        } else {
            string = fragment.getString(R.string.channel_action_add_to_favorites);
        }
        String str2 = string;
        Intrinsics.checkNotNull(str2);
        linearLayout.addView(createActionButton(context, str2, new Function0() { // from class: com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return ChannelActionMenuKt.showLiveChannelActionMenu$lambda$1(objectRef, alertDialogCreate, onFavoriteToggle, z, context, fragment);
            }
        }));
        String string2 = fragment.getString(R.string.channel_action_add_to_user_list);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        linearLayout.addView(createActionButton(context, string2, new Function0() { // from class: com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return ChannelActionMenuKt.showLiveChannelActionMenu$lambda$2(objectRef, alertDialogCreate, mainActivity, channel, contentType, str);
            }
        }));
        for (final ChannelActionMenuExtra channelActionMenuExtra : extraActions) {
            linearLayout.addView(createActionButton(context, channelActionMenuExtra.getLabel(), new Function0() { // from class: com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return ChannelActionMenuKt.showLiveChannelActionMenu$lambda$3$0(objectRef, channelActionMenuExtra, alertDialogCreate);
                }
            }));
        }
        String string3 = fragment.getString(R.string.common_cancel);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        linearLayout.addView(createActionButton(context, string3, new Function0() { // from class: com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return ChannelActionMenuKt.showLiveChannelActionMenu$lambda$4(alertDialogCreate);
            }
        }));
        alertDialogCreate.setView(linearLayout);
        alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                ChannelActionMenuKt.showLiveChannelActionMenu$lambda$5(objectRef, dialogInterface);
            }
        });
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                ChannelActionMenuKt.showLiveChannelActionMenu$lambda$6(linearLayout, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v0, types: [T, com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda7] */
    public static final Unit showLiveChannelActionMenu$lambda$1(Ref.ObjectRef objectRef, AlertDialog alertDialog, final Function1 function1, final boolean z, final Context context, final Fragment fragment) {
        objectRef.element = new Function0() { // from class: com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda7
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return ChannelActionMenuKt.showLiveChannelActionMenu$lambda$1$0(function1, z, context, fragment);
            }
        };
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showLiveChannelActionMenu$lambda$1$0(Function1 function1, boolean z, Context context, Fragment fragment) {
        int i;
        function1.invoke(Boolean.valueOf(!z));
        if (z) {
            i = R.string.toast_favorites_removed;
        } else {
            i = R.string.toast_favorites_added;
        }
        Toast.makeText(context, fragment.getString(i), 0).show();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v0, types: [T, com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda6] */
    public static final Unit showLiveChannelActionMenu$lambda$2(Ref.ObjectRef objectRef, AlertDialog alertDialog, final MainActivity mainActivity, final Channel channel, final String str, final String str2) {
        objectRef.element = new Function0() { // from class: com.gunes.tv.ChannelActionMenuKt$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return ChannelActionMenuKt.showLiveChannelActionMenu$lambda$2$0(mainActivity, channel, str, str2);
            }
        };
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showLiveChannelActionMenu$lambda$2$0(MainActivity mainActivity, Channel channel, String str, String str2) {
        openAddChannelToUserListEditor(mainActivity, channel, str, str2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r1v1, types: [T, kotlin.jvm.functions.Function0] */
    public static final Unit showLiveChannelActionMenu$lambda$3$0(Ref.ObjectRef objectRef, ChannelActionMenuExtra channelActionMenuExtra, AlertDialog alertDialog) {
        objectRef.element = channelActionMenuExtra.getOnClick();
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showLiveChannelActionMenu$lambda$4(AlertDialog alertDialog) {
        alertDialog.dismiss();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLiveChannelActionMenu$lambda$5(Ref.ObjectRef objectRef, DialogInterface dialogInterface) {
        Function0 function0 = (Function0) objectRef.element;
        if (function0 != null) {
            function0.invoke();
        }
        objectRef.element = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLiveChannelActionMenu$lambda$6(LinearLayout linearLayout, DialogInterface dialogInterface) {
        View childAt = linearLayout.getChildAt(0);
        if (childAt != null) {
            childAt.requestFocus();
        }
    }

    public static /* synthetic */ void openAddChannelToUserListEditor$default(MainActivity mainActivity, Channel channel, String str, String str2, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = null;
        }
        openAddChannelToUserListEditor(mainActivity, channel, str, str2);
    }

    public static final void openAddChannelToUserListEditor(MainActivity mainActivity, Channel channel, String contentType, String str) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        Intrinsics.checkNotNullParameter(contentType, "contentType");
        if (mainActivity.getDrawerLayout$app_release().isDrawerOpen(8388611)) {
            mainActivity.getDrawerLayout$app_release().closeDrawer(8388611);
        }
        mainActivity.getSupportFragmentManager().beginTransaction().replace(R.id.main_content, AddChannelToUserListFragment.INSTANCE.newInstance(channel, contentType, str)).addToBackStack(null).commit();
    }
}
