package com.gunes.tv;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.autofill.HintConstants;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.Insets;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.exoplayer.upstream.CmcdData;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.card.MaterialCardView;
import com.google.android.material.textfield.TextInputEditText;
import com.google.common.net.HttpHeaders;
import com.gunes.tv.databinding.FragmentAddVodSourceBinding;
import java.io.File;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.ResultKt;
import kotlin.Triple;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: compiled from: AddVodSourceFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u008a\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0018\n\u0002\b\u0005\b\u0007\u0018\u0000 Q2\u00020\u0001:\u0002PQB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010 \u001a\u00020!2\b\u0010\"\u001a\u0004\u0018\u00010#H\u0016J$\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020'2\b\u0010(\u001a\u0004\u0018\u00010)2\b\u0010\"\u001a\u0004\u0018\u00010#H\u0016J\u001a\u0010*\u001a\u00020!2\u0006\u0010+\u001a\u00020%2\b\u0010\"\u001a\u0004\u0018\u00010#H\u0016J\u0010\u0010,\u001a\u00020\u00152\u0006\u0010-\u001a\u00020\u0015H\u0002J\u0018\u0010.\u001a\u00020!2\u0006\u0010/\u001a\u00020\u001a2\b\b\u0002\u00100\u001a\u000201J\u0010\u00102\u001a\u00020!2\u0006\u00103\u001a\u00020\u0017H\u0002J\u0010\u00104\u001a\u00020!2\u0006\u0010/\u001a\u00020\u001aH\u0002J\b\u00105\u001a\u00020!H\u0002J\b\u00106\u001a\u00020!H\u0002J\b\u00107\u001a\u00020!H\u0002J\b\u00108\u001a\u00020!H\u0002J\b\u00109\u001a\u00020!H\u0002J\u0010\u0010:\u001a\u00020!2\u0006\u0010;\u001a\u00020%H\u0002J\u0010\u0010<\u001a\u00020!2\u0006\u0010=\u001a\u00020)H\u0002J\u0010\u0010>\u001a\u00020\u00172\u0006\u0010?\u001a\u00020\u0017H\u0002J\u001a\u0010@\u001a\u00020!2\u0006\u0010A\u001a\u00020B2\b\b\u0002\u0010C\u001a\u000201H\u0002J\u0010\u0010D\u001a\u00020!2\u0006\u0010E\u001a\u00020\u0017H\u0002J$\u0010F\u001a\u00020!2\f\u0010G\u001a\b\u0012\u0004\u0012\u00020I0H2\f\u0010J\u001a\b\u0012\u0004\u0012\u00020B0HH\u0002J,\u0010K\u001a\u00020!2\f\u0010G\u001a\b\u0012\u0004\u0012\u00020I0H2\u0006\u0010L\u001a\u00020M2\f\u0010J\u001a\b\u0012\u0004\u0012\u00020B0HH\u0002J\b\u0010N\u001a\u00020!H\u0016J\b\u0010O\u001a\u00020!H\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u001d\u0010\t\u001a\u0004\u0018\u00010\n8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\r\u0010\u000e\u001a\u0004\b\u000b\u0010\fR\u001d\u0010\u000f\u001a\u0004\u0018\u00010\u00108BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0013\u0010\u000e\u001a\u0004\b\u0011\u0010\u0012R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0017X\u0082D¢\u0006\u0002\n\u0000R\u001c\u0010\u001c\u001a\u0010\u0012\f\u0012\n \u001f*\u0004\u0018\u00010\u001e0\u001e0\u001dX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006R"}, d2 = {"Lcom/gunes/tv/AddVodSourceFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;", "mainActivity", "Lcom/gunes/tv/MainActivity;", "getMainActivity", "()Lcom/gunes/tv/MainActivity;", "mainActivity$delegate", "Lkotlin/Lazy;", "vodDao", "Lcom/gunes/tv/VodDao;", "getVodDao", "()Lcom/gunes/tv/VodDao;", "vodDao$delegate", "editId", "", "activeFilePicker", "", "activeM3uFormat", "currentSourceType", "Lcom/gunes/tv/AddVodSourceFragment$SourceType;", "TAG", "pickFile", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "kotlin.jvm.PlatformType", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onViewCreated", "view", "getThemeColor", "attr", "selectSource", "type", "requestFormFocus", "", "updateM3uFormatChips", "format", "updateCardDirectionalNavigation", "setupSourceCards", "detectFromClipboardVod", "populateFieldsForEditing", "setupButtons", "setupKeyboardAndScrollHandling", "scrollToFocusedView", "focusedView", "setupAllEditTextsFocusScroll", "viewGroup", "normalizeDirectMediaUrl", "rawUrl", "saveSource", "source", "Lcom/gunes/tv/VodSource;", "showToast", "fetchAndShowSelectionDialog", HintConstants.AUTOFILL_HINT_USERNAME, "showCustomSelectionDialog", "githubLists", "", "Lcom/gunes/tv/GithubListInfo;", "existingSources", "processSelectedLists", "checkedState", "", "onResume", "onDestroyView", "SourceType", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AddVodSourceFragment extends Fragment {
    private static final String ARG_EDIT_ID = "edit_id";
    private FragmentAddVodSourceBinding _binding;
    private final ActivityResultLauncher<Intent> pickFile;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    /* JADX INFO: renamed from: mainActivity$delegate, reason: from kotlin metadata */
    private final Lazy mainActivity = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda29
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return AddVodSourceFragment.mainActivity_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: vodDao$delegate, reason: from kotlin metadata */
    private final Lazy vodDao = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda30
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return AddVodSourceFragment.vodDao_delegate$lambda$0(this.f$0);
        }
    });
    private int editId = -1;
    private String activeFilePicker = "m3u8";
    private String activeM3uFormat = "m3u";
    private SourceType currentSourceType = SourceType.XTREAM;
    private final String TAG = "VOD_SAVE_DEBUG";

    /* JADX INFO: compiled from: AddVodSourceFragment.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\t\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006j\u0002\b\u0007j\u0002\b\bj\u0002\b\t¨\u0006\n"}, d2 = {"Lcom/gunes/tv/AddVodSourceFragment$SourceType;", "", "<init>", "(Ljava/lang/String;I)V", "XTREAM", "M3U", "MAC", "MEDIAHUB", "BULK", "DIRECT", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum SourceType {
        XTREAM,
        M3U,
        MAC,
        MEDIAHUB,
        BULK,
        DIRECT;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<SourceType> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: AddVodSourceFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[SourceType.values().length];
            try {
                iArr[SourceType.XTREAM.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[SourceType.M3U.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[SourceType.MAC.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[SourceType.MEDIAHUB.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[SourceType.BULK.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[SourceType.DIRECT.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public AddVodSourceFragment() {
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda31
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                AddVodSourceFragment.pickFile$lambda$0(this.f$0, (ActivityResult) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResult(...)");
        this.pickFile = activityResultLauncherRegisterForActivityResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final FragmentAddVodSourceBinding getBinding() {
        FragmentAddVodSourceBinding fragmentAddVodSourceBinding = this._binding;
        Intrinsics.checkNotNull(fragmentAddVodSourceBinding);
        return fragmentAddVodSourceBinding;
    }

    private final MainActivity getMainActivity() {
        return (MainActivity) this.mainActivity.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MainActivity mainActivity_delegate$lambda$0(AddVodSourceFragment addVodSourceFragment) {
        FragmentActivity activity = addVodSourceFragment.getActivity();
        if (activity instanceof MainActivity) {
            return (MainActivity) activity;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final VodDao getVodDao() {
        return (VodDao) this.vodDao.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodDao vodDao_delegate$lambda$0(AddVodSourceFragment addVodSourceFragment) {
        VodDatabase vodDatabase$app_release;
        MainActivity mainActivity = addVodSourceFragment.getMainActivity();
        if (mainActivity == null || (vodDatabase$app_release = mainActivity.getVodDatabase$app_release()) == null) {
            return null;
        }
        return vodDatabase$app_release.vodDao();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void pickFile$lambda$0(AddVodSourceFragment addVodSourceFragment, ActivityResult result) {
        Intent data;
        Uri data2;
        Intrinsics.checkNotNullParameter(result, "result");
        if (result.getResultCode() != -1 || (data = result.getData()) == null || (data2 = data.getData()) == null) {
            return;
        }
        try {
            addVodSourceFragment.requireActivity().getContentResolver().takePersistableUriPermission(data2, 1);
        } catch (SecurityException e) {
            Log.e(addVodSourceFragment.TAG, "URI için kalıcı izin alınamadı: " + data2, e);
        }
        String string = data2.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        if (Intrinsics.areEqual(addVodSourceFragment.activeFilePicker, "direct")) {
            addVodSourceFragment.getBinding().etDirectMediaUrl.setText(string);
            return;
        }
        addVodSourceFragment.getBinding().etM3u8Url.setText(string);
        String lowerCase = string.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) ".json", false, 2, (Object) null)) {
            addVodSourceFragment.updateM3uFormatChips("json");
        } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) ".html", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".htm", false, 2, (Object) null)) {
            addVodSourceFragment.updateM3uFormatChips("html");
        } else {
            addVodSourceFragment.updateM3uFormatChips("m3u");
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.editId = arguments.getInt(ARG_EDIT_ID, -1);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = FragmentAddVodSourceBinding.inflate(inflater, container, false);
        ScrollView root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        setupSourceCards();
        setupButtons();
        setupKeyboardAndScrollHandling();
        selectSource(SourceType.XTREAM, this.editId != -1);
        if (this.editId != -1) {
            populateFieldsForEditing();
        } else {
            getBinding().cardSourceXtreamVod.postDelayed(new Runnable() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda27
                @Override // java.lang.Runnable
                public final void run() {
                    AddVodSourceFragment.onViewCreated$lambda$0(this.f$0);
                }
            }, 100L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$0(AddVodSourceFragment addVodSourceFragment) {
        if (addVodSourceFragment._binding == null || !addVodSourceFragment.isAdded()) {
            return;
        }
        addVodSourceFragment.getBinding().cardSourceXtreamVod.requestFocus();
    }

    private final int getThemeColor(int attr) {
        TypedValue typedValue = new TypedValue();
        requireContext().getTheme().resolveAttribute(attr, typedValue, true);
        return typedValue.data;
    }

    public static /* synthetic */ void selectSource$default(AddVodSourceFragment addVodSourceFragment, SourceType sourceType, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        addVodSourceFragment.selectSource(sourceType, z);
    }

    public final void selectSource(SourceType type, boolean requestFormFocus) {
        Intrinsics.checkNotNullParameter(type, "type");
        this.currentSourceType = type;
        int themeColor = getThemeColor(R.attr.appAccentColor);
        int themeColor2 = getThemeColor(R.attr.appBorderColor);
        int themeColor3 = getThemeColor(R.attr.appSurfaceColor);
        int themeColor4 = getThemeColor(R.attr.appSurfaceAltColor);
        int themeColor5 = getThemeColor(R.attr.appTextMutedColor);
        int i = (int) (getResources().getDisplayMetrics().density * 2.5f);
        int i2 = (int) (getResources().getDisplayMetrics().density * 1.0f);
        for (Triple triple : CollectionsKt.listOf((Object[]) new Triple[]{new Triple(getBinding().cardSourceXtreamVod, getBinding().tvStatusXtreamVod, SourceType.XTREAM), new Triple(getBinding().cardSourceM3uVod, getBinding().tvStatusM3uVod, SourceType.M3U), new Triple(getBinding().cardSourceMacVod, getBinding().tvStatusMacVod, SourceType.MAC), new Triple(getBinding().cardSourceMediahubVod, getBinding().tvStatusMediahubVod, SourceType.MEDIAHUB), new Triple(getBinding().cardSourceBulkVod, getBinding().tvStatusBulkVod, SourceType.BULK), new Triple(getBinding().cardSourceDirectVod, getBinding().tvStatusDirectVod, SourceType.DIRECT)})) {
            Object objComponent1 = triple.component1();
            Intrinsics.checkNotNullExpressionValue(objComponent1, "component1(...)");
            MaterialCardView materialCardView = (MaterialCardView) objComponent1;
            Object objComponent2 = triple.component2();
            Intrinsics.checkNotNullExpressionValue(objComponent2, "component2(...)");
            TextView textView = (TextView) objComponent2;
            boolean z = ((SourceType) triple.component3()) == type;
            if (!materialCardView.hasFocus()) {
                materialCardView.setStrokeWidth(z ? i : i2);
                materialCardView.setStrokeColor(z ? themeColor : themeColor2);
            }
            materialCardView.setCardBackgroundColor(z ? themeColor4 : themeColor3);
            if (z) {
                textView.setText(getString(R.string.add_card_status_active));
                textView.setTextColor(themeColor);
                textView.setTypeface(null, 1);
            } else {
                textView.setText(getString(R.string.add_card_status_open));
                textView.setTextColor(themeColor5);
                textView.setTypeface(null, 0);
            }
        }
        getBinding().contentXtream.setVisibility(type == SourceType.XTREAM ? 0 : 8);
        getBinding().contentM3u.setVisibility(type == SourceType.M3U ? 0 : 8);
        getBinding().contentMacVod.setVisibility(type == SourceType.MAC ? 0 : 8);
        getBinding().contentMediaHubVod.setVisibility(type == SourceType.MEDIAHUB ? 0 : 8);
        getBinding().contentBulkVod.setVisibility(type == SourceType.BULK ? 0 : 8);
        getBinding().contentDirectMedia.setVisibility(type == SourceType.DIRECT ? 0 : 8);
        getBinding().layoutOptionalHeaders.setVisibility(type == SourceType.BULK ? 8 : 0);
        updateCardDirectionalNavigation(type);
        if (requestFormFocus) {
            switch (WhenMappings.$EnumSwitchMapping$0[type.ordinal()]) {
                case 1:
                    getBinding().etXtreamName.requestFocus();
                    return;
                case 2:
                    getBinding().etM3u8Name.requestFocus();
                    return;
                case 3:
                    getBinding().etMacVodName.requestFocus();
                    return;
                case 4:
                    getBinding().etMediaHubVodName.requestFocus();
                    return;
                case 5:
                    getBinding().etBulkUserVod.requestFocus();
                    return;
                case 6:
                    getBinding().etDirectMediaUrl.requestFocus();
                    return;
                default:
                    throw new NoWhenBranchMatchedException();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateM3uFormatChips(String format) {
        int i;
        this.activeM3uFormat = format;
        Drawable drawable = ContextCompat.getDrawable(requireContext(), R.drawable.bg_chip_inactive);
        Drawable drawable2 = ContextCompat.getDrawable(requireContext(), R.drawable.bg_chip_active);
        int themeColor = getThemeColor(R.attr.appAccentContrastColor);
        int themeColor2 = getThemeColor(R.attr.appTextColor);
        getBinding().chipFormatM3uVod.setBackground(Intrinsics.areEqual(format, "m3u") ? drawable2 : drawable);
        getBinding().chipFormatM3uVod.setTextColor(Intrinsics.areEqual(format, "m3u") ? themeColor : themeColor2);
        getBinding().chipFormatJsonVod.setBackground(Intrinsics.areEqual(format, "json") ? drawable2 : drawable);
        getBinding().chipFormatJsonVod.setTextColor(Intrinsics.areEqual(format, "json") ? themeColor : themeColor2);
        TextView textView = getBinding().chipFormatHtmlVod;
        if (Intrinsics.areEqual(format, "html")) {
            drawable = drawable2;
        }
        textView.setBackground(drawable);
        TextView textView2 = getBinding().chipFormatHtmlVod;
        if (!Intrinsics.areEqual(format, "html")) {
            themeColor = themeColor2;
        }
        textView2.setTextColor(themeColor);
        TextInputEditText textInputEditText = getBinding().etM3u8Url;
        if (Intrinsics.areEqual(format, "json")) {
            i = R.string.add_hint_json_url_or_path;
        } else {
            i = Intrinsics.areEqual(format, "html") ? R.string.add_hint_html_url_or_path : R.string.add_hint_m3u_url_or_path;
        }
        textInputEditText.setHint(getString(i));
        updateCardDirectionalNavigation(SourceType.M3U);
    }

    private final void updateCardDirectionalNavigation(SourceType type) {
        int i;
        int i2;
        int i3;
        TextInputEditText textInputEditText;
        String str = this.activeM3uFormat;
        if (Intrinsics.areEqual(str, "json")) {
            i = R.id.chipFormatJsonVod;
        } else {
            i = Intrinsics.areEqual(str, "html") ? R.id.chipFormatHtmlVod : R.id.chipFormatM3uVod;
        }
        switch (WhenMappings.$EnumSwitchMapping$0[type.ordinal()]) {
            case 1:
                i2 = R.id.etXtreamName;
                break;
            case 2:
                i2 = i;
                break;
            case 3:
                i2 = R.id.etMacVodName;
                break;
            case 4:
                i2 = R.id.etMediaHubVodName;
                break;
            case 5:
                i2 = R.id.etBulkUserVod;
                break;
            case 6:
                i2 = R.id.etDirectMediaUrl;
                break;
            default:
                throw new NoWhenBranchMatchedException();
        }
        boolean z = getBinding().gridSourceCardsVod.getColumnCount() >= 6;
        if (z) {
            for (Object obj : CollectionsKt.listOf((Object[]) new MaterialCardView[]{getBinding().cardSourceXtreamVod, getBinding().cardSourceM3uVod, getBinding().cardSourceMacVod, getBinding().cardSourceMediahubVod, getBinding().cardSourceBulkVod, getBinding().cardSourceDirectVod})) {
                Intrinsics.checkNotNullExpressionValue(obj, "next(...)");
                MaterialCardView materialCardView = (MaterialCardView) obj;
                materialCardView.setNextFocusUpId(R.id.btn_clipboard_detect_vod);
                materialCardView.setNextFocusDownId(i2);
            }
            getBinding().cardSourceXtreamVod.setNextFocusRightId(R.id.card_source_m3u_vod);
            getBinding().cardSourceM3uVod.setNextFocusLeftId(R.id.card_source_xtream_vod);
            getBinding().cardSourceM3uVod.setNextFocusRightId(R.id.card_source_mac_vod);
            getBinding().cardSourceMacVod.setNextFocusLeftId(R.id.card_source_m3u_vod);
            getBinding().cardSourceMacVod.setNextFocusRightId(R.id.card_source_mediahub_vod);
            getBinding().cardSourceMediahubVod.setNextFocusLeftId(R.id.card_source_mac_vod);
            getBinding().cardSourceMediahubVod.setNextFocusRightId(R.id.card_source_bulk_vod);
            getBinding().cardSourceBulkVod.setNextFocusLeftId(R.id.card_source_mediahub_vod);
            getBinding().cardSourceBulkVod.setNextFocusRightId(R.id.card_source_direct_vod);
            getBinding().cardSourceDirectVod.setNextFocusLeftId(R.id.card_source_bulk_vod);
        } else {
            getBinding().cardSourceXtreamVod.setNextFocusUpId(R.id.btn_clipboard_detect_vod);
            getBinding().cardSourceXtreamVod.setNextFocusDownId(R.id.card_source_mediahub_vod);
            getBinding().cardSourceXtreamVod.setNextFocusRightId(R.id.card_source_m3u_vod);
            getBinding().cardSourceM3uVod.setNextFocusUpId(R.id.btn_clipboard_detect_vod);
            getBinding().cardSourceM3uVod.setNextFocusDownId(R.id.card_source_bulk_vod);
            getBinding().cardSourceM3uVod.setNextFocusLeftId(R.id.card_source_xtream_vod);
            getBinding().cardSourceM3uVod.setNextFocusRightId(R.id.card_source_mac_vod);
            getBinding().cardSourceMacVod.setNextFocusUpId(R.id.btn_clipboard_detect_vod);
            getBinding().cardSourceMacVod.setNextFocusDownId(R.id.card_source_direct_vod);
            getBinding().cardSourceMacVod.setNextFocusLeftId(R.id.card_source_m3u_vod);
            getBinding().cardSourceMediahubVod.setNextFocusUpId(R.id.card_source_xtream_vod);
            getBinding().cardSourceMediahubVod.setNextFocusDownId(i2);
            getBinding().cardSourceMediahubVod.setNextFocusRightId(R.id.card_source_bulk_vod);
            getBinding().cardSourceBulkVod.setNextFocusUpId(R.id.card_source_m3u_vod);
            getBinding().cardSourceBulkVod.setNextFocusDownId(i2);
            getBinding().cardSourceBulkVod.setNextFocusLeftId(R.id.card_source_mediahub_vod);
            getBinding().cardSourceBulkVod.setNextFocusRightId(R.id.card_source_direct_vod);
            getBinding().cardSourceDirectVod.setNextFocusUpId(R.id.card_source_mac_vod);
            getBinding().cardSourceDirectVod.setNextFocusDownId(i2);
            getBinding().cardSourceDirectVod.setNextFocusLeftId(R.id.card_source_bulk_vod);
        }
        int i4 = z ? R.id.card_source_m3u_vod : R.id.card_source_bulk_vod;
        getBinding().chipFormatM3uVod.setNextFocusUpId(i4);
        getBinding().chipFormatM3uVod.setNextFocusDownId(R.id.etM3u8Name);
        getBinding().chipFormatM3uVod.setNextFocusRightId(R.id.chipFormatJsonVod);
        getBinding().chipFormatJsonVod.setNextFocusUpId(i4);
        getBinding().chipFormatJsonVod.setNextFocusDownId(R.id.etM3u8Name);
        getBinding().chipFormatJsonVod.setNextFocusLeftId(R.id.chipFormatM3uVod);
        getBinding().chipFormatJsonVod.setNextFocusRightId(R.id.chipFormatHtmlVod);
        getBinding().chipFormatHtmlVod.setNextFocusUpId(i4);
        getBinding().chipFormatHtmlVod.setNextFocusDownId(R.id.etM3u8Name);
        getBinding().chipFormatHtmlVod.setNextFocusLeftId(R.id.chipFormatJsonVod);
        getBinding().etM3u8Name.setNextFocusUpId(i);
        Button button = getBinding().btnClipboardDetectVod;
        switch (WhenMappings.$EnumSwitchMapping$0[type.ordinal()]) {
            case 1:
                i3 = R.id.card_source_xtream_vod;
                break;
            case 2:
                i3 = R.id.card_source_m3u_vod;
                break;
            case 3:
                i3 = R.id.card_source_mac_vod;
                break;
            case 4:
                i3 = z ? R.id.card_source_mediahub_vod : R.id.card_source_xtream_vod;
                break;
            case 5:
                i3 = z ? R.id.card_source_bulk_vod : R.id.card_source_m3u_vod;
                break;
            case 6:
                i3 = z ? R.id.card_source_direct_vod : R.id.card_source_mac_vod;
                break;
            default:
                throw new NoWhenBranchMatchedException();
        }
        button.setNextFocusDownId(i3);
        switch (WhenMappings.$EnumSwitchMapping$0[type.ordinal()]) {
            case 1:
                textInputEditText = getBinding().etXtreamName;
                break;
            case 2:
                textInputEditText = getBinding().etM3u8Name;
                break;
            case 3:
                textInputEditText = getBinding().etMacVodName;
                break;
            case 4:
                textInputEditText = getBinding().etMediaHubVodName;
                break;
            case 5:
                textInputEditText = getBinding().etBulkUserVod;
                break;
            case 6:
                textInputEditText = getBinding().etDirectMediaUrl;
                break;
            default:
                throw new NoWhenBranchMatchedException();
        }
        Intrinsics.checkNotNull(textInputEditText);
        if (type != SourceType.M3U) {
            if (z) {
                int i5 = WhenMappings.$EnumSwitchMapping$0[type.ordinal()];
                if (i5 == 1) {
                    i = R.id.card_source_xtream_vod;
                } else if (i5 == 3) {
                    i = R.id.card_source_mac_vod;
                } else if (i5 == 4) {
                    i = R.id.card_source_mediahub_vod;
                } else if (i5 == 5) {
                    i = R.id.card_source_bulk_vod;
                } else if (i5 == 6) {
                    i = R.id.card_source_direct_vod;
                } else {
                    i = R.id.card_source_xtream_vod;
                }
            } else {
                int i6 = WhenMappings.$EnumSwitchMapping$0[type.ordinal()];
                if (i6 == 1) {
                    i = R.id.card_source_mediahub_vod;
                } else if (i6 == 3) {
                    i = R.id.card_source_direct_vod;
                } else if (i6 == 4) {
                    i = R.id.card_source_mediahub_vod;
                } else if (i6 != 5 && i6 == 6) {
                    i = R.id.card_source_direct_vod;
                } else {
                    i = R.id.card_source_bulk_vod;
                }
            }
        }
        textInputEditText.setNextFocusUpId(i);
    }

    private final void setupSourceCards() {
        int themeColor = getThemeColor(R.attr.appAccentColor);
        int themeColor2 = getThemeColor(R.attr.appBorderColor);
        MaterialCardView cardSourceXtreamVod = getBinding().cardSourceXtreamVod;
        Intrinsics.checkNotNullExpressionValue(cardSourceXtreamVod, "cardSourceXtreamVod");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceXtreamVod, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddVodSourceFragment.setupSourceCards$lambda$0(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda17
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddVodSourceFragment.setupSourceCards$lambda$1(this.f$0);
            }
        }, 8, null);
        MaterialCardView cardSourceM3uVod = getBinding().cardSourceM3uVod;
        Intrinsics.checkNotNullExpressionValue(cardSourceM3uVod, "cardSourceM3uVod");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceM3uVod, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda18
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddVodSourceFragment.setupSourceCards$lambda$2(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda19
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddVodSourceFragment.setupSourceCards$lambda$3(this.f$0);
            }
        }, 8, null);
        MaterialCardView cardSourceMacVod = getBinding().cardSourceMacVod;
        Intrinsics.checkNotNullExpressionValue(cardSourceMacVod, "cardSourceMacVod");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceMacVod, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda20
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddVodSourceFragment.setupSourceCards$lambda$4(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda21
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddVodSourceFragment.setupSourceCards$lambda$5(this.f$0);
            }
        }, 8, null);
        MaterialCardView cardSourceMediahubVod = getBinding().cardSourceMediahubVod;
        Intrinsics.checkNotNullExpressionValue(cardSourceMediahubVod, "cardSourceMediahubVod");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceMediahubVod, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda23
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddVodSourceFragment.setupSourceCards$lambda$6(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda24
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddVodSourceFragment.setupSourceCards$lambda$7(this.f$0);
            }
        }, 8, null);
        MaterialCardView cardSourceBulkVod = getBinding().cardSourceBulkVod;
        Intrinsics.checkNotNullExpressionValue(cardSourceBulkVod, "cardSourceBulkVod");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceBulkVod, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda25
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddVodSourceFragment.setupSourceCards$lambda$8(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda26
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddVodSourceFragment.setupSourceCards$lambda$9(this.f$0);
            }
        }, 8, null);
        MaterialCardView cardSourceDirectVod = getBinding().cardSourceDirectVod;
        Intrinsics.checkNotNullExpressionValue(cardSourceDirectVod, "cardSourceDirectVod");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceDirectVod, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddVodSourceFragment.setupSourceCards$lambda$10(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddVodSourceFragment.setupSourceCards$lambda$11(this.f$0);
            }
        }, 8, null);
        Button btnClipboardDetectVod = getBinding().btnClipboardDetectVod;
        Intrinsics.checkNotNullExpressionValue(btnClipboardDetectVod, "btnClipboardDetectVod");
        ViewExtensionsKt.setupTvButtonFocus$default(btnClipboardDetectVod, 1.05f, 0, 2, null);
        getBinding().btnClipboardDetectVod.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.detectFromClipboardVod();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$0(AddVodSourceFragment addVodSourceFragment) {
        return addVodSourceFragment.currentSourceType == SourceType.XTREAM;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$1(AddVodSourceFragment addVodSourceFragment) {
        addVodSourceFragment.selectSource(SourceType.XTREAM, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$2(AddVodSourceFragment addVodSourceFragment) {
        return addVodSourceFragment.currentSourceType == SourceType.M3U;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$3(AddVodSourceFragment addVodSourceFragment) {
        addVodSourceFragment.selectSource(SourceType.M3U, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$4(AddVodSourceFragment addVodSourceFragment) {
        return addVodSourceFragment.currentSourceType == SourceType.MAC;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$5(AddVodSourceFragment addVodSourceFragment) {
        addVodSourceFragment.selectSource(SourceType.MAC, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$6(AddVodSourceFragment addVodSourceFragment) {
        return addVodSourceFragment.currentSourceType == SourceType.MEDIAHUB;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$7(AddVodSourceFragment addVodSourceFragment) {
        addVodSourceFragment.selectSource(SourceType.MEDIAHUB, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$8(AddVodSourceFragment addVodSourceFragment) {
        return addVodSourceFragment.currentSourceType == SourceType.BULK;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$9(AddVodSourceFragment addVodSourceFragment) {
        addVodSourceFragment.selectSource(SourceType.BULK, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$10(AddVodSourceFragment addVodSourceFragment) {
        return addVodSourceFragment.currentSourceType == SourceType.DIRECT;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$11(AddVodSourceFragment addVodSourceFragment) {
        addVodSourceFragment.selectSource(SourceType.DIRECT, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void detectFromClipboardVod() {
        ClipData primaryClip;
        ClipData.Item itemAt;
        CharSequence text;
        String string;
        Object systemService = requireContext().getSystemService("clipboard");
        ClipboardManager clipboardManager = systemService instanceof ClipboardManager ? (ClipboardManager) systemService : null;
        String string2 = (clipboardManager == null || (primaryClip = clipboardManager.getPrimaryClip()) == null || (itemAt = primaryClip.getItemAt(0)) == null || (text = itemAt.getText()) == null || (string = text.toString()) == null) ? null : StringsKt.trim((CharSequence) string).toString();
        String str = string2;
        if (str == null || StringsKt.isBlank(str)) {
            Toast.makeText(getContext(), R.string.add_toast_clipboard_empty, 0).show();
            return;
        }
        if (StringsKt.contains((CharSequence) str, (CharSequence) "username=", true) && StringsKt.contains((CharSequence) str, (CharSequence) "password=", true)) {
            selectSource$default(this, SourceType.XTREAM, false, 2, null);
            getBinding().etXtreamServer.setText(StringsKt.substringBefore$default(StringsKt.substringBefore$default(string2, "?", (String) null, 2, (Object) null), "/get.php", (String) null, 2, (Object) null));
            Toast.makeText(getContext(), R.string.add_toast_xtream_detected, 0).show();
            return;
        }
        if (StringsKt.endsWith(string2, ".m3u", true) || StringsKt.endsWith(string2, ".m3u8", true) || StringsKt.contains((CharSequence) str, (CharSequence) ".m3u8", true)) {
            selectSource$default(this, SourceType.M3U, false, 2, null);
            getBinding().etM3u8Url.setText(str);
            Toast.makeText(getContext(), R.string.add_toast_m3u_vod_detected, 0).show();
        } else if (StringsKt.contains((CharSequence) str, (CharSequence) "portal.php", true) || StringsKt.contains((CharSequence) str, (CharSequence) ":8080/c", true)) {
            selectSource$default(this, SourceType.MAC, false, 2, null);
            getBinding().etMacVodPortalUrl.setText(str);
            Toast.makeText(getContext(), R.string.add_toast_mac_detected, 0).show();
        } else {
            if (StringsKt.startsWith(string2, "http://", true) || StringsKt.startsWith(string2, "https://", true)) {
                selectSource$default(this, SourceType.DIRECT, false, 2, null);
                getBinding().etDirectMediaUrl.setText(str);
                Toast.makeText(getContext(), R.string.add_toast_video_stream_detected, 0).show();
                return;
            }
            Toast.makeText(getContext(), getString(R.string.add_toast_clipboard_text_format, string2), 0).show();
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.AddVodSourceFragment$populateFieldsForEditing$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AddVodSourceFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AddVodSourceFragment$populateFieldsForEditing$1", f = "AddVodSourceFragment.kt", i = {}, l = {430}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05551 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        /* JADX INFO: renamed from: com.gunes.tv.AddVodSourceFragment$populateFieldsForEditing$1$WhenMappings */
        /* JADX INFO: compiled from: AddVodSourceFragment.kt */
        @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
        public static final /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[VodSource.SourceType.values().length];
                try {
                    iArr[VodSource.SourceType.XTREAM.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[VodSource.SourceType.M3U8.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[VodSource.SourceType.MAC.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                try {
                    iArr[VodSource.SourceType.MEDIAHUB.ordinal()] = 4;
                } catch (NoSuchFieldError unused4) {
                }
                try {
                    iArr[VodSource.SourceType.DIZIPAL.ordinal()] = 5;
                } catch (NoSuchFieldError unused5) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        C05551(Continuation<? super C05551> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return AddVodSourceFragment.this.new C05551(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05551) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:17:0x0038  */
        /* JADX WARN: Code duplicated, block: B:21:0x004b  */
        /* JADX WARN: Code duplicated, block: B:27:0x0063  */
        /* JADX WARN: Code duplicated, block: B:29:0x0086  */
        /* JADX WARN: Code duplicated, block: B:31:0x00c3  */
        /* JADX WARN: Code duplicated, block: B:34:0x00d7  */
        /* JADX WARN: Code duplicated, block: B:37:0x00eb  */
        /* JADX WARN: Code duplicated, block: B:40:0x00ff  */
        /* JADX WARN: Code duplicated, block: B:43:0x0114 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:44:0x0116  */
        /* JADX WARN: Code duplicated, block: B:46:0x0119  */
        /* JADX WARN: Code duplicated, block: B:48:0x011c  */
        /* JADX WARN: Code duplicated, block: B:50:0x011f  */
        /* JADX WARN: Code duplicated, block: B:51:0x0166  */
        /* JADX WARN: Code duplicated, block: B:53:0x016c  */
        /* JADX WARN: Code duplicated, block: B:54:0x01ac  */
        /* JADX WARN: Code duplicated, block: B:57:0x01e4  */
        /* JADX WARN: Code duplicated, block: B:59:0x0201  */
        /* JADX WARN: Code duplicated, block: B:61:0x024b  */
        /* JADX WARN: Code duplicated, block: B:62:0x0253  */
        /* JADX WARN: Code duplicated, block: B:63:0x025b  */
        /* JADX WARN: Code duplicated, block: B:66:0x005d A[SYNTHETIC] */
        /* JADX WARN: Instruction removed from duplicated block: B:29:0x0086, please report this as an issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Flow<List<VodSource>> allSources;
            List listEmptyList;
            AddVodSourceFragment addVodSourceFragment;
            Iterator it;
            Object next;
            VodSource vodSource;
            String userAgent;
            String referer;
            String origin;
            String posterUrl;
            int i;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i2 = this.label;
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                VodDao vodDao = AddVodSourceFragment.this.getVodDao();
                if (vodDao == null || (allSources = vodDao.getAllSources()) == null) {
                    listEmptyList = CollectionsKt.emptyList();
                } else {
                    this.label = 1;
                    obj = FlowKt.firstOrNull(allSources, this);
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                addVodSourceFragment = AddVodSourceFragment.this;
                it = listEmptyList.iterator();
                do {
                    if (it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (((VodSource) next).getId() != addVodSourceFragment.editId);
                vodSource = (VodSource) next;
                if (vodSource == null) {
                    AddVodSourceFragment.this.getBinding().tvTopBannerTitleVod.setText(AddVodSourceFragment.this.getString(R.string.add_vod_edit_banner_title));
                    AddVodSourceFragment.this.getBinding().cardSourceDirectVod.setVisibility(8);
                    AddVodSourceFragment.this.getBinding().cardSourceBulkVod.setVisibility(8);
                    TextInputEditText textInputEditText = AddVodSourceFragment.this.getBinding().etUserAgent;
                    userAgent = vodSource.getUserAgent();
                    if (userAgent == null) {
                        userAgent = "";
                    }
                    textInputEditText.setText(userAgent);
                    TextInputEditText textInputEditText2 = AddVodSourceFragment.this.getBinding().etReferer;
                    referer = vodSource.getReferer();
                    if (referer == null) {
                        referer = "";
                    }
                    textInputEditText2.setText(referer);
                    TextInputEditText textInputEditText3 = AddVodSourceFragment.this.getBinding().etOrigin;
                    origin = vodSource.getOrigin();
                    if (origin == null) {
                        origin = "";
                    }
                    textInputEditText3.setText(origin);
                    TextInputEditText textInputEditText4 = AddVodSourceFragment.this.getBinding().etPosterUrl;
                    posterUrl = vodSource.getPosterUrl();
                    if (posterUrl == null) {
                        posterUrl = "";
                    }
                    textInputEditText4.setText(posterUrl);
                    i = WhenMappings.$EnumSwitchMapping$0[vodSource.getSourceType().ordinal()];
                    if (i != 1) {
                        AddVodSourceFragment.selectSource$default(AddVodSourceFragment.this, SourceType.XTREAM, false, 2, null);
                        AddVodSourceFragment.this.getBinding().etXtreamName.setText(vodSource.getName());
                        AddVodSourceFragment.this.getBinding().etXtreamServer.setText(vodSource.getServerUrl());
                        AddVodSourceFragment.this.getBinding().etXtreamUsername.setText(vodSource.getUsername());
                        AddVodSourceFragment.this.getBinding().etXtreamPassword.setText(vodSource.getPassword());
                        AddVodSourceFragment.this.getBinding().btnAddXtream.setText(AddVodSourceFragment.this.getString(R.string.common_update));
                    } else if (i != 2) {
                        AddVodSourceFragment.selectSource$default(AddVodSourceFragment.this, SourceType.M3U, false, 2, null);
                        AddVodSourceFragment.this.getBinding().etM3u8Name.setText(vodSource.getName());
                        AddVodSourceFragment.this.getBinding().etM3u8Url.setText(vodSource.getServerUrl());
                        AddVodSourceFragment.this.getBinding().btnAddM3u8.setText(AddVodSourceFragment.this.getString(R.string.common_update));
                        if (StringsKt.endsWith(vodSource.getServerUrl(), ".html", true)) {
                            AddVodSourceFragment.this.updateM3uFormatChips("html");
                        } else {
                            AddVodSourceFragment.this.updateM3uFormatChips("m3u");
                        }
                    } else if (i != 3) {
                        AddVodSourceFragment.selectSource$default(AddVodSourceFragment.this, SourceType.MAC, false, 2, null);
                        AddVodSourceFragment.this.getBinding().etMacVodName.setText(vodSource.getName());
                        AddVodSourceFragment.this.getBinding().etMacVodPortalUrl.setText(vodSource.getServerUrl());
                        TextInputEditText textInputEditText5 = AddVodSourceFragment.this.getBinding().etMacVodAddress;
                        String macAddress = vodSource.getMacAddress();
                        textInputEditText5.setText(macAddress != null ? macAddress : "");
                        AddVodSourceFragment.this.getBinding().btnAddMacVod.setText(AddVodSourceFragment.this.getString(R.string.common_update));
                    } else if (i != 4) {
                        AddVodSourceFragment.selectSource$default(AddVodSourceFragment.this, SourceType.MEDIAHUB, false, 2, null);
                        AddVodSourceFragment.this.getBinding().etMediaHubVodName.setText(vodSource.getName());
                        AddVodSourceFragment.this.getBinding().etMediaHubVodUrl.setText(vodSource.getServerUrl());
                        AddVodSourceFragment.this.getBinding().btnAddMediaHubVod.setText(AddVodSourceFragment.this.getString(R.string.common_update));
                    } else {
                        if (i == 5) {
                            throw new NoWhenBranchMatchedException();
                        }
                        AddVodSourceFragment.selectSource$default(AddVodSourceFragment.this, SourceType.M3U, false, 2, null);
                        AddVodSourceFragment.this.getBinding().etM3u8Name.setText(vodSource.getName());
                        AddVodSourceFragment.this.getBinding().etM3u8Url.setText(vodSource.getServerUrl());
                        AddVodSourceFragment.this.getBinding().btnAddM3u8.setText(AddVodSourceFragment.this.getString(R.string.common_update));
                        AddVodSourceFragment.this.updateM3uFormatChips("json");
                    }
                    return Unit.INSTANCE;
                }
                Toast.makeText(AddVodSourceFragment.this.getContext(), AddVodSourceFragment.this.getString(R.string.toast_source_not_found), 0).show();
                AddVodSourceFragment.this.getParentFragmentManager().popBackStack();
                return Unit.INSTANCE;
            }
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            listEmptyList = (List) obj;
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            addVodSourceFragment = AddVodSourceFragment.this;
            it = listEmptyList.iterator();
            do {
                if (it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (((VodSource) next).getId() != addVodSourceFragment.editId);
            vodSource = (VodSource) next;
            if (vodSource == null) {
                AddVodSourceFragment.this.getBinding().tvTopBannerTitleVod.setText(AddVodSourceFragment.this.getString(R.string.add_vod_edit_banner_title));
                AddVodSourceFragment.this.getBinding().cardSourceDirectVod.setVisibility(8);
                AddVodSourceFragment.this.getBinding().cardSourceBulkVod.setVisibility(8);
                TextInputEditText textInputEditText6 = AddVodSourceFragment.this.getBinding().etUserAgent;
                userAgent = vodSource.getUserAgent();
                if (userAgent == null) {
                    userAgent = "";
                }
                textInputEditText6.setText(userAgent);
                TextInputEditText textInputEditText7 = AddVodSourceFragment.this.getBinding().etReferer;
                referer = vodSource.getReferer();
                if (referer == null) {
                    referer = "";
                }
                textInputEditText7.setText(referer);
                TextInputEditText textInputEditText8 = AddVodSourceFragment.this.getBinding().etOrigin;
                origin = vodSource.getOrigin();
                if (origin == null) {
                    origin = "";
                }
                textInputEditText8.setText(origin);
                TextInputEditText textInputEditText9 = AddVodSourceFragment.this.getBinding().etPosterUrl;
                posterUrl = vodSource.getPosterUrl();
                if (posterUrl == null) {
                    posterUrl = "";
                }
                textInputEditText9.setText(posterUrl);
                i = WhenMappings.$EnumSwitchMapping$0[vodSource.getSourceType().ordinal()];
                if (i != 1) {
                    AddVodSourceFragment.selectSource$default(AddVodSourceFragment.this, SourceType.XTREAM, false, 2, null);
                    AddVodSourceFragment.this.getBinding().etXtreamName.setText(vodSource.getName());
                    AddVodSourceFragment.this.getBinding().etXtreamServer.setText(vodSource.getServerUrl());
                    AddVodSourceFragment.this.getBinding().etXtreamUsername.setText(vodSource.getUsername());
                    AddVodSourceFragment.this.getBinding().etXtreamPassword.setText(vodSource.getPassword());
                    AddVodSourceFragment.this.getBinding().btnAddXtream.setText(AddVodSourceFragment.this.getString(R.string.common_update));
                } else if (i != 2) {
                    AddVodSourceFragment.selectSource$default(AddVodSourceFragment.this, SourceType.M3U, false, 2, null);
                    AddVodSourceFragment.this.getBinding().etM3u8Name.setText(vodSource.getName());
                    AddVodSourceFragment.this.getBinding().etM3u8Url.setText(vodSource.getServerUrl());
                    AddVodSourceFragment.this.getBinding().btnAddM3u8.setText(AddVodSourceFragment.this.getString(R.string.common_update));
                    if (StringsKt.endsWith(vodSource.getServerUrl(), ".html", true)) {
                        AddVodSourceFragment.this.updateM3uFormatChips("html");
                    } else {
                        AddVodSourceFragment.this.updateM3uFormatChips("m3u");
                    }
                } else if (i != 3) {
                    AddVodSourceFragment.selectSource$default(AddVodSourceFragment.this, SourceType.MAC, false, 2, null);
                    AddVodSourceFragment.this.getBinding().etMacVodName.setText(vodSource.getName());
                    AddVodSourceFragment.this.getBinding().etMacVodPortalUrl.setText(vodSource.getServerUrl());
                    TextInputEditText textInputEditText10 = AddVodSourceFragment.this.getBinding().etMacVodAddress;
                    String macAddress2 = vodSource.getMacAddress();
                    textInputEditText10.setText(macAddress2 != null ? macAddress2 : "");
                    AddVodSourceFragment.this.getBinding().btnAddMacVod.setText(AddVodSourceFragment.this.getString(R.string.common_update));
                } else if (i != 4) {
                    AddVodSourceFragment.selectSource$default(AddVodSourceFragment.this, SourceType.MEDIAHUB, false, 2, null);
                    AddVodSourceFragment.this.getBinding().etMediaHubVodName.setText(vodSource.getName());
                    AddVodSourceFragment.this.getBinding().etMediaHubVodUrl.setText(vodSource.getServerUrl());
                    AddVodSourceFragment.this.getBinding().btnAddMediaHubVod.setText(AddVodSourceFragment.this.getString(R.string.common_update));
                } else {
                    if (i == 5) {
                        throw new NoWhenBranchMatchedException();
                    }
                    AddVodSourceFragment.selectSource$default(AddVodSourceFragment.this, SourceType.M3U, false, 2, null);
                    AddVodSourceFragment.this.getBinding().etM3u8Name.setText(vodSource.getName());
                    AddVodSourceFragment.this.getBinding().etM3u8Url.setText(vodSource.getServerUrl());
                    AddVodSourceFragment.this.getBinding().btnAddM3u8.setText(AddVodSourceFragment.this.getString(R.string.common_update));
                    AddVodSourceFragment.this.updateM3uFormatChips("json");
                }
                return Unit.INSTANCE;
            }
            Toast.makeText(AddVodSourceFragment.this.getContext(), AddVodSourceFragment.this.getString(R.string.toast_source_not_found), 0).show();
            AddVodSourceFragment.this.getParentFragmentManager().popBackStack();
            return Unit.INSTANCE;
        }
    }

    private final void populateFieldsForEditing() {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new C05551(null), 3, null);
    }

    private final void setupButtons() {
        getBinding().btnToggleOptionalHeaders.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddVodSourceFragment.setupButtons$lambda$0(this.f$0, view);
            }
        });
        getBinding().btnAddXtream.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddVodSourceFragment.setupButtons$lambda$1(this.f$0, view);
            }
        });
        getBinding().btnAddM3u8.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddVodSourceFragment.setupButtons$lambda$2(this.f$0, view);
            }
        });
        getBinding().btnAddMacVod.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddVodSourceFragment.setupButtons$lambda$3(this.f$0, view);
            }
        });
        getBinding().btnAddMediaHubVod.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddVodSourceFragment.setupButtons$lambda$4(this.f$0, view);
            }
        });
        getBinding().btnBulkAddVod.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddVodSourceFragment.setupButtons$lambda$5(this.f$0, view);
            }
        });
        getBinding().btnPlayDirectMedia.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddVodSourceFragment.setupButtons$lambda$6(this.f$0, view);
            }
        });
        getBinding().btnSelectM3u8FileVod.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddVodSourceFragment.setupButtons$launchFilePicker(this.f$0, "m3u8");
            }
        });
        getBinding().btnSelectDirectMediaFile.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddVodSourceFragment.setupButtons$launchFilePicker(this.f$0, "direct");
            }
        });
        TextView chipFormatM3uVod = getBinding().chipFormatM3uVod;
        Intrinsics.checkNotNullExpressionValue(chipFormatM3uVod, "chipFormatM3uVod");
        ViewExtensionsKt.setupTvChipFocus(chipFormatM3uVod, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddVodSourceFragment.setupButtons$lambda$11(this.f$0));
            }
        }, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda35
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddVodSourceFragment.setupButtons$lambda$12(this.f$0);
            }
        });
        TextView chipFormatJsonVod = getBinding().chipFormatJsonVod;
        Intrinsics.checkNotNullExpressionValue(chipFormatJsonVod, "chipFormatJsonVod");
        ViewExtensionsKt.setupTvChipFocus(chipFormatJsonVod, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda36
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddVodSourceFragment.setupButtons$lambda$13(this.f$0));
            }
        }, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda37
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddVodSourceFragment.setupButtons$lambda$14(this.f$0);
            }
        });
        TextView chipFormatHtmlVod = getBinding().chipFormatHtmlVod;
        Intrinsics.checkNotNullExpressionValue(chipFormatHtmlVod, "chipFormatHtmlVod");
        ViewExtensionsKt.setupTvChipFocus(chipFormatHtmlVod, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda38
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddVodSourceFragment.setupButtons$lambda$15(this.f$0));
            }
        }, new Function0() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddVodSourceFragment.setupButtons$lambda$16(this.f$0);
            }
        });
        Button btnClipboardDetectVod = getBinding().btnClipboardDetectVod;
        Intrinsics.checkNotNullExpressionValue(btnClipboardDetectVod, "btnClipboardDetectVod");
        ViewExtensionsKt.setupTvButtonFocus$default(btnClipboardDetectVod, 1.05f, 0, 2, null);
        LinearLayout btnToggleOptionalHeaders = getBinding().btnToggleOptionalHeaders;
        Intrinsics.checkNotNullExpressionValue(btnToggleOptionalHeaders, "btnToggleOptionalHeaders");
        ViewExtensionsKt.setupTvButtonFocus$default(btnToggleOptionalHeaders, 1.02f, 0, 2, null);
        Button btnAddXtream = getBinding().btnAddXtream;
        Intrinsics.checkNotNullExpressionValue(btnAddXtream, "btnAddXtream");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddXtream, 0.0f, 0, 3, null);
        Button btnAddM3u8 = getBinding().btnAddM3u8;
        Intrinsics.checkNotNullExpressionValue(btnAddM3u8, "btnAddM3u8");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddM3u8, 0.0f, 0, 3, null);
        Button btnSelectM3u8FileVod = getBinding().btnSelectM3u8FileVod;
        Intrinsics.checkNotNullExpressionValue(btnSelectM3u8FileVod, "btnSelectM3u8FileVod");
        ViewExtensionsKt.setupTvButtonFocus$default(btnSelectM3u8FileVod, 0.0f, 0, 3, null);
        Button btnAddMacVod = getBinding().btnAddMacVod;
        Intrinsics.checkNotNullExpressionValue(btnAddMacVod, "btnAddMacVod");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddMacVod, 0.0f, 0, 3, null);
        Button btnAddMediaHubVod = getBinding().btnAddMediaHubVod;
        Intrinsics.checkNotNullExpressionValue(btnAddMediaHubVod, "btnAddMediaHubVod");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddMediaHubVod, 0.0f, 0, 3, null);
        Button btnBulkAddVod = getBinding().btnBulkAddVod;
        Intrinsics.checkNotNullExpressionValue(btnBulkAddVod, "btnBulkAddVod");
        ViewExtensionsKt.setupTvButtonFocus$default(btnBulkAddVod, 0.0f, 0, 3, null);
        Button btnSelectDirectMediaFile = getBinding().btnSelectDirectMediaFile;
        Intrinsics.checkNotNullExpressionValue(btnSelectDirectMediaFile, "btnSelectDirectMediaFile");
        ViewExtensionsKt.setupTvButtonFocus$default(btnSelectDirectMediaFile, 0.0f, 0, 3, null);
        Button btnPlayDirectMedia = getBinding().btnPlayDirectMedia;
        Intrinsics.checkNotNullExpressionValue(btnPlayDirectMedia, "btnPlayDirectMedia");
        ViewExtensionsKt.setupTvButtonFocus$default(btnPlayDirectMedia, 0.0f, 0, 3, null);
        Button btnAddDizipal = getBinding().btnAddDizipal;
        Intrinsics.checkNotNullExpressionValue(btnAddDizipal, "btnAddDizipal");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddDizipal, 0.0f, 0, 3, null);
        Button btnSelectDizipalFile = getBinding().btnSelectDizipalFile;
        Intrinsics.checkNotNullExpressionValue(btnSelectDizipalFile, "btnSelectDizipalFile");
        ViewExtensionsKt.setupTvButtonFocus$default(btnSelectDizipalFile, 0.0f, 0, 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$0(AddVodSourceFragment addVodSourceFragment, View view) {
        boolean z = addVodSourceFragment.getBinding().optionalHeadersBox.getVisibility() == 0;
        addVodSourceFragment.getBinding().optionalHeadersBox.setVisibility(z ? 8 : 0);
        addVodSourceFragment.getBinding().headersChevron.setText(addVodSourceFragment.getString(z ? R.string.add_chevron_show : R.string.add_chevron_hide));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$1(AddVodSourceFragment addVodSourceFragment, View view) {
        String string = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etXtreamName.getText())).toString();
        String string2 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etXtreamServer.getText())).toString();
        String string3 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etXtreamUsername.getText())).toString();
        String string4 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etXtreamPassword.getText())).toString();
        String string5 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etUserAgent.getText())).toString();
        if (string5.length() == 0) {
            string5 = null;
        }
        String str = string5;
        String string6 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etReferer.getText())).toString();
        if (string6.length() == 0) {
            string6 = null;
        }
        String str2 = string6;
        String string7 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etOrigin.getText())).toString();
        if (string7.length() == 0) {
            string7 = null;
        }
        String str3 = string7;
        String string8 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etPosterUrl.getText())).toString();
        if (string8.length() == 0) {
            string8 = null;
        }
        String str4 = string8;
        if (string.length() > 0 && string2.length() > 0 && string3.length() > 0 && string4.length() > 0) {
            if (!StringsKt.startsWith$default(string2, "http://", false, 2, (Object) null) && !StringsKt.startsWith$default(string2, "https://", false, 2, (Object) null)) {
                string2 = "http://" + string2;
            }
            int i = addVodSourceFragment.editId;
            if (i == -1) {
                i = 0;
            }
            saveSource$default(addVodSourceFragment, new VodSource(i, string, VodSource.SourceType.XTREAM, string2, str, str2, str3, string3, string4, null, null, str4, 1536, null), false, 2, null);
            return;
        }
        Toast.makeText(addVodSourceFragment.getContext(), addVodSourceFragment.getString(R.string.toast_fill_all_xtream_fields), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:69:0x01db  */
    public static final void setupButtons$lambda$2(AddVodSourceFragment addVodSourceFragment, View view) {
        String str;
        String str2;
        String str3;
        VodSource.SourceType sourceType;
        String str4;
        String str5;
        String string = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etM3u8Name.getText())).toString();
        String string2 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etM3u8Url.getText())).toString();
        String string3 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etUserAgent.getText())).toString();
        if (string3.length() == 0) {
            string3 = null;
        }
        String str6 = string3;
        String string4 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etReferer.getText())).toString();
        if (string4.length() == 0) {
            string4 = null;
        }
        String str7 = string4;
        String string5 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etOrigin.getText())).toString();
        if (string5.length() == 0) {
            string5 = null;
        }
        String str8 = string5;
        String string6 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etPosterUrl.getText())).toString();
        if (string6.length() == 0) {
            string6 = null;
        }
        String str9 = string6;
        if (string.length() > 0) {
            String str10 = string2;
            if (str10.length() > 0) {
                FragmentActivity activity = addVodSourceFragment.getActivity();
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity == null) {
                    return;
                }
                if (StringsKt.startsWith$default(string2, "content://", false, 2, (Object) null)) {
                    boolean z = Intrinsics.areEqual(addVodSourceFragment.activeM3uFormat, "json") || StringsKt.endsWith(string2, ".json", true) || StringsKt.contains((CharSequence) str10, (CharSequence) ".json?", true);
                    boolean z2 = Intrinsics.areEqual(addVodSourceFragment.activeM3uFormat, "html") || StringsKt.endsWith(string2, ".html", true) || StringsKt.contains((CharSequence) str10, (CharSequence) ".html?", true);
                    if (z) {
                        str5 = "json";
                        str4 = str5;
                    } else {
                        str4 = z2 ? "html" : "m3u8";
                        str5 = "json";
                    }
                    str2 = str5;
                    str = ".json";
                    String str11 = StringsKt.replace$default(string, " ", "_", false, 4, (Object) null) + "_" + System.currentTimeMillis() + "." + str4;
                    Uri uri = Uri.parse(string2);
                    Intrinsics.checkNotNullExpressionValue(uri, "parse(...)");
                    File fileCopyUriToInternalStorage = MainActivityChannelFetchKt.copyUriToInternalStorage(mainActivity, uri, str11);
                    if (fileCopyUriToInternalStorage != null) {
                        String absolutePath = fileCopyUriToInternalStorage.getAbsolutePath();
                        Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                        str3 = absolutePath;
                    } else {
                        Toast.makeText(addVodSourceFragment.getContext(), addVodSourceFragment.getString(R.string.toast_file_copy_failed), 0).show();
                        return;
                    }
                } else {
                    str = ".json";
                    str2 = "json";
                    str3 = string2;
                }
                if (Intrinsics.areEqual(addVodSourceFragment.activeM3uFormat, str2)) {
                    sourceType = VodSource.SourceType.DIZIPAL;
                } else {
                    String str12 = str;
                    if (StringsKt.endsWith(str3, str12, true) || StringsKt.contains((CharSequence) str3, (CharSequence) ".json?", true) || StringsKt.endsWith(string2, str12, true) || StringsKt.contains((CharSequence) str10, (CharSequence) ".json?", true)) {
                        sourceType = VodSource.SourceType.DIZIPAL;
                    } else {
                        sourceType = VodSource.SourceType.M3U8;
                    }
                }
                VodSource.SourceType sourceType2 = sourceType;
                int i = addVodSourceFragment.editId;
                saveSource$default(addVodSourceFragment, new VodSource(i != -1 ? i : 0, string, sourceType2, str3, str6, str7, str8, null, null, null, null, str9, 1536, null), false, 2, null);
                return;
            }
        }
        Toast.makeText(addVodSourceFragment.getContext(), addVodSourceFragment.getString(R.string.toast_fill_all_m3u8_fields), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$3(AddVodSourceFragment addVodSourceFragment, View view) {
        String string = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etMacVodName.getText())).toString();
        String string2 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etMacVodPortalUrl.getText())).toString();
        String upperCase = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etMacVodAddress.getText())).toString().toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        String string3 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etUserAgent.getText())).toString();
        if (string3.length() == 0) {
            string3 = null;
        }
        String str = string3;
        String string4 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etReferer.getText())).toString();
        if (string4.length() == 0) {
            string4 = null;
        }
        String str2 = string4;
        String string5 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etOrigin.getText())).toString();
        if (string5.length() == 0) {
            string5 = null;
        }
        String str3 = string5;
        String string6 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etPosterUrl.getText())).toString();
        if (string6.length() == 0) {
            string6 = null;
        }
        String str4 = string6;
        if (string.length() == 0 || string2.length() == 0 || upperCase.length() == 0) {
            Toast.makeText(addVodSourceFragment.getContext(), addVodSourceFragment.getString(R.string.toast_required_list_name_portal_mac), 0).show();
            return;
        }
        if (!StringsKt.startsWith$default(string2, "http://", false, 2, (Object) null) && !StringsKt.startsWith$default(string2, "https://", false, 2, (Object) null)) {
            string2 = "http://" + string2;
        }
        int i = addVodSourceFragment.editId;
        if (i == -1) {
            i = 0;
        }
        saveSource$default(addVodSourceFragment, new VodSource(i, string, VodSource.SourceType.MAC, string2, str, str2, str3, null, null, upperCase, null, str4, 1408, null), false, 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$4(AddVodSourceFragment addVodSourceFragment, View view) {
        String string = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etMediaHubVodName.getText())).toString();
        String string2 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etMediaHubVodUrl.getText())).toString();
        String string3 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etUserAgent.getText())).toString();
        if (string3.length() == 0) {
            string3 = null;
        }
        String str = string3;
        String string4 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etReferer.getText())).toString();
        if (string4.length() == 0) {
            string4 = null;
        }
        String str2 = string4;
        String string5 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etOrigin.getText())).toString();
        if (string5.length() == 0) {
            string5 = null;
        }
        String str3 = string5;
        String string6 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etPosterUrl.getText())).toString();
        if (string6.length() == 0) {
            string6 = null;
        }
        String str4 = string6;
        if (string.length() == 0 || string2.length() == 0) {
            Toast.makeText(addVodSourceFragment.getContext(), addVodSourceFragment.getString(R.string.toast_missing_information), 0).show();
            return;
        }
        String strNormalizeEndpointUrl = MediaHubClient.INSTANCE.normalizeEndpointUrl(string2);
        int i = addVodSourceFragment.editId;
        if (i == -1) {
            i = 0;
        }
        saveSource$default(addVodSourceFragment, new VodSource(i, string, VodSource.SourceType.MEDIAHUB, strNormalizeEndpointUrl, str, str2, str3, null, null, null, null, str4, 1920, null), false, 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$5(AddVodSourceFragment addVodSourceFragment, View view) {
        String string = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etBulkUserVod.getText())).toString();
        if (string.length() > 0) {
            addVodSourceFragment.fetchAndShowSelectionDialog(string);
        } else {
            Toast.makeText(addVodSourceFragment.getContext(), addVodSourceFragment.getString(R.string.toast_enter_valid_github_username), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$6(AddVodSourceFragment addVodSourceFragment, View view) {
        String string = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etDirectMediaUrl.getText())).toString();
        if (string.length() == 0) {
            Toast.makeText(addVodSourceFragment.getContext(), addVodSourceFragment.getString(R.string.toast_enter_media_url_or_select_video), 0).show();
            return;
        }
        String strNormalizeDirectMediaUrl = addVodSourceFragment.normalizeDirectMediaUrl(string);
        String string2 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etDirectMediaName.getText())).toString();
        if (string2.length() == 0) {
            string2 = addVodSourceFragment.getString(R.string.ui_tek_link_oynatma);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        }
        String str = string2;
        Map mapCreateMapBuilder = MapsKt.createMapBuilder();
        String string3 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etUserAgent.getText())).toString();
        if (string3.length() <= 0) {
            string3 = null;
        }
        if (string3 != null) {
        }
        String string4 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etReferer.getText())).toString();
        if (string4.length() <= 0) {
            string4 = null;
        }
        if (string4 != null) {
        }
        String string5 = StringsKt.trim((CharSequence) String.valueOf(addVodSourceFragment.getBinding().etOrigin.getText())).toString();
        if (string5.length() <= 0) {
            string5 = null;
        }
        if (string5 != null) {
            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, string5);
        }
        addVodSourceFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, PlayerFragment.INSTANCE.newInstanceForDirectMedia(strNormalizeDirectMediaUrl, str, (32468 & 4) != 0 ? null : MapsKt.build(mapCreateMapBuilder), (32468 & 8) != 0 ? CollectionsKt.emptyList() : null, (32468 & 16) != 0 ? 0L : 0L, (32468 & 32) != 0 ? null : null, (32468 & 64) != 0 ? null : null, (32468 & 128) != 0 ? null : null, (32468 & 256) != 0 ? null : null, (32468 & 512) != 0 ? null : null, (32468 & 1024) != 0 ? null : null, (32468 & 2048) != 0 ? null : null, (32468 & 4096) != 0 ? null : null, (32468 & 8192) != 0 ? null : null, (32468 & 16384) != 0 ? null : null, (32468 & 32768) != 0 ? null : null)).addToBackStack(null).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$launchFilePicker(AddVodSourceFragment addVodSourceFragment, String str) {
        addVodSourceFragment.activeFilePicker = str;
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType(Intrinsics.areEqual(str, "direct") ? "video/*" : "*/*");
        intent.addFlags(1);
        intent.addFlags(64);
        try {
            addVodSourceFragment.pickFile.launch(intent);
        } catch (Exception e) {
            Log.w("AddVodSourceFragment", "ACTION_OPEN_DOCUMENT başarısız, ACTION_GET_CONTENT deneniyor", e);
            Intent intent2 = new Intent("android.intent.action.GET_CONTENT");
            intent2.addCategory("android.intent.category.OPENABLE");
            intent2.setType(Intrinsics.areEqual(str, "direct") ? "video/*" : "*/*");
            intent2.addFlags(1);
            try {
                addVodSourceFragment.pickFile.launch(intent2);
            } catch (Exception unused) {
                Toast.makeText(addVodSourceFragment.getContext(), addVodSourceFragment.getString(R.string.toast_file_picker_could_not_open), 0).show();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupButtons$lambda$11(AddVodSourceFragment addVodSourceFragment) {
        return Intrinsics.areEqual(addVodSourceFragment.activeM3uFormat, "m3u");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupButtons$lambda$12(AddVodSourceFragment addVodSourceFragment) {
        addVodSourceFragment.updateM3uFormatChips("m3u");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupButtons$lambda$13(AddVodSourceFragment addVodSourceFragment) {
        return Intrinsics.areEqual(addVodSourceFragment.activeM3uFormat, "json");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupButtons$lambda$14(AddVodSourceFragment addVodSourceFragment) {
        addVodSourceFragment.updateM3uFormatChips("json");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupButtons$lambda$15(AddVodSourceFragment addVodSourceFragment) {
        return Intrinsics.areEqual(addVodSourceFragment.activeM3uFormat, "html");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupButtons$lambda$16(AddVodSourceFragment addVodSourceFragment) {
        addVodSourceFragment.updateM3uFormatChips("html");
        return Unit.INSTANCE;
    }

    private final void setupKeyboardAndScrollHandling() {
        ScrollView root = getBinding().getRoot();
        if (!(root instanceof ScrollView)) {
            root = null;
        }
        if (root == null) {
            return;
        }
        root.setScrollContainer(true);
        root.setClipToPadding(false);
        final int paddingBottom = root.getPaddingBottom();
        ViewCompat.setOnApplyWindowInsetsListener(root, new OnApplyWindowInsetsListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda0
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                return AddVodSourceFragment.setupKeyboardAndScrollHandling$lambda$0(paddingBottom, this, view, windowInsetsCompat);
            }
        });
        setupAllEditTextsFocusScroll(root);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WindowInsetsCompat setupKeyboardAndScrollHandling$lambda$0(int i, final AddVodSourceFragment addVodSourceFragment, View view, WindowInsetsCompat insets) {
        FragmentActivity activity;
        final View currentFocus;
        Intrinsics.checkNotNullParameter(view, "view");
        Intrinsics.checkNotNullParameter(insets, "insets");
        Insets insets2 = insets.getInsets(WindowInsetsCompat.Type.ime());
        Intrinsics.checkNotNullExpressionValue(insets2, "getInsets(...)");
        Insets insets3 = insets.getInsets(WindowInsetsCompat.Type.navigationBars());
        Intrinsics.checkNotNullExpressionValue(insets3, "getInsets(...)");
        view.setPadding(view.getPaddingLeft(), view.getPaddingTop(), view.getPaddingRight(), i + (insets2.bottom > 0 ? insets2.bottom : insets3.bottom));
        if (insets2.bottom > 0 && (activity = addVodSourceFragment.getActivity()) != null && (currentFocus = activity.getCurrentFocus()) != null) {
            view.postDelayed(new Runnable() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda28
                @Override // java.lang.Runnable
                public final void run() {
                    AddVodSourceFragment.setupKeyboardAndScrollHandling$lambda$0$0$0(this.f$0, currentFocus);
                }
            }, 120L);
        }
        return insets;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupKeyboardAndScrollHandling$lambda$0$0$0(AddVodSourceFragment addVodSourceFragment, View view) {
        if (addVodSourceFragment._binding == null || !addVodSourceFragment.isAdded()) {
            return;
        }
        addVodSourceFragment.scrollToFocusedView(view);
    }

    private final void scrollToFocusedView(View focusedView) {
        ScrollView root = getBinding().getRoot();
        if (!(root instanceof ScrollView)) {
            root = null;
        }
        if (root == null) {
            return;
        }
        Rect rect = new Rect();
        focusedView.getDrawingRect(rect);
        root.offsetDescendantRectToMyCoords(focusedView, rect);
        root.smoothScrollTo(0, RangesKt.coerceAtLeast(rect.top - ((int) (72 * getResources().getDisplayMetrics().density)), 0));
    }

    private final void setupAllEditTextsFocusScroll(ViewGroup viewGroup) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof EditText) {
                ViewExtensionsKt.setupTvInputFocus((EditText) childAt, new Function1() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda12
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return AddVodSourceFragment.setupAllEditTextsFocusScroll$lambda$0(this.f$0, (View) obj);
                    }
                });
            } else if (childAt instanceof ViewGroup) {
                setupAllEditTextsFocusScroll((ViewGroup) childAt);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupAllEditTextsFocusScroll$lambda$0(final AddVodSourceFragment addVodSourceFragment, final View v) {
        Intrinsics.checkNotNullParameter(v, "v");
        addVodSourceFragment.getBinding().getRoot().postDelayed(new Runnable() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                AddVodSourceFragment.setupAllEditTextsFocusScroll$lambda$0$0(this.f$0, v);
            }
        }, 180L);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupAllEditTextsFocusScroll$lambda$0$0(AddVodSourceFragment addVodSourceFragment, View view) {
        if (addVodSourceFragment._binding == null || !addVodSourceFragment.isAdded()) {
            return;
        }
        addVodSourceFragment.scrollToFocusedView(view);
    }

    private final String normalizeDirectMediaUrl(String rawUrl) {
        String lowerCase = rawUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (StringsKt.contains$default((CharSequence) rawUrl, (CharSequence) "://", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "content:", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "file:", false, 2, (Object) null) || StringsKt.startsWith$default(rawUrl, "/", false, 2, (Object) null)) {
            return rawUrl;
        }
        return "http://" + rawUrl;
    }

    /* JADX INFO: renamed from: com.gunes.tv.AddVodSourceFragment$saveSource$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AddVodSourceFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AddVodSourceFragment$saveSource$1", f = "AddVodSourceFragment.kt", i = {2, 2, 3, 3, 3}, l = {829, 832, 839, 841}, m = "invokeSuspend", n = {"existingSources", "isDuplicate", "existingSources", "insertedId", "isDuplicate"}, s = {"L$0", "I$0", "L$0", "L$1", "I$0"}, v = 1)
    static final class C05571 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $showToast;
        final /* synthetic */ VodSource $source;
        int I$0;
        Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05571(VodSource vodSource, boolean z, Continuation<? super C05571> continuation) {
            super(2, continuation);
            this.$source = vodSource;
            this.$showToast = z;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return AddVodSourceFragment.this.new C05571(this.$source, this.$showToast, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05571) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:23:0x0065  */
        /* JADX WARN: Code duplicated, block: B:33:0x00a7  */
        /* JADX WARN: Code duplicated, block: B:39:0x00bf  */
        /* JADX WARN: Code duplicated, block: B:42:0x00c9  */
        /* JADX WARN: Code duplicated, block: B:47:0x00ed  */
        /* JADX WARN: Code duplicated, block: B:49:0x00f1  */
        /* JADX WARN: Code duplicated, block: B:50:0x0114  */
        /* JADX WARN: Code duplicated, block: B:52:0x011c  */
        /* JADX WARN: Code duplicated, block: B:55:0x0132  */
        /* JADX WARN: Code duplicated, block: B:57:0x0142  */
        /* JADX WARN: Code duplicated, block: B:59:0x0146  */
        /* JADX WARN: Code duplicated, block: B:63:0x0156  */
        /* JADX WARN: Code duplicated, block: B:66:0x015c  */
        /* JADX WARN: Code duplicated, block: B:72:0x0183  */
        /* JADX WARN: Code duplicated, block: B:78:0x00bd A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:79:0x00dd A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:82:0x00c3 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
        /* JADX WARN: Code restructure failed: missing block: B:19:0x005d, code lost:
        
            if (r15.updateVodSource(r14.$source, r14) == r0) goto L68;
         */
        /* JADX WARN: Code restructure failed: missing block: B:29:0x009f, code lost:
        
            if (r15 == r0) goto L68;
         */
        /* JADX WARN: Code restructure failed: missing block: B:67:0x017a, code lost:
        
            if (r15 == r0) goto L68;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r15) {
            /*
                Method dump skipped, instruction units count: 436
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.AddVodSourceFragment.C05571.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    static /* synthetic */ void saveSource$default(AddVodSourceFragment addVodSourceFragment, VodSource vodSource, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        addVodSourceFragment.saveSource(vodSource, z);
    }

    private final void saveSource(VodSource source, boolean showToast) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new C05571(source, showToast, null), 3, null);
    }

    private final void fetchAndShowSelectionDialog(String username) {
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getIO(), null, new AnonymousClass1("https://raw.githubusercontent.com/" + username + "/gunestv/refs/heads/main/vod2.json", null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.AddVodSourceFragment$fetchAndShowSelectionDialog$1, reason: invalid class name */
    /* JADX INFO: compiled from: AddVodSourceFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AddVodSourceFragment$fetchAndShowSelectionDialog$1", f = "AddVodSourceFragment.kt", i = {1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 4}, l = {857, 862, 863, 867, 872}, m = "invokeSuspend", n = {"jsonBody", "gson", "type", "githubLists", "jsonBody", "gson", "type", "githubLists", "existingSources", "jsonBody", "e"}, s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $listUrl;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$listUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return AddVodSourceFragment.this.new AnonymousClass1(this.$listUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:38:0x00e4  */
        /* JADX WARN: Code duplicated, block: B:42:0x0128  */
        /* JADX WARN: Code restructure failed: missing block: B:44:0x0147, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.AddVodSourceFragment.AnonymousClass1.AnonymousClass2(r16.this$0, null), r16) == r2) goto L48;
         */
        /* JADX WARN: Code restructure failed: missing block: B:47:0x0170, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.AddVodSourceFragment.AnonymousClass1.AnonymousClass3(r16.this$0, r0, null), r16) == r2) goto L48;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r17) {
            /*
                Method dump skipped, instruction units count: 374
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.AddVodSourceFragment.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.AddVodSourceFragment$fetchAndShowSelectionDialog$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: AddVodSourceFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.AddVodSourceFragment$fetchAndShowSelectionDialog$1$1", f = "AddVodSourceFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01371 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ List<VodSource> $existingSources;
            final /* synthetic */ List<GithubListInfo> $githubLists;
            int label;
            final /* synthetic */ AddVodSourceFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01371(AddVodSourceFragment addVodSourceFragment, List<GithubListInfo> list, List<VodSource> list2, Continuation<? super C01371> continuation) {
                super(2, continuation);
                this.this$0 = addVodSourceFragment;
                this.$githubLists = list;
                this.$existingSources = list2;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01371(this.this$0, this.$githubLists, this.$existingSources, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01371) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.showCustomSelectionDialog(this.$githubLists, this.$existingSources);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.AddVodSourceFragment$fetchAndShowSelectionDialog$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: AddVodSourceFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.AddVodSourceFragment$fetchAndShowSelectionDialog$1$2", f = "AddVodSourceFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ AddVodSourceFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(AddVodSourceFragment addVodSourceFragment, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = addVodSourceFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_github_empty_response), 1).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.AddVodSourceFragment$fetchAndShowSelectionDialog$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: AddVodSourceFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.AddVodSourceFragment$fetchAndShowSelectionDialog$1$3", f = "AddVodSourceFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ AddVodSourceFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(AddVodSourceFragment addVodSourceFragment, Exception exc, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = addVodSourceFragment;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, this.$e, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Context context = this.this$0.getContext();
                AddVodSourceFragment addVodSourceFragment = this.this$0;
                int i = R.string.toast_generic_error_with_message;
                String message = this.$e.getMessage();
                if (message == null) {
                    message = this.this$0.getString(R.string.common_unknown);
                    Intrinsics.checkNotNullExpressionValue(message, "getString(...)");
                }
                Toast.makeText(context, addVodSourceFragment.getString(i, message), 1).show();
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showCustomSelectionDialog(final List<GithubListInfo> githubLists, final List<VodSource> existingSources) {
        View viewInflate = LayoutInflater.from(requireContext()).inflate(R.layout.dialog_github_selection, (ViewGroup) null);
        RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(R.id.rvGithubLists);
        Button button = (Button) viewInflate.findViewById(R.id.btnCancel);
        Button button2 = (Button) viewInflate.findViewById(R.id.btnAddSelected);
        ((TextView) viewInflate.findViewById(R.id.tvDialogTitle)).setText(getString(R.string.dialog_select_vod_lists));
        final VodGithubListAdapter vodGithubListAdapter = new VodGithubListAdapter(githubLists, existingSources, new Function2() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return AddVodSourceFragment.showCustomSelectionDialog$lambda$0(((Integer) obj).intValue(), ((Boolean) obj2).booleanValue());
            }
        });
        recyclerView.setLayoutManager(new LinearLayoutManager(requireContext()));
        recyclerView.setAdapter(vodGithubListAdapter);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(requireContext()).setView(viewInflate).create();
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddVodSourceFragment$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddVodSourceFragment.showCustomSelectionDialog$lambda$2(this.f$0, githubLists, vodGithubListAdapter, existingSources, alertDialogCreate, view);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCustomSelectionDialog$lambda$0(int i, boolean z) {
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showCustomSelectionDialog$lambda$2(AddVodSourceFragment addVodSourceFragment, List list, VodGithubListAdapter vodGithubListAdapter, List list2, AlertDialog alertDialog, View view) {
        addVodSourceFragment.processSelectedLists(list, vodGithubListAdapter.getCheckedState(), list2);
        alertDialog.dismiss();
    }

    /* JADX INFO: renamed from: com.gunes.tv.AddVodSourceFragment$processSelectedLists$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AddVodSourceFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AddVodSourceFragment$processSelectedLists$1", f = "AddVodSourceFragment.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2}, l = {948, 951, 956}, m = "invokeSuspend", n = {"addedCount", "updatedCount", "listInfo", "sourceType", "finalUrl", "existingSource", "newSource", CmcdData.OBJECT_TYPE_INIT_SEGMENT, "isJsonSource", "addedCount", "updatedCount", "listInfo", "sourceType", "finalUrl", "existingSource", "newSource", CmcdData.OBJECT_TYPE_INIT_SEGMENT, "isJsonSource", "addedCount", "updatedCount"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "I$0", "I$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "I$0", "I$2", "L$0", "L$1"}, v = 1)
    static final class C05561 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean[] $checkedState;
        final /* synthetic */ List<VodSource> $existingSources;
        final /* synthetic */ List<GithubListInfo> $githubLists;
        int I$0;
        int I$1;
        int I$2;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;
        final /* synthetic */ AddVodSourceFragment this$0;

        /* JADX INFO: renamed from: com.gunes.tv.AddVodSourceFragment$processSelectedLists$1$WhenMappings */
        /* JADX INFO: compiled from: AddVodSourceFragment.kt */
        @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
        public static final /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[VodSource.SourceType.values().length];
                try {
                    iArr[VodSource.SourceType.XTREAM.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[VodSource.SourceType.MEDIAHUB.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05561(boolean[] zArr, List<GithubListInfo> list, List<VodSource> list2, AddVodSourceFragment addVodSourceFragment, Continuation<? super C05561> continuation) {
            super(2, continuation);
            this.$checkedState = zArr;
            this.$githubLists = list;
            this.$existingSources = list2;
            this.this$0 = addVodSourceFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05561(this.$checkedState, this.$githubLists, this.$existingSources, this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05561) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:100:0x01a4 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:15:0x008c  */
        /* JADX WARN: Code duplicated, block: B:17:0x0092  */
        /* JADX WARN: Code duplicated, block: B:19:0x00a6  */
        /* JADX WARN: Code duplicated, block: B:33:0x00f6  */
        /* JADX WARN: Code duplicated, block: B:36:0x0104  */
        /* JADX WARN: Code duplicated, block: B:38:0x0109  */
        /* JADX WARN: Code duplicated, block: B:40:0x0115  */
        /* JADX WARN: Code duplicated, block: B:41:0x0118  */
        /* JADX WARN: Code duplicated, block: B:43:0x0124  */
        /* JADX WARN: Code duplicated, block: B:49:0x0139  */
        /* JADX WARN: Code duplicated, block: B:52:0x0146 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:53:0x0148  */
        /* JADX WARN: Code duplicated, block: B:54:0x014d  */
        /* JADX WARN: Code duplicated, block: B:56:0x015a  */
        /* JADX WARN: Code duplicated, block: B:58:0x0166  */
        /* JADX WARN: Code duplicated, block: B:59:0x0179  */
        /* JADX WARN: Code duplicated, block: B:63:0x018c  */
        /* JADX WARN: Code duplicated, block: B:70:0x01ac  */
        /* JADX WARN: Code duplicated, block: B:71:0x01b2  */
        /* JADX WARN: Code duplicated, block: B:74:0x01d1 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:75:0x01d3  */
        /* JADX WARN: Code duplicated, block: B:77:0x01da  */
        /* JADX WARN: Code duplicated, block: B:86:0x022c  */
        /* JADX WARN: Code duplicated, block: B:88:0x0234  */
        /* JADX WARN: Code duplicated, block: B:92:0x026a A[PHI: r2 r7 r8 r9
          0x026a: PHI (r2v9 int) = (r2v4 int), (r2v10 int) binds: [B:87:0x0232, B:91:0x0268] A[DONT_GENERATE, DONT_INLINE]
          0x026a: PHI (r7v6 int) = (r7v3 int), (r7v7 int) binds: [B:87:0x0232, B:91:0x0268] A[DONT_GENERATE, DONT_INLINE]
          0x026a: PHI (r8v6 kotlin.jvm.internal.Ref$IntRef) = (r8v4 kotlin.jvm.internal.Ref$IntRef), (r8v7 kotlin.jvm.internal.Ref$IntRef) binds: [B:87:0x0232, B:91:0x0268] A[DONT_GENERATE, DONT_INLINE]
          0x026a: PHI (r9v4 kotlin.jvm.internal.Ref$IntRef) = (r9v2 kotlin.jvm.internal.Ref$IntRef), (r9v5 kotlin.jvm.internal.Ref$IntRef) binds: [B:87:0x0232, B:91:0x0268] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:94:0x0273  */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r12v17 */
        /* JADX WARN: Type inference failed for: r12v2 */
        /* JADX WARN: Type inference failed for: r12v3, types: [int] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:16:0x0090 -> B:93:0x026f). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:85:0x0226 -> B:93:0x026f). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:87:0x0232 -> B:92:0x026a). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:89:0x0265 -> B:91:0x0268). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r30) {
            /*
                Method dump skipped, instruction units count: 679
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.AddVodSourceFragment.C05561.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.AddVodSourceFragment$processSelectedLists$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: AddVodSourceFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.AddVodSourceFragment$processSelectedLists$1$1", f = "AddVodSourceFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01381 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.IntRef $addedCount;
            final /* synthetic */ Ref.IntRef $updatedCount;
            int label;
            final /* synthetic */ AddVodSourceFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01381(Ref.IntRef intRef, Ref.IntRef intRef2, AddVodSourceFragment addVodSourceFragment, Continuation<? super C01381> continuation) {
                super(2, continuation);
                this.$addedCount = intRef;
                this.$updatedCount = intRef2;
                this.this$0 = addVodSourceFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01381(this.$addedCount, this.$updatedCount, this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01381) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.$addedCount.element > 0 || this.$updatedCount.element > 0) {
                    Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_added_and_updated_summary_format, Boxing.boxInt(this.$addedCount.element), Boxing.boxInt(this.$updatedCount.element)), 1).show();
                    this.this$0.getParentFragmentManager().popBackStack();
                } else {
                    Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_no_action_performed), 0).show();
                }
                return Unit.INSTANCE;
            }
        }
    }

    private final void processSelectedLists(List<GithubListInfo> githubLists, boolean[] checkedState, List<VodSource> existingSources) {
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getIO(), null, new C05561(checkedState, githubLists, existingSources, this, null), 2, null);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        CustomBottomNavBar bottomNavigation$app_release;
        Window window;
        super.onResume();
        FragmentActivity activity = getActivity();
        if (activity != null && (window = activity.getWindow()) != null) {
            window.setSoftInputMode(16);
        }
        MainActivity.Companion companion = MainActivity.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (companion.isTvDevice(contextRequireContext)) {
            return;
        }
        FragmentActivity activity2 = getActivity();
        MainActivity mainActivity = activity2 instanceof MainActivity ? (MainActivity) activity2 : null;
        if (mainActivity == null || (bottomNavigation$app_release = mainActivity.getBottomNavigation$app_release()) == null) {
            return;
        }
        bottomNavigation$app_release.setVisibility(8);
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        CustomBottomNavBar bottomNavigation$app_release;
        super.onDestroyView();
        MainActivity.Companion companion = MainActivity.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (!companion.isTvDevice(contextRequireContext)) {
            FragmentActivity activity = getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null && (bottomNavigation$app_release = mainActivity.getBottomNavigation$app_release()) != null) {
                bottomNavigation$app_release.setVisibility(0);
            }
        }
        this._binding = null;
    }

    /* JADX INFO: compiled from: AddVodSourceFragment.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\n"}, d2 = {"Lcom/gunes/tv/AddVodSourceFragment$Companion;", "", "<init>", "()V", "ARG_EDIT_ID", "", "newInstance", "Lcom/gunes/tv/AddVodSourceFragment;", "editId", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ AddVodSourceFragment newInstance$default(Companion companion, int i, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = -1;
            }
            return companion.newInstance(i);
        }

        public final AddVodSourceFragment newInstance(int editId) {
            AddVodSourceFragment addVodSourceFragment = new AddVodSourceFragment();
            Bundle bundle = new Bundle();
            bundle.putInt(AddVodSourceFragment.ARG_EDIT_ID, editId);
            addVodSourceFragment.setArguments(bundle);
            return addVodSourceFragment;
        }
    }
}
