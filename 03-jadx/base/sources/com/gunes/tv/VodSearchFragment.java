package com.gunes.tv;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.Property;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.exoplayer.analytics.AnalyticsListener;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.actions.SearchIntents;
import com.google.android.material.chip.Chip;
import com.google.android.material.chip.ChipGroup;
import com.google.firebase.crashlytics.internal.metadata.UserMetadata;
import com.google.firebase.messaging.Constants;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.gunes.tv.databinding.FragmentVodSearchBinding;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CancellationException;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: VodSearchFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000È\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u001d\b\u0007\u0018\u0000 ~2\u00020\u0001:\u0006yz{|}~B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u00109\u001a\u00020:2\b\u0010;\u001a\u0004\u0018\u00010<H\u0016J$\u0010=\u001a\u00020>2\u0006\u0010?\u001a\u00020@2\b\u0010A\u001a\u0004\u0018\u00010B2\b\u0010;\u001a\u0004\u0018\u00010<H\u0016J\u001a\u0010C\u001a\u00020:2\u0006\u0010D\u001a\u00020>2\b\u0010;\u001a\u0004\u0018\u00010<H\u0016J\u0010\u0010E\u001a\u00020:2\u0006\u0010F\u001a\u00020GH\u0016J\b\u0010H\u001a\u00020:H\u0002J\b\u0010I\u001a\u00020:H\u0002J\b\u0010J\u001a\u00020:H\u0016J\b\u0010K\u001a\u00020:H\u0002J\b\u0010L\u001a\u00020:H\u0002J\b\u0010M\u001a\u00020:H\u0002J\b\u0010N\u001a\u00020:H\u0002J\u0010\u0010O\u001a\u00020:2\u0006\u0010P\u001a\u00020,H\u0002J\b\u0010Q\u001a\u00020:H\u0002J\u0018\u0010R\u001a\u00020,2\u0006\u0010S\u001a\u00020\f2\u0006\u0010T\u001a\u00020UH\u0002J\b\u0010V\u001a\u00020:H\u0002J\u0010\u0010W\u001a\u00020:2\u0006\u0010X\u001a\u00020/H\u0002J\b\u0010Y\u001a\u00020:H\u0002J\b\u0010Z\u001a\u00020:H\u0002J\u0010\u0010[\u001a\u00020:2\u0006\u0010\\\u001a\u00020/H\u0002J\b\u0010]\u001a\u00020:H\u0002J\b\u0010^\u001a\u00020:H\u0002J\b\u0010_\u001a\u00020:H\u0002J\u0018\u0010`\u001a\u00020\f2\u0006\u0010a\u001a\u00020b2\u0006\u0010c\u001a\u00020\fH\u0002J\u0010\u0010d\u001a\u00020:2\u0006\u0010e\u001a\u000204H\u0002J\u0018\u0010f\u001a\u00020:2\u0006\u0010g\u001a\u00020/2\u0006\u0010h\u001a\u00020,H\u0002J\b\u0010i\u001a\u00020:H\u0002J\b\u0010j\u001a\u00020:H\u0002J\u0010\u0010k\u001a\u00020:2\u0006\u0010l\u001a\u00020,H\u0002J\b\u0010m\u001a\u00020:H\u0002J\u0018\u0010n\u001a\u00020:2\u0006\u0010g\u001a\u00020/2\u0006\u0010h\u001a\u00020,H\u0002J\u0010\u0010o\u001a\u00020:2\u0006\u0010p\u001a\u00020(H\u0002J\u0010\u0010q\u001a\u00020:2\u0006\u0010p\u001a\u00020(H\u0002J\u0018\u0010r\u001a\u00020:2\u0006\u0010e\u001a\u0002042\u0006\u0010s\u001a\u00020>H\u0002J\b\u0010t\u001a\u00020:H\u0002J\u0018\u0010u\u001a\u00020:2\u0006\u0010s\u001a\u00020>2\u0006\u0010v\u001a\u00020/H\u0002J\u0018\u0010w\u001a\u00020:2\u0006\u0010e\u001a\u0002042\u0006\u0010x\u001a\u00020>H\u0002R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001d\u0010\r\u001a\u0004\u0018\u00010\u000e8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0011\u0010\u0012\u001a\u0004\b\u000f\u0010\u0010R\u001d\u0010\u0013\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0017\u0010\u0012\u001a\u0004\b\u0015\u0010\u0016R\u001b\u0010\u0018\u001a\u00020\u00198BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001c\u0010\u0012\u001a\u0004\b\u001a\u0010\u001bR\u000e\u0010\u001d\u001a\u00020\u001eX\u0082.¢\u0006\u0002\n\u0000R\u0012\u0010\u001f\u001a\u00060 R\u00020\u0000X\u0082.¢\u0006\u0002\n\u0000R\u0012\u0010!\u001a\u00060\"j\u0002`#X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010$\u001a\u0004\u0018\u00010%X\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010&\u001a\n\u0012\u0004\u0012\u00020(\u0018\u00010'X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010*X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010-\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020/0.X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u000201X\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u00102\u001a\u0012\u0012\u0004\u0012\u00020403j\b\u0012\u0004\u0012\u000204`5X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u00106\u001a\u0010\u0012\f\u0012\n 8*\u0004\u0018\u00010/0/07X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u007f"}, d2 = {"Lcom/gunes/tv/VodSearchFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentVodSearchBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentVodSearchBinding;", "keyPreviewPopup", "Landroid/widget/PopupWindow;", "sourceId", "", "mainActivity", "Lcom/gunes/tv/MainActivity;", "getMainActivity", "()Lcom/gunes/tv/MainActivity;", "mainActivity$delegate", "Lkotlin/Lazy;", "vodDao", "Lcom/gunes/tv/VodDao;", "getVodDao", "()Lcom/gunes/tv/VodDao;", "vodDao$delegate", "historyManager", "Lcom/gunes/tv/SearchHistoryManager;", "getHistoryManager", "()Lcom/gunes/tv/SearchHistoryManager;", "historyManager$delegate", "searchAdapter", "Lcom/gunes/tv/VodGridAdapter;", "keyboardAdapter", "Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;", "currentQuery", "Ljava/lang/StringBuilder;", "Lkotlin/text/StringBuilder;", "searchJob", "Lkotlinx/coroutines/Job;", "vodSearchCache", "", "Lcom/gunes/tv/VodListSummary;", "voiceRecognizer", "Lcom/gunes/tv/VoiceSearchRecognizer;", "isVoiceListening", "", "sourceNamesMap", "", "", "keyboardMode", "Lcom/gunes/tv/VodSearchFragment$KeyboardMode;", "keyboardKeys", "Ljava/util/ArrayList;", "Lcom/gunes/tv/VodSearchFragment$KeyModel;", "Lkotlin/collections/ArrayList;", "voicePermissionLauncher", "Landroidx/activity/result/ActivityResultLauncher;", "kotlin.jvm.PlatformType", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onViewCreated", "view", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "applyInitialFocus", "focusFirstKeyboardKey", "onDestroyView", "setupUI", "loadSourceNames", "setupSearchInput", "setupToggleKeyboardButton", "applyKeyboardTypeMode", "initialSetup", "setupHardwareKeyListener", "handleHardwareKey", "keyCode", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "setupHistoryChips", "showHistoryOptionsDialog", "selectedQuery", "setupBackButton", "refreshKeyboardKeys", "addKeyboardActionKeys", "modeLabel", "switchKeyboardMode", "setupKeyboardRecyclerView", "setupResultsRecyclerView", "calculateBestSpanCount", "context", "Landroid/content/Context;", "columnWidthDp", "handleKeyClick", "key", "replaceQuery", SearchIntents.EXTRA_QUERY, "saveToHistory", "startVoiceSearch", "launchVoiceSearch", "setVoiceListening", "listening", "updateSearchDisplay", "performSearch", "handleVodLongClick", "item", "addToWatchlist", "handleKeyLongClick", "anchorView", "pulseSearchQueryView", "showKeyPreviewBubble", "charText", "showAlternateCharPicker", "anchor", "KeyModel", "KeyType", "KeyboardMode", "GridSpacingItemDecoration", "KeyboardAdapter", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodSearchFragment extends Fragment {
    private static final String TAG = "VodSearchFragment";
    private FragmentVodSearchBinding _binding;
    private boolean isVoiceListening;
    private PopupWindow keyPreviewPopup;
    private KeyboardAdapter keyboardAdapter;
    private VodGridAdapter searchAdapter;
    private Job searchJob;
    private List<VodListSummary> vodSearchCache;
    private final ActivityResultLauncher<String> voicePermissionLauncher;
    private VoiceSearchRecognizer voiceRecognizer;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private int sourceId = -1;

    /* JADX INFO: renamed from: mainActivity$delegate, reason: from kotlin metadata */
    private final Lazy mainActivity = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda16
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return VodSearchFragment.mainActivity_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: vodDao$delegate, reason: from kotlin metadata */
    private final Lazy vodDao = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda17
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return VodSearchFragment.vodDao_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: historyManager$delegate, reason: from kotlin metadata */
    private final Lazy historyManager = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda18
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return VodSearchFragment.historyManager_delegate$lambda$0(this.f$0);
        }
    });
    private StringBuilder currentQuery = new StringBuilder();
    private Map<Integer, String> sourceNamesMap = MapsKt.emptyMap();
    private KeyboardMode keyboardMode = KeyboardMode.LETTERS;
    private final ArrayList<KeyModel> keyboardKeys = new ArrayList<>();

    /* JADX INFO: compiled from: VodSearchFragment.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\n\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006j\u0002\b\u0007j\u0002\b\bj\u0002\b\tj\u0002\b\n¨\u0006\u000b"}, d2 = {"Lcom/gunes/tv/VodSearchFragment$KeyType;", "", "<init>", "(Ljava/lang/String;I)V", "CHAR", "SPACE", "BACKSPACE", "CLEAR", "MODE_SWITCH", "VOICE", "SPACER", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum KeyType {
        CHAR,
        SPACE,
        BACKSPACE,
        CLEAR,
        MODE_SWITCH,
        VOICE,
        SPACER;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<KeyType> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: VodSearchFragment.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0005\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005¨\u0006\u0006"}, d2 = {"Lcom/gunes/tv/VodSearchFragment$KeyboardMode;", "", "<init>", "(Ljava/lang/String;I)V", "LETTERS", "SYMBOLS", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum KeyboardMode {
        LETTERS,
        SYMBOLS;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<KeyboardMode> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: VodSearchFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[KeyType.values().length];
            try {
                iArr[KeyType.CHAR.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[KeyType.SPACE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[KeyType.BACKSPACE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[KeyType.CLEAR.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[KeyType.MODE_SWITCH.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[KeyType.VOICE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr[KeyType.SPACER.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public VodSearchFragment() {
        ActivityResultLauncher<String> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.RequestPermission(), new ActivityResultCallback() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda19
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                VodSearchFragment.voicePermissionLauncher$lambda$0(this.f$0, (Boolean) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResult(...)");
        this.voicePermissionLauncher = activityResultLauncherRegisterForActivityResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final FragmentVodSearchBinding getBinding() {
        FragmentVodSearchBinding fragmentVodSearchBinding = this._binding;
        Intrinsics.checkNotNull(fragmentVodSearchBinding);
        return fragmentVodSearchBinding;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MainActivity getMainActivity() {
        return (MainActivity) this.mainActivity.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MainActivity mainActivity_delegate$lambda$0(VodSearchFragment vodSearchFragment) {
        FragmentActivity activity = vodSearchFragment.getActivity();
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
    public static final VodDao vodDao_delegate$lambda$0(VodSearchFragment vodSearchFragment) {
        VodDatabase vodDatabase$app_release;
        MainActivity mainActivity = vodSearchFragment.getMainActivity();
        if (mainActivity == null || (vodDatabase$app_release = mainActivity.getVodDatabase$app_release()) == null) {
            return null;
        }
        return vodDatabase$app_release.vodDao();
    }

    private final SearchHistoryManager getHistoryManager() {
        return (SearchHistoryManager) this.historyManager.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final SearchHistoryManager historyManager_delegate$lambda$0(VodSearchFragment vodSearchFragment) {
        Context contextRequireContext = vodSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        return new SearchHistoryManager(contextRequireContext, "vod_history");
    }

    /* JADX INFO: compiled from: VodSearchFragment.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\b\u0018\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B=\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00030\t\u0012\b\b\u0002\u0010\n\u001a\u00020\u0007¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0005HÆ\u0003J\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u0007HÆ\u0003¢\u0006\u0002\u0010\u0012J\u000f\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u00030\tHÆ\u0003J\t\u0010\u001e\u001a\u00020\u0007HÆ\u0003JH\u0010\u001f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00030\t2\b\b\u0002\u0010\n\u001a\u00020\u0007HÆ\u0001¢\u0006\u0002\u0010 J\u0013\u0010!\u001a\u00020\"2\b\u0010#\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010$\u001a\u00020\u0007HÖ\u0001J\t\u0010%\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\n\n\u0002\u0010\u0013\u001a\u0004\b\u0011\u0010\u0012R\u0017\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00030\t¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\n\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0013\u0010\u0018\u001a\u0004\u0018\u00010\u00038F¢\u0006\u0006\u001a\u0004\b\u0019\u0010\u000e¨\u0006&"}, d2 = {"Lcom/gunes/tv/VodSearchFragment$KeyModel;", "", Constants.ScionAnalytics.PARAM_LABEL, "", "type", "Lcom/gunes/tv/VodSearchFragment$KeyType;", "iconRes", "", "altChars", "", "spanSize", "<init>", "(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;I)V", "getLabel", "()Ljava/lang/String;", "getType", "()Lcom/gunes/tv/VodSearchFragment$KeyType;", "getIconRes", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getAltChars", "()Ljava/util/List;", "getSpanSize", "()I", "altLabel", "getAltLabel", "component1", "component2", "component3", "component4", "component5", "copy", "(Ljava/lang/String;Lcom/gunes/tv/VodSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;I)Lcom/gunes/tv/VodSearchFragment$KeyModel;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class KeyModel {
        public static final int $stable = 8;
        private final List<String> altChars;
        private final Integer iconRes;
        private final String label;
        private final int spanSize;
        private final KeyType type;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ KeyModel copy$default(KeyModel keyModel, String str, KeyType keyType, Integer num, List list, int i, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = keyModel.label;
            }
            if ((i2 & 2) != 0) {
                keyType = keyModel.type;
            }
            if ((i2 & 4) != 0) {
                num = keyModel.iconRes;
            }
            if ((i2 & 8) != 0) {
                list = keyModel.altChars;
            }
            if ((i2 & 16) != 0) {
                i = keyModel.spanSize;
            }
            int i3 = i;
            Integer num2 = num;
            return keyModel.copy(str, keyType, num2, list, i3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getLabel() {
            return this.label;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final KeyType getType() {
            return this.type;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Integer getIconRes() {
            return this.iconRes;
        }

        public final List<String> component4() {
            return this.altChars;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final int getSpanSize() {
            return this.spanSize;
        }

        public final KeyModel copy(String label, KeyType type, Integer iconRes, List<String> altChars, int spanSize) {
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(type, "type");
            Intrinsics.checkNotNullParameter(altChars, "altChars");
            return new KeyModel(label, type, iconRes, altChars, spanSize);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof KeyModel)) {
                return false;
            }
            KeyModel keyModel = (KeyModel) other;
            return Intrinsics.areEqual(this.label, keyModel.label) && this.type == keyModel.type && Intrinsics.areEqual(this.iconRes, keyModel.iconRes) && Intrinsics.areEqual(this.altChars, keyModel.altChars) && this.spanSize == keyModel.spanSize;
        }

        public int hashCode() {
            int iHashCode = ((this.label.hashCode() * 31) + this.type.hashCode()) * 31;
            Integer num = this.iconRes;
            return ((((iHashCode + (num == null ? 0 : num.hashCode())) * 31) + this.altChars.hashCode()) * 31) + Integer.hashCode(this.spanSize);
        }

        public String toString() {
            return "KeyModel(label=" + this.label + ", type=" + this.type + ", iconRes=" + this.iconRes + ", altChars=" + this.altChars + ", spanSize=" + this.spanSize + ")";
        }

        public KeyModel(String label, KeyType type, Integer num, List<String> altChars, int i) {
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(type, "type");
            Intrinsics.checkNotNullParameter(altChars, "altChars");
            this.label = label;
            this.type = type;
            this.iconRes = num;
            this.altChars = altChars;
            this.spanSize = i;
        }

        public final String getLabel() {
            return this.label;
        }

        public final KeyType getType() {
            return this.type;
        }

        public final Integer getIconRes() {
            return this.iconRes;
        }

        public /* synthetic */ KeyModel(String str, KeyType keyType, Integer num, List list, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, keyType, (i2 & 4) != 0 ? null : num, (i2 & 8) != 0 ? CollectionsKt.emptyList() : list, (i2 & 16) != 0 ? 2 : i);
        }

        public final List<String> getAltChars() {
            return this.altChars;
        }

        public final int getSpanSize() {
            return this.spanSize;
        }

        public final String getAltLabel() {
            String str = (String) CollectionsKt.firstOrNull((List) this.altChars);
            if (str == null) {
                return null;
            }
            Locale localeForLanguageTag = Locale.forLanguageTag("tr-TR");
            Intrinsics.checkNotNullExpressionValue(localeForLanguageTag, "forLanguageTag(...)");
            String lowerCase = str.toLowerCase(localeForLanguageTag);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            return lowerCase;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void voicePermissionLauncher$lambda$0(VodSearchFragment vodSearchFragment, Boolean granted) {
        Intrinsics.checkNotNullParameter(granted, "granted");
        if (granted.booleanValue()) {
            vodSearchFragment.launchVoiceSearch();
        } else {
            Toast.makeText(vodSearchFragment.getContext(), R.string.toast_voice_search_permission_denied, 0).show();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.sourceId = arguments.getInt("source_id");
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = FragmentVodSearchBinding.inflate(inflater, container, false);
        LinearLayout root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        setupUI();
        applyInitialFocus();
    }

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onConfigurationChanged(newConfig);
        View view = getView();
        ViewGroup viewGroup = view instanceof ViewGroup ? (ViewGroup) view : null;
        if (viewGroup == null) {
            return;
        }
        viewGroup.removeAllViews();
        View viewInflate = LayoutInflater.from(getContext()).inflate(R.layout.fragment_vod_search, viewGroup, false);
        viewGroup.addView(viewInflate);
        this._binding = FragmentVodSearchBinding.bind(viewInflate);
        setupUI();
        getBinding().tvSearchQuery.setText(this.currentQuery.toString());
        if (this.currentQuery.length() > 0) {
            String string = this.currentQuery.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            performSearch(string, false);
        }
        applyInitialFocus();
    }

    private final void applyInitialFocus() {
        SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (searchKeyboardPreference.isSystemKeyboard(contextRequireContext)) {
            getBinding().tvSearchQuery.post(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    VodSearchFragment.applyInitialFocus$lambda$0(this.f$0);
                }
            });
        } else {
            focusFirstKeyboardKey();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyInitialFocus$lambda$0(VodSearchFragment vodSearchFragment) {
        if (vodSearchFragment._binding == null) {
            return;
        }
        vodSearchFragment.getBinding().tvSearchQuery.requestFocus();
        Object systemService = vodSearchFragment.requireContext().getSystemService("input_method");
        InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
        if (inputMethodManager != null) {
            inputMethodManager.showSoftInput(vodSearchFragment.getBinding().tvSearchQuery, 1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void focusFirstKeyboardKey() {
        getBinding().keyboardRecycler.post(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                VodSearchFragment.focusFirstKeyboardKey$lambda$0(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void focusFirstKeyboardKey$lambda$0(final VodSearchFragment vodSearchFragment) {
        if (vodSearchFragment._binding == null) {
            return;
        }
        RecyclerView.LayoutManager layoutManager = vodSearchFragment.getBinding().keyboardRecycler.getLayoutManager();
        View viewFindViewByPosition = layoutManager != null ? layoutManager.findViewByPosition(0) : null;
        if (viewFindViewByPosition != null && viewFindViewByPosition.isFocusable()) {
            viewFindViewByPosition.requestFocus();
        } else {
            vodSearchFragment.getBinding().keyboardRecycler.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.gunes.tv.VodSearchFragment$focusFirstKeyboardKey$1$1
                @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
                public void onGlobalLayout() {
                    this.this$0.getBinding().keyboardRecycler.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    RecyclerView.LayoutManager layoutManager2 = this.this$0.getBinding().keyboardRecycler.getLayoutManager();
                    View viewFindViewByPosition2 = layoutManager2 != null ? layoutManager2.findViewByPosition(0) : null;
                    if (viewFindViewByPosition2 == null) {
                        this.this$0.getBinding().btnBack.requestFocus();
                    } else {
                        viewFindViewByPosition2.requestFocus();
                    }
                }
            });
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        try {
            PopupWindow popupWindow = this.keyPreviewPopup;
            if (popupWindow != null) {
                popupWindow.dismiss();
            }
        } catch (Exception unused) {
        }
        this.keyPreviewPopup = null;
        VoiceSearchRecognizer voiceSearchRecognizer = this.voiceRecognizer;
        if (voiceSearchRecognizer != null) {
            voiceSearchRecognizer.destroy();
        }
        this.voiceRecognizer = null;
        Job job = this.searchJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this._binding = null;
        super.onDestroyView();
    }

    private final void setupUI() {
        setupKeyboardRecyclerView();
        setupResultsRecyclerView();
        setupBackButton();
        setupSearchInput();
        setupToggleKeyboardButton();
        setupHistoryChips();
        loadSourceNames();
        setupHardwareKeyListener();
        applyKeyboardTypeMode(true);
        getBinding().tvSearchQuery.setText(this.currentQuery.toString());
        getBinding().btnClearQuery.setVisibility(this.currentQuery.length() > 0 ? 0 : 8);
        if (this.currentQuery.length() > 0) {
            String string = this.currentQuery.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            performSearch(string, false);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodSearchFragment$loadSourceNames$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodSearchFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodSearchFragment$loadSourceNames$1", f = "VodSearchFragment.kt", i = {1, 1}, l = {206, 208}, m = "invokeSuspend", n = {"sources", "map"}, s = {"L$0", "L$1"}, v = 1)
    static final class C07331 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        Object L$1;
        int label;

        C07331(Continuation<? super C07331> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodSearchFragment.this.new C07331(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07331) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:17:0x0042  */
        /* JADX WARN: Code duplicated, block: B:21:0x006a A[LOOP:0: B:19:0x0064->B:21:0x006a, LOOP_END] */
        /* JADX WARN: Code restructure failed: missing block: B:13:0x003b, code lost:
        
            if (r8 == r0) goto L24;
         */
        /* JADX WARN: Code restructure failed: missing block: B:23:0x00b1, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodSearchFragment.C07331.C01841(r7.this$0, r4, null), r7) == r0) goto L24;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r8) {
            /*
                r7 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r7.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L27
                if (r1 == r3) goto L23
                if (r1 != r2) goto L1b
                java.lang.Object r0 = r7.L$1
                java.util.Map r0 = (java.util.Map) r0
                java.lang.Object r0 = r7.L$0
                java.util.List r0 = (java.util.List) r0
                kotlin.ResultKt.throwOnFailure(r8)
                goto Lb4
            L1b:
                java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r8.<init>(r0)
                throw r8
            L23:
                kotlin.ResultKt.throwOnFailure(r8)
                goto L3e
            L27:
                kotlin.ResultKt.throwOnFailure(r8)
                com.gunes.tv.VodSearchFragment r8 = com.gunes.tv.VodSearchFragment.this
                com.gunes.tv.VodDao r8 = com.gunes.tv.VodSearchFragment.access$getVodDao(r8)
                if (r8 == 0) goto L42
                r1 = r7
                kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                r7.label = r3
                java.lang.Object r8 = r8.getAllSourcesList(r1)
                if (r8 != r0) goto L3e
                goto Lb3
            L3e:
                java.util.List r8 = (java.util.List) r8
                if (r8 != 0) goto L46
            L42:
                java.util.List r8 = kotlin.collections.CollectionsKt.emptyList()
            L46:
                r1 = r8
                java.lang.Iterable r1 = (java.lang.Iterable) r1
                r3 = 10
                int r3 = kotlin.collections.CollectionsKt.collectionSizeOrDefault(r1, r3)
                int r3 = kotlin.collections.MapsKt.mapCapacity(r3)
                r4 = 16
                int r3 = kotlin.ranges.RangesKt.coerceAtLeast(r3, r4)
                java.util.LinkedHashMap r4 = new java.util.LinkedHashMap
                r4.<init>(r3)
                java.util.Map r4 = (java.util.Map) r4
                java.util.Iterator r1 = r1.iterator()
            L64:
                boolean r3 = r1.hasNext()
                if (r3 == 0) goto L8c
                java.lang.Object r3 = r1.next()
                com.gunes.tv.VodSource r3 = (com.gunes.tv.VodSource) r3
                int r5 = r3.getId()
                java.lang.Integer r5 = kotlin.coroutines.jvm.internal.Boxing.boxInt(r5)
                java.lang.String r3 = r3.getName()
                kotlin.Pair r3 = kotlin.TuplesKt.to(r5, r3)
                java.lang.Object r5 = r3.getFirst()
                java.lang.Object r3 = r3.getSecond()
                r4.put(r5, r3)
                goto L64
            L8c:
                kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                com.gunes.tv.VodSearchFragment$loadSourceNames$1$1 r3 = new com.gunes.tv.VodSearchFragment$loadSourceNames$1$1
                com.gunes.tv.VodSearchFragment r5 = com.gunes.tv.VodSearchFragment.this
                r6 = 0
                r3.<init>(r5, r4, r6)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r5 = r7
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                java.lang.Object r8 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r8)
                r7.L$0 = r8
                java.lang.Object r8 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r4)
                r7.L$1 = r8
                r7.label = r2
                java.lang.Object r8 = kotlinx.coroutines.BuildersKt.withContext(r1, r3, r5)
                if (r8 != r0) goto Lb4
            Lb3:
                return r0
            Lb4:
                kotlin.Unit r8 = kotlin.Unit.INSTANCE
                return r8
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodSearchFragment.C07331.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodSearchFragment$loadSourceNames$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodSearchFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodSearchFragment$loadSourceNames$1$1", f = "VodSearchFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01841 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Map<Integer, String> $map;
            int label;
            final /* synthetic */ VodSearchFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01841(VodSearchFragment vodSearchFragment, Map<Integer, String> map, Continuation<? super C01841> continuation) {
                super(2, continuation);
                this.this$0 = vodSearchFragment;
                this.$map = map;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01841(this.this$0, this.$map, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01841) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.this$0.sourceNamesMap = this.$map;
                if (this.this$0.searchAdapter != null && this.this$0.sourceId == -1) {
                    VodGridAdapter vodGridAdapter = this.this$0.searchAdapter;
                    VodGridAdapter vodGridAdapter2 = null;
                    if (vodGridAdapter == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                        vodGridAdapter = null;
                    }
                    vodGridAdapter.setSourceNameMap(this.$map);
                    VodGridAdapter vodGridAdapter3 = this.this$0.searchAdapter;
                    if (vodGridAdapter3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                    } else {
                        vodGridAdapter2 = vodGridAdapter3;
                    }
                    vodGridAdapter2.notifyDataSetChanged();
                }
                return Unit.INSTANCE;
            }
        }
    }

    private final void loadSourceNames() {
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getIO(), null, new C07331(null), 2, null);
    }

    private final void setupSearchInput() {
        EditText tvSearchQuery = getBinding().tvSearchQuery;
        Intrinsics.checkNotNullExpressionValue(tvSearchQuery, "tvSearchQuery");
        tvSearchQuery.addTextChangedListener(new TextWatcher() { // from class: com.gunes.tv.VodSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence text, int start, int count, int after) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence text, int start, int before, int count) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable s) {
                String string;
                if (s == null || (string = s.toString()) == null) {
                    string = "";
                }
                this.this$0.getBinding().btnClearQuery.setVisibility(string.length() > 0 ? 0 : 8);
                if (Intrinsics.areEqual(string, this.this$0.currentQuery.toString())) {
                    return;
                }
                StringsKt.clear(this.this$0.currentQuery);
                this.this$0.currentQuery.append(string);
                this.this$0.performSearch(string, false);
            }
        });
        getBinding().tvSearchQuery.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda22
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return VodSearchFragment.setupSearchInput$lambda$1(this.f$0, textView, i, keyEvent);
            }
        });
        getBinding().tvSearchQuery.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda33
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                VodSearchFragment.setupSearchInput$lambda$2(this.f$0, view, z);
            }
        });
        getBinding().tvSearchQuery.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda36
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return VodSearchFragment.setupSearchInput$lambda$3(this.f$0, view, i, keyEvent);
            }
        });
        getBinding().btnClearQuery.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda37
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                VodSearchFragment.setupSearchInput$lambda$4(this.f$0, view);
            }
        });
        getBinding().btnClearQuery.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda38
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                VodSearchFragment.setupSearchInput$lambda$5(this.f$0, view, z);
            }
        });
        getBinding().btnClearQuery.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda39
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return VodSearchFragment.setupSearchInput$lambda$6(this.f$0, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSearchInput$lambda$1(VodSearchFragment vodSearchFragment, TextView textView, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        if (i != 3 && i != 6 && (keyEvent == null || keyEvent.getKeyCode() != 66 || keyEvent.getAction() != 0)) {
            return false;
        }
        String string = vodSearchFragment.currentQuery.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        String string2 = StringsKt.trim((CharSequence) string).toString();
        if (string2.length() > 0) {
            vodSearchFragment.performSearch(string2, true);
        }
        Object systemService = vodSearchFragment.requireContext().getSystemService("input_method");
        VodGridAdapter vodGridAdapter = null;
        InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(vodSearchFragment.getBinding().tvSearchQuery.getWindowToken(), 0);
        }
        if (vodSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
            VodGridAdapter vodGridAdapter2 = vodSearchFragment.searchAdapter;
            if (vodGridAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
            } else {
                vodGridAdapter = vodGridAdapter2;
            }
            if (vodGridAdapter.getItemCount() > 0) {
                RecyclerView.LayoutManager layoutManager = vodSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                    vodSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                } else {
                    viewFindViewByPosition.requestFocus();
                }
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSearchInput$lambda$2(VodSearchFragment vodSearchFragment, View view, boolean z) {
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = vodSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iAccent = appColors.accent(contextRequireContext);
        if (z) {
            vodSearchFragment.getBinding().layoutSearchInput.setBackgroundTintList(ColorStateList.valueOf(iAccent));
            vodSearchFragment.getBinding().layoutSearchInput.animate().scaleX(1.02f).scaleY(1.02f).setDuration(150L).start();
            SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
            Context contextRequireContext2 = vodSearchFragment.requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext2, "requireContext(...)");
            if (searchKeyboardPreference.isSystemKeyboard(contextRequireContext2)) {
                Object systemService = vodSearchFragment.requireContext().getSystemService("input_method");
                InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
                if (inputMethodManager != null) {
                    inputMethodManager.showSoftInput(vodSearchFragment.getBinding().tvSearchQuery, 1);
                    return;
                }
                return;
            }
            return;
        }
        vodSearchFragment.getBinding().layoutSearchInput.setBackgroundTintList(null);
        vodSearchFragment.getBinding().layoutSearchInput.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSearchInput$lambda$3(VodSearchFragment vodSearchFragment, View view, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        Editable text;
        if (keyEvent.getAction() == 0) {
            if (i == 21 && vodSearchFragment.getBinding().tvSearchQuery.getSelectionStart() == 0) {
                vodSearchFragment.getBinding().btnBack.requestFocus();
                return true;
            }
            if (i == 22 && (text = vodSearchFragment.getBinding().tvSearchQuery.getText()) != null && vodSearchFragment.getBinding().tvSearchQuery.getSelectionEnd() == text.length()) {
                if (vodSearchFragment.getBinding().btnClearQuery.getVisibility() == 0) {
                    vodSearchFragment.getBinding().btnClearQuery.requestFocus();
                } else {
                    vodSearchFragment.getBinding().btnToggleKeyboard.requestFocus();
                }
                return true;
            }
            if (i == 20) {
                if (vodSearchFragment.getBinding().keyboardRecycler.getVisibility() == 0) {
                    vodSearchFragment.focusFirstKeyboardKey();
                } else if (vodSearchFragment.getBinding().layoutHistory.getVisibility() == 0 && vodSearchFragment.getBinding().chipGroupHistory.getChildCount() > 0) {
                    View childAt = vodSearchFragment.getBinding().chipGroupHistory.getChildAt(0);
                    if (childAt != null) {
                        childAt.requestFocus();
                    }
                } else if (vodSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
                    VodGridAdapter vodGridAdapter = vodSearchFragment.searchAdapter;
                    if (vodGridAdapter == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                        vodGridAdapter = null;
                    }
                    if (vodGridAdapter.getItemCount() > 0) {
                        RecyclerView.LayoutManager layoutManager = vodSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                            vodSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                        } else {
                            viewFindViewByPosition.requestFocus();
                        }
                    }
                }
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSearchInput$lambda$4(VodSearchFragment vodSearchFragment, View view) {
        StringsKt.clear(vodSearchFragment.currentQuery);
        vodSearchFragment.getBinding().tvSearchQuery.setText("");
        vodSearchFragment.getBinding().btnClearQuery.setVisibility(8);
        vodSearchFragment.performSearch("", false);
        SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext = vodSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (searchKeyboardPreference.isSystemKeyboard(contextRequireContext)) {
            vodSearchFragment.getBinding().tvSearchQuery.requestFocus();
        } else {
            vodSearchFragment.focusFirstKeyboardKey();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSearchInput$lambda$5(VodSearchFragment vodSearchFragment, View view, boolean z) {
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = vodSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iAccent = appColors.accent(contextRequireContext);
        if (z) {
            view.setBackgroundTintList(ColorStateList.valueOf(iAccent));
            view.animate().scaleX(1.1f).scaleY(1.1f).setDuration(150L).start();
        } else {
            view.setBackgroundTintList(null);
            view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSearchInput$lambda$6(VodSearchFragment vodSearchFragment, View view, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        if (keyEvent.getAction() == 0) {
            switch (i) {
                case 20:
                    if (vodSearchFragment.getBinding().keyboardRecycler.getVisibility() == 0) {
                        vodSearchFragment.focusFirstKeyboardKey();
                    } else if (vodSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
                        VodGridAdapter vodGridAdapter = vodSearchFragment.searchAdapter;
                        if (vodGridAdapter == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                            vodGridAdapter = null;
                        }
                        if (vodGridAdapter.getItemCount() > 0) {
                            RecyclerView.LayoutManager layoutManager = vodSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                            if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                                vodSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                            } else {
                                viewFindViewByPosition.requestFocus();
                            }
                        }
                    }
                    return true;
                case 21:
                    vodSearchFragment.getBinding().tvSearchQuery.requestFocus();
                    return true;
                case 22:
                    vodSearchFragment.getBinding().btnToggleKeyboard.requestFocus();
                    return true;
            }
        }
        return false;
    }

    private final void setupToggleKeyboardButton() {
        getBinding().btnToggleKeyboard.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                VodSearchFragment.setupToggleKeyboardButton$lambda$0(this.f$0, view);
            }
        });
        getBinding().btnToggleKeyboard.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda21
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                VodSearchFragment.setupToggleKeyboardButton$lambda$1(this.f$0, view, z);
            }
        });
        getBinding().btnToggleKeyboard.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda23
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return VodSearchFragment.setupToggleKeyboardButton$lambda$2(this.f$0, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupToggleKeyboardButton$lambda$0(VodSearchFragment vodSearchFragment, View view) {
        String str;
        int i;
        SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext = vodSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (!Intrinsics.areEqual(searchKeyboardPreference.getKeyboardType(contextRequireContext), "system")) {
            str = "system";
        } else {
            str = SearchKeyboardPreference.TYPE_APP;
        }
        SearchKeyboardPreference searchKeyboardPreference2 = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext2 = vodSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext2, "requireContext(...)");
        searchKeyboardPreference2.setKeyboardType(contextRequireContext2, str);
        vodSearchFragment.applyKeyboardTypeMode(false);
        if (Intrinsics.areEqual(str, "system")) {
            i = R.string.keyboard_switched_to_system;
        } else {
            i = R.string.keyboard_switched_to_app;
        }
        Toast.makeText(vodSearchFragment.getContext(), i, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupToggleKeyboardButton$lambda$1(VodSearchFragment vodSearchFragment, View view, boolean z) {
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = vodSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iAccent = appColors.accent(contextRequireContext);
        if (z) {
            view.setBackgroundTintList(ColorStateList.valueOf(iAccent));
            view.animate().scaleX(1.1f).scaleY(1.1f).setDuration(150L).start();
        } else {
            view.setBackgroundTintList(null);
            view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupToggleKeyboardButton$lambda$2(VodSearchFragment vodSearchFragment, View view, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        if (keyEvent.getAction() == 0) {
            if (i == 20) {
                if (vodSearchFragment.getBinding().keyboardRecycler.getVisibility() == 0) {
                    vodSearchFragment.focusFirstKeyboardKey();
                } else if (vodSearchFragment.getBinding().layoutHistory.getVisibility() == 0 && vodSearchFragment.getBinding().chipGroupHistory.getChildCount() > 0) {
                    View childAt = vodSearchFragment.getBinding().chipGroupHistory.getChildAt(0);
                    if (childAt != null) {
                        childAt.requestFocus();
                    }
                } else if (vodSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
                    VodGridAdapter vodGridAdapter = vodSearchFragment.searchAdapter;
                    if (vodGridAdapter == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                        vodGridAdapter = null;
                    }
                    if (vodGridAdapter.getItemCount() > 0) {
                        RecyclerView.LayoutManager layoutManager = vodSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                            vodSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                        } else {
                            viewFindViewByPosition.requestFocus();
                        }
                    }
                }
                return true;
            }
            if (i == 21) {
                if (vodSearchFragment.getBinding().btnClearQuery.getVisibility() == 0) {
                    vodSearchFragment.getBinding().btnClearQuery.requestFocus();
                } else {
                    vodSearchFragment.getBinding().tvSearchQuery.requestFocus();
                }
                return true;
            }
        }
        return false;
    }

    private final void applyKeyboardTypeMode(boolean initialSetup) {
        SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        boolean zIsSystemKeyboard = searchKeyboardPreference.isSystemKeyboard(contextRequireContext);
        Object systemService = requireContext().getSystemService("input_method");
        final InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
        if (zIsSystemKeyboard) {
            getBinding().keyboardRecycler.setVisibility(8);
            getBinding().btnToggleKeyboard.setImageResource(R.drawable.ic_keyboard_app);
            getBinding().btnToggleKeyboard.setContentDescription(getString(R.string.keyboard_switch_to_app_desc));
            getBinding().tvSearchQuery.setShowSoftInputOnFocus(true);
            getBinding().tvSearchQuery.setFocusable(true);
            getBinding().tvSearchQuery.setFocusableInTouchMode(true);
            getBinding().tvSearchQuery.setCursorVisible(true);
            if (initialSetup) {
                return;
            }
            getBinding().tvSearchQuery.post(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    VodSearchFragment.applyKeyboardTypeMode$lambda$0(this.f$0, inputMethodManager);
                }
            });
            return;
        }
        getBinding().keyboardRecycler.setVisibility(0);
        getBinding().btnToggleKeyboard.setImageResource(R.drawable.ic_keyboard);
        getBinding().btnToggleKeyboard.setContentDescription(getString(R.string.keyboard_switch_to_system_desc));
        getBinding().tvSearchQuery.setShowSoftInputOnFocus(false);
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(getBinding().tvSearchQuery.getWindowToken(), 0);
        }
        if (initialSetup) {
            return;
        }
        focusFirstKeyboardKey();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyKeyboardTypeMode$lambda$0(VodSearchFragment vodSearchFragment, InputMethodManager inputMethodManager) {
        if (vodSearchFragment._binding == null) {
            return;
        }
        vodSearchFragment.getBinding().tvSearchQuery.requestFocus();
        if (inputMethodManager != null) {
            inputMethodManager.showSoftInput(vodSearchFragment.getBinding().tvSearchQuery, 1);
        }
    }

    private final void setupHardwareKeyListener() {
        View.OnKeyListener onKeyListener = new View.OnKeyListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda24
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return VodSearchFragment.setupHardwareKeyListener$lambda$0(this.f$0, view, i, keyEvent);
            }
        };
        getBinding().getRoot().setFocusable(false);
        getBinding().getRoot().setFocusableInTouchMode(false);
        getBinding().keyboardRecycler.setOnKeyListener(onKeyListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupHardwareKeyListener$lambda$0(VodSearchFragment vodSearchFragment, View view, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        Intrinsics.checkNotNull(keyEvent);
        return vodSearchFragment.handleHardwareKey(i, keyEvent);
    }

    private final boolean handleHardwareKey(int keyCode, KeyEvent event) {
        int unicodeChar;
        if (keyCode == 67) {
            if (this.currentQuery.length() > 0) {
                StringBuilder sb = this.currentQuery;
                sb.deleteCharAt(sb.length() - 1);
                updateSearchDisplay();
            }
            return true;
        }
        if (keyCode == 62) {
            this.currentQuery.append(" ");
            updateSearchDisplay();
            return true;
        }
        if (CollectionsKt.listOf((Object[]) new Integer[]{19, 20, 21, 22, 23, 66}).contains(Integer.valueOf(keyCode)) || (unicodeChar = event.getUnicodeChar()) <= 0 || Character.isISOControl(unicodeChar)) {
            return false;
        }
        this.currentQuery.append(String.valueOf((char) unicodeChar));
        updateSearchDisplay();
        return true;
    }

    private final void setupHistoryChips() {
        List<String> history = getHistoryManager().getHistory();
        ChipGroup chipGroup = (ChipGroup) getBinding().getRoot().findViewById(R.id.chip_group_history);
        if (chipGroup == null) {
            return;
        }
        TextView textView = (TextView) getBinding().getRoot().findViewById(R.id.tv_history_label);
        chipGroup.removeAllViews();
        if (history.isEmpty()) {
            chipGroup.setVisibility(8);
            if (textView != null) {
                textView.setVisibility(8);
                return;
            }
            return;
        }
        chipGroup.setVisibility(0);
        if (textView != null) {
            textView.setVisibility(0);
        }
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        final int iAccent = AppColors.INSTANCE.accent(contextRequireContext);
        final int iSurface = AppColors.INSTANCE.surface(contextRequireContext);
        for (final String str : history) {
            final Chip chip = new Chip(contextRequireContext);
            chip.setText(str);
            chip.setCheckable(false);
            chip.setClickable(true);
            chip.setFocusable(true);
            chip.setChipBackgroundColor(ColorStateList.valueOf(iSurface));
            chip.setTextColor(AppColors.INSTANCE.text(contextRequireContext));
            chip.setEnsureMinTouchTargetSize(false);
            chip.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda41
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    VodSearchFragment.setupHistoryChips$lambda$0(this.f$0, str, view);
                }
            });
            Chip chip2 = chip;
            RemoteLongPressHandlerKt.setConsistentLongClickListener(chip2, new Function1() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(VodSearchFragment.setupHistoryChips$lambda$1(this.f$0, str, (View) obj));
                }
            });
            RemoteLongPressHandlerKt.enableRemoteLongClickFallback$default(chip2, null, null, 3, null);
            chip.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda2
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    VodSearchFragment.setupHistoryChips$lambda$2(chip, iAccent, iSurface, view, z);
                }
            });
            chip.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda3
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                    return VodSearchFragment.setupHistoryChips$lambda$3(this.f$0, view, i, keyEvent);
                }
            });
            chipGroup.addView(chip2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupHistoryChips$lambda$0(VodSearchFragment vodSearchFragment, String str, View view) {
        StringsKt.clear(vodSearchFragment.currentQuery);
        vodSearchFragment.currentQuery.append(str);
        vodSearchFragment.getBinding().tvSearchQuery.setText(str);
        vodSearchFragment.getBinding().tvSearchQuery.setSelection(str.length());
        vodSearchFragment.getBinding().btnClearQuery.setVisibility(0);
        vodSearchFragment.performSearch(str, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupHistoryChips$lambda$1(VodSearchFragment vodSearchFragment, String str, View it) {
        Intrinsics.checkNotNullParameter(it, "it");
        vodSearchFragment.showHistoryOptionsDialog(str);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupHistoryChips$lambda$2(Chip chip, int i, int i2, View view, boolean z) {
        if (z) {
            chip.setChipBackgroundColor(ColorStateList.valueOf(i));
            view.animate().scaleX(1.1f).scaleY(1.1f).setDuration(150L).start();
        } else {
            chip.setChipBackgroundColor(ColorStateList.valueOf(i2));
            view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupHistoryChips$lambda$3(VodSearchFragment vodSearchFragment, View view, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        int action = keyEvent.getAction();
        int i2 = 0;
        if (action != 0) {
            return false;
        }
        VodGridAdapter vodGridAdapter = null;
        if (i == 19) {
            if (vodSearchFragment.getBinding().keyboardRecycler.getVisibility() != 0) {
                vodSearchFragment.getBinding().tvSearchQuery.requestFocus();
            } else {
                Iterator<KeyModel> it = vodSearchFragment.keyboardKeys.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        i2 = -1;
                        break;
                    }
                    if (it.next().getType() == KeyType.SPACE) {
                        break;
                    }
                    i2++;
                }
                Integer numValueOf = Integer.valueOf(i2);
                if (numValueOf.intValue() < 0) {
                    numValueOf = null;
                }
                int iIntValue = numValueOf != null ? numValueOf.intValue() : vodSearchFragment.keyboardKeys.size() - 1;
                RecyclerView.LayoutManager layoutManager = vodSearchFragment.getBinding().keyboardRecycler.getLayoutManager();
                View viewFindViewByPosition2 = layoutManager != null ? layoutManager.findViewByPosition(iIntValue) : null;
                if (viewFindViewByPosition2 != null) {
                    viewFindViewByPosition2.requestFocus();
                } else {
                    vodSearchFragment.focusFirstKeyboardKey();
                }
            }
            return true;
        }
        if (i == 20 && vodSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
            VodGridAdapter vodGridAdapter2 = vodSearchFragment.searchAdapter;
            if (vodGridAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
            } else {
                vodGridAdapter = vodGridAdapter2;
            }
            if (vodGridAdapter.getItemCount() > 0) {
                RecyclerView.LayoutManager layoutManager2 = vodSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                if (layoutManager2 == null || (viewFindViewByPosition = layoutManager2.findViewByPosition(0)) == null) {
                    vodSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                } else {
                    viewFindViewByPosition.requestFocus();
                }
                return true;
            }
        }
        return false;
    }

    private final void showHistoryOptionsDialog(final String selectedQuery) {
        new AlertDialog.Builder(requireContext()).setTitle(R.string.dialog_history_options_title).setItems(new String[]{getString(R.string.dialog_history_delete_one_format, selectedQuery), getString(R.string.dialog_history_delete_all)}, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda7
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                VodSearchFragment.showHistoryOptionsDialog$lambda$0(this.f$0, selectedQuery, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHistoryOptionsDialog$lambda$0(VodSearchFragment vodSearchFragment, String str, DialogInterface dialogInterface, int i) {
        if (i == 0) {
            vodSearchFragment.getHistoryManager().removeSearch(str);
            vodSearchFragment.setupHistoryChips();
        } else {
            if (i != 1) {
                return;
            }
            vodSearchFragment.getHistoryManager().clearHistory();
            vodSearchFragment.setupHistoryChips();
        }
    }

    private final void setupBackButton() {
        getBinding().btnBack.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                VodSearchFragment.setupBackButton$lambda$0(this.f$0, view);
            }
        });
        getBinding().btnBack.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda34
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                VodSearchFragment.setupBackButton$lambda$1(this.f$0, view, z);
            }
        });
        getBinding().btnBack.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda35
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return VodSearchFragment.setupBackButton$lambda$2(this.f$0, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupBackButton$lambda$0(VodSearchFragment vodSearchFragment, View view) {
        vodSearchFragment.getParentFragmentManager().popBackStack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupBackButton$lambda$1(VodSearchFragment vodSearchFragment, View view, boolean z) {
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = vodSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iAccent = appColors.accent(contextRequireContext);
        AppColors appColors2 = AppColors.INSTANCE;
        Context contextRequireContext2 = vodSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext2, "requireContext(...)");
        int iText = appColors2.text(contextRequireContext2);
        AppColors appColors3 = AppColors.INSTANCE;
        Context contextRequireContext3 = vodSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext3, "requireContext(...)");
        int iAccentContrast = appColors3.accentContrast(contextRequireContext3);
        if (z) {
            view.setBackgroundTintList(ColorStateList.valueOf(iAccent));
            Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.ImageButton");
            ImageButton imageButton = (ImageButton) view;
            imageButton.setImageTintList(ColorStateList.valueOf(iAccentContrast));
            imageButton.setScaleX(1.1f);
            imageButton.setScaleY(1.1f);
            return;
        }
        view.setBackgroundTintList(null);
        Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.widget.ImageButton");
        ImageButton imageButton2 = (ImageButton) view;
        imageButton2.setImageTintList(ColorStateList.valueOf(iText));
        imageButton2.setScaleX(1.0f);
        imageButton2.setScaleY(1.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupBackButton$lambda$2(VodSearchFragment vodSearchFragment, View view, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        if (keyEvent.getAction() == 0) {
            if (i == 20) {
                if (vodSearchFragment.getBinding().keyboardRecycler.getVisibility() == 0) {
                    vodSearchFragment.focusFirstKeyboardKey();
                } else if (vodSearchFragment.getBinding().layoutHistory.getVisibility() == 0 && vodSearchFragment.getBinding().chipGroupHistory.getChildCount() > 0) {
                    View childAt = vodSearchFragment.getBinding().chipGroupHistory.getChildAt(0);
                    if (childAt != null) {
                        childAt.requestFocus();
                    }
                } else if (vodSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
                    VodGridAdapter vodGridAdapter = vodSearchFragment.searchAdapter;
                    if (vodGridAdapter == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                        vodGridAdapter = null;
                    }
                    if (vodGridAdapter.getItemCount() > 0) {
                        RecyclerView.LayoutManager layoutManager = vodSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                            vodSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                        } else {
                            viewFindViewByPosition.requestFocus();
                        }
                    }
                }
                return true;
            }
            if (i == 22) {
                vodSearchFragment.getBinding().tvSearchQuery.requestFocus();
                return true;
            }
        }
        return false;
    }

    private final void refreshKeyboardKeys() {
        List listEmptyList;
        List listListOf;
        List listListOf2;
        this.keyboardKeys.clear();
        int i = 0;
        if (this.keyboardMode == KeyboardMode.LETTERS) {
            for (int i2 = 0; i2 < str.length(); i2++) {
                char cCharAt = str.charAt(i2);
                if (cCharAt == 'I') {
                    listListOf2 = CollectionsKt.listOf((Object[]) new String[]{"İ", "ı"});
                } else if (cCharAt == 'O') {
                    listListOf2 = CollectionsKt.listOf("Ö");
                } else if (cCharAt == 'U') {
                    listListOf2 = CollectionsKt.listOf("Ü");
                } else {
                    listListOf2 = CollectionsKt.emptyList();
                }
                this.keyboardKeys.add(new KeyModel(String.valueOf(cCharAt), KeyType.CHAR, null, listListOf2, 2, 4, null));
            }
            this.keyboardKeys.add(new KeyModel("", KeyType.SPACER, null, null, 1, 12, null));
            for (int i3 = 0; i3 < str.length(); i3++) {
                char cCharAt2 = str.charAt(i3);
                if (cCharAt2 == 'G') {
                    listListOf = CollectionsKt.listOf("Ğ");
                } else if (cCharAt2 == 'S') {
                    listListOf = CollectionsKt.listOf("Ş");
                } else {
                    listListOf = CollectionsKt.emptyList();
                }
                this.keyboardKeys.add(new KeyModel(String.valueOf(cCharAt2), KeyType.CHAR, null, listListOf, 2, 4, null));
            }
            int i4 = 12;
            DefaultConstructorMarker defaultConstructorMarker = null;
            Integer num = null;
            List list = null;
            this.keyboardKeys.add(new KeyModel("", KeyType.SPACER, num, list, 1, i4, defaultConstructorMarker));
            this.keyboardKeys.add(new KeyModel("", KeyType.SPACER, num, list, 3, i4, defaultConstructorMarker));
            while (i < str.length()) {
                char cCharAt3 = str.charAt(i);
                if (cCharAt3 == 'C') {
                    listEmptyList = CollectionsKt.listOf("Ç");
                } else {
                    listEmptyList = CollectionsKt.emptyList();
                }
                this.keyboardKeys.add(new KeyModel(String.valueOf(cCharAt3), KeyType.CHAR, null, listEmptyList, 2, 4, null));
                i++;
            }
            this.keyboardKeys.add(new KeyModel("", KeyType.SPACER, null, null, 3, 12, null));
            addKeyboardActionKeys("123");
            return;
        }
        while (i < str.length()) {
            this.keyboardKeys.add(new KeyModel(String.valueOf(str.charAt(i)), KeyType.CHAR, null, null, 2, 12, null));
            i++;
        }
        Iterator it = CollectionsKt.listOf((Object[]) new String[]{"@", "#", "&", ProxyConfig.MATCH_ALL_SCHEMES, "(", ")", "-", "+", "/", "?"}).iterator();
        while (it.hasNext()) {
            this.keyboardKeys.add(new KeyModel((String) it.next(), KeyType.CHAR, null, null, 2, 12, null));
        }
        Iterator it2 = CollectionsKt.listOf((Object[]) new String[]{".", ",", ":", ";", "!", "_", "$", "%", "'", "\""}).iterator();
        while (it2.hasNext()) {
            this.keyboardKeys.add(new KeyModel((String) it2.next(), KeyType.CHAR, null, null, 2, 12, null));
        }
        addKeyboardActionKeys("ABC");
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void addKeyboardActionKeys(String modeLabel) {
        this.keyboardKeys.add(new KeyModel(modeLabel, KeyType.MODE_SWITCH, null, null, 3, 12, null));
        int i = 12;
        DefaultConstructorMarker defaultConstructorMarker = null;
        Integer num = null;
        this.keyboardKeys.add(new KeyModel("", KeyType.CLEAR, num, 0 == true ? 1 : 0, 3, i, defaultConstructorMarker));
        this.keyboardKeys.add(new KeyModel("", KeyType.SPACE, num, 0 == true ? 1 : 0, 8, i, defaultConstructorMarker));
        int i2 = 8;
        this.keyboardKeys.add(new KeyModel("", KeyType.VOICE, Integer.valueOf(R.drawable.ic_mic), 0 == true ? 1 : 0, 2, i2, defaultConstructorMarker));
        this.keyboardKeys.add(new KeyModel("", KeyType.BACKSPACE, Integer.valueOf(R.drawable.ic_backspace), 0 == true ? 1 : 0, 4, i2, defaultConstructorMarker));
    }

    private final void switchKeyboardMode() {
        KeyboardMode keyboardMode;
        if (this.keyboardMode == KeyboardMode.LETTERS) {
            keyboardMode = KeyboardMode.SYMBOLS;
        } else {
            keyboardMode = KeyboardMode.LETTERS;
        }
        this.keyboardMode = keyboardMode;
        refreshKeyboardKeys();
        KeyboardAdapter keyboardAdapter = this.keyboardAdapter;
        if (keyboardAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("keyboardAdapter");
            keyboardAdapter = null;
        }
        keyboardAdapter.notifyDataSetChanged();
        Iterator<KeyModel> it = this.keyboardKeys.iterator();
        final int i = 0;
        while (it.hasNext()) {
            if (it.next().getType() == KeyType.MODE_SWITCH) {
                getBinding().keyboardRecycler.post(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda11
                    @Override // java.lang.Runnable
                    public final void run() {
                        VodSearchFragment.switchKeyboardMode$lambda$1(this.f$0, i);
                    }
                });
            }
            i++;
        }
        i = -1;
        getBinding().keyboardRecycler.post(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                VodSearchFragment.switchKeyboardMode$lambda$1(this.f$0, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void switchKeyboardMode$lambda$1(VodSearchFragment vodSearchFragment, int i) {
        if (vodSearchFragment._binding == null) {
            return;
        }
        if (i < 0) {
            i = 0;
        }
        RecyclerView.LayoutManager layoutManager = vodSearchFragment.getBinding().keyboardRecycler.getLayoutManager();
        View viewFindViewByPosition = layoutManager != null ? layoutManager.findViewByPosition(i) : null;
        if (viewFindViewByPosition != null) {
            viewFindViewByPosition.requestFocus();
        } else {
            vodSearchFragment.focusFirstKeyboardKey();
        }
    }

    private final void setupKeyboardRecyclerView() {
        refreshKeyboardKeys();
        this.keyboardAdapter = new KeyboardAdapter(this, this.keyboardKeys, new Function1() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodSearchFragment.setupKeyboardRecyclerView$lambda$0(this.f$0, (VodSearchFragment.KeyModel) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return VodSearchFragment.setupKeyboardRecyclerView$lambda$1(this.f$0, (VodSearchFragment.KeyModel) obj, (View) obj2);
            }
        });
        GridLayoutManager gridLayoutManager = new GridLayoutManager(getContext(), 20);
        gridLayoutManager.setSpanSizeLookup(new GridLayoutManager.SpanSizeLookup() { // from class: com.gunes.tv.VodSearchFragment.setupKeyboardRecyclerView.3
            @Override // androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanSize(int position) {
                KeyModel keyModel = (KeyModel) CollectionsKt.getOrNull(VodSearchFragment.this.keyboardKeys, position);
                if (keyModel != null) {
                    return keyModel.getSpanSize();
                }
                return 2;
            }
        });
        RecyclerView recyclerView = getBinding().keyboardRecycler;
        recyclerView.setLayoutManager(gridLayoutManager);
        KeyboardAdapter keyboardAdapter = this.keyboardAdapter;
        if (keyboardAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("keyboardAdapter");
            keyboardAdapter = null;
        }
        recyclerView.setAdapter(keyboardAdapter);
        recyclerView.setHasFixedSize(true);
        recyclerView.setPadding(0, 8, 0, 8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupKeyboardRecyclerView$lambda$0(VodSearchFragment vodSearchFragment, KeyModel keyModel) {
        Intrinsics.checkNotNullParameter(keyModel, "keyModel");
        vodSearchFragment.handleKeyClick(keyModel);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupKeyboardRecyclerView$lambda$1(VodSearchFragment vodSearchFragment, KeyModel keyModel, View anchorView) {
        Intrinsics.checkNotNullParameter(keyModel, "keyModel");
        Intrinsics.checkNotNullParameter(anchorView, "anchorView");
        vodSearchFragment.handleKeyLongClick(keyModel, anchorView);
        return Unit.INSTANCE;
    }

    private final void setupResultsRecyclerView() {
        VodGridAdapter vodGridAdapter = new VodGridAdapter(new Function1() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda8
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodSearchFragment.setupResultsRecyclerView$lambda$0(this.f$0, (VodListSummary) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodSearchFragment.setupResultsRecyclerView$lambda$1(this.f$0, (VodListSummary) obj);
            }
        });
        this.searchAdapter = vodGridAdapter;
        if (this.sourceId == -1) {
            vodGridAdapter.setSourceNameMap(this.sourceNamesMap);
        }
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iCalculateBestSpanCount = calculateBestSpanCount(contextRequireContext, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA);
        RecyclerView recyclerView = getBinding().searchResultsRecycler;
        recyclerView.setLayoutManager(new GridLayoutManager(recyclerView.getContext(), iCalculateBestSpanCount));
        VodGridAdapter vodGridAdapter2 = this.searchAdapter;
        if (vodGridAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
            vodGridAdapter2 = null;
        }
        recyclerView.setAdapter(vodGridAdapter2);
        recyclerView.setHasFixedSize(true);
        while (recyclerView.getItemDecorationCount() > 0) {
            recyclerView.removeItemDecorationAt(0);
        }
        recyclerView.addItemDecoration(new GridSpacingItemDecoration(iCalculateBestSpanCount, 2, true));
        recyclerView.addOnChildAttachStateChangeListener(new VodSearchFragment$setupResultsRecyclerView$3$1(recyclerView, iCalculateBestSpanCount, this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupResultsRecyclerView$lambda$0(VodSearchFragment vodSearchFragment, VodListSummary vodItem) {
        Intrinsics.checkNotNullParameter(vodItem, "vodItem");
        String string = vodSearchFragment.currentQuery.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        if (!StringsKt.isBlank(string) && string.length() >= 2) {
            vodSearchFragment.getHistoryManager().saveSearch(string);
            vodSearchFragment.setupHistoryChips();
        }
        vodSearchFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, VodDetailFragment.INSTANCE.newInstance(vodItem.getSourceId(), vodItem.getStreamId())).addToBackStack(null).commit();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupResultsRecyclerView$lambda$1(VodSearchFragment vodSearchFragment, VodListSummary vodItem) {
        Intrinsics.checkNotNullParameter(vodItem, "vodItem");
        vodSearchFragment.handleVodLongClick(vodItem);
        return Unit.INSTANCE;
    }

    private final int calculateBestSpanCount(Context context, int columnWidthDp) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        float f = displayMetrics.widthPixels / displayMetrics.density;
        if (getResources().getConfiguration().orientation == 2) {
            f *= 0.55f;
        }
        int i = (int) (f / columnWidthDp);
        if (i < 2) {
            return 2;
        }
        return i;
    }

    /* JADX INFO: compiled from: VodSearchFragment.kt */
    @Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ(\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0013"}, d2 = {"Lcom/gunes/tv/VodSearchFragment$GridSpacingItemDecoration;", "Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;", "spanCount", "", "spacing", "includeEdge", "", "<init>", "(IIZ)V", "getItemOffsets", "", "outRect", "Landroid/graphics/Rect;", "view", "Landroid/view/View;", "parent", "Landroidx/recyclerview/widget/RecyclerView;", RemoteConfigConstants.ResponseFieldKey.STATE, "Landroidx/recyclerview/widget/RecyclerView$State;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class GridSpacingItemDecoration extends RecyclerView.ItemDecoration {
        public static final int $stable = 8;
        private final boolean includeEdge;
        private final int spacing;
        private final int spanCount;

        public GridSpacingItemDecoration(int i, int i2, boolean z) {
            this.spanCount = i;
            this.spacing = i2;
            this.includeEdge = z;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
        public void getItemOffsets(Rect outRect, View view, RecyclerView parent, RecyclerView.State state) {
            Intrinsics.checkNotNullParameter(outRect, "outRect");
            Intrinsics.checkNotNullParameter(view, "view");
            Intrinsics.checkNotNullParameter(parent, "parent");
            Intrinsics.checkNotNullParameter(state, "state");
            int childAdapterPosition = parent.getChildAdapterPosition(view);
            if (childAdapterPosition == -1) {
                return;
            }
            int i = this.spanCount;
            int i2 = childAdapterPosition % i;
            if (this.includeEdge) {
                int i3 = this.spacing;
                outRect.left = i3 - ((i2 * i3) / i);
                outRect.right = ((i2 + 1) * this.spacing) / this.spanCount;
                if (childAdapterPosition < this.spanCount) {
                    outRect.top = this.spacing;
                }
                outRect.bottom = this.spacing;
                return;
            }
            outRect.left = (this.spacing * i2) / i;
            int i4 = this.spacing;
            outRect.right = i4 - (((i2 + 1) * i4) / this.spanCount);
            if (childAdapterPosition >= this.spanCount) {
                outRect.top = this.spacing;
            }
        }
    }

    private final void handleKeyClick(KeyModel key) {
        switch (WhenMappings.$EnumSwitchMapping$0[key.getType().ordinal()]) {
            case 1:
                this.currentQuery.append(key.getLabel());
                updateSearchDisplay();
                return;
            case 2:
                this.currentQuery.append(" ");
                updateSearchDisplay();
                return;
            case 3:
                if (this.currentQuery.length() > 0) {
                    StringBuilder sb = this.currentQuery;
                    sb.deleteCharAt(sb.length() - 1);
                    updateSearchDisplay();
                    return;
                }
                performSearch("", false);
                return;
            case 4:
                StringsKt.clear(this.currentQuery);
                updateSearchDisplay();
                return;
            case 5:
                switchKeyboardMode();
                return;
            case 6:
                startVoiceSearch();
                return;
            case 7:
                return;
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    private final void replaceQuery(String query, boolean saveToHistory) {
        StringsKt.clear(this.currentQuery);
        this.currentQuery.append(query);
        Editable text = getBinding().tvSearchQuery.getText();
        if (!Intrinsics.areEqual(text != null ? text.toString() : null, query)) {
            getBinding().tvSearchQuery.setText(query);
            getBinding().tvSearchQuery.setSelection(query.length());
        }
        getBinding().btnClearQuery.setVisibility(query.length() > 0 ? 0 : 8);
        String string = this.currentQuery.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        performSearch(string, saveToHistory);
    }

    private final void startVoiceSearch() {
        Context context = getContext();
        if (context == null) {
            return;
        }
        if (ContextCompat.checkSelfPermission(context, "android.permission.RECORD_AUDIO") != 0) {
            this.voicePermissionLauncher.launch("android.permission.RECORD_AUDIO");
        } else {
            launchVoiceSearch();
        }
    }

    private final void launchVoiceSearch() {
        final Context context = getContext();
        if (context == null) {
            return;
        }
        Log.d(TAG, "Starting voice search with language=" + VoiceSearchIntentFactory.INSTANCE.voiceLanguageTag(context));
        VoiceSearchRecognizer voiceSearchRecognizer = this.voiceRecognizer;
        if (voiceSearchRecognizer != null) {
            voiceSearchRecognizer.destroy();
        }
        String string = getString(R.string.voice_search_prompt);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        VoiceSearchRecognizer voiceSearchRecognizer2 = new VoiceSearchRecognizer(context, string, TAG, new Function2() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda29
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return VodSearchFragment.launchVoiceSearch$lambda$0(this.f$0, (String) obj, ((Boolean) obj2).booleanValue());
            }
        }, new Function0() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda30
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return VodSearchFragment.launchVoiceSearch$lambda$1(context);
            }
        }, new Function1() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda31
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return VodSearchFragment.launchVoiceSearch$lambda$2(this.f$0, ((Boolean) obj).booleanValue());
            }
        });
        voiceSearchRecognizer2.start();
        this.voiceRecognizer = voiceSearchRecognizer2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit launchVoiceSearch$lambda$0(VodSearchFragment vodSearchFragment, String query, boolean z) {
        Intrinsics.checkNotNullParameter(query, "query");
        if (vodSearchFragment._binding != null) {
            vodSearchFragment.replaceQuery(query, z);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit launchVoiceSearch$lambda$1(Context context) {
        Toast.makeText(context, R.string.toast_voice_search_unavailable, 0).show();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit launchVoiceSearch$lambda$2(VodSearchFragment vodSearchFragment, boolean z) {
        vodSearchFragment.setVoiceListening(z);
        return Unit.INSTANCE;
    }

    private final void setVoiceListening(boolean listening) {
        if (this.isVoiceListening == listening) {
            return;
        }
        this.isVoiceListening = listening;
        if (this.keyboardAdapter != null) {
            Iterator<KeyModel> it = this.keyboardKeys.iterator();
            int i = 0;
            while (true) {
                if (!it.hasNext()) {
                    i = -1;
                    break;
                } else if (it.next().getType() == KeyType.VOICE) {
                    break;
                } else {
                    i++;
                }
            }
            if (i >= 0) {
                KeyboardAdapter keyboardAdapter = this.keyboardAdapter;
                if (keyboardAdapter == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("keyboardAdapter");
                    keyboardAdapter = null;
                }
                keyboardAdapter.notifyItemChanged(i);
            }
        }
    }

    private final void updateSearchDisplay() {
        String string = this.currentQuery.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        Editable text = getBinding().tvSearchQuery.getText();
        if (!Intrinsics.areEqual(text != null ? text.toString() : null, string)) {
            getBinding().tvSearchQuery.setText(string);
            getBinding().tvSearchQuery.setSelection(string.length());
        }
        getBinding().btnClearQuery.setVisibility(string.length() > 0 ? 0 : 8);
        performSearch(string, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void performSearch(String query, boolean saveToHistory) {
        Job job = this.searchJob;
        VodGridAdapter vodGridAdapter = null;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        if (saveToHistory && !StringsKt.isBlank(query)) {
            getHistoryManager().saveSearch(query);
            setupHistoryChips();
        }
        String string = StringsKt.trim((CharSequence) query).toString();
        if (string.length() != 0) {
            this.searchJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new C07341(saveToHistory, string, this, null), 3, null);
            return;
        }
        VodGridAdapter vodGridAdapter2 = this.searchAdapter;
        if (vodGridAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
        } else {
            vodGridAdapter = vodGridAdapter2;
        }
        vodGridAdapter.submitList(CollectionsKt.emptyList());
        getBinding().tvNoResults.setVisibility(8);
        LinearLayout linearLayout = getBinding().layoutOnlineSearchStatus;
        if (linearLayout != null) {
            linearLayout.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodSearchFragment$performSearch$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodSearchFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodSearchFragment$performSearch$1", f = "VodSearchFragment.kt", i = {1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7}, l = {938, 951, 973, 994, 1013, AnalyticsListener.EVENT_PLAYER_RELEASED, AnalyticsListener.EVENT_AUDIO_TRACK_INITIALIZED, 1041, 1082, 1082}, m = "invokeSuspend", n = {"rawTerms", "term1", "term2", "term3", "v1", "v2", "v3", "dbResults", "rawTerms", "term1", "term2", "term3", "v1", "v2", "v3", "dbResults", "subterms", "rawTerms", "term1", "term2", "term3", "v1", "v2", "v3", "dbResults", "rawTerms", "term1", "term2", "term3", "v1", "v2", "v3", "dbResults", "rankedResults", "localHasResults", "rawTerms", "term1", "term2", "term3", "v1", "v2", "v3", "dbResults", "rankedResults", "allSources", "targetMHubSource", "localHasResults", "rawTerms", "term1", "term2", "term3", "v1", "v2", "v3", "dbResults", "rankedResults", "allSources", "targetMHubSource", "localHasResults", "rawTerms", "term1", "term2", "term3", "v1", "v2", "v3", "dbResults", "rankedResults", "allSources", "targetMHubSource", "onlineItems", "localHasResults"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "I$0"}, v = 1)
    static final class C07341 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $saveToHistory;
        final /* synthetic */ String $trimmedQuery;
        int I$0;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        final /* synthetic */ VodSearchFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07341(boolean z, String str, VodSearchFragment vodSearchFragment, Continuation<? super C07341> continuation) {
            super(2, continuation);
            this.$saveToHistory = z;
            this.$trimmedQuery = str;
            this.this$0 = vodSearchFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07341(this.$saveToHistory, this.$trimmedQuery, this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07341) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:105:0x0464 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:108:0x0474 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:111:0x0486 A[LOOP:4: B:106:0x046e->B:111:0x0486, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:116:0x0492 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:138:0x05a0  */
        /* JADX WARN: Code duplicated, block: B:153:0x05df A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:155:0x0640  */
        /* JADX WARN: Code duplicated, block: B:156:0x0642  */
        /* JADX WARN: Code duplicated, block: B:160:0x065c A[Catch: all -> 0x01bf, LOOP:0: B:158:0x0656->B:160:0x065c, LOOP_END, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:165:0x068e A[Catch: all -> 0x01bf, LOOP:1: B:162:0x0686->B:165:0x068e, LOOP_END, TRY_ENTER, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:169:0x06c4 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:174:0x070f A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:176:0x0718  */
        /* JADX WARN: Code duplicated, block: B:177:0x071a A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:179:0x0728 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:181:0x0739 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:182:0x0749 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:185:0x076c A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:187:0x077a A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:189:0x078b A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:190:0x079b A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:215:0x06ea A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:217:0x06be A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:219:0x045d A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:221:0x0458 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:223:0x0489 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:224:0x0485 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:226:0x020a A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:228:0x01f5 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:40:0x01d8 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:43:0x01fb A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:48:0x0219 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:51:0x022f A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:52:0x0237  */
        /* JADX WARN: Code duplicated, block: B:54:0x023a A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:55:0x0242  */
        /* JADX WARN: Code duplicated, block: B:58:0x0299  */
        /* JADX WARN: Code duplicated, block: B:59:0x029b  */
        /* JADX WARN: Code duplicated, block: B:62:0x02b0 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:66:0x02cc A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:68:0x031c  */
        /* JADX WARN: Code duplicated, block: B:69:0x031e  */
        /* JADX WARN: Code duplicated, block: B:72:0x032c A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:77:0x0383  */
        /* JADX WARN: Code duplicated, block: B:78:0x0385  */
        /* JADX WARN: Code duplicated, block: B:81:0x039b A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:83:0x03bc A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:87:0x0415  */
        /* JADX WARN: Code duplicated, block: B:88:0x0417  */
        /* JADX WARN: Code duplicated, block: B:91:0x041d A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:94:0x042a A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:97:0x0439 A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:99:0x044f A[Catch: all -> 0x01bf, TryCatch #5 {all -> 0x01bf, blocks: (B:9:0x0059, B:157:0x0643, B:158:0x0656, B:160:0x065c, B:161:0x066a, B:162:0x0686, B:165:0x068e, B:166:0x06b2, B:167:0x06be, B:169:0x06c4, B:171:0x06ea, B:172:0x06ee, B:174:0x070f, B:175:0x0713, B:12:0x009e, B:139:0x05a2, B:151:0x05d6, B:153:0x05df, B:177:0x071a, B:179:0x0728, B:181:0x0739, B:182:0x0749, B:183:0x0750, B:150:0x05b4, B:17:0x00ea, B:131:0x053e, B:133:0x0548, B:135:0x054d, B:20:0x0122, B:89:0x0419, B:91:0x041d, B:92:0x0421, B:94:0x042a, B:95:0x0433, B:97:0x0439, B:99:0x044f, B:104:0x0461, B:116:0x0492, B:118:0x049b, B:120:0x04a5, B:121:0x04ab, B:123:0x04b5, B:126:0x04cb, B:127:0x04e3, B:185:0x076c, B:187:0x077a, B:189:0x078b, B:190:0x079b, B:191:0x07a2, B:105:0x0464, B:106:0x046e, B:108:0x0474, B:113:0x048a, B:23:0x014c, B:79:0x038d, B:81:0x039b, B:83:0x03bc, B:84:0x03c0, B:85:0x03c3, B:26:0x0181, B:70:0x0321, B:72:0x032c, B:75:0x0334, B:29:0x01b0, B:60:0x02a4, B:62:0x02b0, B:64:0x02b9, B:66:0x02cc, B:30:0x01bb, B:40:0x01d8, B:41:0x01f5, B:43:0x01fb, B:45:0x020a, B:46:0x020e, B:48:0x0219, B:49:0x021b, B:51:0x022f, B:54:0x023a, B:56:0x0243, B:35:0x01c5, B:37:0x01c9), top: B:211:0x0010 }] */
        /* JADX WARN: Code restructure failed: missing block: B:193:0x07ec, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.NonCancellable.INSTANCE, new com.gunes.tv.VodSearchFragment.C07341.AnonymousClass2(r25.this$0, null), r25) == r2) goto L199;
         */
        /* JADX WARN: Instruction removed from duplicated block: B:165:0x068e, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:169:0x06c4, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v33, types: [T, java.util.List] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r26) throws java.lang.Throwable {
            /*
                Method dump skipped, instruction units count: 2114
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodSearchFragment.C07341.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodSearchFragment$performSearch$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodSearchFragment.kt */
        @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "Lkotlin/Result;", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodSearchFragment$performSearch$1$1", f = "VodSearchFragment.kt", i = {0, 0, 0}, l = {1042}, m = "invokeSuspend", n = {"$this$withContext", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-VodSearchFragment$performSearch$1$1$1"}, s = {"L$0", "L$1", "I$0"}, v = 1)
        static final class C01851 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Result<? extends Unit>>, Object> {
            final /* synthetic */ List<VodItem> $onlineItems;
            int I$0;
            private /* synthetic */ Object L$0;
            Object L$1;
            int label;
            final /* synthetic */ VodSearchFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01851(VodSearchFragment vodSearchFragment, List<VodItem> list, Continuation<? super C01851> continuation) {
                super(2, continuation);
                this.this$0 = vodSearchFragment;
                this.$onlineItems = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                C01851 c01851 = new C01851(this.this$0, this.$onlineItems, continuation);
                c01851.L$0 = obj;
                return c01851;
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Result<? extends Unit>> continuation) {
                return invoke2(coroutineScope, (Continuation<? super Result<Unit>>) continuation);
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Result<Unit>> continuation) {
                return ((C01851) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object objM11376constructorimpl;
                Unit unit;
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i = this.label;
                try {
                    if (i == 0) {
                        ResultKt.throwOnFailure(obj);
                        VodSearchFragment vodSearchFragment = this.this$0;
                        List<VodItem> list = this.$onlineItems;
                        Result.Companion companion = Result.INSTANCE;
                        VodDao vodDao = vodSearchFragment.getVodDao();
                        if (vodDao != null) {
                            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                            this.L$1 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                            this.I$0 = 0;
                            this.label = 1;
                            if (vodDao.insertAllItems(list, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } else {
                            unit = null;
                        }
                        objM11376constructorimpl = Result.m11376constructorimpl(unit);
                        return Result.m11375boximpl(objM11376constructorimpl);
                    }
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                    unit = Unit.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(unit);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                return Result.m11375boximpl(objM11376constructorimpl);
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodSearchFragment$performSearch$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: VodSearchFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodSearchFragment$performSearch$1$2", f = "VodSearchFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ VodSearchFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(VodSearchFragment vodSearchFragment, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = vodSearchFragment;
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
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    LinearLayout linearLayout = this.this$0.getBinding().layoutOnlineSearchStatus;
                    if (linearLayout != null) {
                        linearLayout.setVisibility(8);
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    private final void handleVodLongClick(final VodListSummary item) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        new AlertDialog.Builder(context).setTitle(item.getName()).setMessage(R.string.dialog_watchlist_add_action_pin).setNegativeButton(R.string.common_add, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.addToWatchlist(item);
            }
        }).setPositiveButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodSearchFragment$addToWatchlist$1, reason: invalid class name */
    /* JADX INFO: compiled from: VodSearchFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodSearchFragment$addToWatchlist$1", f = "VodSearchFragment.kt", i = {0, 1, 1, 2, 2, 3, 3}, l = {1102, 1104, 1109, 1118}, m = "invokeSuspend", n = {"dao", "dao", "alreadyExists", "dao", "alreadyExists", "dao", "alreadyExists"}, s = {"L$0", "L$0", "Z$0", "L$0", "Z$0", "L$0", "Z$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ VodListSummary $item;
        Object L$0;
        boolean Z$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(VodListSummary vodListSummary, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$item = vodListSummary;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return VodSearchFragment.this.new AnonymousClass1(this.$item, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:27:0x00a3, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodSearchFragment.AnonymousClass1.C01831(r19.this$0, r19.$item, null), r19) == r1) goto L37;
         */
        /* JADX WARN: Code restructure failed: missing block: B:36:0x010b, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VodSearchFragment.AnonymousClass1.AnonymousClass2(r19.this$0, r19.$item, null), r19) == r1) goto L37;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r20) {
            /*
                Method dump skipped, instruction units count: 276
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodSearchFragment.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodSearchFragment$addToWatchlist$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodSearchFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodSearchFragment$addToWatchlist$1$1", f = "VodSearchFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01831 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ VodListSummary $item;
            int label;
            final /* synthetic */ VodSearchFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01831(VodSearchFragment vodSearchFragment, VodListSummary vodListSummary, Continuation<? super C01831> continuation) {
                super(2, continuation);
                this.this$0 = vodSearchFragment;
                this.$item = vodListSummary;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01831(this.this$0, this.$item, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01831) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_watchlist_already_exists_format, this.$item.getName()), 0).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodSearchFragment$addToWatchlist$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: VodSearchFragment.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodSearchFragment$addToWatchlist$1$2", f = "VodSearchFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ VodListSummary $item;
            int label;
            final /* synthetic */ VodSearchFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(VodSearchFragment vodSearchFragment, VodListSummary vodListSummary, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = vodSearchFragment;
                this.$item = vodListSummary;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$item, continuation);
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
                Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_watchlist_added_format, this.$item.getName()), 0).show();
                MainActivity mainActivity = this.this$0.getMainActivity();
                if (mainActivity != null) {
                    MainActivityDrawerKt.refreshDrawerContent$default(mainActivity, null, 1, null);
                }
                MainActivity mainActivity2 = this.this$0.getMainActivity();
                if (mainActivity2 != null) {
                    MainActivityTvHomeKt.refreshWatchlistChannel(mainActivity2);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void addToWatchlist(VodListSummary item) {
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getIO(), null, new AnonymousClass1(item, null), 2, null);
    }

    private final void handleKeyLongClick(KeyModel key, View anchorView) {
        int i = WhenMappings.$EnumSwitchMapping$0[key.getType().ordinal()];
        if (i != 1) {
            if (i == 3 && this.currentQuery.length() > 0) {
                StringsKt.clear(this.currentQuery);
                updateSearchDisplay();
                performSearch("", false);
                anchorView.performHapticFeedback(0);
                Toast.makeText(getContext(), R.string.keyboard_clear, 0).show();
                return;
            }
            return;
        }
        if (key.getAltChars().isEmpty()) {
            return;
        }
        if (key.getAltChars().size() == 1) {
            String str = key.getAltChars().get(0);
            this.currentQuery.append(str);
            updateSearchDisplay();
            showKeyPreviewBubble(anchorView, str);
            pulseSearchQueryView();
            return;
        }
        showAlternateCharPicker(key, anchorView);
    }

    private final void pulseSearchQueryView() {
        getBinding().tvSearchQuery.animate().scaleX(1.08f).scaleY(1.08f).setDuration(120L).withEndAction(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                VodSearchFragment.pulseSearchQueryView$lambda$0(this.f$0);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void pulseSearchQueryView$lambda$0(VodSearchFragment vodSearchFragment) {
        vodSearchFragment.getBinding().tvSearchQuery.animate().scaleX(1.0f).scaleY(1.0f).setDuration(120L).start();
    }

    private final void showKeyPreviewBubble(final View anchorView, String charText) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        try {
            PopupWindow popupWindow = this.keyPreviewPopup;
            if (popupWindow != null) {
                popupWindow.dismiss();
            }
        } catch (Exception unused) {
        }
        final float f = getResources().getDisplayMetrics().density;
        int i = (int) (56 * f);
        final FrameLayout frameLayout = new FrameLayout(context);
        frameLayout.setLayoutParams(new ViewGroup.LayoutParams(i, i));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(AppColors.INSTANCE.surface(context));
        gradientDrawable.setStroke((int) (2.5f * f), AppColors.INSTANCE.accent(context));
        frameLayout.setBackground(gradientDrawable);
        float f2 = 20 * f;
        frameLayout.setElevation(f2);
        TextView textView = new TextView(context);
        textView.setText(charText);
        textView.setTextSize(24.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setTextColor(AppColors.INSTANCE.accent(context));
        textView.setGravity(17);
        textView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        frameLayout.addView(textView);
        final PopupWindow popupWindow2 = new PopupWindow((View) frameLayout, i, i, false);
        popupWindow2.setOutsideTouchable(true);
        popupWindow2.setElevation(f2);
        this.keyPreviewPopup = popupWindow2;
        int i2 = -(anchorView.getHeight() + i + ((int) (10 * f)));
        int width = (anchorView.getWidth() - i) / 2;
        anchorView.performHapticFeedback(0);
        anchorView.animate().scaleX(1.22f).scaleY(1.22f).setDuration(130L).withEndAction(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                VodSearchFragment.showKeyPreviewBubble$lambda$3(anchorView);
            }
        }).start();
        try {
            popupWindow2.showAsDropDown(anchorView, width, i2);
            frameLayout.setScaleX(0.5f);
            frameLayout.setScaleY(0.5f);
            frameLayout.setAlpha(0.0f);
            frameLayout.setTranslationY(16 * f);
            frameLayout.animate().scaleX(1.15f).scaleY(1.15f).translationY(0.0f).alpha(1.0f).setDuration(140L).withEndAction(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    VodSearchFragment.showKeyPreviewBubble$lambda$4(frameLayout, f, popupWindow2);
                }
            }).start();
        } catch (Exception unused2) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showKeyPreviewBubble$lambda$3(View view) {
        view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(130L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showKeyPreviewBubble$lambda$4(final FrameLayout frameLayout, final float f, final PopupWindow popupWindow) {
        frameLayout.animate().scaleX(1.0f).scaleY(1.0f).setDuration(80L).withEndAction(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda40
            @Override // java.lang.Runnable
            public final void run() {
                VodSearchFragment.showKeyPreviewBubble$lambda$4$0(frameLayout, f, popupWindow);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showKeyPreviewBubble$lambda$4$0(FrameLayout frameLayout, float f, final PopupWindow popupWindow) {
        frameLayout.animate().alpha(0.0f).translationY((-12) * f).setDuration(220L).setStartDelay(350L).withEndAction(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                VodSearchFragment.showKeyPreviewBubble$lambda$4$0$0(popupWindow);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showKeyPreviewBubble$lambda$4$0$0(PopupWindow popupWindow) {
        try {
            popupWindow.dismiss();
        } catch (Exception unused) {
        }
    }

    private final void showAlternateCharPicker(KeyModel key, View anchor) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        linearLayout.setPadding(12, 8, 12, 8);
        linearLayout.setBackground(ContextCompat.getDrawable(context, R.drawable.bg_search_modern));
        linearLayout.setElevation(16.0f);
        final PopupWindow popupWindow = new PopupWindow((View) linearLayout, -2, -2, true);
        popupWindow.setOutsideTouchable(true);
        popupWindow.setElevation(16.0f);
        int i = 0;
        for (Object obj : key.getAltChars()) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            final String str = (String) obj;
            final Button button = new Button(context);
            button.setText(str);
            button.setTextSize(18.0f);
            button.setTextColor(-1);
            button.setBackground(ContextCompat.getDrawable(context, R.drawable.bg_keyboard_key_selector));
            int i3 = (int) (44 * button.getResources().getDisplayMetrics().density);
            button.setMinWidth(i3);
            button.setMinHeight(i3);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i3, i3);
            layoutParams.setMarginStart(i > 0 ? 8 : 0);
            button.setLayoutParams(layoutParams);
            button.setFocusable(true);
            button.setClickable(true);
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda26
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    VodSearchFragment.showAlternateCharPicker$lambda$2$0$1(this.f$0, str, popupWindow, view);
                }
            });
            button.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda27
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    VodSearchFragment.showAlternateCharPicker$lambda$2$0$2(view, z);
                }
            });
            linearLayout.addView(button);
            if (i == 0) {
                button.post(new Runnable() { // from class: com.gunes.tv.VodSearchFragment$$ExternalSyntheticLambda28
                    @Override // java.lang.Runnable
                    public final void run() {
                        button.requestFocus();
                    }
                });
            }
            i = i2;
        }
        popupWindow.showAsDropDown(anchor, 0, (-anchor.getHeight()) * 2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAlternateCharPicker$lambda$2$0$1(VodSearchFragment vodSearchFragment, String str, PopupWindow popupWindow, View view) {
        vodSearchFragment.currentQuery.append(str);
        vodSearchFragment.updateSearchDisplay();
        popupWindow.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAlternateCharPicker$lambda$2$0$2(View view, boolean z) {
        view.setScaleX(z ? 1.1f : 1.0f);
        view.setScaleY(z ? 1.1f : 1.0f);
    }

    /* JADX INFO: compiled from: VodSearchFragment.kt */
    @Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\b\u0086\u0004\u0018\u00002\u0010\u0012\f\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u0018BC\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\b\u0012\u0018\u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\t0\u000b¢\u0006\u0004\b\r\u0010\u000eJ \u0010\u000f\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J \u0010\u0014\u001a\u00020\t2\u000e\u0010\u0015\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u0013H\u0016J\b\u0010\u0017\u001a\u00020\u0013H\u0016R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\bX\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\t0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;", "Lcom/gunes/tv/VodSearchFragment;", UserMetadata.KEYDATA_FILENAME, "", "Lcom/gunes/tv/VodSearchFragment$KeyModel;", "onKeyClick", "Lkotlin/Function1;", "", "onKeyLongClick", "Lkotlin/Function2;", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/VodSearchFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "holder", "position", "getItemCount", "KeyViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class KeyboardAdapter extends RecyclerView.Adapter<KeyViewHolder> {
        private final List<KeyModel> keys;
        private final Function1<KeyModel, Unit> onKeyClick;
        private final Function2<KeyModel, View, Unit> onKeyLongClick;
        final /* synthetic */ VodSearchFragment this$0;

        /* JADX WARN: Multi-variable type inference failed */
        public KeyboardAdapter(VodSearchFragment vodSearchFragment, List<KeyModel> keys, Function1<? super KeyModel, Unit> onKeyClick, Function2<? super KeyModel, ? super View, Unit> onKeyLongClick) {
            Intrinsics.checkNotNullParameter(keys, "keys");
            Intrinsics.checkNotNullParameter(onKeyClick, "onKeyClick");
            Intrinsics.checkNotNullParameter(onKeyLongClick, "onKeyLongClick");
            this.this$0 = vodSearchFragment;
            this.keys = keys;
            this.onKeyClick = onKeyClick;
            this.onKeyLongClick = onKeyLongClick;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public KeyViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
            Intrinsics.checkNotNullParameter(parent, "parent");
            View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_keyboard_key, parent, false);
            Intrinsics.checkNotNull(viewInflate);
            return new KeyViewHolder(this, viewInflate);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public void onBindViewHolder(KeyViewHolder holder, int position) {
            Intrinsics.checkNotNullParameter(holder, "holder");
            holder.bind(this.keys.get(position));
        }

        @Override // androidx.recyclerview.widget.RecyclerView.Adapter
        public int getItemCount() {
            return this.keys.size();
        }

        /* JADX INFO: compiled from: VodSearchFragment.kt */
        @Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\b\u0010\u0013\u001a\u00020\u0010H\u0002J\b\u0010\u0014\u001a\u00020\u0010H\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Landroid/view/View;)V", TtmlNode.RUBY_CONTAINER, "Landroidx/constraintlayout/widget/ConstraintLayout;", "tvChar", "Landroid/widget/TextView;", "tvAlt", "ivIcon", "Landroid/widget/ImageView;", "pulseAnimator", "Landroid/animation/AnimatorSet;", "bind", "", "key", "Lcom/gunes/tv/VodSearchFragment$KeyModel;", "startPulse", "stopPulse", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public final class KeyViewHolder extends RecyclerView.ViewHolder {
            private final ConstraintLayout container;
            private final ImageView ivIcon;
            private AnimatorSet pulseAnimator;
            final /* synthetic */ KeyboardAdapter this$0;
            private final TextView tvAlt;
            private final TextView tvChar;

            /* JADX INFO: compiled from: VodSearchFragment.kt */
            @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
            public static final /* synthetic */ class WhenMappings {
                public static final /* synthetic */ int[] $EnumSwitchMapping$0;

                static {
                    int[] iArr = new int[KeyType.values().length];
                    try {
                        iArr[KeyType.CLEAR.ordinal()] = 1;
                    } catch (NoSuchFieldError unused) {
                    }
                    try {
                        iArr[KeyType.SPACE.ordinal()] = 2;
                    } catch (NoSuchFieldError unused2) {
                    }
                    try {
                        iArr[KeyType.MODE_SWITCH.ordinal()] = 3;
                    } catch (NoSuchFieldError unused3) {
                    }
                    $EnumSwitchMapping$0 = iArr;
                }
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public KeyViewHolder(KeyboardAdapter keyboardAdapter, View itemView) {
                super(itemView);
                Intrinsics.checkNotNullParameter(itemView, "itemView");
                this.this$0 = keyboardAdapter;
                View viewFindViewById = itemView.findViewById(R.id.key_container);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
                this.container = (ConstraintLayout) viewFindViewById;
                View viewFindViewById2 = itemView.findViewById(R.id.tv_key_char);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
                this.tvChar = (TextView) viewFindViewById2;
                this.tvAlt = (TextView) itemView.findViewById(R.id.tv_key_alt);
                View viewFindViewById3 = itemView.findViewById(R.id.iv_key_icon);
                Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
                this.ivIcon = (ImageView) viewFindViewById3;
            }

            public final void bind(final KeyModel key) {
                String string;
                Intrinsics.checkNotNullParameter(key, "key");
                stopPulse();
                this.container.animate().cancel();
                this.container.setScaleX(1.0f);
                this.container.setScaleY(1.0f);
                this.container.setAlpha(1.0f);
                this.container.setElevation(0.0f);
                this.container.setBackgroundTintList(null);
                this.ivIcon.setImageTintList(ColorStateList.valueOf(-1));
                if (key.getType() == KeyType.SPACER) {
                    this.container.setVisibility(4);
                    this.container.setFocusable(false);
                    this.container.setClickable(false);
                    return;
                }
                this.container.setVisibility(0);
                this.container.setFocusable(true);
                this.container.setClickable(true);
                if (key.getAltLabel() != null) {
                    TextView textView = this.tvAlt;
                    if (textView != null) {
                        textView.setText(key.getAltLabel());
                    }
                    TextView textView2 = this.tvAlt;
                    if (textView2 != null) {
                        textView2.setVisibility(0);
                    }
                } else {
                    TextView textView3 = this.tvAlt;
                    if (textView3 != null) {
                        textView3.setVisibility(8);
                    }
                }
                if ((key.getType() == KeyType.BACKSPACE || key.getType() == KeyType.VOICE) && key.getIconRes() != null) {
                    this.tvChar.setVisibility(8);
                    this.ivIcon.setVisibility(0);
                    this.ivIcon.setImageResource(key.getIconRes().intValue());
                } else {
                    this.tvChar.setVisibility(0);
                    this.ivIcon.setVisibility(8);
                    TextView textView4 = this.tvChar;
                    int i = WhenMappings.$EnumSwitchMapping$0[key.getType().ordinal()];
                    if (i == 1) {
                        string = this.this$0.this$0.getString(R.string.keyboard_clear);
                    } else if (i == 2) {
                        string = this.this$0.this$0.getString(R.string.keyboard_space);
                    } else if (i == 3) {
                        string = key.getLabel();
                    } else {
                        string = key.getLabel();
                    }
                    textView4.setText(string);
                    if (key.getType() == KeyType.SPACE || key.getType() == KeyType.CLEAR || key.getType() == KeyType.MODE_SWITCH) {
                        this.tvChar.setTextSize(12.0f);
                    } else {
                        this.tvChar.setTextSize(18.0f);
                    }
                }
                if (key.getType() == KeyType.VOICE && this.this$0.this$0.isVoiceListening) {
                    startPulse();
                }
                ConstraintLayout constraintLayout = this.container;
                final KeyboardAdapter keyboardAdapter = this.this$0;
                constraintLayout.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda0
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        VodSearchFragment.KeyboardAdapter.KeyViewHolder.bind$lambda$0(keyboardAdapter, key, view);
                    }
                });
                ConstraintLayout constraintLayout2 = this.container;
                final KeyboardAdapter keyboardAdapter2 = this.this$0;
                RemoteLongPressHandlerKt.setConsistentLongClickListener(constraintLayout2, new Function1() { // from class: com.gunes.tv.VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return Boolean.valueOf(VodSearchFragment.KeyboardAdapter.KeyViewHolder.bind$lambda$1(keyboardAdapter2, key, this, (View) obj));
                    }
                });
                RemoteLongPressHandlerKt.enableRemoteLongClickFallback$default(this.container, null, null, 3, null);
                ConstraintLayout constraintLayout3 = this.container;
                final VodSearchFragment vodSearchFragment = this.this$0.this$0;
                constraintLayout3.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2
                    @Override // android.view.View.OnFocusChangeListener
                    public final void onFocusChange(View view, boolean z) {
                        VodSearchFragment.KeyboardAdapter.KeyViewHolder.bind$lambda$2(key, vodSearchFragment, view, z);
                    }
                });
                ConstraintLayout constraintLayout4 = this.container;
                final VodSearchFragment vodSearchFragment2 = this.this$0.this$0;
                constraintLayout4.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda3
                    @Override // android.view.View.OnKeyListener
                    public final boolean onKey(View view, int i2, KeyEvent keyEvent) {
                        return VodSearchFragment.KeyboardAdapter.KeyViewHolder.bind$lambda$3(this.f$0, vodSearchFragment2, view, i2, keyEvent);
                    }
                });
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void bind$lambda$0(KeyboardAdapter keyboardAdapter, KeyModel keyModel, View view) {
                keyboardAdapter.onKeyClick.invoke(keyModel);
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final boolean bind$lambda$1(KeyboardAdapter keyboardAdapter, KeyModel keyModel, KeyViewHolder keyViewHolder, View it) {
                Intrinsics.checkNotNullParameter(it, "it");
                keyboardAdapter.onKeyLongClick.invoke(keyModel, keyViewHolder.container);
                return true;
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void bind$lambda$2(KeyModel keyModel, VodSearchFragment vodSearchFragment, View view, boolean z) {
                if (keyModel.getType() == KeyType.VOICE && vodSearchFragment.isVoiceListening) {
                    return;
                }
                if (z) {
                    view.animate().scaleX(1.05f).scaleY(1.05f).setDuration(150L).start();
                    view.setElevation(10.0f);
                } else {
                    view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
                    view.setElevation(0.0f);
                }
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final boolean bind$lambda$3(KeyViewHolder keyViewHolder, VodSearchFragment vodSearchFragment, View view, int i, KeyEvent keyEvent) {
                View viewFindViewByPosition;
                if (keyEvent.getAction() != 0) {
                    return false;
                }
                if (i != 19) {
                    if (i == 20 && keyViewHolder.getBindingAdapterPosition() >= vodSearchFragment.keyboardKeys.size() - 5) {
                        ChipGroup chipGroupHistory = vodSearchFragment.getBinding().chipGroupHistory;
                        Intrinsics.checkNotNullExpressionValue(chipGroupHistory, "chipGroupHistory");
                        if (vodSearchFragment.getBinding().layoutHistory.getVisibility() != 0 || chipGroupHistory.getChildCount() <= 0) {
                            if (vodSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
                                VodGridAdapter vodGridAdapter = vodSearchFragment.searchAdapter;
                                if (vodGridAdapter == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                                    vodGridAdapter = null;
                                }
                                if (vodGridAdapter.getItemCount() > 0) {
                                    RecyclerView.LayoutManager layoutManager = vodSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                                    if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                                        vodSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                                    } else {
                                        viewFindViewByPosition.requestFocus();
                                    }
                                    return true;
                                }
                            }
                        } else {
                            View childAt = chipGroupHistory.getChildAt(0);
                            if (childAt != null) {
                                childAt.requestFocus();
                            }
                            return true;
                        }
                    }
                } else {
                    int bindingAdapterPosition = keyViewHolder.getBindingAdapterPosition();
                    if (bindingAdapterPosition >= 0 && bindingAdapterPosition < 10) {
                        vodSearchFragment.getBinding().tvSearchQuery.requestFocus();
                        return true;
                    }
                }
                return false;
            }

            private final void startPulse() {
                AppColors appColors = AppColors.INSTANCE;
                Context context = this.itemView.getContext();
                Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
                int iAccent = appColors.accent(context);
                AppColors appColors2 = AppColors.INSTANCE;
                Context context2 = this.itemView.getContext();
                Intrinsics.checkNotNullExpressionValue(context2, "getContext(...)");
                int iAccentContrast = appColors2.accentContrast(context2);
                this.container.setBackgroundTintList(ColorStateList.valueOf(iAccent));
                this.container.setElevation(12.0f);
                this.ivIcon.setImageTintList(ColorStateList.valueOf(iAccentContrast));
                ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this.container, (Property<ConstraintLayout, Float>) View.SCALE_X, 1.0f, 1.14f);
                objectAnimatorOfFloat.setRepeatCount(-1);
                objectAnimatorOfFloat.setRepeatMode(2);
                ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(this.container, (Property<ConstraintLayout, Float>) View.SCALE_Y, 1.0f, 1.14f);
                objectAnimatorOfFloat2.setRepeatCount(-1);
                objectAnimatorOfFloat2.setRepeatMode(2);
                ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(this.container, (Property<ConstraintLayout, Float>) View.ALPHA, 1.0f, 0.78f);
                objectAnimatorOfFloat3.setRepeatCount(-1);
                objectAnimatorOfFloat3.setRepeatMode(2);
                AnimatorSet animatorSet = new AnimatorSet();
                animatorSet.setDuration(520L);
                animatorSet.playTogether(objectAnimatorOfFloat, objectAnimatorOfFloat2, objectAnimatorOfFloat3);
                animatorSet.start();
                this.pulseAnimator = animatorSet;
            }

            private final void stopPulse() {
                AnimatorSet animatorSet = this.pulseAnimator;
                if (animatorSet != null) {
                    animatorSet.cancel();
                }
                this.pulseAnimator = null;
            }
        }
    }

    /* JADX INFO: compiled from: VodSearchFragment.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\n"}, d2 = {"Lcom/gunes/tv/VodSearchFragment$Companion;", "", "<init>", "()V", "TAG", "", "newInstance", "Lcom/gunes/tv/VodSearchFragment;", "sourceId", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final VodSearchFragment newInstance(int sourceId) {
            VodSearchFragment vodSearchFragment = new VodSearchFragment();
            Bundle bundle = new Bundle();
            bundle.putInt("source_id", sourceId);
            vodSearchFragment.setArguments(bundle);
            return vodSearchFragment;
        }
    }
}
