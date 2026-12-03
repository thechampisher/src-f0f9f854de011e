package com.gunes.tv;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.Editable;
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
import androidx.appcompat.app.AlertDialog;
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
import androidx.media3.exoplayer.analytics.AnalyticsListener;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.webkit.ProxyConfig;
import com.google.android.material.card.MaterialCardView;
import com.google.android.material.textfield.TextInputEditText;
import com.google.common.net.HttpHeaders;
import com.gunes.tv.databinding.FragmentAddChannelListBinding;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;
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
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: AddChannelListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0082\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0017\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0018\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\b\u0017\u0018\u0000 R2\u00020\u0001:\u0002QRB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0016J$\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020!2\b\u0010\"\u001a\u0004\u0018\u00010#2\b\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0016J\u001a\u0010$\u001a\u00020\u001b2\u0006\u0010%\u001a\u00020\u001f2\b\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0017J\u0010\u0010&\u001a\u00020\u00112\u0006\u0010'\u001a\u00020\u0011H\u0002J\u0018\u0010(\u001a\u00020\u001b2\u0006\u0010)\u001a\u00020\u00142\b\b\u0002\u0010*\u001a\u00020\u0005J\u0010\u0010+\u001a\u00020\u001b2\u0006\u0010)\u001a\u00020\u0014H\u0002J\b\u0010,\u001a\u00020\u001bH\u0002J\b\u0010-\u001a\u00020\u001bH\u0002J\u0010\u0010.\u001a\u00020\u001b2\u0006\u0010/\u001a\u00020\bH\u0002J\u0010\u00100\u001a\u00020\u001b2\u0006\u00101\u001a\u00020\bH\u0002J\b\u00102\u001a\u00020\u001bH\u0002J\b\u00103\u001a\u00020\u001bH\u0003J\b\u00104\u001a\u00020\u001bH\u0002J\b\u00105\u001a\u00020\u001bH\u0003J\u0010\u00106\u001a\u00020\b2\u0006\u0010/\u001a\u00020\bH\u0002J\u0010\u00107\u001a\u00020\u001b2\u0006\u00108\u001a\u00020\bH\u0003J\u0016\u00109\u001a\u00020\u001b2\f\u0010:\u001a\b\u0012\u0004\u0012\u00020<0;H\u0002J\u001e\u0010=\u001a\u00020\u001b2\f\u0010:\u001a\b\u0012\u0004\u0012\u00020<0;2\u0006\u0010>\u001a\u00020?H\u0002JJ\u0010@\u001a\u00020\u001b2\u0006\u0010A\u001a\u00020\b2\u0006\u0010B\u001a\u00020\b2\u0006\u0010C\u001a\u00020\b2\b\u0010D\u001a\u0004\u0018\u00010\b2\b\u0010E\u001a\u0004\u0018\u00010\b2\u0006\u0010F\u001a\u00020G2\f\u0010H\u001a\b\u0012\u0004\u0012\u00020\u001b0IH\u0002J\b\u0010J\u001a\u00020\u001bH\u0016J\b\u0010K\u001a\u00020\u001bH\u0016J\b\u0010L\u001a\u00020\u001bH\u0002J\u0010\u0010M\u001a\u00020\u001b2\u0006\u0010N\u001a\u00020\u001fH\u0002J\u0010\u0010O\u001a\u00020\u001b2\u0006\u0010P\u001a\u00020#H\u0002R\u0014\u0010\u0004\u001a\u00020\u00058VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0006R\u0011\u0010\u0007\u001a\u00020\b8F¢\u0006\u0006\u001a\u0004\b\t\u0010\nR\u0010\u0010\u000b\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\r\u001a\u00020\f8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u000e\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010\u0016\u001a\u0010\u0012\f\u0012\n \u0019*\u0004\u0018\u00010\u00180\u00180\u0017X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006S"}, d2 = {"Lcom/gunes/tv/AddChannelListFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "isRadioMode", "", "()Z", "targetSource", "", "getTargetSource", "()Ljava/lang/String;", "_binding", "Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentAddChannelListBinding;", "editIndex", "", "activeFilePicker", "currentSourceType", "Lcom/gunes/tv/AddChannelListFragment$SourceType;", "activeM3uFormat", "pickFile", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "kotlin.jvm.PlatformType", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onViewCreated", "view", "getThemeColor", "attr", "selectSource", "type", "requestFormFocus", "updateCardDirectionalNavigation", "setupSourceCards", "detectFromClipboard", "extractXtreamFromUrl", "rawUrl", "updateM3uFormatChips", "format", "populateFieldsForEditing", "setupButtons", "setupExtras", "setupStandardButtons", "normalizeDirectMediaUrl", "fetchAndShowSelectionDialog", HintConstants.AUTOFILL_HINT_USERNAME, "showCustomSelectionDialog", "githubLists", "", "Lcom/gunes/tv/GithubListInfo;", "processSelectedLists", "checkedItems", "", "handleIptvnatorJson", "jsonContent", "fallbackName", "finalUrl", "poster", "epg", "mainActivity", "Lcom/gunes/tv/MainActivity;", "onContinueAsNormalJson", "Lkotlin/Function0;", "onResume", "onDestroyView", "setupKeyboardAndScrollHandling", "scrollToFocusedView", "focusedView", "setupAllEditTextsFocusScroll", "viewGroup", "SourceType", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class AddChannelListFragment extends Fragment {
    private static final String ARG_EDIT_INDEX = "edit_index";
    private static final String ARG_RADIO_MODE = "is_radio_mode";
    private FragmentAddChannelListBinding _binding;
    private final ActivityResultLauncher<Intent> pickFile;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private int editIndex = -1;
    private String activeFilePicker = "m3u8";
    private SourceType currentSourceType = SourceType.XTREAM;
    private String activeM3uFormat = "m3u";

    /* JADX INFO: compiled from: AddChannelListFragment.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\t\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006j\u0002\b\u0007j\u0002\b\bj\u0002\b\t¨\u0006\n"}, d2 = {"Lcom/gunes/tv/AddChannelListFragment$SourceType;", "", "<init>", "(Ljava/lang/String;I)V", "XTREAM", "M3U", "MAC", "MEDIAHUB", "BULK", "DIRECT", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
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

    /* JADX INFO: compiled from: AddChannelListFragment.kt */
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

    public AddChannelListFragment() {
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda21
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                AddChannelListFragment.pickFile$lambda$0(this.f$0, (ActivityResult) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResult(...)");
        this.pickFile = activityResultLauncherRegisterForActivityResult;
    }

    public boolean isRadioMode() {
        Bundle arguments = getArguments();
        if (arguments != null) {
            return arguments.getBoolean(ARG_RADIO_MODE, false);
        }
        return false;
    }

    public final String getTargetSource() {
        return isRadioMode() ? "Radio" : "TV";
    }

    private final FragmentAddChannelListBinding getBinding() {
        FragmentAddChannelListBinding fragmentAddChannelListBinding = this._binding;
        Intrinsics.checkNotNull(fragmentAddChannelListBinding);
        return fragmentAddChannelListBinding;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static final void pickFile$lambda$0(AddChannelListFragment addChannelListFragment, ActivityResult result) {
        Intent data;
        Uri data2;
        String absolutePath;
        Editable text;
        Intrinsics.checkNotNullParameter(result, "result");
        if (result.getResultCode() != -1 || (data = result.getData()) == null || (data2 = data.getData()) == null) {
            return;
        }
        try {
            addChannelListFragment.requireActivity().getContentResolver().takePersistableUriPermission(data2, 1);
        } catch (SecurityException e) {
            Log.e("AddChannelList", "URI izni alınamadı", e);
        }
        String string = data2.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        String str = addChannelListFragment.activeFilePicker;
        File fileCopyUriToInternalStorage = null;
        switch (str.hashCode()) {
            case -1331586071:
                if (str.equals("direct")) {
                    addChannelListFragment.getBinding().etDirectMediaUrl.setText(string);
                    return;
                }
                break;
            case 100636:
                if (str.equals("epg")) {
                    FragmentActivity activity = addChannelListFragment.getActivity();
                    MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                    String lowerCase = string.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    String str2 = StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".gz", false, 2, (Object) null) ? "xml.gz" : "xml";
                    if (mainActivity != null) {
                        fileCopyUriToInternalStorage = MainActivityChannelFetchKt.copyUriToInternalStorage(mainActivity, data2, "epg_" + System.currentTimeMillis() + "." + str2);
                    }
                    if (fileCopyUriToInternalStorage != null && (absolutePath = fileCopyUriToInternalStorage.getAbsolutePath()) != null) {
                        string = absolutePath;
                    }
                    TextInputEditText textInputEditText = addChannelListFragment.getBinding().etEpgSource;
                    if (textInputEditText != null) {
                        textInputEditText.setText(string);
                    }
                    Toast.makeText(addChannelListFragment.getContext(), R.string.add_toast_epg_selected, 0).show();
                    return;
                }
                break;
            case 3213227:
                if (str.equals("html")) {
                    String str3 = string;
                    addChannelListFragment.getBinding().etM3u8Url.setText(str3);
                    addChannelListFragment.getBinding().etHtmlUrl.setText(str3);
                    return;
                }
                break;
            case 3271912:
                if (str.equals("json")) {
                    String str4 = string;
                    addChannelListFragment.getBinding().etM3u8Url.setText(str4);
                    addChannelListFragment.getBinding().etJsonUrl.setText(str4);
                    try {
                        InputStream inputStreamOpenInputStream = addChannelListFragment.requireContext().getContentResolver().openInputStream(data2);
                        if (inputStreamOpenInputStream != null) {
                            InputStream inputStream = inputStreamOpenInputStream;
                            try {
                                Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
                                BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                                try {
                                    String text2 = TextStreamsKt.readText(bufferedReader);
                                    CloseableKt.closeFinally(bufferedReader, null);
                                    if (IptvnatorParserKt.isIptvnatorBackup(text2)) {
                                        IptvnatorPlaylistEntry iptvnatorPlaylistEntry = (IptvnatorPlaylistEntry) CollectionsKt.firstOrNull((List) IptvnatorParserKt.parseIptvnatorBackup(text2));
                                        String title = iptvnatorPlaylistEntry != null ? iptvnatorPlaylistEntry.getTitle() : null;
                                        String str5 = title;
                                        if (str5 != null && !StringsKt.isBlank(str5) && ((text = addChannelListFragment.getBinding().etM3u8Name.getText()) == null || StringsKt.isBlank(text))) {
                                            addChannelListFragment.getBinding().etM3u8Name.setText(title);
                                        }
                                    }
                                    Unit unit = Unit.INSTANCE;
                                    CloseableKt.closeFinally(inputStream, null);
                                    Unit unit2 = Unit.INSTANCE;
                                    return;
                                } catch (Throwable th) {
                                    try {
                                        throw th;
                                    } catch (Throwable th2) {
                                        CloseableKt.closeFinally(bufferedReader, th);
                                        throw th2;
                                    }
                                }
                            } catch (Throwable th3) {
                                try {
                                    throw th3;
                                } catch (Throwable th4) {
                                    CloseableKt.closeFinally(inputStream, th3);
                                    throw th4;
                                }
                            }
                        }
                        return;
                    } catch (Exception e2) {
                        Integer.valueOf(Log.w("AddChannelList", "JSON dosya başlığı okunamadı: " + e2.getMessage()));
                        return;
                    }
                }
                break;
        }
        addChannelListFragment.getBinding().etM3u8Url.setText(string);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.editIndex = arguments.getInt(ARG_EDIT_INDEX, -1);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = FragmentAddChannelListBinding.inflate(inflater, container, false);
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
        selectSource(SourceType.XTREAM, this.editIndex != -1);
        if (isRadioMode()) {
            getBinding().tvTopBannerTitle.setText(getString(this.editIndex != -1 ? R.string.add_radio_edit_banner_title : R.string.add_radio_banner_title));
            getBinding().tvTopBannerSubtitle.setText(getString(R.string.add_radio_banner_subtitle));
        } else if (this.editIndex != -1) {
            getBinding().tvTopBannerTitle.setText(getString(R.string.add_channel_edit_banner_title));
        }
        if (this.editIndex != -1) {
            populateFieldsForEditing();
        } else {
            getBinding().cardSourceXtream.postDelayed(new Runnable() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    AddChannelListFragment.onViewCreated$lambda$0(this.f$0);
                }
            }, 100L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$0(AddChannelListFragment addChannelListFragment) {
        if (addChannelListFragment._binding == null || !addChannelListFragment.isAdded()) {
            return;
        }
        addChannelListFragment.getBinding().cardSourceXtream.requestFocus();
    }

    private final int getThemeColor(int attr) {
        TypedValue typedValue = new TypedValue();
        requireContext().getTheme().resolveAttribute(attr, typedValue, true);
        return typedValue.data;
    }

    public static /* synthetic */ void selectSource$default(AddChannelListFragment addChannelListFragment, SourceType sourceType, boolean z, int i, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: selectSource");
        }
        if ((i & 2) != 0) {
            z = false;
        }
        addChannelListFragment.selectSource(sourceType, z);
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
        for (Triple triple : CollectionsKt.listOf((Object[]) new Triple[]{new Triple(getBinding().cardSourceXtream, getBinding().tvStatusXtream, SourceType.XTREAM), new Triple(getBinding().cardSourceM3u, getBinding().tvStatusM3u, SourceType.M3U), new Triple(getBinding().cardSourceMac, getBinding().tvStatusMac, SourceType.MAC), new Triple(getBinding().cardSourceMediahub, getBinding().tvStatusMediahub, SourceType.MEDIAHUB), new Triple(getBinding().cardSourceBulk, getBinding().tvStatusBulk, SourceType.BULK), new Triple(getBinding().cardSourceDirect, getBinding().tvStatusDirect, SourceType.DIRECT)})) {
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
        getBinding().contentMac.setVisibility(type == SourceType.MAC ? 0 : 8);
        getBinding().contentMediaHub.setVisibility(type == SourceType.MEDIAHUB ? 0 : 8);
        getBinding().contentBulk.setVisibility(type == SourceType.BULK ? 0 : 8);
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
                    getBinding().etMacName.requestFocus();
                    return;
                case 4:
                    getBinding().etMediaHubName.requestFocus();
                    return;
                case 5:
                    getBinding().etBulkUser.requestFocus();
                    return;
                case 6:
                    getBinding().etDirectMediaUrl.requestFocus();
                    return;
                default:
                    throw new NoWhenBranchMatchedException();
            }
        }
    }

    private final void updateCardDirectionalNavigation(SourceType type) {
        int i;
        int i2;
        int i3;
        TextInputEditText textInputEditText;
        String str = this.activeM3uFormat;
        if (Intrinsics.areEqual(str, "json")) {
            i = R.id.chipFormatJson;
        } else {
            i = Intrinsics.areEqual(str, "html") ? R.id.chipFormatHtml : R.id.chipFormatM3u;
        }
        switch (WhenMappings.$EnumSwitchMapping$0[type.ordinal()]) {
            case 1:
                i2 = R.id.etXtreamName;
                break;
            case 2:
                i2 = i;
                break;
            case 3:
                i2 = R.id.etMacName;
                break;
            case 4:
                i2 = R.id.etMediaHubName;
                break;
            case 5:
                i2 = R.id.etBulkUser;
                break;
            case 6:
                i2 = R.id.etDirectMediaUrl;
                break;
            default:
                throw new NoWhenBranchMatchedException();
        }
        boolean z = getBinding().gridSourceCards.getColumnCount() >= 6;
        if (z) {
            for (Object obj : CollectionsKt.listOf((Object[]) new MaterialCardView[]{getBinding().cardSourceXtream, getBinding().cardSourceM3u, getBinding().cardSourceMac, getBinding().cardSourceMediahub, getBinding().cardSourceBulk, getBinding().cardSourceDirect})) {
                Intrinsics.checkNotNullExpressionValue(obj, "next(...)");
                MaterialCardView materialCardView = (MaterialCardView) obj;
                materialCardView.setNextFocusUpId(R.id.btn_clipboard_detect);
                materialCardView.setNextFocusDownId(i2);
            }
            getBinding().cardSourceXtream.setNextFocusRightId(R.id.card_source_m3u);
            getBinding().cardSourceM3u.setNextFocusLeftId(R.id.card_source_xtream);
            getBinding().cardSourceM3u.setNextFocusRightId(R.id.card_source_mac);
            getBinding().cardSourceMac.setNextFocusLeftId(R.id.card_source_m3u);
            getBinding().cardSourceMac.setNextFocusRightId(R.id.card_source_mediahub);
            getBinding().cardSourceMediahub.setNextFocusLeftId(R.id.card_source_mac);
            getBinding().cardSourceMediahub.setNextFocusRightId(R.id.card_source_bulk);
            getBinding().cardSourceBulk.setNextFocusLeftId(R.id.card_source_mediahub);
            getBinding().cardSourceBulk.setNextFocusRightId(R.id.card_source_direct);
            getBinding().cardSourceDirect.setNextFocusLeftId(R.id.card_source_bulk);
        } else {
            getBinding().cardSourceXtream.setNextFocusUpId(R.id.btn_clipboard_detect);
            getBinding().cardSourceXtream.setNextFocusDownId(R.id.card_source_mediahub);
            getBinding().cardSourceXtream.setNextFocusRightId(R.id.card_source_m3u);
            getBinding().cardSourceM3u.setNextFocusUpId(R.id.btn_clipboard_detect);
            getBinding().cardSourceM3u.setNextFocusDownId(R.id.card_source_bulk);
            getBinding().cardSourceM3u.setNextFocusLeftId(R.id.card_source_xtream);
            getBinding().cardSourceM3u.setNextFocusRightId(R.id.card_source_mac);
            getBinding().cardSourceMac.setNextFocusUpId(R.id.btn_clipboard_detect);
            getBinding().cardSourceMac.setNextFocusDownId(R.id.card_source_direct);
            getBinding().cardSourceMac.setNextFocusLeftId(R.id.card_source_m3u);
            getBinding().cardSourceMediahub.setNextFocusUpId(R.id.card_source_xtream);
            getBinding().cardSourceMediahub.setNextFocusDownId(i2);
            getBinding().cardSourceMediahub.setNextFocusRightId(R.id.card_source_bulk);
            getBinding().cardSourceBulk.setNextFocusUpId(R.id.card_source_m3u);
            getBinding().cardSourceBulk.setNextFocusDownId(i2);
            getBinding().cardSourceBulk.setNextFocusLeftId(R.id.card_source_mediahub);
            getBinding().cardSourceBulk.setNextFocusRightId(R.id.card_source_direct);
            getBinding().cardSourceDirect.setNextFocusUpId(R.id.card_source_mac);
            getBinding().cardSourceDirect.setNextFocusDownId(i2);
            getBinding().cardSourceDirect.setNextFocusLeftId(R.id.card_source_bulk);
        }
        int i4 = z ? R.id.card_source_m3u : R.id.card_source_bulk;
        getBinding().chipFormatM3u.setNextFocusUpId(i4);
        getBinding().chipFormatM3u.setNextFocusDownId(R.id.etM3u8Name);
        getBinding().chipFormatM3u.setNextFocusRightId(R.id.chipFormatJson);
        getBinding().chipFormatJson.setNextFocusUpId(i4);
        getBinding().chipFormatJson.setNextFocusDownId(R.id.etM3u8Name);
        getBinding().chipFormatJson.setNextFocusLeftId(R.id.chipFormatM3u);
        getBinding().chipFormatJson.setNextFocusRightId(R.id.chipFormatHtml);
        getBinding().chipFormatHtml.setNextFocusUpId(i4);
        getBinding().chipFormatHtml.setNextFocusDownId(R.id.etM3u8Name);
        getBinding().chipFormatHtml.setNextFocusLeftId(R.id.chipFormatJson);
        getBinding().etM3u8Name.setNextFocusUpId(i);
        Button button = getBinding().btnClipboardDetect;
        switch (WhenMappings.$EnumSwitchMapping$0[type.ordinal()]) {
            case 1:
                i3 = R.id.card_source_xtream;
                break;
            case 2:
                i3 = R.id.card_source_m3u;
                break;
            case 3:
                i3 = R.id.card_source_mac;
                break;
            case 4:
                i3 = z ? R.id.card_source_mediahub : R.id.card_source_xtream;
                break;
            case 5:
                i3 = z ? R.id.card_source_bulk : R.id.card_source_m3u;
                break;
            case 6:
                i3 = z ? R.id.card_source_direct : R.id.card_source_mac;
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
                textInputEditText = getBinding().etMacName;
                break;
            case 4:
                textInputEditText = getBinding().etMediaHubName;
                break;
            case 5:
                textInputEditText = getBinding().etBulkUser;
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
                    i = R.id.card_source_xtream;
                } else if (i5 == 3) {
                    i = R.id.card_source_mac;
                } else if (i5 == 4) {
                    i = R.id.card_source_mediahub;
                } else if (i5 == 5) {
                    i = R.id.card_source_bulk;
                } else if (i5 == 6) {
                    i = R.id.card_source_direct;
                } else {
                    i = R.id.card_source_xtream;
                }
            } else {
                int i6 = WhenMappings.$EnumSwitchMapping$0[type.ordinal()];
                if (i6 == 1) {
                    i = R.id.card_source_mediahub;
                } else if (i6 == 3) {
                    i = R.id.card_source_direct;
                } else if (i6 == 4) {
                    i = R.id.card_source_mediahub;
                } else if (i6 != 5 && i6 == 6) {
                    i = R.id.card_source_direct;
                } else {
                    i = R.id.card_source_bulk;
                }
            }
        }
        textInputEditText.setNextFocusUpId(i);
    }

    private final void setupSourceCards() {
        int themeColor = getThemeColor(R.attr.appAccentColor);
        int themeColor2 = getThemeColor(R.attr.appBorderColor);
        MaterialCardView cardSourceXtream = getBinding().cardSourceXtream;
        Intrinsics.checkNotNullExpressionValue(cardSourceXtream, "cardSourceXtream");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceXtream, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddChannelListFragment.setupSourceCards$lambda$0(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda41
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddChannelListFragment.setupSourceCards$lambda$1(this.f$0);
            }
        }, 8, null);
        MaterialCardView cardSourceM3u = getBinding().cardSourceM3u;
        Intrinsics.checkNotNullExpressionValue(cardSourceM3u, "cardSourceM3u");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceM3u, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda42
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddChannelListFragment.setupSourceCards$lambda$2(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda43
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddChannelListFragment.setupSourceCards$lambda$3(this.f$0);
            }
        }, 8, null);
        MaterialCardView cardSourceMac = getBinding().cardSourceMac;
        Intrinsics.checkNotNullExpressionValue(cardSourceMac, "cardSourceMac");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceMac, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda44
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddChannelListFragment.setupSourceCards$lambda$4(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda45
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddChannelListFragment.setupSourceCards$lambda$5(this.f$0);
            }
        }, 8, null);
        MaterialCardView cardSourceMediahub = getBinding().cardSourceMediahub;
        Intrinsics.checkNotNullExpressionValue(cardSourceMediahub, "cardSourceMediahub");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceMediahub, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda46
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddChannelListFragment.setupSourceCards$lambda$6(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddChannelListFragment.setupSourceCards$lambda$7(this.f$0);
            }
        }, 8, null);
        MaterialCardView cardSourceBulk = getBinding().cardSourceBulk;
        Intrinsics.checkNotNullExpressionValue(cardSourceBulk, "cardSourceBulk");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceBulk, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddChannelListFragment.setupSourceCards$lambda$8(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddChannelListFragment.setupSourceCards$lambda$9(this.f$0);
            }
        }, 8, null);
        MaterialCardView cardSourceDirect = getBinding().cardSourceDirect;
        Intrinsics.checkNotNullExpressionValue(cardSourceDirect, "cardSourceDirect");
        ViewExtensionsKt.setupTvSourceCardFocus$default(cardSourceDirect, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddChannelListFragment.setupSourceCards$lambda$10(this.f$0));
            }
        }, themeColor, themeColor2, 0, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda22
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddChannelListFragment.setupSourceCards$lambda$11(this.f$0);
            }
        }, 8, null);
        Button btnClipboardDetect = getBinding().btnClipboardDetect;
        Intrinsics.checkNotNullExpressionValue(btnClipboardDetect, "btnClipboardDetect");
        ViewExtensionsKt.setupTvButtonFocus$default(btnClipboardDetect, 1.05f, 0, 2, null);
        getBinding().btnClipboardDetect.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.detectFromClipboard();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$0(AddChannelListFragment addChannelListFragment) {
        return addChannelListFragment.currentSourceType == SourceType.XTREAM;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$1(AddChannelListFragment addChannelListFragment) {
        addChannelListFragment.selectSource(SourceType.XTREAM, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$2(AddChannelListFragment addChannelListFragment) {
        return addChannelListFragment.currentSourceType == SourceType.M3U;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$3(AddChannelListFragment addChannelListFragment) {
        addChannelListFragment.selectSource(SourceType.M3U, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$4(AddChannelListFragment addChannelListFragment) {
        return addChannelListFragment.currentSourceType == SourceType.MAC;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$5(AddChannelListFragment addChannelListFragment) {
        addChannelListFragment.selectSource(SourceType.MAC, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$6(AddChannelListFragment addChannelListFragment) {
        return addChannelListFragment.currentSourceType == SourceType.MEDIAHUB;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$7(AddChannelListFragment addChannelListFragment) {
        addChannelListFragment.selectSource(SourceType.MEDIAHUB, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$8(AddChannelListFragment addChannelListFragment) {
        return addChannelListFragment.currentSourceType == SourceType.BULK;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$9(AddChannelListFragment addChannelListFragment) {
        addChannelListFragment.selectSource(SourceType.BULK, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSourceCards$lambda$10(AddChannelListFragment addChannelListFragment) {
        return addChannelListFragment.currentSourceType == SourceType.DIRECT;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupSourceCards$lambda$11(AddChannelListFragment addChannelListFragment) {
        addChannelListFragment.selectSource(SourceType.DIRECT, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void detectFromClipboard() {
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
            extractXtreamFromUrl(string2);
            Toast.makeText(getContext(), R.string.add_toast_xtream_detected, 0).show();
            return;
        }
        if (StringsKt.endsWith(string2, ".m3u", true) || StringsKt.endsWith(string2, ".m3u8", true) || StringsKt.contains((CharSequence) str, (CharSequence) ".m3u8", true)) {
            selectSource$default(this, SourceType.M3U, false, 2, null);
            updateM3uFormatChips("m3u");
            getBinding().etM3u8Url.setText(str);
            Toast.makeText(getContext(), R.string.add_toast_m3u_detected, 0).show();
            return;
        }
        if (StringsKt.endsWith(string2, ".json", true) || StringsKt.contains((CharSequence) str, (CharSequence) "/catalog.json", true)) {
            selectSource$default(this, SourceType.M3U, false, 2, null);
            updateM3uFormatChips("json");
            getBinding().etM3u8Url.setText(str);
            Toast.makeText(getContext(), R.string.add_toast_json_detected, 0).show();
            return;
        }
        if (StringsKt.contains((CharSequence) str, (CharSequence) "portal.php", true) || StringsKt.contains((CharSequence) str, (CharSequence) ":8080/c", true)) {
            selectSource$default(this, SourceType.MAC, false, 2, null);
            getBinding().etMacPortalUrl.setText(str);
            Toast.makeText(getContext(), R.string.add_toast_mac_detected, 0).show();
        } else {
            if (StringsKt.startsWith(string2, "http://", true) || StringsKt.startsWith(string2, "https://", true)) {
                selectSource$default(this, SourceType.DIRECT, false, 2, null);
                getBinding().etDirectMediaUrl.setText(str);
                Toast.makeText(getContext(), R.string.add_toast_stream_detected, 0).show();
                return;
            }
            Toast.makeText(getContext(), getString(R.string.add_toast_clipboard_text_format, string2), 0).show();
        }
    }

    private final void extractXtreamFromUrl(String rawUrl) {
        String str;
        try {
            Uri uri = Uri.parse(rawUrl);
            String queryParameter = uri.getQueryParameter(HintConstants.AUTOFILL_HINT_USERNAME);
            String queryParameter2 = uri.getQueryParameter(HintConstants.AUTOFILL_HINT_PASSWORD);
            String str2 = uri.getScheme() + "://" + uri.getAuthority();
            String str3 = queryParameter;
            if (str3 != null && !StringsKt.isBlank(str3) && (str = queryParameter2) != null && !StringsKt.isBlank(str)) {
                getBinding().etXtreamServer.setText(str2);
                getBinding().etXtreamUsername.setText(queryParameter);
                getBinding().etXtreamPassword.setText(queryParameter2);
                Editable text = getBinding().etXtreamName.getText();
                if (text == null || StringsKt.isBlank(text)) {
                    getBinding().etXtreamName.setText("Xtream VIP");
                }
                Toast.makeText(getContext(), R.string.add_toast_xtream_extracted, 0).show();
                return;
            }
            getBinding().etXtreamServer.setText(StringsKt.substringBefore$default(StringsKt.substringBefore$default(rawUrl, "?", (String) null, 2, (Object) null), "/get.php", (String) null, 2, (Object) null));
            Toast.makeText(getContext(), R.string.add_toast_xtream_server_filled, 0).show();
        } catch (Exception e) {
            getBinding().etXtreamServer.setText(rawUrl);
            Context context = getContext();
            int i = R.string.add_toast_xtream_server_transferred_format;
            String message = e.getMessage();
            if (message == null) {
                message = "";
            }
            Toast.makeText(context, getString(i, message), 0).show();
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
        getBinding().chipFormatM3u.setBackground(Intrinsics.areEqual(format, "m3u") ? drawable2 : drawable);
        getBinding().chipFormatM3u.setTextColor(Intrinsics.areEqual(format, "m3u") ? themeColor : themeColor2);
        getBinding().chipFormatJson.setBackground(Intrinsics.areEqual(format, "json") ? drawable2 : drawable);
        getBinding().chipFormatJson.setTextColor(Intrinsics.areEqual(format, "json") ? themeColor : themeColor2);
        TextView textView = getBinding().chipFormatHtml;
        if (Intrinsics.areEqual(format, "html")) {
            drawable = drawable2;
        }
        textView.setBackground(drawable);
        TextView textView2 = getBinding().chipFormatHtml;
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

    private final void populateFieldsForEditing() {
        int i;
        String posterUrl;
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null && (i = this.editIndex) >= 0 && i < mainActivity.getProviders().size()) {
            Provider provider = mainActivity.getProviders().get(this.editIndex);
            getBinding().cardSourceDirect.setVisibility(8);
            getBinding().cardSourceBulk.setVisibility(8);
            TextInputEditText textInputEditText = getBinding().etPosterUrl;
            String posterUrl2 = provider.getPosterUrl();
            if (posterUrl2 == null) {
                posterUrl2 = "";
            }
            textInputEditText.setText(posterUrl2);
            TextInputEditText textInputEditText2 = getBinding().etEpgSource;
            if (textInputEditText2 != null) {
                String epgSource = provider.getEpgSource();
                if (epgSource == null) {
                    epgSource = "";
                }
                textInputEditText2.setText(epgSource);
            }
            String epgSource2 = provider.getEpgSource();
            if ((epgSource2 != null && !StringsKt.isBlank(epgSource2)) || ((posterUrl = provider.getPosterUrl()) != null && !StringsKt.isBlank(posterUrl))) {
                getBinding().optionalHeadersBox.setVisibility(0);
                getBinding().headersChevron.setText(getString(R.string.add_chevron_hide));
            }
            if (provider instanceof Provider.M3u8) {
                selectSource$default(this, SourceType.M3U, false, 2, null);
                updateM3uFormatChips("m3u");
                M3u8Provider m3u8Provider = ((Provider.M3u8) provider).getM3u8Provider();
                getBinding().etM3u8Name.setText(provider.getName());
                getBinding().etM3u8Url.setText(m3u8Provider.getSource());
                TextInputEditText textInputEditText3 = getBinding().etUserAgent;
                String userAgent = m3u8Provider.getUserAgent();
                if (userAgent == null) {
                    userAgent = "";
                }
                textInputEditText3.setText(userAgent);
                TextInputEditText textInputEditText4 = getBinding().etReferer;
                String referer = m3u8Provider.getReferer();
                if (referer == null) {
                    referer = "";
                }
                textInputEditText4.setText(referer);
                TextInputEditText textInputEditText5 = getBinding().etOrigin;
                String origin = m3u8Provider.getOrigin();
                textInputEditText5.setText(origin != null ? origin : "");
                getBinding().btnAddM3u8.setText(getString(R.string.common_update));
                return;
            }
            if (provider instanceof Provider.Service) {
                selectSource$default(this, SourceType.M3U, false, 2, null);
                updateM3uFormatChips("json");
                ServiceProvider serviceProvider = ((Provider.Service) provider).getServiceProvider();
                getBinding().etM3u8Name.setText(provider.getName());
                getBinding().etM3u8Url.setText(serviceProvider.getUrl());
                TextInputEditText textInputEditText6 = getBinding().etUserAgent;
                String userAgent2 = serviceProvider.getUserAgent();
                if (userAgent2 == null) {
                    userAgent2 = "";
                }
                textInputEditText6.setText(userAgent2);
                TextInputEditText textInputEditText7 = getBinding().etReferer;
                String referer2 = serviceProvider.getReferer();
                if (referer2 == null) {
                    referer2 = "";
                }
                textInputEditText7.setText(referer2);
                TextInputEditText textInputEditText8 = getBinding().etOrigin;
                String origin2 = serviceProvider.getOrigin();
                textInputEditText8.setText(origin2 != null ? origin2 : "");
                getBinding().btnAddM3u8.setText(getString(R.string.common_update));
                return;
            }
            if (provider instanceof Provider.Html) {
                selectSource$default(this, SourceType.M3U, false, 2, null);
                updateM3uFormatChips("html");
                HtmlProvider htmlProvider = ((Provider.Html) provider).getHtmlProvider();
                getBinding().etM3u8Name.setText(provider.getName());
                getBinding().etM3u8Url.setText(htmlProvider.getSource());
                TextInputEditText textInputEditText9 = getBinding().etUserAgent;
                String userAgent3 = htmlProvider.getUserAgent();
                if (userAgent3 == null) {
                    userAgent3 = "";
                }
                textInputEditText9.setText(userAgent3);
                TextInputEditText textInputEditText10 = getBinding().etReferer;
                String referer3 = htmlProvider.getReferer();
                if (referer3 == null) {
                    referer3 = "";
                }
                textInputEditText10.setText(referer3);
                TextInputEditText textInputEditText11 = getBinding().etOrigin;
                String origin3 = htmlProvider.getOrigin();
                textInputEditText11.setText(origin3 != null ? origin3 : "");
                getBinding().btnAddM3u8.setText(getString(R.string.common_update));
                return;
            }
            if (provider instanceof Provider.Xtream) {
                selectSource$default(this, SourceType.XTREAM, false, 2, null);
                XtreamProvider xtreamProvider = ((Provider.Xtream) provider).getXtreamProvider();
                getBinding().etXtreamName.setText(provider.getName());
                getBinding().etXtreamServer.setText(xtreamProvider.getServerUrl());
                getBinding().etXtreamUsername.setText(xtreamProvider.getUsername());
                getBinding().etXtreamPassword.setText(xtreamProvider.getPassword());
                TextInputEditText textInputEditText12 = getBinding().etUserAgent;
                String userAgent4 = xtreamProvider.getUserAgent();
                if (userAgent4 == null) {
                    userAgent4 = "";
                }
                textInputEditText12.setText(userAgent4);
                TextInputEditText textInputEditText13 = getBinding().etReferer;
                String referer4 = xtreamProvider.getReferer();
                if (referer4 == null) {
                    referer4 = "";
                }
                textInputEditText13.setText(referer4);
                TextInputEditText textInputEditText14 = getBinding().etOrigin;
                String origin4 = xtreamProvider.getOrigin();
                textInputEditText14.setText(origin4 != null ? origin4 : "");
                getBinding().btnAddXtream.setText(getString(R.string.common_update));
                return;
            }
            if (provider instanceof Provider.Mac) {
                selectSource$default(this, SourceType.MAC, false, 2, null);
                MacProvider macProvider = ((Provider.Mac) provider).getMacProvider();
                getBinding().etMacName.setText(provider.getName());
                getBinding().etMacPortalUrl.setText(macProvider.getPortalUrl());
                getBinding().etMacAddress.setText(macProvider.getMacAddress());
                TextInputEditText textInputEditText15 = getBinding().etMacUsername;
                String username = macProvider.getUsername();
                if (username == null) {
                    username = "";
                }
                textInputEditText15.setText(username);
                TextInputEditText textInputEditText16 = getBinding().etMacPassword;
                String password = macProvider.getPassword();
                if (password == null) {
                    password = "";
                }
                textInputEditText16.setText(password);
                TextInputEditText textInputEditText17 = getBinding().etUserAgent;
                String userAgent5 = macProvider.getUserAgent();
                if (userAgent5 == null) {
                    userAgent5 = "";
                }
                textInputEditText17.setText(userAgent5);
                TextInputEditText textInputEditText18 = getBinding().etReferer;
                String referer5 = macProvider.getReferer();
                if (referer5 == null) {
                    referer5 = "";
                }
                textInputEditText18.setText(referer5);
                TextInputEditText textInputEditText19 = getBinding().etOrigin;
                String origin5 = macProvider.getOrigin();
                textInputEditText19.setText(origin5 != null ? origin5 : "");
                getBinding().btnAddMac.setText(getString(R.string.common_update));
                return;
            }
            if (!(provider instanceof Provider.MediaHub)) {
                throw new NoWhenBranchMatchedException();
            }
            selectSource$default(this, SourceType.MEDIAHUB, false, 2, null);
            MediaHubProvider mediaHubProvider = ((Provider.MediaHub) provider).getMediaHubProvider();
            getBinding().etMediaHubName.setText(provider.getName());
            getBinding().etMediaHubUrl.setText(mediaHubProvider.getServerUrl());
            TextInputEditText textInputEditText20 = getBinding().etUserAgent;
            String userAgent6 = mediaHubProvider.getUserAgent();
            if (userAgent6 == null) {
                userAgent6 = "";
            }
            textInputEditText20.setText(userAgent6);
            TextInputEditText textInputEditText21 = getBinding().etReferer;
            String referer6 = mediaHubProvider.getReferer();
            if (referer6 == null) {
                referer6 = "";
            }
            textInputEditText21.setText(referer6);
            TextInputEditText textInputEditText22 = getBinding().etOrigin;
            String origin6 = mediaHubProvider.getOrigin();
            textInputEditText22.setText(origin6 != null ? origin6 : "");
            getBinding().btnAddMediaHub.setText(getString(R.string.common_update));
        }
    }

    private final void setupButtons() {
        setupExtras();
        setupStandardButtons();
        Button btnExtractXtreamFromM3u = getBinding().btnExtractXtreamFromM3u;
        Intrinsics.checkNotNullExpressionValue(btnExtractXtreamFromM3u, "btnExtractXtreamFromM3u");
        ViewExtensionsKt.setupTvButtonFocus$default(btnExtractXtreamFromM3u, 0.0f, 0, 3, null);
        TextView chipFormatM3u = getBinding().chipFormatM3u;
        Intrinsics.checkNotNullExpressionValue(chipFormatM3u, "chipFormatM3u");
        ViewExtensionsKt.setupTvChipFocus(chipFormatM3u, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda32
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddChannelListFragment.setupButtons$lambda$0(this.f$0));
            }
        }, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda34
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddChannelListFragment.setupButtons$lambda$1(this.f$0);
            }
        });
        TextView chipFormatJson = getBinding().chipFormatJson;
        Intrinsics.checkNotNullExpressionValue(chipFormatJson, "chipFormatJson");
        ViewExtensionsKt.setupTvChipFocus(chipFormatJson, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda35
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddChannelListFragment.setupButtons$lambda$2(this.f$0));
            }
        }, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda36
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddChannelListFragment.setupButtons$lambda$3(this.f$0);
            }
        });
        TextView chipFormatHtml = getBinding().chipFormatHtml;
        Intrinsics.checkNotNullExpressionValue(chipFormatHtml, "chipFormatHtml");
        ViewExtensionsKt.setupTvChipFocus(chipFormatHtml, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda37
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(AddChannelListFragment.setupButtons$lambda$4(this.f$0));
            }
        }, new Function0() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda38
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AddChannelListFragment.setupButtons$lambda$5(this.f$0);
            }
        });
        LinearLayout btnToggleOptionalHeaders = getBinding().btnToggleOptionalHeaders;
        Intrinsics.checkNotNullExpressionValue(btnToggleOptionalHeaders, "btnToggleOptionalHeaders");
        ViewExtensionsKt.setupTvButtonFocus$default(btnToggleOptionalHeaders, 1.02f, 0, 2, null);
        Button btnAddXtream = getBinding().btnAddXtream;
        Intrinsics.checkNotNullExpressionValue(btnAddXtream, "btnAddXtream");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddXtream, 0.0f, 0, 3, null);
        Button btnAddM3u8 = getBinding().btnAddM3u8;
        Intrinsics.checkNotNullExpressionValue(btnAddM3u8, "btnAddM3u8");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddM3u8, 0.0f, 0, 3, null);
        Button btnAddJson = getBinding().btnAddJson;
        Intrinsics.checkNotNullExpressionValue(btnAddJson, "btnAddJson");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddJson, 0.0f, 0, 3, null);
        Button btnAddHtml = getBinding().btnAddHtml;
        Intrinsics.checkNotNullExpressionValue(btnAddHtml, "btnAddHtml");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddHtml, 0.0f, 0, 3, null);
        Button btnAddMac = getBinding().btnAddMac;
        Intrinsics.checkNotNullExpressionValue(btnAddMac, "btnAddMac");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddMac, 0.0f, 0, 3, null);
        Button btnAddMediaHub = getBinding().btnAddMediaHub;
        Intrinsics.checkNotNullExpressionValue(btnAddMediaHub, "btnAddMediaHub");
        ViewExtensionsKt.setupTvButtonFocus$default(btnAddMediaHub, 0.0f, 0, 3, null);
        Button btnBulkAdd = getBinding().btnBulkAdd;
        Intrinsics.checkNotNullExpressionValue(btnBulkAdd, "btnBulkAdd");
        ViewExtensionsKt.setupTvButtonFocus$default(btnBulkAdd, 0.0f, 0, 3, null);
        Button btnPlayDirectMedia = getBinding().btnPlayDirectMedia;
        Intrinsics.checkNotNullExpressionValue(btnPlayDirectMedia, "btnPlayDirectMedia");
        ViewExtensionsKt.setupTvButtonFocus$default(btnPlayDirectMedia, 0.0f, 0, 3, null);
        Button btnSelectDirectMediaFile = getBinding().btnSelectDirectMediaFile;
        Intrinsics.checkNotNullExpressionValue(btnSelectDirectMediaFile, "btnSelectDirectMediaFile");
        ViewExtensionsKt.setupTvButtonFocus$default(btnSelectDirectMediaFile, 0.0f, 0, 3, null);
        Button btnSelectM3u8File = getBinding().btnSelectM3u8File;
        Intrinsics.checkNotNullExpressionValue(btnSelectM3u8File, "btnSelectM3u8File");
        ViewExtensionsKt.setupTvButtonFocus$default(btnSelectM3u8File, 0.0f, 0, 3, null);
        Button btnSelectJsonFile = getBinding().btnSelectJsonFile;
        Intrinsics.checkNotNullExpressionValue(btnSelectJsonFile, "btnSelectJsonFile");
        ViewExtensionsKt.setupTvButtonFocus$default(btnSelectJsonFile, 0.0f, 0, 3, null);
        Button button = getBinding().btnPickEpgFile;
        if (button != null) {
            ViewExtensionsKt.setupTvButtonFocus$default(button, 0.0f, 0, 3, null);
        }
        Button button2 = getBinding().btnClearEpg;
        if (button2 != null) {
            ViewExtensionsKt.setupTvButtonFocus$default(button2, 0.0f, 0, 3, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupButtons$lambda$0(AddChannelListFragment addChannelListFragment) {
        return Intrinsics.areEqual(addChannelListFragment.activeM3uFormat, "m3u");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupButtons$lambda$1(AddChannelListFragment addChannelListFragment) {
        addChannelListFragment.updateM3uFormatChips("m3u");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupButtons$lambda$2(AddChannelListFragment addChannelListFragment) {
        return Intrinsics.areEqual(addChannelListFragment.activeM3uFormat, "json");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupButtons$lambda$3(AddChannelListFragment addChannelListFragment) {
        addChannelListFragment.updateM3uFormatChips("json");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupButtons$lambda$4(AddChannelListFragment addChannelListFragment) {
        return Intrinsics.areEqual(addChannelListFragment.activeM3uFormat, "html");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupButtons$lambda$5(AddChannelListFragment addChannelListFragment) {
        addChannelListFragment.updateM3uFormatChips("html");
        return Unit.INSTANCE;
    }

    private final void setupExtras() {
        getBinding().btnExtractXtreamFromM3u.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelListFragment.setupExtras$lambda$0(this.f$0, view);
            }
        });
        getBinding().chipFormatM3u.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.updateM3uFormatChips("m3u");
            }
        });
        getBinding().chipFormatJson.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.updateM3uFormatChips("json");
            }
        });
        getBinding().chipFormatHtml.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.updateM3uFormatChips("html");
            }
        });
        getBinding().btnToggleOptionalHeaders.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelListFragment.setupExtras$lambda$4(this.f$0, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupExtras$lambda$0(final AddChannelListFragment addChannelListFragment, View view) {
        ClipData primaryClip;
        ClipData.Item itemAt;
        CharSequence text;
        String string;
        Object systemService = addChannelListFragment.requireContext().getSystemService("clipboard");
        ClipboardManager clipboardManager = systemService instanceof ClipboardManager ? (ClipboardManager) systemService : null;
        String string2 = (clipboardManager == null || (primaryClip = clipboardManager.getPrimaryClip()) == null || (itemAt = primaryClip.getItemAt(0)) == null || (text = itemAt.getText()) == null || (string = text.toString()) == null) ? null : StringsKt.trim((CharSequence) string).toString();
        String str = string2;
        if (str != null && !StringsKt.isBlank(str) && (StringsKt.contains$default((CharSequence) str, (CharSequence) "username=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "get.php", false, 2, (Object) null))) {
            addChannelListFragment.extractXtreamFromUrl(string2);
            return;
        }
        final EditText editText = new EditText(addChannelListFragment.requireContext());
        editText.setHint("http://server:port/get.php?username=...&password=...");
        editText.setText(StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etXtreamServer.getText())).toString());
        new AlertDialog.Builder(addChannelListFragment.requireContext()).setTitle(R.string.add_dialog_extract_xtream_title).setMessage(R.string.add_dialog_extract_xtream_message).setView(editText).setPositiveButton(R.string.add_dialog_extract_xtream_action, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda24
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                AddChannelListFragment.setupExtras$lambda$0$1(editText, addChannelListFragment, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupExtras$lambda$0$1(EditText editText, AddChannelListFragment addChannelListFragment, DialogInterface dialogInterface, int i) {
        String string = StringsKt.trim((CharSequence) editText.getText().toString()).toString();
        if (string.length() > 0) {
            addChannelListFragment.extractXtreamFromUrl(string);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupExtras$lambda$4(AddChannelListFragment addChannelListFragment, View view) {
        boolean z = addChannelListFragment.getBinding().optionalHeadersBox.getVisibility() == 0;
        addChannelListFragment.getBinding().optionalHeadersBox.setVisibility(z ? 8 : 0);
        addChannelListFragment.getBinding().headersChevron.setText(addChannelListFragment.getString(z ? R.string.add_chevron_show : R.string.add_chevron_hide));
    }

    private final void setupStandardButtons() {
        View.OnClickListener onClickListener = new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelListFragment.setupStandardButtons$lambda$0(this.f$0, view);
            }
        };
        getBinding().btnSelectDirectMediaFile.setOnClickListener(onClickListener);
        getBinding().btnSelectM3u8File.setOnClickListener(onClickListener);
        getBinding().btnSelectJsonFile.setOnClickListener(onClickListener);
        Button button = getBinding().btnPickEpgFile;
        if (button != null) {
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda7
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    AddChannelListFragment.setupStandardButtons$lambda$1(this.f$0, view);
                }
            });
        }
        Button button2 = getBinding().btnClearEpg;
        if (button2 != null) {
            button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    AddChannelListFragment.setupStandardButtons$lambda$2(this.f$0, view);
                }
            });
        }
        getBinding().btnPlayDirectMedia.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelListFragment.setupStandardButtons$lambda$3(this.f$0, view);
            }
        });
        getBinding().btnAddM3u8.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelListFragment.setupStandardButtons$lambda$4(this.f$0, view);
            }
        });
        getBinding().btnAddXtream.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelListFragment.setupStandardButtons$lambda$5(this.f$0, view);
            }
        });
        getBinding().btnAddMac.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelListFragment.setupStandardButtons$lambda$6(this.f$0, view);
            }
        });
        getBinding().btnAddMediaHub.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelListFragment.setupStandardButtons$lambda$7(this.f$0, view);
            }
        });
        getBinding().btnBulkAdd.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelListFragment.setupStandardButtons$lambda$8(this.f$0, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:10:0x0027  */
    /* JADX WARN: Code duplicated, block: B:12:0x0033  */
    /* JADX WARN: Code duplicated, block: B:15:0x003e  */
    public static final void setupStandardButtons$lambda$0(AddChannelListFragment addChannelListFragment, View view) {
        String str;
        if (addChannelListFragment.getBinding().contentDirectMedia.getVisibility() == 0) {
            str = "direct";
        } else if (addChannelListFragment.getBinding().contentM3u.getVisibility() == 0) {
            str = "json";
            if (!Intrinsics.areEqual(addChannelListFragment.activeM3uFormat, "json")) {
                if (addChannelListFragment.getBinding().contentM3u.getVisibility() == 0) {
                    str = "html";
                    if (!Intrinsics.areEqual(addChannelListFragment.activeM3uFormat, "html")) {
                        str = "m3u8";
                    }
                } else {
                    str = "m3u8";
                }
            }
        } else if (addChannelListFragment.getBinding().contentM3u.getVisibility() == 0) {
            str = "html";
            if (!Intrinsics.areEqual(addChannelListFragment.activeM3uFormat, "html")) {
                str = "m3u8";
            }
        } else {
            str = "m3u8";
        }
        addChannelListFragment.activeFilePicker = str;
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        String str2 = "video/*";
        intent.setType(Intrinsics.areEqual(addChannelListFragment.activeFilePicker, "direct") ? "video/*" : "*/*");
        intent.addFlags(1);
        intent.addFlags(64);
        try {
            try {
                addChannelListFragment.pickFile.launch(intent);
            } catch (Exception unused) {
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_file_picker_error), 0).show();
            }
        } catch (Exception unused2) {
            Intent intent2 = new Intent("android.intent.action.GET_CONTENT");
            intent2.addCategory("android.intent.category.OPENABLE");
            if (!Intrinsics.areEqual(addChannelListFragment.activeFilePicker, "direct")) {
                str2 = "*/*";
            }
            intent2.setType(str2);
            intent2.addFlags(1);
            addChannelListFragment.pickFile.launch(intent2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupStandardButtons$lambda$1(AddChannelListFragment addChannelListFragment, View view) {
        addChannelListFragment.activeFilePicker = "epg";
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("*/*");
        intent.putExtra("android.intent.extra.MIME_TYPES", new String[]{"text/xml", "application/xml", "application/gzip", "application/x-gzip", "*/*"});
        intent.addFlags(1);
        intent.addFlags(64);
        try {
            try {
                addChannelListFragment.pickFile.launch(intent);
            } catch (Exception unused) {
                Intent intent2 = new Intent("android.intent.action.GET_CONTENT");
                intent2.addCategory("android.intent.category.OPENABLE");
                intent2.setType("*/*");
                intent2.putExtra("android.intent.extra.MIME_TYPES", new String[]{"text/xml", "application/xml", "application/gzip", "application/x-gzip", "*/*"});
                intent2.addFlags(1);
                addChannelListFragment.pickFile.launch(intent2);
            }
        } catch (Exception unused2) {
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_file_picker_error), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupStandardButtons$lambda$2(AddChannelListFragment addChannelListFragment, View view) {
        TextInputEditText textInputEditText = addChannelListFragment.getBinding().etEpgSource;
        if (textInputEditText != null) {
            textInputEditText.setText("");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupStandardButtons$lambda$3(AddChannelListFragment addChannelListFragment, View view) {
        String string = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etDirectMediaUrl.getText())).toString();
        if (string.length() == 0) {
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_enter_media_url_or_select_video), 0).show();
            return;
        }
        String strNormalizeDirectMediaUrl = addChannelListFragment.normalizeDirectMediaUrl(string);
        String string2 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etDirectMediaName.getText())).toString();
        if (string2.length() == 0) {
            string2 = addChannelListFragment.getString(R.string.ui_tek_link_oynatma);
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        }
        String str = string2;
        Map mapCreateMapBuilder = MapsKt.createMapBuilder();
        String string3 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etUserAgent.getText())).toString();
        if (string3.length() <= 0) {
            string3 = null;
        }
        if (string3 != null) {
        }
        String string4 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etReferer.getText())).toString();
        if (string4.length() <= 0) {
            string4 = null;
        }
        if (string4 != null) {
        }
        String string5 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etOrigin.getText())).toString();
        if (string5.length() <= 0) {
            string5 = null;
        }
        if (string5 != null) {
            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, string5);
        }
        addChannelListFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, PlayerFragment.INSTANCE.newInstanceForDirectMedia(strNormalizeDirectMediaUrl, str, (32468 & 4) != 0 ? null : MapsKt.build(mapCreateMapBuilder), (32468 & 8) != 0 ? CollectionsKt.emptyList() : null, (32468 & 16) != 0 ? 0L : 0L, (32468 & 32) != 0 ? null : null, (32468 & 64) != 0 ? null : null, (32468 & 128) != 0 ? null : null, (32468 & 256) != 0 ? null : null, (32468 & 512) != 0 ? null : null, (32468 & 1024) != 0 ? null : null, (32468 & 2048) != 0 ? null : null, (32468 & 4096) != 0 ? null : null, (32468 & 8192) != 0 ? null : null, (32468 & 16384) != 0 ? null : null, (32468 & 32768) != 0 ? null : null)).addToBackStack(null).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:114:0x0366  */
    /* JADX WARN: Code duplicated, block: B:116:0x0374  */
    /* JADX WARN: Code duplicated, block: B:117:0x0396  */
    /* JADX WARN: Code duplicated, block: B:120:0x03c0  */
    /* JADX WARN: Code duplicated, block: B:58:0x01be  */
    public static final void setupStandardButtons$lambda$4(AddChannelListFragment addChannelListFragment, View view) {
        String str;
        String str2;
        M3u8Provider m3u8Provider;
        M3u8Provider m3u8Provider2;
        Provider.M3u8 m3u8;
        String string;
        File file;
        String str3;
        String str4;
        String str5;
        String str6;
        MainActivity mainActivity;
        String str7;
        String str8;
        String str9;
        String str10;
        MainActivity mainActivity2;
        Editable text;
        String string2;
        String string3;
        String string4 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etM3u8Name.getText())).toString();
        String string5 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etM3u8Url.getText())).toString();
        String string6 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etUserAgent.getText())).toString();
        if (string6.length() == 0) {
            string6 = null;
        }
        String str11 = string6;
        String string7 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etReferer.getText())).toString();
        if (string7.length() == 0) {
            string7 = null;
        }
        String str12 = string7;
        String string8 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etOrigin.getText())).toString();
        if (string8.length() == 0) {
            string8 = null;
        }
        String str13 = string8;
        String string9 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etPosterUrl.getText())).toString();
        if (string9.length() == 0) {
            string9 = null;
        }
        String str14 = string9;
        TextInputEditText textInputEditText = addChannelListFragment.getBinding().etEpgSource;
        if (textInputEditText == null || (text = textInputEditText.getText()) == null || (string2 = text.toString()) == null || (string3 = StringsKt.trim((CharSequence) string2).toString()) == null) {
            str = null;
        } else {
            String str15 = string3;
            if (str15.length() == 0) {
                str15 = null;
            }
            str = str15;
        }
        if (string4.length() == 0 || string5.length() == 0) {
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_missing_information), 0).show();
            return;
        }
        FragmentActivity activity = addChannelListFragment.getActivity();
        MainActivity mainActivity3 = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity3 == null) {
            return;
        }
        String str16 = addChannelListFragment.activeM3uFormat;
        if (Intrinsics.areEqual(str16, "json")) {
            if (StringsKt.startsWith(string5, "content://", true)) {
                Uri uri = Uri.parse(string5);
                Intrinsics.checkNotNullExpressionValue(uri, "parse(...)");
                File fileCopyUriToInternalStorage = MainActivityChannelFetchKt.copyUriToInternalStorage(mainActivity3, uri, StringsKt.replace$default(string4, " ", "_", false, 4, (Object) null) + "_" + System.currentTimeMillis() + ".json");
                if (fileCopyUriToInternalStorage != null) {
                    string5 = fileCopyUriToInternalStorage.getAbsolutePath();
                } else {
                    Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_file_copy_failed), 0).show();
                    return;
                }
            }
            String str17 = string5;
            Intrinsics.checkNotNull(str17);
            if (StringsKt.startsWith(str17, "http://", true) || StringsKt.startsWith(str17, "https://", true)) {
                file = null;
            } else {
                File file2 = new File(str17);
                if (file2.exists() && file2.isFile()) {
                    file = file2;
                } else {
                    file = null;
                }
            }
            if (file != null) {
                try {
                    String text2 = FilesKt.readText(file, Charsets.UTF_8);
                    if (IptvnatorParserKt.isIptvnatorBackup(text2)) {
                        str6 = str14;
                        MainActivity mainActivity4 = mainActivity3;
                        try {
                            AddChannelListFragment$setupStandardButtons$4$1 addChannelListFragment$setupStandardButtons$4$1 = new AddChannelListFragment$setupStandardButtons$4$1(string4, str17, str11, str12, str13, mainActivity4, addChannelListFragment, str6, str);
                            str11 = str11;
                            str5 = str13;
                            mainActivity = mainActivity4;
                            str3 = str;
                            str4 = str12;
                            try {
                                try {
                                    addChannelListFragment.handleIptvnatorJson(text2, string4, str17, str6, str3, mainActivity, addChannelListFragment$setupStandardButtons$4$1);
                                    return;
                                } catch (Exception e) {
                                    e = e;
                                    string4 = string4;
                                    str17 = str17;
                                    str6 = str6;
                                    Log.w("AddChannelList", "Yerel JSON dosyası kontrol edilirken hata: " + e.getMessage());
                                    str7 = str4;
                                    str8 = str5;
                                    str9 = str11;
                                    str10 = str3;
                                    mainActivity2 = mainActivity;
                                    setupStandardButtons$lambda$4$saveAsNormalJson(string4, str17, str9, str7, str8, mainActivity2, addChannelListFragment, str6, str10);
                                    return;
                                }
                            } catch (Exception e2) {
                                e = e2;
                            }
                        } catch (Exception e3) {
                            e = e3;
                            str11 = str11;
                            str5 = str13;
                            mainActivity = mainActivity4;
                            str3 = str;
                            str4 = str12;
                        }
                    }
                } catch (Exception e4) {
                    e = e4;
                    str3 = str;
                    str4 = str12;
                    str5 = str13;
                    str6 = str14;
                    mainActivity = mainActivity3;
                }
            }
            str7 = str12;
            str8 = str13;
            str6 = str14;
            str9 = str11;
            str10 = str;
            mainActivity2 = mainActivity3;
            setupStandardButtons$lambda$4$saveAsNormalJson(string4, str17, str9, str7, str8, mainActivity2, addChannelListFragment, str6, str10);
            return;
        }
        MainActivity mainActivity5 = mainActivity3;
        String str18 = str;
        if (Intrinsics.areEqual(str16, "html")) {
            boolean zStartsWith$default = StringsKt.startsWith$default(string5, "content://", false, 2, (Object) null);
            Provider provider = (Provider) CollectionsKt.getOrNull(mainActivity5.getProviders(), addChannelListFragment.editIndex);
            if (provider == null || (string = provider.getStableId()) == null) {
                string = UUID.randomUUID().toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            }
            Provider.Html html = new Provider.Html(new HtmlProvider(string4, string5, zStartsWith$default, str11, str12, str13, string, str14, str18), addChannelListFragment.getTargetSource());
            if (addChannelListFragment.editIndex != -1) {
                mainActivity5.getProviders().set(addChannelListFragment.editIndex, html);
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_updated_format, string4), 0).show();
            } else {
                mainActivity5.getProviders().add(html);
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_added_format, string4), 0).show();
            }
            MainActivityProviderRepoKt.saveProviders(mainActivity5);
            addChannelListFragment.getParentFragmentManager().popBackStack();
            return;
        }
        Provider provider2 = (Provider) CollectionsKt.getOrNull(mainActivity5.getProviders(), addChannelListFragment.editIndex);
        String stableId = provider2 != null ? provider2.getStableId() : null;
        if (StringsKt.startsWith$default(string5, "content://", false, 2, (Object) null)) {
            Uri uri2 = Uri.parse(string5);
            Intrinsics.checkNotNullExpressionValue(uri2, "parse(...)");
            File fileCopyUriToInternalStorage2 = MainActivityChannelFetchKt.copyUriToInternalStorage(mainActivity5, uri2, StringsKt.replace$default(string4, " ", "_", false, 4, (Object) null) + "_" + System.currentTimeMillis() + ".m3u8");
            if (fileCopyUriToInternalStorage2 != null) {
                str2 = string4;
                String absolutePath = fileCopyUriToInternalStorage2.getAbsolutePath();
                Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                if (stableId == null) {
                    stableId = UUID.randomUUID().toString();
                    Intrinsics.checkNotNullExpressionValue(stableId, "toString(...)");
                }
                m3u8Provider = new M3u8Provider(str2, absolutePath, true, str11, str12, str13, stableId, str14, str18);
            } else {
                str2 = string4;
                m3u8Provider2 = null;
            }
            if (m3u8Provider2 != null) {
                m3u8 = new Provider.M3u8(m3u8Provider2, addChannelListFragment.getTargetSource());
                if (addChannelListFragment.editIndex != -1) {
                    mainActivity5.getProviders().set(addChannelListFragment.editIndex, m3u8);
                    Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_updated_format, str2), 0).show();
                } else {
                    mainActivity5.getProviders().add(m3u8);
                    Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_added_format, str2), 0).show();
                }
                MainActivityProviderRepoKt.saveProviders(mainActivity5);
                addChannelListFragment.getParentFragmentManager().popBackStack();
                return;
            }
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_error_occurred), 0).show();
        }
        str2 = string4;
        if (stableId == null) {
            stableId = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(stableId, "toString(...)");
        }
        m3u8Provider = new M3u8Provider(str2, string5, false, str11, str12, str13, stableId, str14, str18);
        m3u8Provider2 = m3u8Provider;
        if (m3u8Provider2 != null) {
            m3u8 = new Provider.M3u8(m3u8Provider2, addChannelListFragment.getTargetSource());
            if (addChannelListFragment.editIndex != -1) {
                mainActivity5.getProviders().set(addChannelListFragment.editIndex, m3u8);
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_updated_format, str2), 0).show();
            } else {
                mainActivity5.getProviders().add(m3u8);
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_added_format, str2), 0).show();
            }
            MainActivityProviderRepoKt.saveProviders(mainActivity5);
            addChannelListFragment.getParentFragmentManager().popBackStack();
            return;
        }
        Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_error_occurred), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupStandardButtons$lambda$4$saveAsNormalJson(String str, String str2, String str3, String str4, String str5, MainActivity mainActivity, AddChannelListFragment addChannelListFragment, String str6, String str7) {
        String string;
        Intrinsics.checkNotNull(str2);
        Provider provider = (Provider) CollectionsKt.getOrNull(mainActivity.getProviders(), addChannelListFragment.editIndex);
        if (provider == null || (string = provider.getStableId()) == null) {
            string = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        }
        Provider.Service service = new Provider.Service(new ServiceProvider(str, str2, str3, str4, str5, string, str6, str7), addChannelListFragment.getTargetSource());
        if (addChannelListFragment.editIndex != -1) {
            mainActivity.getProviders().set(addChannelListFragment.editIndex, service);
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_updated_format, str), 0).show();
        } else {
            mainActivity.getProviders().add(service);
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_added_format, str), 0).show();
        }
        MainActivityProviderRepoKt.saveProviders(mainActivity);
        addChannelListFragment.getParentFragmentManager().popBackStack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupStandardButtons$lambda$5(AddChannelListFragment addChannelListFragment, View view) {
        String str;
        String string;
        Editable text;
        String string2;
        String string3;
        String string4 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etXtreamName.getText())).toString();
        String string5 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etXtreamServer.getText())).toString();
        String string6 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etXtreamUsername.getText())).toString();
        String string7 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etXtreamPassword.getText())).toString();
        if (string4.length() > 0 && string5.length() > 0 && string6.length() > 0 && string7.length() > 0) {
            FragmentActivity activity = addChannelListFragment.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity == null) {
                return;
            }
            if (!StringsKt.startsWith$default(string5, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                string5 = "http://" + string5;
            }
            String str2 = string5;
            String string8 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etPosterUrl.getText())).toString();
            if (string8.length() == 0) {
                string8 = null;
            }
            String str3 = string8;
            TextInputEditText textInputEditText = addChannelListFragment.getBinding().etEpgSource;
            if (textInputEditText == null || (text = textInputEditText.getText()) == null || (string2 = text.toString()) == null || (string3 = StringsKt.trim((CharSequence) string2).toString()) == null) {
                str = null;
            } else {
                String str4 = string3;
                if (str4.length() == 0) {
                    str4 = null;
                }
                str = str4;
            }
            String strValueOf = String.valueOf(addChannelListFragment.getBinding().etUserAgent.getText());
            if (strValueOf.length() == 0) {
                strValueOf = null;
            }
            String str5 = strValueOf;
            String strValueOf2 = String.valueOf(addChannelListFragment.getBinding().etReferer.getText());
            if (strValueOf2.length() == 0) {
                strValueOf2 = null;
            }
            String str6 = strValueOf2;
            String strValueOf3 = String.valueOf(addChannelListFragment.getBinding().etOrigin.getText());
            String str7 = strValueOf3.length() != 0 ? strValueOf3 : null;
            Provider provider = (Provider) CollectionsKt.getOrNull(mainActivity.getProviders(), addChannelListFragment.editIndex);
            if (provider == null || (string = provider.getStableId()) == null) {
                string = UUID.randomUUID().toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            }
            Provider.Xtream xtream = new Provider.Xtream(new XtreamProvider(string4, str2, string6, string7, str5, str6, str7, string, str3, str), addChannelListFragment.getTargetSource());
            if (addChannelListFragment.editIndex != -1) {
                mainActivity.getProviders().set(addChannelListFragment.editIndex, xtream);
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_updated_format, string4), 0).show();
            } else {
                mainActivity.getProviders().add(xtream);
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_added_format, string4), 0).show();
            }
            MainActivityProviderRepoKt.saveProviders(mainActivity);
            addChannelListFragment.getParentFragmentManager().popBackStack();
            return;
        }
        Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_missing_information), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupStandardButtons$lambda$6(AddChannelListFragment addChannelListFragment, View view) {
        String string;
        Editable text;
        String string2;
        String string3;
        String string4 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etMacName.getText())).toString();
        String string5 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etMacPortalUrl.getText())).toString();
        String string6 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etMacAddress.getText())).toString();
        String string7 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etMacUsername.getText())).toString();
        String str = null;
        if (string7.length() == 0) {
            string7 = null;
        }
        String str2 = string7;
        String string8 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etMacPassword.getText())).toString();
        if (string8.length() == 0) {
            string8 = null;
        }
        String str3 = string8;
        String string9 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etUserAgent.getText())).toString();
        if (string9.length() == 0) {
            string9 = null;
        }
        String str4 = string9;
        String string10 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etReferer.getText())).toString();
        if (string10.length() == 0) {
            string10 = null;
        }
        String str5 = string10;
        String string11 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etOrigin.getText())).toString();
        if (string11.length() == 0) {
            string11 = null;
        }
        String str6 = string11;
        if (string4.length() > 0 && string5.length() > 0 && string6.length() > 0) {
            FragmentActivity activity = addChannelListFragment.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity == null) {
                return;
            }
            if (!StringsKt.startsWith$default(string5, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                string5 = "http://" + string5;
            }
            String upperCase = string6.toUpperCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
            String strReplace$default = StringsKt.replace$default(upperCase, "-", ":", false, 4, (Object) null);
            String string12 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etPosterUrl.getText())).toString();
            if (string12.length() == 0) {
                string12 = null;
            }
            String str7 = string12;
            TextInputEditText textInputEditText = addChannelListFragment.getBinding().etEpgSource;
            if (textInputEditText != null && (text = textInputEditText.getText()) != null && (string2 = text.toString()) != null && (string3 = StringsKt.trim((CharSequence) string2).toString()) != null) {
                String str8 = string3;
                str = str8.length() != 0 ? str8 : null;
            }
            String str9 = str;
            Provider provider = (Provider) CollectionsKt.getOrNull(mainActivity.getProviders(), addChannelListFragment.editIndex);
            if (provider == null || (string = provider.getStableId()) == null) {
                string = UUID.randomUUID().toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            }
            Provider.Mac mac = new Provider.Mac(new MacProvider(string4, string5, strReplace$default, str2, str3, str4, str5, str6, string, str7, str9), addChannelListFragment.getTargetSource());
            if (addChannelListFragment.editIndex != -1) {
                mainActivity.getProviders().set(addChannelListFragment.editIndex, mac);
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_updated_format, string4), 0).show();
            } else {
                mainActivity.getProviders().add(mac);
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_added_format, string4), 0).show();
            }
            MainActivityProviderRepoKt.saveProviders(mainActivity);
            addChannelListFragment.getParentFragmentManager().popBackStack();
            return;
        }
        Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_required_name_portal_mac), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupStandardButtons$lambda$7(AddChannelListFragment addChannelListFragment, View view) {
        String str;
        String string;
        Editable text;
        String string2;
        String string3;
        String string4 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etMediaHubName.getText())).toString();
        String string5 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etMediaHubUrl.getText())).toString();
        if (string4.length() > 0 && string5.length() > 0) {
            FragmentActivity activity = addChannelListFragment.getActivity();
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity == null) {
                return;
            }
            String strNormalizeEndpointUrl = MediaHubClient.INSTANCE.normalizeEndpointUrl(string5);
            String string6 = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etPosterUrl.getText())).toString();
            if (string6.length() == 0) {
                string6 = null;
            }
            String str2 = string6;
            TextInputEditText textInputEditText = addChannelListFragment.getBinding().etEpgSource;
            if (textInputEditText == null || (text = textInputEditText.getText()) == null || (string2 = text.toString()) == null || (string3 = StringsKt.trim((CharSequence) string2).toString()) == null) {
                str = null;
            } else {
                String str3 = string3;
                if (str3.length() == 0) {
                    str3 = null;
                }
                str = str3;
            }
            String strValueOf = String.valueOf(addChannelListFragment.getBinding().etUserAgent.getText());
            if (strValueOf.length() == 0) {
                strValueOf = null;
            }
            String str4 = strValueOf;
            String strValueOf2 = String.valueOf(addChannelListFragment.getBinding().etReferer.getText());
            if (strValueOf2.length() == 0) {
                strValueOf2 = null;
            }
            String str5 = strValueOf2;
            String strValueOf3 = String.valueOf(addChannelListFragment.getBinding().etOrigin.getText());
            String str6 = strValueOf3.length() != 0 ? strValueOf3 : null;
            Provider provider = (Provider) CollectionsKt.getOrNull(mainActivity.getProviders(), addChannelListFragment.editIndex);
            if (provider == null || (string = provider.getStableId()) == null) {
                string = UUID.randomUUID().toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            }
            Provider.MediaHub mediaHub = new Provider.MediaHub(new MediaHubProvider(string4, strNormalizeEndpointUrl, "iptv", str4, str5, str6, string, str2, str), addChannelListFragment.getTargetSource());
            if (addChannelListFragment.editIndex != -1) {
                mainActivity.getProviders().set(addChannelListFragment.editIndex, mediaHub);
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_updated_format, string4), 0).show();
            } else {
                mainActivity.getProviders().add(mediaHub);
                Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_added_format, string4), 0).show();
            }
            MainActivityProviderRepoKt.saveProviders(mainActivity);
            addChannelListFragment.getParentFragmentManager().popBackStack();
            return;
        }
        Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_missing_information), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupStandardButtons$lambda$8(AddChannelListFragment addChannelListFragment, View view) {
        String string = StringsKt.trim((CharSequence) String.valueOf(addChannelListFragment.getBinding().etBulkUser.getText())).toString();
        if (string.length() > 0) {
            addChannelListFragment.fetchAndShowSelectionDialog(string);
        } else {
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_enter_valid_github_username), 0).show();
        }
    }

    private final String normalizeDirectMediaUrl(String rawUrl) {
        String lowerCase = rawUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (StringsKt.contains$default((CharSequence) rawUrl, (CharSequence) "://", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "content:", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "file:", false, 2, (Object) null) || StringsKt.startsWith$default(rawUrl, "/", false, 2, (Object) null)) {
            return rawUrl;
        }
        return "http://" + rawUrl;
    }

    private final void fetchAndShowSelectionDialog(String username) {
        String str;
        if (isRadioMode()) {
            str = "https://raw.githubusercontent.com/" + username + "/gunestv/refs/heads/main/radio2.json";
        } else {
            str = "https://raw.githubusercontent.com/" + username + "/gunestv/refs/heads/main/live2.json";
        }
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getIO(), null, new AnonymousClass1(str, username, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.AddChannelListFragment$fetchAndShowSelectionDialog$1, reason: invalid class name */
    /* JADX INFO: compiled from: AddChannelListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AddChannelListFragment$fetchAndShowSelectionDialog$1", f = "AddChannelListFragment.kt", i = {1, 1, 2, 2, 2, 2, 3, 4}, l = {AnalyticsListener.EVENT_AUDIO_TRACK_RELEASED, 1035, 1046, 1050, 1055}, m = "invokeSuspend", n = {"jsonBody", "fallbackUrl", "jsonBody", "gson", "type", "githubLists", "jsonBody", "e"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$0", "L$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $listUrl;
        final /* synthetic */ String $username;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, String str2, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$listUrl = str;
            this.$username = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return AddChannelListFragment.this.new AnonymousClass1(this.$listUrl, this.$username, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:36:0x00d5 A[Catch: Exception -> 0x005a, TryCatch #0 {Exception -> 0x005a, blocks: (B:13:0x0033, B:17:0x004d, B:33:0x00c9, B:34:0x00cc, B:36:0x00d5, B:37:0x00f6, B:39:0x00fc, B:41:0x0104, B:42:0x0107, B:43:0x0163, B:46:0x019a, B:18:0x0054, B:26:0x007c, B:28:0x0087, B:30:0x008f, B:23:0x0060), top: B:54:0x0012 }] */
        /* JADX WARN: Code duplicated, block: B:39:0x00fc A[Catch: Exception -> 0x005a, TryCatch #0 {Exception -> 0x005a, blocks: (B:13:0x0033, B:17:0x004d, B:33:0x00c9, B:34:0x00cc, B:36:0x00d5, B:37:0x00f6, B:39:0x00fc, B:41:0x0104, B:42:0x0107, B:43:0x0163, B:46:0x019a, B:18:0x0054, B:26:0x007c, B:28:0x0087, B:30:0x008f, B:23:0x0060), top: B:54:0x0012 }] */
        /* JADX WARN: Code duplicated, block: B:41:0x0104 A[Catch: Exception -> 0x005a, TryCatch #0 {Exception -> 0x005a, blocks: (B:13:0x0033, B:17:0x004d, B:33:0x00c9, B:34:0x00cc, B:36:0x00d5, B:37:0x00f6, B:39:0x00fc, B:41:0x0104, B:42:0x0107, B:43:0x0163, B:46:0x019a, B:18:0x0054, B:26:0x007c, B:28:0x0087, B:30:0x008f, B:23:0x0060), top: B:54:0x0012 }] */
        /* JADX WARN: Code duplicated, block: B:45:0x0199  */
        /* JADX WARN: Code duplicated, block: B:46:0x019a A[Catch: Exception -> 0x005a, TRY_LEAVE, TryCatch #0 {Exception -> 0x005a, blocks: (B:13:0x0033, B:17:0x004d, B:33:0x00c9, B:34:0x00cc, B:36:0x00d5, B:37:0x00f6, B:39:0x00fc, B:41:0x0104, B:42:0x0107, B:43:0x0163, B:46:0x019a, B:18:0x0054, B:26:0x007c, B:28:0x0087, B:30:0x008f, B:23:0x0060), top: B:54:0x0012 }] */
        /* JADX WARN: Code duplicated, block: B:57:0x0107 A[SYNTHETIC] */
        /* JADX WARN: Code restructure failed: missing block: B:47:0x01bb, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.AddChannelListFragment.AnonymousClass1.AnonymousClass3(r18.this$0, null), r18) == r2) goto L51;
         */
        /* JADX WARN: Code restructure failed: missing block: B:50:0x01e4, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.AddChannelListFragment.AnonymousClass1.AnonymousClass4(r18.this$0, r0, null), r18) == r2) goto L51;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r19) {
            /*
                Method dump skipped, instruction units count: 490
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.AddChannelListFragment.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.AddChannelListFragment$fetchAndShowSelectionDialog$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: AddChannelListFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.AddChannelListFragment$fetchAndShowSelectionDialog$1$2", f = "AddChannelListFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ List<GithubListInfo> $githubLists;
            int label;
            final /* synthetic */ AddChannelListFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(AddChannelListFragment addChannelListFragment, List<GithubListInfo> list, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = addChannelListFragment;
                this.$githubLists = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$githubLists, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.showCustomSelectionDialog(this.$githubLists);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.AddChannelListFragment$fetchAndShowSelectionDialog$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: AddChannelListFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.AddChannelListFragment$fetchAndShowSelectionDialog$1$3", f = "AddChannelListFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ AddChannelListFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(AddChannelListFragment addChannelListFragment, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = addChannelListFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, continuation);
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
                Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_github_empty_response), 1).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.AddChannelListFragment$fetchAndShowSelectionDialog$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: AddChannelListFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.AddChannelListFragment$fetchAndShowSelectionDialog$1$4", f = "AddChannelListFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Integer>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ AddChannelListFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(AddChannelListFragment addChannelListFragment, Exception exc, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.this$0 = addChannelListFragment;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.this$0, this.$e, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Integer> continuation) {
                return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Context context = this.this$0.getContext();
                AddChannelListFragment addChannelListFragment = this.this$0;
                int i = R.string.toast_generic_error_with_message;
                String message = this.$e.getMessage();
                if (message == null) {
                    message = this.this$0.getString(R.string.common_unknown);
                    Intrinsics.checkNotNullExpressionValue(message, "getString(...)");
                }
                Toast.makeText(context, addChannelListFragment.getString(i, message), 1).show();
                return Boxing.boxInt(Log.e("AddChannelList", "Hata", this.$e));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showCustomSelectionDialog(final List<GithubListInfo> githubLists) {
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null) {
            return;
        }
        View viewInflate = LayoutInflater.from(requireContext()).inflate(R.layout.dialog_github_selection, (ViewGroup) null);
        RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(R.id.rvGithubLists);
        Button button = (Button) viewInflate.findViewById(R.id.btnCancel);
        Button button2 = (Button) viewInflate.findViewById(R.id.btnAddSelected);
        final GithubListAdapter githubListAdapter = new GithubListAdapter(githubLists, mainActivity.getProviders(), new Function2() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda29
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return AddChannelListFragment.showCustomSelectionDialog$lambda$0(((Integer) obj).intValue(), ((Boolean) obj2).booleanValue());
            }
        });
        recyclerView.setLayoutManager(new LinearLayoutManager(requireContext()));
        recyclerView.setAdapter(githubListAdapter);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(requireContext()).setView(viewInflate).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        Window window = alertDialogCreate.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelListFragment.showCustomSelectionDialog$lambda$2(this.f$0, githubLists, githubListAdapter, alertDialogCreate, view);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCustomSelectionDialog$lambda$0(int i, boolean z) {
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showCustomSelectionDialog$lambda$2(AddChannelListFragment addChannelListFragment, List list, GithubListAdapter githubListAdapter, AlertDialog alertDialog, View view) {
        addChannelListFragment.processSelectedLists(list, githubListAdapter.getCheckedState());
        alertDialog.dismiss();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:114:0x0341  */
    /* JADX WARN: Code duplicated, block: B:116:0x0365  */
    /* JADX WARN: Code duplicated, block: B:117:0x0373  */
    /* JADX WARN: Code duplicated, block: B:120:0x037b  */
    /* JADX WARN: Failed to find 'out' block for switch in B:124:0x03ac. Please report as an issue. */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private final void processSelectedLists(List<GithubListInfo> githubLists, boolean[] checkedItems) {
        MainActivity mainActivity;
        int i;
        int i2;
        int i3;
        int i4;
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String poster;
        boolean zAreEqual;
        boolean[] zArr = checkedItems;
        FragmentActivity activity = getActivity();
        MainActivity mainActivity2 = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity2 == null) {
            return;
        }
        int length = zArr.length;
        int i5 = 0;
        int i6 = 0;
        int i7 = 0;
        while (i5 < length) {
            if (zArr[i5]) {
                GithubListInfo githubListInfo = githubLists.get(i5);
                String lowerCase = githubListInfo.getKaynak().toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                Log.d("HEADER_DEBUG", "processSelectedLists listInfo[" + i5 + "]: name=" + githubListInfo.getName() + " ua=" + githubListInfo.getUserAgent() + " ref=" + githubListInfo.getReferer() + " org=" + githubListInfo.getOrigin());
                Iterator<Provider> it = mainActivity2.getProviders().iterator();
                int i8 = 0;
                while (true) {
                    mainActivity = mainActivity2;
                    i = length;
                    if (it.hasNext()) {
                        Provider next = it.next();
                        Iterator<Provider> it2 = it;
                        int i9 = i8;
                        if (Intrinsics.areEqual(next.getName(), githubListInfo.getName())) {
                            if (next instanceof Provider.M3u8) {
                                zAreEqual = Intrinsics.areEqual(lowerCase, "m3u8");
                            } else if (next instanceof Provider.Service) {
                                zAreEqual = Intrinsics.areEqual(lowerCase, "json");
                            } else if (next instanceof Provider.Xtream) {
                                zAreEqual = Intrinsics.areEqual(lowerCase, "xtream");
                            } else if (next instanceof Provider.Mac) {
                                zAreEqual = Intrinsics.areEqual(lowerCase, "mac");
                            } else {
                                zAreEqual = (next instanceof Provider.MediaHub) && (Intrinsics.areEqual(lowerCase, "mediahub") || Intrinsics.areEqual(lowerCase, "mhub"));
                            }
                            if (zAreEqual) {
                                i4 = i9;
                            }
                        }
                        i8 = i9 + 1;
                        mainActivity2 = mainActivity;
                        length = i;
                        it = it2;
                    } else {
                        i4 = -1;
                    }
                }
                i2 = i5;
                i3 = i6;
                if (i4 != -1) {
                    Provider provider = (Provider) CollectionsKt.getOrNull(mainActivity.getProviders(), i4);
                    String stableId = provider != null ? provider.getStableId() : null;
                    switch (lowerCase.hashCode()) {
                        case -900765039:
                            if (lowerCase.equals("mediahub")) {
                                List<Provider> providers = mainActivity.getProviders();
                                String name = githubListInfo.getName();
                                String strNormalizeEndpointUrl = MediaHubClient.INSTANCE.normalizeEndpointUrl(githubListInfo.getUrl());
                                String userAgent = githubListInfo.getUserAgent();
                                String referer = githubListInfo.getReferer();
                                String origin = githubListInfo.getOrigin();
                                if (stableId == null) {
                                    String string = UUID.randomUUID().toString();
                                    Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                                    str5 = string;
                                } else {
                                    str5 = stableId;
                                }
                                poster = githubListInfo.getPoster();
                                if (poster == null) {
                                    poster = mainActivity.getProviders().get(i4).getPosterUrl();
                                }
                                providers.set(i4, new Provider.MediaHub(new MediaHubProvider(name, strNormalizeEndpointUrl, "iptv", userAgent, referer, origin, str5, poster, null, 256, null), getTargetSource()));
                            }
                            break;
                        case -748844389:
                            if (lowerCase.equals("xtream") && githubListInfo.getUsername() != null && githubListInfo.getPassword() != null) {
                                String url = StringsKt.startsWith$default(githubListInfo.getUrl(), ProxyConfig.MATCH_HTTP, false, 2, (Object) null) ? githubListInfo.getUrl() : "http://" + githubListInfo.getUrl();
                                List<Provider> providers2 = mainActivity.getProviders();
                                String name2 = githubListInfo.getName();
                                String username = githubListInfo.getUsername();
                                String password = githubListInfo.getPassword();
                                String userAgent2 = githubListInfo.getUserAgent();
                                String referer2 = githubListInfo.getReferer();
                                String origin2 = githubListInfo.getOrigin();
                                if (stableId == null) {
                                    String string2 = UUID.randomUUID().toString();
                                    Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
                                    str = string2;
                                } else {
                                    str = stableId;
                                }
                                String poster2 = githubListInfo.getPoster();
                                if (poster2 == null) {
                                    poster2 = mainActivity.getProviders().get(i4).getPosterUrl();
                                }
                                providers2.set(i4, new Provider.Xtream(new XtreamProvider(name2, url, username, password, userAgent2, referer2, origin2, str, poster2, null, 512, null), getTargetSource()));
                            }
                            break;
                        case 107855:
                            if (lowerCase.equals("mac") && githubListInfo.getMac() != null) {
                                String url2 = StringsKt.startsWith$default(githubListInfo.getUrl(), ProxyConfig.MATCH_HTTP, false, 2, (Object) null) ? githubListInfo.getUrl() : "http://" + githubListInfo.getUrl();
                                List<Provider> providers3 = mainActivity.getProviders();
                                String name3 = githubListInfo.getName();
                                String upperCase = githubListInfo.getMac().toUpperCase(Locale.ROOT);
                                Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                                String strReplace$default = StringsKt.replace$default(upperCase, "-", ":", false, 4, (Object) null);
                                String username2 = githubListInfo.getUsername();
                                String password2 = githubListInfo.getPassword();
                                String userAgent3 = githubListInfo.getUserAgent();
                                String referer3 = githubListInfo.getReferer();
                                String origin3 = githubListInfo.getOrigin();
                                if (stableId == null) {
                                    String string3 = UUID.randomUUID().toString();
                                    Intrinsics.checkNotNullExpressionValue(string3, "toString(...)");
                                    str2 = string3;
                                } else {
                                    str2 = stableId;
                                }
                                String poster3 = githubListInfo.getPoster();
                                if (poster3 == null) {
                                    poster3 = mainActivity.getProviders().get(i4).getPosterUrl();
                                }
                                providers3.set(i4, new Provider.Mac(new MacProvider(name3, url2, strReplace$default, username2, password2, userAgent3, referer3, origin3, str2, poster3, null, 1024, null), getTargetSource()));
                            }
                            break;
                        case 3271912:
                            if (lowerCase.equals("json")) {
                                List<Provider> providers4 = mainActivity.getProviders();
                                String name4 = githubListInfo.getName();
                                String url3 = githubListInfo.getUrl();
                                String userAgent4 = githubListInfo.getUserAgent();
                                String referer4 = githubListInfo.getReferer();
                                String origin4 = githubListInfo.getOrigin();
                                if (stableId == null) {
                                    String string4 = UUID.randomUUID().toString();
                                    Intrinsics.checkNotNullExpressionValue(string4, "toString(...)");
                                    str3 = string4;
                                } else {
                                    str3 = stableId;
                                }
                                String poster4 = githubListInfo.getPoster();
                                if (poster4 == null) {
                                    poster4 = mainActivity.getProviders().get(i4).getPosterUrl();
                                }
                                providers4.set(i4, new Provider.Service(new ServiceProvider(name4, url3, userAgent4, referer4, origin4, str3, poster4, null, 128, null), getTargetSource()));
                            }
                            break;
                        case 3299913:
                            if (lowerCase.equals("m3u8")) {
                                List<Provider> providers5 = mainActivity.getProviders();
                                String name5 = githubListInfo.getName();
                                String url4 = githubListInfo.getUrl();
                                String userAgent5 = githubListInfo.getUserAgent();
                                String referer5 = githubListInfo.getReferer();
                                String origin5 = githubListInfo.getOrigin();
                                if (stableId == null) {
                                    String string5 = UUID.randomUUID().toString();
                                    Intrinsics.checkNotNullExpressionValue(string5, "toString(...)");
                                    str4 = string5;
                                } else {
                                    str4 = stableId;
                                }
                                String poster5 = githubListInfo.getPoster();
                                if (poster5 == null) {
                                    poster5 = mainActivity.getProviders().get(i4).getPosterUrl();
                                }
                                providers5.set(i4, new Provider.M3u8(new M3u8Provider(name5, url4, false, userAgent5, referer5, origin5, str4, poster5, null, 256, null), getTargetSource()));
                            }
                            break;
                        case 3350888:
                            if (lowerCase.equals("mhub")) {
                                List<Provider> providers6 = mainActivity.getProviders();
                                String name6 = githubListInfo.getName();
                                String strNormalizeEndpointUrl2 = MediaHubClient.INSTANCE.normalizeEndpointUrl(githubListInfo.getUrl());
                                String userAgent6 = githubListInfo.getUserAgent();
                                String referer6 = githubListInfo.getReferer();
                                String origin6 = githubListInfo.getOrigin();
                                if (stableId == null) {
                                    String string6 = UUID.randomUUID().toString();
                                    Intrinsics.checkNotNullExpressionValue(string6, "toString(...)");
                                    str5 = string6;
                                } else {
                                    str5 = stableId;
                                }
                                poster = githubListInfo.getPoster();
                                if (poster == null) {
                                    poster = mainActivity.getProviders().get(i4).getPosterUrl();
                                }
                                providers6.set(i4, new Provider.MediaHub(new MediaHubProvider(name6, strNormalizeEndpointUrl2, "iptv", userAgent6, referer6, origin6, str5, poster, null, 256, null), getTargetSource()));
                            }
                            break;
                    }
                    i7++;
                    i6 = i3;
                } else {
                    switch (lowerCase.hashCode()) {
                        case -900765039:
                            if (!lowerCase.equals("mediahub")) {
                                i6 = i3;
                            } else {
                                mainActivity.getProviders().add(new Provider.MediaHub(new MediaHubProvider(githubListInfo.getName(), MediaHubClient.INSTANCE.normalizeEndpointUrl(githubListInfo.getUrl()), "iptv", githubListInfo.getUserAgent(), githubListInfo.getReferer(), githubListInfo.getOrigin(), null, githubListInfo.getPoster(), null, 320, null), getTargetSource()));
                                i6 = i3 + 1;
                            }
                            break;
                        case -748844389:
                            if (lowerCase.equals("xtream") && githubListInfo.getUsername() != null && githubListInfo.getPassword() != null) {
                                mainActivity.getProviders().add(new Provider.Xtream(new XtreamProvider(githubListInfo.getName(), StringsKt.startsWith$default(githubListInfo.getUrl(), ProxyConfig.MATCH_HTTP, false, 2, (Object) null) ? githubListInfo.getUrl() : "http://" + githubListInfo.getUrl(), githubListInfo.getUsername(), githubListInfo.getPassword(), githubListInfo.getUserAgent(), githubListInfo.getReferer(), githubListInfo.getOrigin(), null, githubListInfo.getPoster(), null, 640, null), getTargetSource()));
                                i6 = i3 + 1;
                            }
                            break;
                        case 107855:
                            if (lowerCase.equals("mac") && githubListInfo.getMac() != null) {
                                String url5 = StringsKt.startsWith$default(githubListInfo.getUrl(), ProxyConfig.MATCH_HTTP, false, 2, (Object) null) ? githubListInfo.getUrl() : "http://" + githubListInfo.getUrl();
                                List<Provider> providers7 = mainActivity.getProviders();
                                String name7 = githubListInfo.getName();
                                String upperCase2 = githubListInfo.getMac().toUpperCase(Locale.ROOT);
                                Intrinsics.checkNotNullExpressionValue(upperCase2, "toUpperCase(...)");
                                providers7.add(new Provider.Mac(new MacProvider(name7, url5, StringsKt.replace$default(upperCase2, "-", ":", false, 4, (Object) null), githubListInfo.getUsername(), githubListInfo.getPassword(), githubListInfo.getUserAgent(), githubListInfo.getReferer(), githubListInfo.getOrigin(), null, githubListInfo.getPoster(), null, 1280, null), getTargetSource()));
                                i6 = i3 + 1;
                            }
                            break;
                        case 3271912:
                            if (lowerCase.equals("json")) {
                                mainActivity.getProviders().add(new Provider.Service(new ServiceProvider(githubListInfo.getName(), githubListInfo.getUrl(), githubListInfo.getUserAgent(), githubListInfo.getReferer(), githubListInfo.getOrigin(), null, githubListInfo.getPoster(), null, 160, null), getTargetSource()));
                                i6 = i3 + 1;
                            }
                            break;
                        case 3299913:
                            if (lowerCase.equals("m3u8")) {
                                mainActivity.getProviders().add(new Provider.M3u8(new M3u8Provider(githubListInfo.getName(), githubListInfo.getUrl(), false, githubListInfo.getUserAgent(), githubListInfo.getReferer(), githubListInfo.getOrigin(), null, githubListInfo.getPoster(), null, 320, null), getTargetSource()));
                                i6 = i3 + 1;
                            }
                            break;
                        case 3350888:
                            if (lowerCase.equals("mhub")) {
                                mainActivity.getProviders().add(new Provider.MediaHub(new MediaHubProvider(githubListInfo.getName(), MediaHubClient.INSTANCE.normalizeEndpointUrl(githubListInfo.getUrl()), "iptv", githubListInfo.getUserAgent(), githubListInfo.getReferer(), githubListInfo.getOrigin(), null, githubListInfo.getPoster(), null, 320, null), getTargetSource()));
                                i6 = i3 + 1;
                            }
                            break;
                    }
                    i5 = i2 + 1;
                    zArr = checkedItems;
                    mainActivity2 = mainActivity;
                    length = i;
                }
                i5 = i2 + 1;
                zArr = checkedItems;
                mainActivity2 = mainActivity;
                length = i;
            } else {
                mainActivity = mainActivity2;
                i = length;
                i2 = i5;
                i3 = i6;
            }
            i6 = i3;
            i5 = i2 + 1;
            zArr = checkedItems;
            mainActivity2 = mainActivity;
            length = i;
        }
        MainActivity mainActivity3 = mainActivity2;
        int i10 = i6;
        if (i10 <= 0 && i7 <= 0) {
            Toast.makeText(getContext(), getString(R.string.toast_no_action_performed), 0).show();
            return;
        }
        MainActivityProviderRepoKt.saveProviders(mainActivity3);
        String string7 = getString(R.string.toast_added_and_updated_summary_format, Integer.valueOf(i10), Integer.valueOf(i7));
        Intrinsics.checkNotNullExpressionValue(string7, "getString(...)");
        Toast.makeText(getContext(), string7, 1).show();
        getParentFragmentManager().popBackStack();
    }

    private final void handleIptvnatorJson(String jsonContent, final String fallbackName, String finalUrl, final String poster, final String epg, final MainActivity mainActivity, final Function0<Unit> onContinueAsNormalJson) {
        Object next;
        Object next2;
        String serverUrl;
        String username;
        String portalUrl;
        String macAddress;
        List<IptvnatorPlaylistEntry> iptvnatorBackup = IptvnatorParserKt.parseIptvnatorBackup(jsonContent);
        if (iptvnatorBackup.isEmpty()) {
            onContinueAsNormalJson.invoke();
            return;
        }
        List<IptvnatorPlaylistEntry> list = iptvnatorBackup;
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            IptvnatorPlaylistEntry iptvnatorPlaylistEntry = (IptvnatorPlaylistEntry) next;
            if (Intrinsics.areEqual(iptvnatorPlaylistEntry.getPortalType(), "stalker") && (portalUrl = iptvnatorPlaylistEntry.getPortalUrl()) != null && !StringsKt.isBlank(portalUrl) && (macAddress = iptvnatorPlaylistEntry.getMacAddress()) != null && !StringsKt.isBlank(macAddress)) {
                break;
            }
        }
        final IptvnatorPlaylistEntry iptvnatorPlaylistEntry2 = (IptvnatorPlaylistEntry) next;
        Iterator<T> it2 = list.iterator();
        while (true) {
            if (!it2.hasNext()) {
                next2 = null;
                break;
            }
            next2 = it2.next();
            IptvnatorPlaylistEntry iptvnatorPlaylistEntry3 = (IptvnatorPlaylistEntry) next2;
            if (Intrinsics.areEqual(iptvnatorPlaylistEntry3.getPortalType(), "xtream") && (serverUrl = iptvnatorPlaylistEntry3.getServerUrl()) != null && !StringsKt.isBlank(serverUrl) && (username = iptvnatorPlaylistEntry3.getUsername()) != null && !StringsKt.isBlank(username)) {
                break;
            }
        }
        final IptvnatorPlaylistEntry iptvnatorPlaylistEntry4 = (IptvnatorPlaylistEntry) next2;
        if (iptvnatorPlaylistEntry2 != null) {
            String string = getString(R.string.add_dialog_iptvnator_stalker_message, iptvnatorPlaylistEntry2.getTitle(), iptvnatorPlaylistEntry2.getPortalUrl(), iptvnatorPlaylistEntry2.getMacAddress());
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            new AlertDialog.Builder(requireContext()).setTitle(R.string.add_dialog_iptvnator_title).setMessage(string).setPositiveButton(R.string.add_dialog_iptvnator_add_mac, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda25
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    AddChannelListFragment.handleIptvnatorJson$lambda$2(iptvnatorPlaylistEntry2, this, mainActivity, poster, epg, fallbackName, dialogInterface, i);
                }
            }).setNegativeButton(R.string.add_dialog_iptvnator_add_normal_json, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda26
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    onContinueAsNormalJson.invoke();
                }
            }).setNeutralButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
        } else if (iptvnatorPlaylistEntry4 != null) {
            String string2 = getString(R.string.add_dialog_iptvnator_xtream_message, iptvnatorPlaylistEntry4.getTitle(), iptvnatorPlaylistEntry4.getServerUrl(), iptvnatorPlaylistEntry4.getUsername());
            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            new AlertDialog.Builder(requireContext()).setTitle(R.string.add_dialog_iptvnator_title).setMessage(string2).setPositiveButton(R.string.add_dialog_iptvnator_add_xtream, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda27
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    AddChannelListFragment.handleIptvnatorJson$lambda$4(iptvnatorPlaylistEntry4, this, mainActivity, poster, epg, fallbackName, dialogInterface, i);
                }
            }).setNegativeButton(R.string.add_dialog_iptvnator_add_normal_json, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda28
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    onContinueAsNormalJson.invoke();
                }
            }).setNeutralButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
        } else {
            onContinueAsNormalJson.invoke();
            Unit unit = Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleIptvnatorJson$lambda$2(IptvnatorPlaylistEntry iptvnatorPlaylistEntry, AddChannelListFragment addChannelListFragment, MainActivity mainActivity, String str, String str2, String str3, DialogInterface dialogInterface, int i) {
        String string;
        String title = iptvnatorPlaylistEntry.getTitle();
        if (StringsKt.isBlank(title)) {
            title = str3;
        }
        String str4 = title;
        String portalUrl = iptvnatorPlaylistEntry.getPortalUrl();
        Intrinsics.checkNotNull(portalUrl);
        String macAddress = iptvnatorPlaylistEntry.getMacAddress();
        Intrinsics.checkNotNull(macAddress);
        String strValueOf = String.valueOf(addChannelListFragment.getBinding().etUserAgent.getText());
        if (strValueOf.length() == 0) {
            strValueOf = null;
        }
        String str5 = strValueOf;
        String strValueOf2 = String.valueOf(addChannelListFragment.getBinding().etReferer.getText());
        if (strValueOf2.length() == 0) {
            strValueOf2 = null;
        }
        String str6 = strValueOf2;
        String strValueOf3 = String.valueOf(addChannelListFragment.getBinding().etOrigin.getText());
        String str7 = strValueOf3.length() != 0 ? strValueOf3 : null;
        Provider provider = (Provider) CollectionsKt.getOrNull(mainActivity.getProviders(), addChannelListFragment.editIndex);
        if (provider == null || (string = provider.getStableId()) == null) {
            string = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        }
        MacProvider macProvider = new MacProvider(str4, portalUrl, macAddress, null, null, str5, str6, str7, string, str, str2, 24, null);
        Provider.Mac mac = new Provider.Mac(macProvider, addChannelListFragment.getTargetSource());
        if (addChannelListFragment.editIndex != -1) {
            mainActivity.getProviders().set(addChannelListFragment.editIndex, mac);
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_updated_format, macProvider.getName()), 0).show();
        } else {
            mainActivity.getProviders().add(mac);
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_added_format, macProvider.getName()), 0).show();
        }
        MainActivityProviderRepoKt.saveProviders(mainActivity);
        addChannelListFragment.getParentFragmentManager().popBackStack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleIptvnatorJson$lambda$4(IptvnatorPlaylistEntry iptvnatorPlaylistEntry, AddChannelListFragment addChannelListFragment, MainActivity mainActivity, String str, String str2, String str3, DialogInterface dialogInterface, int i) {
        String string;
        String title = iptvnatorPlaylistEntry.getTitle();
        if (StringsKt.isBlank(title)) {
            title = str3;
        }
        String str4 = title;
        String serverUrl = iptvnatorPlaylistEntry.getServerUrl();
        Intrinsics.checkNotNull(serverUrl);
        String username = iptvnatorPlaylistEntry.getUsername();
        Intrinsics.checkNotNull(username);
        String password = iptvnatorPlaylistEntry.getPassword();
        if (password == null) {
            password = "";
        }
        String str5 = password;
        String strValueOf = String.valueOf(addChannelListFragment.getBinding().etUserAgent.getText());
        if (strValueOf.length() == 0) {
            strValueOf = null;
        }
        String str6 = strValueOf;
        String strValueOf2 = String.valueOf(addChannelListFragment.getBinding().etReferer.getText());
        if (strValueOf2.length() == 0) {
            strValueOf2 = null;
        }
        String str7 = strValueOf2;
        String strValueOf3 = String.valueOf(addChannelListFragment.getBinding().etOrigin.getText());
        String str8 = strValueOf3.length() != 0 ? strValueOf3 : null;
        Provider provider = (Provider) CollectionsKt.getOrNull(mainActivity.getProviders(), addChannelListFragment.editIndex);
        if (provider == null || (string = provider.getStableId()) == null) {
            string = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        }
        XtreamProvider xtreamProvider = new XtreamProvider(str4, serverUrl, username, str5, str6, str7, str8, string, str, str2);
        Provider.Xtream xtream = new Provider.Xtream(xtreamProvider, addChannelListFragment.getTargetSource());
        if (addChannelListFragment.editIndex != -1) {
            mainActivity.getProviders().set(addChannelListFragment.editIndex, xtream);
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_updated_format, xtreamProvider.getName()), 0).show();
        } else {
            mainActivity.getProviders().add(xtream);
            Toast.makeText(addChannelListFragment.getContext(), addChannelListFragment.getString(R.string.toast_item_added_format, xtreamProvider.getName()), 0).show();
        }
        MainActivityProviderRepoKt.saveProviders(mainActivity);
        addChannelListFragment.getParentFragmentManager().popBackStack();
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
        ViewCompat.setOnApplyWindowInsetsListener(root, new OnApplyWindowInsetsListener() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda40
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                return AddChannelListFragment.setupKeyboardAndScrollHandling$lambda$0(paddingBottom, this, view, windowInsetsCompat);
            }
        });
        setupAllEditTextsFocusScroll(root);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WindowInsetsCompat setupKeyboardAndScrollHandling$lambda$0(int i, final AddChannelListFragment addChannelListFragment, View view, WindowInsetsCompat insets) {
        FragmentActivity activity;
        final View currentFocus;
        Intrinsics.checkNotNullParameter(view, "view");
        Intrinsics.checkNotNullParameter(insets, "insets");
        Insets insets2 = insets.getInsets(WindowInsetsCompat.Type.ime());
        Intrinsics.checkNotNullExpressionValue(insets2, "getInsets(...)");
        Insets insets3 = insets.getInsets(WindowInsetsCompat.Type.navigationBars());
        Intrinsics.checkNotNullExpressionValue(insets3, "getInsets(...)");
        view.setPadding(view.getPaddingLeft(), view.getPaddingTop(), view.getPaddingRight(), i + (insets2.bottom > 0 ? insets2.bottom : insets3.bottom));
        if (insets2.bottom > 0 && (activity = addChannelListFragment.getActivity()) != null && (currentFocus = activity.getCurrentFocus()) != null) {
            view.postDelayed(new Runnable() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda39
                @Override // java.lang.Runnable
                public final void run() {
                    AddChannelListFragment.setupKeyboardAndScrollHandling$lambda$0$0$0(this.f$0, currentFocus);
                }
            }, 120L);
        }
        return insets;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupKeyboardAndScrollHandling$lambda$0$0$0(AddChannelListFragment addChannelListFragment, View view) {
        if (addChannelListFragment._binding == null || !addChannelListFragment.isAdded()) {
            return;
        }
        addChannelListFragment.scrollToFocusedView(view);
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
                ViewExtensionsKt.setupTvInputFocus((EditText) childAt, new Function1() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda5
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return AddChannelListFragment.setupAllEditTextsFocusScroll$lambda$0(this.f$0, (View) obj);
                    }
                });
            } else if (childAt instanceof ViewGroup) {
                setupAllEditTextsFocusScroll((ViewGroup) childAt);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupAllEditTextsFocusScroll$lambda$0(final AddChannelListFragment addChannelListFragment, final View v) {
        Intrinsics.checkNotNullParameter(v, "v");
        addChannelListFragment.getBinding().getRoot().postDelayed(new Runnable() { // from class: com.gunes.tv.AddChannelListFragment$$ExternalSyntheticLambda23
            @Override // java.lang.Runnable
            public final void run() {
                AddChannelListFragment.setupAllEditTextsFocusScroll$lambda$0$0(this.f$0, v);
            }
        }, 180L);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupAllEditTextsFocusScroll$lambda$0$0(AddChannelListFragment addChannelListFragment, View view) {
        if (addChannelListFragment._binding == null || !addChannelListFragment.isAdded()) {
            return;
        }
        addChannelListFragment.scrollToFocusedView(view);
    }

    /* JADX INFO: compiled from: AddChannelListFragment.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001a\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\fR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\r"}, d2 = {"Lcom/gunes/tv/AddChannelListFragment$Companion;", "", "<init>", "()V", "ARG_EDIT_INDEX", "", "ARG_RADIO_MODE", "newInstance", "Lcom/gunes/tv/AddChannelListFragment;", "editIndex", "", "isRadioMode", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ AddChannelListFragment newInstance$default(Companion companion, int i, boolean z, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = -1;
            }
            if ((i2 & 2) != 0) {
                z = false;
            }
            return companion.newInstance(i, z);
        }

        public final AddChannelListFragment newInstance(int editIndex, boolean isRadioMode) {
            AddChannelListFragment addChannelListFragment = new AddChannelListFragment();
            Bundle bundle = new Bundle();
            bundle.putInt(AddChannelListFragment.ARG_EDIT_INDEX, editIndex);
            bundle.putBoolean(AddChannelListFragment.ARG_RADIO_MODE, isRadioMode);
            addChannelListFragment.setArguments(bundle);
            return addChannelListFragment;
        }
    }
}
