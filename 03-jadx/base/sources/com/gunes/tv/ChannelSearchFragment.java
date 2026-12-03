package com.gunes.tv;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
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
import android.widget.HorizontalScrollView;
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
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.actions.SearchIntents;
import com.google.android.material.chip.Chip;
import com.google.android.material.chip.ChipGroup;
import com.google.common.net.HttpHeaders;
import com.google.firebase.crashlytics.internal.metadata.UserMetadata;
import com.google.firebase.messaging.Constants;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import com.gunes.tv.databinding.FragmentChannelSearchBinding;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.CancellationException;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: ChannelSearchFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000à\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\"\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b \b\u0007\u0018\u0000 \u0093\u00012\u00020\u0001:\f\u008e\u0001\u008f\u0001\u0090\u0001\u0091\u0001\u0092\u0001\u0093\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J$\u0010D\u001a\u00020E2\u0006\u0010F\u001a\u00020G2\b\u0010H\u001a\u0004\u0018\u00010I2\b\u0010J\u001a\u0004\u0018\u00010KH\u0016J\u001a\u0010L\u001a\u00020M2\u0006\u0010N\u001a\u00020E2\b\u0010J\u001a\u0004\u0018\u00010KH\u0016J\b\u0010O\u001a\u00020MH\u0016J\u0010\u0010P\u001a\u00020M2\u0006\u0010Q\u001a\u00020RH\u0016J\b\u0010S\u001a\u00020MH\u0002J\b\u0010T\u001a\u00020MH\u0002J\b\u0010U\u001a\u00020MH\u0002J\b\u0010V\u001a\u00020MH\u0002J\b\u0010W\u001a\u00020MH\u0002J\u0010\u0010X\u001a\u00020M2\u0006\u0010Y\u001a\u00020\u001cH\u0002J\b\u0010Z\u001a\u00020MH\u0002J\u0018\u0010[\u001a\u00020\u001c2\u0006\u0010\\\u001a\u00020]2\u0006\u0010^\u001a\u00020_H\u0002J\b\u0010`\u001a\u00020MH\u0002J\u0010\u0010a\u001a\u00020M2\u0006\u0010b\u001a\u00020\u0014H\u0002J\b\u0010c\u001a\u00020MH\u0002J\b\u0010d\u001a\u00020MH\u0002J\b\u0010e\u001a\u00020MH\u0002J\u0010\u0010f\u001a\u00020M2\u0006\u0010g\u001a\u00020\u0014H\u0002J\b\u0010h\u001a\u00020MH\u0002J\b\u0010i\u001a\u00020MH\u0002J\b\u0010j\u001a\u00020MH\u0002J\u000e\u0010k\u001a\b\u0012\u0004\u0012\u00020\u00140lH\u0002J\u0018\u0010m\u001a\u00020M2\u0006\u0010n\u001a\u00020!2\u0006\u0010o\u001a\u00020\u001cH\u0002J\u0010\u0010p\u001a\u00020M2\u0006\u0010n\u001a\u00020!H\u0002J\b\u0010q\u001a\u00020\u0014H\u0002J\u0018\u0010r\u001a\u00020]2\u0006\u0010s\u001a\u00020t2\u0006\u0010u\u001a\u00020]H\u0002J\u0010\u0010v\u001a\u00020M2\u0006\u0010n\u001a\u00020!H\u0002J\u0010\u0010w\u001a\u00020M2\u0006\u0010x\u001a\u00020?H\u0002J\u0018\u0010y\u001a\u00020M2\u0006\u0010z\u001a\u00020\u00142\u0006\u0010{\u001a\u00020\u001cH\u0002J\b\u0010|\u001a\u00020MH\u0002J\b\u0010}\u001a\u00020MH\u0002J\u0010\u0010~\u001a\u00020M2\u0006\u0010\u007f\u001a\u00020\u001cH\u0002J\t\u0010\u0080\u0001\u001a\u00020MH\u0002J\t\u0010\u0081\u0001\u001a\u00020MH\u0002J\u0016\u0010\u0082\u0001\u001a\b\u0012\u0004\u0012\u00020!0 H\u0082@¢\u0006\u0003\u0010\u0083\u0001J\u0016\u0010\u0084\u0001\u001a\b\u0012\u0004\u0012\u00020!0 H\u0082@¢\u0006\u0003\u0010\u0083\u0001J\u0019\u0010\u0085\u0001\u001a\u00020M2\u0006\u0010z\u001a\u00020\u00142\u0006\u0010{\u001a\u00020\u001cH\u0002J\u0011\u0010\u0086\u0001\u001a\u00020M2\u0006\u0010n\u001a\u00020!H\u0002J\u001a\u0010\u0087\u0001\u001a\u00020M2\u0006\u0010x\u001a\u00020?2\u0007\u0010\u0088\u0001\u001a\u00020EH\u0002J\t\u0010\u0089\u0001\u001a\u00020MH\u0002J\u001b\u0010\u008a\u0001\u001a\u00020M2\u0007\u0010\u0088\u0001\u001a\u00020E2\u0007\u0010\u008b\u0001\u001a\u00020\u0014H\u0002J\u001a\u0010\u008c\u0001\u001a\u00020M2\u0006\u0010x\u001a\u00020?2\u0007\u0010\u008d\u0001\u001a\u00020EH\u0002R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082.¢\u0006\u0002\n\u0000R\u001d\u0010\r\u001a\u0004\u0018\u00010\u000e8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0011\u0010\u0012\u001a\u0004\b\u000f\u0010\u0010R\u001b\u0010\u0013\u001a\u00020\u00148BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0017\u0010\u0012\u001a\u0004\b\u0015\u0010\u0016R\u001d\u0010\u0018\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001a\u0010\u0012\u001a\u0004\b\u0019\u0010\u0016R\u001b\u0010\u001b\u001a\u00020\u001c8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001e\u0010\u0012\u001a\u0004\b\u001b\u0010\u001dR\u0014\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020!0 X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u001b\u0010#\u001a\u00020$8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b'\u0010\u0012\u001a\u0004\b%\u0010&R\u001b\u0010(\u001a\u00020)8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b,\u0010\u0012\u001a\u0004\b*\u0010+R\u000e\u0010-\u001a\u00020.X\u0082.¢\u0006\u0002\n\u0000R\u0012\u0010/\u001a\u000600R\u00020\u0000X\u0082.¢\u0006\u0002\n\u0000R\u0012\u00101\u001a\u000602j\u0002`3X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00104\u001a\u0004\u0018\u000105X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00106\u001a\u0004\u0018\u000107X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00108\u001a\u00020\u001cX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020:X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020<X\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010=\u001a\u0012\u0012\u0004\u0012\u00020?0>j\b\u0012\u0004\u0012\u00020?`@X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010A\u001a\u0010\u0012\f\u0012\n C*\u0004\u0018\u00010\u00140\u00140BX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0094\u0001"}, d2 = {"Lcom/gunes/tv/ChannelSearchFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;", "keyPreviewPopup", "Landroid/widget/PopupWindow;", "contentWrapper", "Landroid/widget/FrameLayout;", "mainActivity", "Lcom/gunes/tv/MainActivity;", "getMainActivity", "()Lcom/gunes/tv/MainActivity;", "mainActivity$delegate", "Lkotlin/Lazy;", "contentType", "", "getContentType", "()Ljava/lang/String;", "contentType$delegate", "selectedCategory", "getSelectedCategory", "selectedCategory$delegate", "isGeneralSearch", "", "()Z", "isGeneralSearch$delegate", "allChannelsPool", "", "Lcom/gunes/tv/Channel;", "activeSearchCategoryFilter", "historyManager", "Lcom/gunes/tv/SearchHistoryManager;", "getHistoryManager", "()Lcom/gunes/tv/SearchHistoryManager;", "historyManager$delegate", "playerViewModel", "Lcom/gunes/tv/PlayerViewModel;", "getPlayerViewModel", "()Lcom/gunes/tv/PlayerViewModel;", "playerViewModel$delegate", "searchAdapter", "Lcom/gunes/tv/ChannelAdapter;", "keyboardAdapter", "Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;", "currentQuery", "Ljava/lang/StringBuilder;", "Lkotlin/text/StringBuilder;", "searchJob", "Lkotlinx/coroutines/Job;", "voiceRecognizer", "Lcom/gunes/tv/VoiceSearchRecognizer;", "isVoiceListening", "gson", "Lcom/google/gson/Gson;", "keyboardMode", "Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;", "keyboardKeys", "Ljava/util/ArrayList;", "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;", "Lkotlin/collections/ArrayList;", "voicePermissionLauncher", "Landroidx/activity/result/ActivityResultLauncher;", "kotlin.jvm.PlatformType", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "", "view", "onDestroyView", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "applyInitialFocus", "focusFirstKeyboardKey", "setupUI", "setupSearchInput", "setupToggleKeyboardButton", "applyKeyboardTypeMode", "initialSetup", "setupHardwareKeyListener", "handleHardwareKey", "keyCode", "", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "setupHistoryChips", "showHistoryOptionsDialog", "selectedQuery", "setupSearchCategoryChips", "setupBackButton", "refreshKeyboardKeys", "addKeyboardActionKeys", "modeLabel", "switchKeyboardMode", "setupKeyboardRecyclerView", "setupResultsRecyclerView", "loadFavoriteIds", "", "handleFavoriteToggle", TvContractCompat.PARAM_CHANNEL, "isFavorite", "handleChannelLongClick", "getFavoritesPreferenceKey", "calculateBestSpanCount", "context", "Landroid/content/Context;", "columnWidthDp", "handleChannelClick", "handleKeyClick", "key", "replaceQuery", SearchIntents.EXTRA_QUERY, "saveToHistory", "startVoiceSearch", "launchVoiceSearch", "setVoiceListening", "listening", "updateSearchDisplay", "loadSearchPoolAsync", "loadGeneralSearchPool", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getEffectiveSearchPool", "performSearch", "saveToRecentlyWatched", "handleKeyLongClick", "anchorView", "pulseSearchQueryView", "showKeyPreviewBubble", "charText", "showAlternateCharPicker", "anchor", "KeyModel", "KeyType", "KeyboardMode", "GridSpacingItemDecoration", "KeyboardAdapter", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ChannelSearchFragment extends Fragment {
    private static final String ARG_CONTENT_TYPE = "content_type";
    private static final String ARG_IS_GENERAL_SEARCH = "is_general_search";
    private static final String ARG_SELECTED_CATEGORY = "selected_category";
    private static final String TAG = "ChannelSearchFragment";
    private FragmentChannelSearchBinding _binding;
    private FrameLayout contentWrapper;
    private boolean isVoiceListening;
    private PopupWindow keyPreviewPopup;
    private KeyboardAdapter keyboardAdapter;
    private ChannelAdapter searchAdapter;
    private Job searchJob;
    private final ActivityResultLauncher<String> voicePermissionLauncher;
    private VoiceSearchRecognizer voiceRecognizer;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    /* JADX INFO: renamed from: mainActivity$delegate, reason: from kotlin metadata */
    private final Lazy mainActivity = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda32
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return ChannelSearchFragment.mainActivity_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: contentType$delegate, reason: from kotlin metadata */
    private final Lazy contentType = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda34
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return ChannelSearchFragment.contentType_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: selectedCategory$delegate, reason: from kotlin metadata */
    private final Lazy selectedCategory = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda35
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return ChannelSearchFragment.selectedCategory_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: isGeneralSearch$delegate, reason: from kotlin metadata */
    private final Lazy isGeneralSearch = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda36
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return Boolean.valueOf(ChannelSearchFragment.isGeneralSearch_delegate$lambda$0(this.f$0));
        }
    });
    private List<Channel> allChannelsPool = CollectionsKt.emptyList();
    private String activeSearchCategoryFilter = "all";

    /* JADX INFO: renamed from: historyManager$delegate, reason: from kotlin metadata */
    private final Lazy historyManager = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda37
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return ChannelSearchFragment.historyManager_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: playerViewModel$delegate, reason: from kotlin metadata */
    private final Lazy playerViewModel = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda38
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return ChannelSearchFragment.playerViewModel_delegate$lambda$0(this.f$0);
        }
    });
    private StringBuilder currentQuery = new StringBuilder();
    private final Gson gson = new Gson();
    private KeyboardMode keyboardMode = KeyboardMode.LETTERS;
    private final ArrayList<KeyModel> keyboardKeys = new ArrayList<>();

    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\n\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006j\u0002\b\u0007j\u0002\b\bj\u0002\b\tj\u0002\b\n¨\u0006\u000b"}, d2 = {"Lcom/gunes/tv/ChannelSearchFragment$KeyType;", "", "<init>", "(Ljava/lang/String;I)V", "CHAR", "SPACE", "BACKSPACE", "CLEAR", "MODE_SWITCH", "VOICE", "SPACER", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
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

    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0005\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005¨\u0006\u0006"}, d2 = {"Lcom/gunes/tv/ChannelSearchFragment$KeyboardMode;", "", "<init>", "(Ljava/lang/String;I)V", "LETTERS", "SYMBOLS", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum KeyboardMode {
        LETTERS,
        SYMBOLS;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<KeyboardMode> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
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

    /* JADX INFO: renamed from: com.gunes.tv.ChannelSearchFragment$getEffectiveSearchPool$1, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelSearchFragment", f = "ChannelSearchFragment.kt", i = {}, l = {1113}, m = "getEffectiveSearchPool", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelSearchFragment.this.getEffectiveSearchPool(this);
        }
    }

    public ChannelSearchFragment() {
        ActivityResultLauncher<String> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.RequestPermission(), new ActivityResultCallback() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda39
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                ChannelSearchFragment.voicePermissionLauncher$lambda$0(this.f$0, (Boolean) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResult(...)");
        this.voicePermissionLauncher = activityResultLauncherRegisterForActivityResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final FragmentChannelSearchBinding getBinding() {
        FragmentChannelSearchBinding fragmentChannelSearchBinding = this._binding;
        Intrinsics.checkNotNull(fragmentChannelSearchBinding);
        return fragmentChannelSearchBinding;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MainActivity getMainActivity() {
        return (MainActivity) this.mainActivity.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MainActivity mainActivity_delegate$lambda$0(ChannelSearchFragment channelSearchFragment) {
        FragmentActivity activity = channelSearchFragment.getActivity();
        if (activity instanceof MainActivity) {
            return (MainActivity) activity;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String contentType_delegate$lambda$0(ChannelSearchFragment channelSearchFragment) {
        String string;
        Bundle arguments = channelSearchFragment.getArguments();
        return (arguments == null || (string = arguments.getString("content_type")) == null) ? "live" : string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getContentType() {
        return (String) this.contentType.getValue();
    }

    private final String getSelectedCategory() {
        return (String) this.selectedCategory.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String selectedCategory_delegate$lambda$0(ChannelSearchFragment channelSearchFragment) {
        Bundle arguments = channelSearchFragment.getArguments();
        if (arguments != null) {
            return arguments.getString(ARG_SELECTED_CATEGORY);
        }
        return null;
    }

    private final boolean isGeneralSearch() {
        return ((Boolean) this.isGeneralSearch.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean isGeneralSearch_delegate$lambda$0(ChannelSearchFragment channelSearchFragment) {
        Bundle arguments = channelSearchFragment.getArguments();
        if (arguments != null) {
            return arguments.getBoolean(ARG_IS_GENERAL_SEARCH, false);
        }
        return false;
    }

    private final SearchHistoryManager getHistoryManager() {
        return (SearchHistoryManager) this.historyManager.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final SearchHistoryManager historyManager_delegate$lambda$0(ChannelSearchFragment channelSearchFragment) {
        String str;
        String contentType = channelSearchFragment.getContentType();
        if (Intrinsics.areEqual(contentType, "radio")) {
            str = "radio_history";
        } else {
            str = Intrinsics.areEqual(contentType, "all") ? "general_history" : "channel_history";
        }
        Context contextRequireContext = channelSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        return new SearchHistoryManager(contextRequireContext, str);
    }

    private final PlayerViewModel getPlayerViewModel() {
        return (PlayerViewModel) this.playerViewModel.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PlayerViewModel playerViewModel_delegate$lambda$0(ChannelSearchFragment channelSearchFragment) {
        FragmentActivity activity = channelSearchFragment.getActivity();
        Intrinsics.checkNotNull(activity, "null cannot be cast to non-null type com.gunes.tv.MainActivity");
        return ((MainActivity) activity).getPlayerViewModel$app_release();
    }

    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\b\u0018\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B=\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00030\t\u0012\b\b\u0002\u0010\n\u001a\u00020\u0007¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0005HÆ\u0003J\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u0007HÆ\u0003¢\u0006\u0002\u0010\u0012J\u000f\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u00030\tHÆ\u0003J\t\u0010\u001e\u001a\u00020\u0007HÆ\u0003JH\u0010\u001f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00030\t2\b\b\u0002\u0010\n\u001a\u00020\u0007HÆ\u0001¢\u0006\u0002\u0010 J\u0013\u0010!\u001a\u00020\"2\b\u0010#\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010$\u001a\u00020\u0007HÖ\u0001J\t\u0010%\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\n\n\u0002\u0010\u0013\u001a\u0004\b\u0011\u0010\u0012R\u0017\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00030\t¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\n\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0013\u0010\u0018\u001a\u0004\u0018\u00010\u00038F¢\u0006\u0006\u001a\u0004\b\u0019\u0010\u000e¨\u0006&"}, d2 = {"Lcom/gunes/tv/ChannelSearchFragment$KeyModel;", "", Constants.ScionAnalytics.PARAM_LABEL, "", "type", "Lcom/gunes/tv/ChannelSearchFragment$KeyType;", "iconRes", "", "altChars", "", "spanSize", "<init>", "(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;I)V", "getLabel", "()Ljava/lang/String;", "getType", "()Lcom/gunes/tv/ChannelSearchFragment$KeyType;", "getIconRes", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getAltChars", "()Ljava/util/List;", "getSpanSize", "()I", "altLabel", "getAltLabel", "component1", "component2", "component3", "component4", "component5", "copy", "(Ljava/lang/String;Lcom/gunes/tv/ChannelSearchFragment$KeyType;Ljava/lang/Integer;Ljava/util/List;I)Lcom/gunes/tv/ChannelSearchFragment$KeyModel;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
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
    public static final void voicePermissionLauncher$lambda$0(ChannelSearchFragment channelSearchFragment, Boolean granted) {
        Intrinsics.checkNotNullParameter(granted, "granted");
        if (granted.booleanValue()) {
            channelSearchFragment.launchVoiceSearch();
        } else {
            Toast.makeText(channelSearchFragment.getContext(), R.string.toast_voice_search_permission_denied, 0).show();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        FrameLayout frameLayout = new FrameLayout(requireContext());
        frameLayout.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
        this.contentWrapper = frameLayout;
        this._binding = FragmentChannelSearchBinding.inflate(inflater, frameLayout, false);
        FrameLayout frameLayout2 = this.contentWrapper;
        FrameLayout frameLayout3 = null;
        if (frameLayout2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("contentWrapper");
            frameLayout2 = null;
        }
        frameLayout2.addView(getBinding().getRoot());
        FrameLayout frameLayout4 = this.contentWrapper;
        if (frameLayout4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("contentWrapper");
        } else {
            frameLayout3 = frameLayout4;
        }
        return frameLayout3;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        setupUI();
        applyInitialFocus();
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

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onConfigurationChanged(newConfig);
        FrameLayout frameLayout = this.contentWrapper;
        FrameLayout frameLayout2 = null;
        if (frameLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("contentWrapper");
            frameLayout = null;
        }
        frameLayout.removeAllViews();
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(requireContext());
        FrameLayout frameLayout3 = this.contentWrapper;
        if (frameLayout3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("contentWrapper");
            frameLayout3 = null;
        }
        this._binding = FragmentChannelSearchBinding.inflate(layoutInflaterFrom, frameLayout3, false);
        FrameLayout frameLayout4 = this.contentWrapper;
        if (frameLayout4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("contentWrapper");
        } else {
            frameLayout2 = frameLayout4;
        }
        frameLayout2.addView(getBinding().getRoot());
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
            getBinding().tvSearchQuery.post(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ChannelSearchFragment.applyInitialFocus$lambda$0(this.f$0);
                }
            });
        } else {
            focusFirstKeyboardKey();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applyInitialFocus$lambda$0(ChannelSearchFragment channelSearchFragment) {
        if (channelSearchFragment._binding == null) {
            return;
        }
        channelSearchFragment.getBinding().tvSearchQuery.requestFocus();
        Object systemService = channelSearchFragment.requireContext().getSystemService("input_method");
        InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
        if (inputMethodManager != null) {
            inputMethodManager.showSoftInput(channelSearchFragment.getBinding().tvSearchQuery, 1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void focusFirstKeyboardKey() {
        getBinding().keyboardRecycler.post(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda48
            @Override // java.lang.Runnable
            public final void run() {
                ChannelSearchFragment.focusFirstKeyboardKey$lambda$0(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void focusFirstKeyboardKey$lambda$0(final ChannelSearchFragment channelSearchFragment) {
        if (channelSearchFragment._binding == null) {
            return;
        }
        RecyclerView.LayoutManager layoutManager = channelSearchFragment.getBinding().keyboardRecycler.getLayoutManager();
        View viewFindViewByPosition = layoutManager != null ? layoutManager.findViewByPosition(0) : null;
        if (viewFindViewByPosition != null && viewFindViewByPosition.isFocusable()) {
            viewFindViewByPosition.requestFocus();
        } else {
            channelSearchFragment.getBinding().keyboardRecycler.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.gunes.tv.ChannelSearchFragment$focusFirstKeyboardKey$1$1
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

    private final void setupUI() {
        String string;
        setupKeyboardRecyclerView();
        setupResultsRecyclerView();
        setupBackButton();
        setupSearchInput();
        setupToggleKeyboardButton();
        setupHistoryChips();
        setupHardwareKeyListener();
        applyKeyboardTypeMode(true);
        setupSearchCategoryChips();
        getBinding().tvSearchQuery.setText(this.currentQuery.toString());
        getBinding().btnClearQuery.setVisibility(this.currentQuery.length() > 0 ? 0 : 8);
        if (isGeneralSearch()) {
            String contentType = getContentType();
            if (Intrinsics.areEqual(contentType, "radio")) {
                string = getString(R.string.ui_tum_radyolarda_ara);
            } else {
                string = Intrinsics.areEqual(contentType, "all") ? getString(R.string.search_hint_all) : getString(R.string.ui_tum_kanallarda_ara);
            }
            Intrinsics.checkNotNull(string);
            getBinding().tvSearchQuery.setHint(string);
            loadSearchPoolAsync();
        } else if (getSelectedCategory() != null) {
            getBinding().tvSearchQuery.setHint(getString(R.string.search_hint_in_category_format, getSelectedCategory()));
        }
        if (this.currentQuery.length() > 0) {
            String string2 = this.currentQuery.toString();
            Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
            performSearch(string2, false);
        }
    }

    private final void setupSearchInput() {
        EditText tvSearchQuery = getBinding().tvSearchQuery;
        Intrinsics.checkNotNullExpressionValue(tvSearchQuery, "tvSearchQuery");
        tvSearchQuery.addTextChangedListener(new TextWatcher() { // from class: com.gunes.tv.ChannelSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1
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
        getBinding().tvSearchQuery.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda11
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return ChannelSearchFragment.setupSearchInput$lambda$1(this.f$0, textView, i, keyEvent);
            }
        });
        getBinding().tvSearchQuery.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda22
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                ChannelSearchFragment.setupSearchInput$lambda$2(this.f$0, view, z);
            }
        });
        getBinding().tvSearchQuery.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda33
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return ChannelSearchFragment.setupSearchInput$lambda$3(this.f$0, view, i, keyEvent);
            }
        });
        getBinding().btnClearQuery.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda44
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChannelSearchFragment.setupSearchInput$lambda$4(this.f$0, view);
            }
        });
        getBinding().btnClearQuery.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda46
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                ChannelSearchFragment.setupSearchInput$lambda$5(this.f$0, view, z);
            }
        });
        getBinding().btnClearQuery.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda47
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return ChannelSearchFragment.setupSearchInput$lambda$6(this.f$0, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSearchInput$lambda$1(ChannelSearchFragment channelSearchFragment, TextView textView, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        if (i != 3 && i != 6 && (keyEvent == null || keyEvent.getKeyCode() != 66 || keyEvent.getAction() != 0)) {
            return false;
        }
        String string = channelSearchFragment.currentQuery.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        String string2 = StringsKt.trim((CharSequence) string).toString();
        if (string2.length() > 0) {
            channelSearchFragment.performSearch(string2, true);
        }
        Object systemService = channelSearchFragment.requireContext().getSystemService("input_method");
        ChannelAdapter channelAdapter = null;
        InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(channelSearchFragment.getBinding().tvSearchQuery.getWindowToken(), 0);
        }
        if (channelSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
            ChannelAdapter channelAdapter2 = channelSearchFragment.searchAdapter;
            if (channelAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
            } else {
                channelAdapter = channelAdapter2;
            }
            if (channelAdapter.getItemCount() > 0) {
                RecyclerView.LayoutManager layoutManager = channelSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                    channelSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                } else {
                    viewFindViewByPosition.requestFocus();
                }
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSearchInput$lambda$2(ChannelSearchFragment channelSearchFragment, View view, boolean z) {
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = channelSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iAccent = appColors.accent(contextRequireContext);
        if (z) {
            channelSearchFragment.getBinding().layoutSearchInput.setBackgroundTintList(ColorStateList.valueOf(iAccent));
            channelSearchFragment.getBinding().layoutSearchInput.animate().scaleX(1.02f).scaleY(1.02f).setDuration(150L).start();
            SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
            Context contextRequireContext2 = channelSearchFragment.requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext2, "requireContext(...)");
            if (searchKeyboardPreference.isSystemKeyboard(contextRequireContext2)) {
                Object systemService = channelSearchFragment.requireContext().getSystemService("input_method");
                InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
                if (inputMethodManager != null) {
                    inputMethodManager.showSoftInput(channelSearchFragment.getBinding().tvSearchQuery, 1);
                    return;
                }
                return;
            }
            return;
        }
        channelSearchFragment.getBinding().layoutSearchInput.setBackgroundTintList(null);
        channelSearchFragment.getBinding().layoutSearchInput.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSearchInput$lambda$3(ChannelSearchFragment channelSearchFragment, View view, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        Editable text;
        if (keyEvent.getAction() == 0) {
            if (i == 21 && channelSearchFragment.getBinding().tvSearchQuery.getSelectionStart() == 0) {
                channelSearchFragment.getBinding().btnBack.requestFocus();
                return true;
            }
            if (i == 22 && (text = channelSearchFragment.getBinding().tvSearchQuery.getText()) != null && channelSearchFragment.getBinding().tvSearchQuery.getSelectionEnd() == text.length()) {
                if (channelSearchFragment.getBinding().btnClearQuery.getVisibility() == 0) {
                    channelSearchFragment.getBinding().btnClearQuery.requestFocus();
                } else {
                    channelSearchFragment.getBinding().btnToggleKeyboard.requestFocus();
                }
                return true;
            }
            if (i == 20) {
                if (channelSearchFragment.getBinding().keyboardRecycler.getVisibility() == 0) {
                    channelSearchFragment.focusFirstKeyboardKey();
                } else if (channelSearchFragment.getBinding().layoutHistory.getVisibility() == 0 && channelSearchFragment.getBinding().chipGroupHistory.getChildCount() > 0) {
                    View childAt = channelSearchFragment.getBinding().chipGroupHistory.getChildAt(0);
                    if (childAt != null) {
                        childAt.requestFocus();
                    }
                } else if (channelSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
                    ChannelAdapter channelAdapter = channelSearchFragment.searchAdapter;
                    if (channelAdapter == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                        channelAdapter = null;
                    }
                    if (channelAdapter.getItemCount() > 0) {
                        RecyclerView.LayoutManager layoutManager = channelSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                            channelSearchFragment.getBinding().searchResultsRecycler.requestFocus();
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
    public static final void setupSearchInput$lambda$4(ChannelSearchFragment channelSearchFragment, View view) {
        StringsKt.clear(channelSearchFragment.currentQuery);
        channelSearchFragment.getBinding().tvSearchQuery.setText("");
        channelSearchFragment.getBinding().btnClearQuery.setVisibility(8);
        channelSearchFragment.performSearch("", false);
        SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext = channelSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (searchKeyboardPreference.isSystemKeyboard(contextRequireContext)) {
            channelSearchFragment.getBinding().tvSearchQuery.requestFocus();
        } else {
            channelSearchFragment.focusFirstKeyboardKey();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSearchInput$lambda$5(ChannelSearchFragment channelSearchFragment, View view, boolean z) {
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = channelSearchFragment.requireContext();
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
    public static final boolean setupSearchInput$lambda$6(ChannelSearchFragment channelSearchFragment, View view, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        if (keyEvent.getAction() == 0) {
            switch (i) {
                case 20:
                    if (channelSearchFragment.getBinding().keyboardRecycler.getVisibility() == 0) {
                        channelSearchFragment.focusFirstKeyboardKey();
                    } else if (channelSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
                        ChannelAdapter channelAdapter = channelSearchFragment.searchAdapter;
                        if (channelAdapter == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                            channelAdapter = null;
                        }
                        if (channelAdapter.getItemCount() > 0) {
                            RecyclerView.LayoutManager layoutManager = channelSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                            if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                                channelSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                            } else {
                                viewFindViewByPosition.requestFocus();
                            }
                        }
                    }
                    return true;
                case 21:
                    channelSearchFragment.getBinding().tvSearchQuery.requestFocus();
                    return true;
                case 22:
                    channelSearchFragment.getBinding().btnToggleKeyboard.requestFocus();
                    return true;
            }
        }
        return false;
    }

    private final void setupToggleKeyboardButton() {
        getBinding().btnToggleKeyboard.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChannelSearchFragment.setupToggleKeyboardButton$lambda$0(this.f$0, view);
            }
        });
        getBinding().btnToggleKeyboard.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda5
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                ChannelSearchFragment.setupToggleKeyboardButton$lambda$1(this.f$0, view, z);
            }
        });
        getBinding().btnToggleKeyboard.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda6
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return ChannelSearchFragment.setupToggleKeyboardButton$lambda$2(this.f$0, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupToggleKeyboardButton$lambda$0(ChannelSearchFragment channelSearchFragment, View view) {
        String str;
        int i;
        SearchKeyboardPreference searchKeyboardPreference = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext = channelSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        if (!Intrinsics.areEqual(searchKeyboardPreference.getKeyboardType(contextRequireContext), "system")) {
            str = "system";
        } else {
            str = SearchKeyboardPreference.TYPE_APP;
        }
        SearchKeyboardPreference searchKeyboardPreference2 = SearchKeyboardPreference.INSTANCE;
        Context contextRequireContext2 = channelSearchFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext2, "requireContext(...)");
        searchKeyboardPreference2.setKeyboardType(contextRequireContext2, str);
        channelSearchFragment.applyKeyboardTypeMode(false);
        if (Intrinsics.areEqual(str, "system")) {
            i = R.string.keyboard_switched_to_system;
        } else {
            i = R.string.keyboard_switched_to_app;
        }
        Toast.makeText(channelSearchFragment.getContext(), i, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupToggleKeyboardButton$lambda$1(ChannelSearchFragment channelSearchFragment, View view, boolean z) {
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = channelSearchFragment.requireContext();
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
    public static final boolean setupToggleKeyboardButton$lambda$2(ChannelSearchFragment channelSearchFragment, View view, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        if (keyEvent.getAction() == 0) {
            if (i == 20) {
                if (channelSearchFragment.getBinding().keyboardRecycler.getVisibility() == 0) {
                    channelSearchFragment.focusFirstKeyboardKey();
                } else if (channelSearchFragment.getBinding().layoutHistory.getVisibility() == 0 && channelSearchFragment.getBinding().chipGroupHistory.getChildCount() > 0) {
                    View childAt = channelSearchFragment.getBinding().chipGroupHistory.getChildAt(0);
                    if (childAt != null) {
                        childAt.requestFocus();
                    }
                } else if (channelSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
                    ChannelAdapter channelAdapter = channelSearchFragment.searchAdapter;
                    if (channelAdapter == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                        channelAdapter = null;
                    }
                    if (channelAdapter.getItemCount() > 0) {
                        RecyclerView.LayoutManager layoutManager = channelSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                            channelSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                        } else {
                            viewFindViewByPosition.requestFocus();
                        }
                    }
                }
                return true;
            }
            if (i == 21) {
                if (channelSearchFragment.getBinding().btnClearQuery.getVisibility() == 0) {
                    channelSearchFragment.getBinding().btnClearQuery.requestFocus();
                } else {
                    channelSearchFragment.getBinding().tvSearchQuery.requestFocus();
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
            getBinding().tvSearchQuery.post(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda43
                @Override // java.lang.Runnable
                public final void run() {
                    ChannelSearchFragment.applyKeyboardTypeMode$lambda$0(this.f$0, inputMethodManager);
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
    public static final void applyKeyboardTypeMode$lambda$0(ChannelSearchFragment channelSearchFragment, InputMethodManager inputMethodManager) {
        if (channelSearchFragment._binding == null) {
            return;
        }
        channelSearchFragment.getBinding().tvSearchQuery.requestFocus();
        if (inputMethodManager != null) {
            inputMethodManager.showSoftInput(channelSearchFragment.getBinding().tvSearchQuery, 1);
        }
    }

    private final void setupHardwareKeyListener() {
        View.OnKeyListener onKeyListener = new View.OnKeyListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda17
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return ChannelSearchFragment.setupHardwareKeyListener$lambda$0(this.f$0, view, i, keyEvent);
            }
        };
        getBinding().getRoot().setFocusable(false);
        getBinding().getRoot().setFocusableInTouchMode(false);
        getBinding().keyboardRecycler.setOnKeyListener(onKeyListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupHardwareKeyListener$lambda$0(ChannelSearchFragment channelSearchFragment, View view, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0) {
            return false;
        }
        Intrinsics.checkNotNull(keyEvent);
        return channelSearchFragment.handleHardwareKey(i, keyEvent);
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
            chip.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda49
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ChannelSearchFragment.setupHistoryChips$lambda$0$0$0(this.f$0, str, view);
                }
            });
            Chip chip2 = chip;
            RemoteLongPressHandlerKt.setConsistentLongClickListener(chip2, new Function1() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda50
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(ChannelSearchFragment.setupHistoryChips$lambda$0$0$1(this.f$0, str, (View) obj));
                }
            });
            RemoteLongPressHandlerKt.enableRemoteLongClickFallback$default(chip2, null, null, 3, null);
            chip.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda1
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    ChannelSearchFragment.setupHistoryChips$lambda$0$0$2(chip, iAccent, iSurface, view, z);
                }
            });
            chip.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda2
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                    return ChannelSearchFragment.setupHistoryChips$lambda$0$0$3(this.f$0, view, i, keyEvent);
                }
            });
            chipGroup.addView(chip2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupHistoryChips$lambda$0$0$0(ChannelSearchFragment channelSearchFragment, String str, View view) {
        StringsKt.clear(channelSearchFragment.currentQuery);
        channelSearchFragment.currentQuery.append(str);
        channelSearchFragment.getBinding().tvSearchQuery.setText(str);
        channelSearchFragment.getBinding().tvSearchQuery.setSelection(str.length());
        channelSearchFragment.getBinding().btnClearQuery.setVisibility(0);
        channelSearchFragment.performSearch(str, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupHistoryChips$lambda$0$0$1(ChannelSearchFragment channelSearchFragment, String str, View it) {
        Intrinsics.checkNotNullParameter(it, "it");
        channelSearchFragment.showHistoryOptionsDialog(str);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupHistoryChips$lambda$0$0$2(Chip chip, int i, int i2, View view, boolean z) {
        if (z) {
            chip.setChipBackgroundColor(ColorStateList.valueOf(i));
            view.animate().scaleX(1.1f).scaleY(1.1f).setDuration(150L).start();
        } else {
            chip.setChipBackgroundColor(ColorStateList.valueOf(i2));
            view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupHistoryChips$lambda$0$0$3(ChannelSearchFragment channelSearchFragment, View view, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        int action = keyEvent.getAction();
        int i2 = 0;
        if (action != 0) {
            return false;
        }
        ChannelAdapter channelAdapter = null;
        if (i == 19) {
            if (channelSearchFragment.getBinding().keyboardRecycler.getVisibility() != 0) {
                channelSearchFragment.getBinding().tvSearchQuery.requestFocus();
            } else {
                Iterator<KeyModel> it = channelSearchFragment.keyboardKeys.iterator();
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
                int iIntValue = numValueOf != null ? numValueOf.intValue() : channelSearchFragment.keyboardKeys.size() - 1;
                RecyclerView.LayoutManager layoutManager = channelSearchFragment.getBinding().keyboardRecycler.getLayoutManager();
                View viewFindViewByPosition2 = layoutManager != null ? layoutManager.findViewByPosition(iIntValue) : null;
                if (viewFindViewByPosition2 != null) {
                    viewFindViewByPosition2.requestFocus();
                } else {
                    channelSearchFragment.focusFirstKeyboardKey();
                }
            }
            return true;
        }
        if (i == 20 && channelSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
            ChannelAdapter channelAdapter2 = channelSearchFragment.searchAdapter;
            if (channelAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
            } else {
                channelAdapter = channelAdapter2;
            }
            if (channelAdapter.getItemCount() > 0) {
                RecyclerView.LayoutManager layoutManager2 = channelSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                if (layoutManager2 == null || (viewFindViewByPosition = layoutManager2.findViewByPosition(0)) == null) {
                    channelSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                } else {
                    viewFindViewByPosition.requestFocus();
                }
                return true;
            }
        }
        return false;
    }

    private final void showHistoryOptionsDialog(final String selectedQuery) {
        new AlertDialog.Builder(requireContext()).setTitle(R.string.dialog_history_options_title).setItems(new String[]{getString(R.string.dialog_history_delete_one_format, selectedQuery), getString(R.string.dialog_history_delete_all)}, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda31
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ChannelSearchFragment.showHistoryOptionsDialog$lambda$0(this.f$0, selectedQuery, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showHistoryOptionsDialog$lambda$0(ChannelSearchFragment channelSearchFragment, String str, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(dialogInterface, "<unused var>");
        if (i == 0) {
            channelSearchFragment.getHistoryManager().removeSearch(str);
            channelSearchFragment.setupHistoryChips();
        } else {
            if (i != 1) {
                return;
            }
            channelSearchFragment.getHistoryManager().clearHistory();
            channelSearchFragment.setupHistoryChips();
        }
    }

    private final void setupSearchCategoryChips() {
        if (!Intrinsics.areEqual(getContentType(), "all")) {
            HorizontalScrollView horizontalScrollView = getBinding().scrollSearchCategories;
            if (horizontalScrollView != null) {
                horizontalScrollView.setVisibility(8);
                return;
            }
            return;
        }
        HorizontalScrollView horizontalScrollView2 = getBinding().scrollSearchCategories;
        if (horizontalScrollView2 != null) {
            horizontalScrollView2.setVisibility(0);
        }
        TextView textView = getBinding().chipSearchAll;
        if (textView != null) {
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ChannelSearchFragment.setupSearchCategoryChips$lambda$4(this.f$0, view);
                }
            });
        }
        TextView textView2 = getBinding().chipSearchChannels;
        if (textView2 != null) {
            textView2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ChannelSearchFragment.setupSearchCategoryChips$lambda$5(this.f$0, view);
                }
            });
        }
        TextView textView3 = getBinding().chipSearchVod;
        if (textView3 != null) {
            textView3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda10
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ChannelSearchFragment.setupSearchCategoryChips$lambda$6(this.f$0, view);
                }
            });
        }
        TextView textView4 = getBinding().chipSearchRadio;
        if (textView4 != null) {
            textView4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda12
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ChannelSearchFragment.setupSearchCategoryChips$lambda$7(this.f$0, view);
                }
            });
        }
        TextView textView5 = getBinding().chipSearchWeb;
        if (textView5 != null) {
            textView5.setVisibility(8);
        }
        setupSearchCategoryChips$updateChipsUI(this);
    }

    private static final void setupSearchCategoryChips$updateChipsUI(ChannelSearchFragment channelSearchFragment) {
        int i;
        int iText;
        Pair[] pairArr = new Pair[4];
        TextView textView = channelSearchFragment.getBinding().chipSearchAll;
        pairArr[0] = textView != null ? TuplesKt.to(textView, "all") : null;
        TextView textView2 = channelSearchFragment.getBinding().chipSearchChannels;
        pairArr[1] = textView2 != null ? TuplesKt.to(textView2, "channels") : null;
        TextView textView3 = channelSearchFragment.getBinding().chipSearchVod;
        pairArr[2] = textView3 != null ? TuplesKt.to(textView3, "vod") : null;
        TextView textView4 = channelSearchFragment.getBinding().chipSearchRadio;
        pairArr[3] = textView4 != null ? TuplesKt.to(textView4, "radio") : null;
        for (Pair pair : CollectionsKt.listOfNotNull((Object[]) pairArr)) {
            TextView textView5 = (TextView) pair.component1();
            boolean zAreEqual = Intrinsics.areEqual(channelSearchFragment.activeSearchCategoryFilter, (String) pair.component2());
            if (zAreEqual) {
                i = R.drawable.bg_badge_live;
            } else {
                i = R.drawable.channel_card_selector;
            }
            textView5.setBackgroundResource(i);
            if (zAreEqual) {
                iText = -1;
            } else {
                AppColors appColors = AppColors.INSTANCE;
                Context context = textView5.getContext();
                Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
                iText = appColors.text(context);
            }
            textView5.setTextColor(iText);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSearchCategoryChips$lambda$4(ChannelSearchFragment channelSearchFragment, View view) {
        channelSearchFragment.activeSearchCategoryFilter = "all";
        setupSearchCategoryChips$updateChipsUI(channelSearchFragment);
        String string = channelSearchFragment.currentQuery.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        channelSearchFragment.performSearch(string, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSearchCategoryChips$lambda$5(ChannelSearchFragment channelSearchFragment, View view) {
        channelSearchFragment.activeSearchCategoryFilter = "channels";
        setupSearchCategoryChips$updateChipsUI(channelSearchFragment);
        String string = channelSearchFragment.currentQuery.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        channelSearchFragment.performSearch(string, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSearchCategoryChips$lambda$6(ChannelSearchFragment channelSearchFragment, View view) {
        channelSearchFragment.activeSearchCategoryFilter = "vod";
        setupSearchCategoryChips$updateChipsUI(channelSearchFragment);
        String string = channelSearchFragment.currentQuery.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        channelSearchFragment.performSearch(string, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupSearchCategoryChips$lambda$7(ChannelSearchFragment channelSearchFragment, View view) {
        channelSearchFragment.activeSearchCategoryFilter = "radio";
        setupSearchCategoryChips$updateChipsUI(channelSearchFragment);
        String string = channelSearchFragment.currentQuery.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        channelSearchFragment.performSearch(string, false);
    }

    private final void setupBackButton() {
        getBinding().btnBack.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChannelSearchFragment.setupBackButton$lambda$0(this.f$0, view);
            }
        });
        getBinding().btnBack.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda23
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                ChannelSearchFragment.setupBackButton$lambda$1(this.f$0, view, z);
            }
        });
        getBinding().btnBack.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda24
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return ChannelSearchFragment.setupBackButton$lambda$2(this.f$0, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupBackButton$lambda$0(ChannelSearchFragment channelSearchFragment, View view) {
        channelSearchFragment.getParentFragmentManager().popBackStack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupBackButton$lambda$1(ChannelSearchFragment channelSearchFragment, View view, boolean z) {
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = channelSearchFragment.requireContext();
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
    public static final boolean setupBackButton$lambda$2(ChannelSearchFragment channelSearchFragment, View view, int i, KeyEvent keyEvent) {
        View viewFindViewByPosition;
        if (keyEvent.getAction() == 0) {
            if (i == 20) {
                if (channelSearchFragment.getBinding().keyboardRecycler.getVisibility() == 0) {
                    channelSearchFragment.focusFirstKeyboardKey();
                } else if (channelSearchFragment.getBinding().layoutHistory.getVisibility() == 0 && channelSearchFragment.getBinding().chipGroupHistory.getChildCount() > 0) {
                    View childAt = channelSearchFragment.getBinding().chipGroupHistory.getChildAt(0);
                    if (childAt != null) {
                        childAt.requestFocus();
                    }
                } else if (channelSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
                    ChannelAdapter channelAdapter = channelSearchFragment.searchAdapter;
                    if (channelAdapter == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                        channelAdapter = null;
                    }
                    if (channelAdapter.getItemCount() > 0) {
                        RecyclerView.LayoutManager layoutManager = channelSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                        if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                            channelSearchFragment.getBinding().searchResultsRecycler.requestFocus();
                        } else {
                            viewFindViewByPosition.requestFocus();
                        }
                    }
                }
                return true;
            }
            if (i == 22) {
                channelSearchFragment.getBinding().tvSearchQuery.requestFocus();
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
                getBinding().keyboardRecycler.post(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda7
                    @Override // java.lang.Runnable
                    public final void run() {
                        ChannelSearchFragment.switchKeyboardMode$lambda$1(this.f$0, i);
                    }
                });
            }
            i++;
        }
        i = -1;
        getBinding().keyboardRecycler.post(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                ChannelSearchFragment.switchKeyboardMode$lambda$1(this.f$0, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void switchKeyboardMode$lambda$1(ChannelSearchFragment channelSearchFragment, int i) {
        if (channelSearchFragment._binding == null) {
            return;
        }
        if (i < 0) {
            i = 0;
        }
        RecyclerView.LayoutManager layoutManager = channelSearchFragment.getBinding().keyboardRecycler.getLayoutManager();
        View viewFindViewByPosition = layoutManager != null ? layoutManager.findViewByPosition(i) : null;
        if (viewFindViewByPosition != null) {
            viewFindViewByPosition.requestFocus();
        } else {
            channelSearchFragment.focusFirstKeyboardKey();
        }
    }

    private final void setupKeyboardRecyclerView() {
        refreshKeyboardKeys();
        this.keyboardAdapter = new KeyboardAdapter(this, this.keyboardKeys, new Function1() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda19
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelSearchFragment.setupKeyboardRecyclerView$lambda$0(this.f$0, (ChannelSearchFragment.KeyModel) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda20
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return ChannelSearchFragment.setupKeyboardRecyclerView$lambda$1(this.f$0, (ChannelSearchFragment.KeyModel) obj, (View) obj2);
            }
        });
        GridLayoutManager gridLayoutManager = new GridLayoutManager(getContext(), 20);
        gridLayoutManager.setSpanSizeLookup(new GridLayoutManager.SpanSizeLookup() { // from class: com.gunes.tv.ChannelSearchFragment.setupKeyboardRecyclerView.3
            @Override // androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanSize(int position) {
                KeyModel keyModel = (KeyModel) CollectionsKt.getOrNull(ChannelSearchFragment.this.keyboardKeys, position);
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
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupKeyboardRecyclerView$lambda$0(ChannelSearchFragment channelSearchFragment, KeyModel keyModel) {
        Intrinsics.checkNotNullParameter(keyModel, "keyModel");
        channelSearchFragment.handleKeyClick(keyModel);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupKeyboardRecyclerView$lambda$1(ChannelSearchFragment channelSearchFragment, KeyModel keyModel, View anchorView) {
        Intrinsics.checkNotNullParameter(keyModel, "keyModel");
        Intrinsics.checkNotNullParameter(anchorView, "anchorView");
        channelSearchFragment.handleKeyLongClick(keyModel, anchorView);
        return Unit.INSTANCE;
    }

    private final void setupResultsRecyclerView() {
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iCalculateBestSpanCount = calculateBestSpanCount(contextRequireContext, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA);
        ChannelAdapter channelAdapter = new ChannelAdapter(new ArrayList(), new Function1() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda40
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelSearchFragment.setupResultsRecyclerView$lambda$0(this.f$0, (Channel) obj);
            }
        }, new Function2() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda41
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return ChannelSearchFragment.setupResultsRecyclerView$lambda$1(this.f$0, (Channel) obj, ((Boolean) obj2).booleanValue());
            }
        }, new Function1() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda42
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelSearchFragment.setupResultsRecyclerView$lambda$2(this.f$0, (Channel) obj);
            }
        }, false, null, null, 112, null);
        this.searchAdapter = channelAdapter;
        channelAdapter.setFavoriteChannelIds$app_release(loadFavoriteIds());
        RecyclerView recyclerView = getBinding().searchResultsRecycler;
        recyclerView.setLayoutManager(new GridLayoutManager(recyclerView.getContext(), iCalculateBestSpanCount));
        ChannelAdapter channelAdapter2 = this.searchAdapter;
        if (channelAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
            channelAdapter2 = null;
        }
        recyclerView.setAdapter(channelAdapter2);
        recyclerView.setHasFixedSize(true);
        while (recyclerView.getItemDecorationCount() > 0) {
            recyclerView.removeItemDecorationAt(0);
        }
        recyclerView.addItemDecoration(new GridSpacingItemDecoration(iCalculateBestSpanCount, 2, true));
        recyclerView.addOnChildAttachStateChangeListener(new ChannelSearchFragment$setupResultsRecyclerView$4$1(recyclerView, iCalculateBestSpanCount, this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupResultsRecyclerView$lambda$0(ChannelSearchFragment channelSearchFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        channelSearchFragment.handleChannelClick(channel);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupResultsRecyclerView$lambda$1(ChannelSearchFragment channelSearchFragment, Channel channel, boolean z) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        channelSearchFragment.handleFavoriteToggle(channel, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupResultsRecyclerView$lambda$2(ChannelSearchFragment channelSearchFragment, Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "channel");
        channelSearchFragment.handleChannelLongClick(channel);
        return Unit.INSTANCE;
    }

    private final Set<String> loadFavoriteIds() {
        String string = requireContext().getSharedPreferences("favorites", 0).getString(getFavoritesPreferenceKey(), null);
        if (string == null) {
            return SetsKt.emptySet();
        }
        try {
            List list = (List) this.gson.fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.ChannelSearchFragment$loadFavoriteIds$type$1
            }.getType());
            if (list != null) {
                List list2 = list;
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                Iterator it = list2.iterator();
                while (it.hasNext()) {
                    arrayList.add(((Channel) it.next()).getId());
                }
                Set<String> set = CollectionsKt.toSet(arrayList);
                if (set != null) {
                    return set;
                }
            }
            return SetsKt.emptySet();
        } catch (Exception unused) {
            return SetsKt.emptySet();
        }
    }

    private final void handleFavoriteToggle(Channel channel, boolean isFavorite) {
        ArrayList arrayList;
        MainActivity mainActivity;
        SharedPreferences sharedPreferences = requireContext().getSharedPreferences("favorites", 0);
        String favoritesPreferenceKey = getFavoritesPreferenceKey();
        ChannelAdapter channelAdapter = null;
        String string = sharedPreferences.getString(favoritesPreferenceKey, null);
        Type type = new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.ChannelSearchFragment$handleFavoriteToggle$type$1
        }.getType();
        if (string != null) {
            try {
                List list = (List) this.gson.fromJson(string, type);
                if (list == null || (arrayList = CollectionsKt.toMutableList((Collection) list)) == null) {
                    arrayList = new ArrayList();
                }
            } catch (Exception unused) {
                arrayList = new ArrayList();
            }
        } else {
            arrayList = new ArrayList();
        }
        Iterator it = arrayList.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(((Channel) it.next()).getId(), channel.getId())) {
                break;
            } else {
                i++;
            }
        }
        if (isFavorite && i == -1) {
            arrayList.add(0, channel);
        } else if (!isFavorite && i != -1) {
            arrayList.remove(i);
        }
        sharedPreferences.edit().putString(favoritesPreferenceKey, this.gson.toJson(arrayList)).apply();
        if (!Intrinsics.areEqual(getContentType(), "radio") && (mainActivity = getMainActivity()) != null) {
            MainActivityTvHomeKt.refreshFavoritesChannel(mainActivity);
        }
        ChannelAdapter channelAdapter2 = this.searchAdapter;
        if (channelAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
        } else {
            channelAdapter = channelAdapter2;
        }
        List list2 = arrayList;
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
        Iterator it2 = list2.iterator();
        while (it2.hasNext()) {
            arrayList2.add(((Channel) it2.next()).getId());
        }
        channelAdapter.updateFavoriteIds(CollectionsKt.toSet(arrayList2));
    }

    private final void handleChannelLongClick(final Channel channel) {
        ChannelAdapter channelAdapter = this.searchAdapter;
        if (channelAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
            channelAdapter = null;
        }
        ChannelActionMenuKt.showLiveChannelActionMenu$default(this, channel, getContentType(), null, channelAdapter.getFavoriteChannelIds$app_release().contains(channel.getId()), new Function1() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelSearchFragment.handleChannelLongClick$lambda$0(this.f$0, channel, ((Boolean) obj).booleanValue());
            }
        }, null, 36, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit handleChannelLongClick$lambda$0(ChannelSearchFragment channelSearchFragment, Channel channel, boolean z) {
        channelSearchFragment.handleFavoriteToggle(channel, z);
        return Unit.INSTANCE;
    }

    private final String getFavoritesPreferenceKey() {
        if (Intrinsics.areEqual(getContentType(), "radio")) {
            return "global_radio_favorites";
        }
        return "global_tv_favorites";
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

    private final void handleChannelClick(Channel channel) {
        Integer intOrNull;
        String youtube_channel_id;
        int iIntValue = -1;
        if (Intrinsics.areEqual(channel.getStream_type(), "vod") || StringsKt.startsWith$default(channel.getUrl(), "vod://", false, 2, (Object) null)) {
            if (!StringsKt.isBlank(this.currentQuery)) {
                SearchHistoryManager historyManager = getHistoryManager();
                String string = this.currentQuery.toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                historyManager.saveSearch(string);
            }
            List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(channel.getUrl(), (CharSequence) "vod://"), new String[]{"/"}, false, 0, 6, (Object) null);
            String str = (String) CollectionsKt.getOrNull(listSplit$default, 0);
            if (str != null && (intOrNull = StringsKt.toIntOrNull(str)) != null) {
                iIntValue = intOrNull.intValue();
            }
            String strSubstringAfter$default = (String) CollectionsKt.getOrNull(listSplit$default, 1);
            if (strSubstringAfter$default == null) {
                strSubstringAfter$default = StringsKt.substringAfter$default(channel.getId(), "vod_" + iIntValue + "_", (String) null, 2, (Object) null);
            }
            getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).replace(R.id.main_content, VodDetailFragment.INSTANCE.newInstance(iIntValue, strSubstringAfter$default)).addToBackStack(null).commit();
            return;
        }
        if (!StringsKt.isBlank(this.currentQuery)) {
            SearchHistoryManager historyManager2 = getHistoryManager();
            String string2 = this.currentQuery.toString();
            Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
            historyManager2.saveSearch(string2);
        }
        saveToRecentlyWatched(channel);
        MainActivity mainActivity = getMainActivity();
        if (mainActivity == null) {
            return;
        }
        if (Intrinsics.areEqual(channel.getStream_type(), "youtube") && (youtube_channel_id = channel.getYoutube_channel_id()) != null && !StringsKt.isBlank(youtube_channel_id)) {
            mainActivity.fetchAndPlayYouTubeLiveStream(channel.getYoutube_channel_id(), channel.getName());
            return;
        }
        MainActivityNotificationKt.showPlaybackNotification(mainActivity, channel.getName(), channel.getUrl(), channel.getLogo());
        ChannelAdapter channelAdapter = this.searchAdapter;
        if (channelAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
            channelAdapter = null;
        }
        List<Channel> channels$app_release = channelAdapter.getChannels$app_release();
        Iterator<Channel> it = channels$app_release.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                i = -1;
                break;
            } else if (Intrinsics.areEqual(it.next().getId(), channel.getId())) {
                break;
            } else {
                i++;
            }
        }
        Integer numValueOf = Integer.valueOf(i);
        if (numValueOf.intValue() == -1) {
            numValueOf = null;
        }
        int iIntValue2 = numValueOf != null ? numValueOf.intValue() : 0;
        HashMap map = new HashMap();
        String userAgent = channel.getUserAgent();
        if (userAgent != null) {
            if (StringsKt.isBlank(userAgent)) {
                userAgent = null;
            }
            if (userAgent != null) {
            }
        }
        String referrer = channel.getReferrer();
        if (referrer != null) {
            if (StringsKt.isBlank(referrer)) {
                referrer = null;
            }
            if (referrer != null) {
            }
        }
        String origin = channel.getOrigin();
        if (origin != null) {
            if (StringsKt.isBlank(origin)) {
                origin = null;
            }
            if (origin != null) {
            }
        }
        String cookie = channel.getCookie();
        if (cookie != null) {
            if (StringsKt.isBlank(cookie)) {
                cookie = null;
            }
            if (cookie != null) {
                map.put(HttpHeaders.COOKIE, cookie);
            }
        }
        List<Channel> list = channels$app_release;
        PlayerViewModel.load$default(getPlayerViewModel(), new ChannelGenerator(!list.isEmpty() ? new ArrayList(list) : CollectionsKt.arrayListOf(channel), iIntValue2), !map.isEmpty() ? map : null, Intrinsics.areEqual(getContentType(), "radio"), null, 8, null);
        getParentFragmentManager().beginTransaction().setCustomAnimations(android.R.anim.fade_in, android.R.anim.fade_out, android.R.anim.fade_in, android.R.anim.fade_out).hide(this).add(R.id.main_content, PlayerFragment.Companion.newInstance$default(PlayerFragment.INSTANCE, null, 1, null)).addToBackStack(null).commit();
    }

    private final void handleKeyClick(KeyModel key) {
        switch (WhenMappings.$EnumSwitchMapping$0[key.getType().ordinal()]) {
            case 1:
                this.currentQuery.append(key.getLabel());
                break;
            case 2:
                this.currentQuery.append(" ");
                break;
            case 3:
                if (this.currentQuery.length() > 0) {
                    StringBuilder sb = this.currentQuery;
                    sb.deleteCharAt(sb.length() - 1);
                }
                Unit unit = Unit.INSTANCE;
                break;
            case 4:
                StringsKt.clear(this.currentQuery);
                break;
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
        updateSearchDisplay();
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
        VoiceSearchRecognizer voiceSearchRecognizer2 = new VoiceSearchRecognizer(context, string, TAG, new Function2() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda28
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return ChannelSearchFragment.launchVoiceSearch$lambda$0(this.f$0, (String) obj, ((Boolean) obj2).booleanValue());
            }
        }, new Function0() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda29
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return ChannelSearchFragment.launchVoiceSearch$lambda$1(context);
            }
        }, new Function1() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda30
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ChannelSearchFragment.launchVoiceSearch$lambda$2(this.f$0, ((Boolean) obj).booleanValue());
            }
        });
        voiceSearchRecognizer2.start();
        this.voiceRecognizer = voiceSearchRecognizer2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit launchVoiceSearch$lambda$0(ChannelSearchFragment channelSearchFragment, String query, boolean z) {
        Intrinsics.checkNotNullParameter(query, "query");
        if (channelSearchFragment._binding != null) {
            channelSearchFragment.replaceQuery(query, z);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit launchVoiceSearch$lambda$1(Context context) {
        Toast.makeText(context, R.string.toast_voice_search_unavailable, 0).show();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit launchVoiceSearch$lambda$2(ChannelSearchFragment channelSearchFragment, boolean z) {
        channelSearchFragment.setVoiceListening(z);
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

    /* JADX INFO: renamed from: com.gunes.tv.ChannelSearchFragment$loadSearchPoolAsync$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelSearchFragment$loadSearchPoolAsync$1", f = "ChannelSearchFragment.kt", i = {}, l = {AnalyticsListener.EVENT_AUDIO_TRACK_RELEASED}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05651 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C05651(Continuation<? super C05651> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return ChannelSearchFragment.this.new C05651(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05651) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = ChannelSearchFragment.this.loadGeneralSearchPool(this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            ChannelSearchFragment.this.allChannelsPool = (List) obj;
            if (ChannelSearchFragment.this.currentQuery.length() > 0) {
                ChannelSearchFragment channelSearchFragment = ChannelSearchFragment.this;
                String string = channelSearchFragment.currentQuery.toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                channelSearchFragment.performSearch(string, false);
            }
            return Unit.INSTANCE;
        }
    }

    private final void loadSearchPoolAsync() {
        if (this.allChannelsPool.isEmpty()) {
            LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C05651(null), 3, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelSearchFragment$loadGeneralSearchPool$2, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/Channel;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelSearchFragment$loadGeneralSearchPool$2", f = "ChannelSearchFragment.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2}, l = {1073, 1086, 1088}, m = "invokeSuspend", n = {"$this$withContext", "context", "activity", "pool", "targetProviders", "providerIds", "$this$invokeSuspend_u24lambda_u245", "$i$a$-runCatching-ChannelSearchFragment$loadGeneralSearchPool$2$3", "$this$withContext", "context", "activity", "pool", "targetProviders", "providerIds", "$this$invokeSuspend_u24lambda_u247", "$i$a$-runCatching-ChannelSearchFragment$loadGeneralSearchPool$2$5", "$this$withContext", "context", "activity", "pool", "targetProviders", "providerIds", "$this$invokeSuspend_u24lambda_u247", "userLists", "$this$forEach$iv", "element$iv", "summary", "$i$a$-runCatching-ChannelSearchFragment$loadGeneralSearchPool$2$5", "$i$f$forEach", "$i$a$-forEach-ChannelSearchFragment$loadGeneralSearchPool$2$5$1"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$7", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$10", "L$11", "I$0", "I$1", "I$2"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Channel>>, Object> {
        int I$0;
        int I$1;
        int I$2;
        private /* synthetic */ Object L$0;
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

        AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = ChannelSearchFragment.this.new AnonymousClass2(continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends Channel>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<Channel>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<Channel>> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:100:0x02a3 A[Catch: all -> 0x0080, TryCatch #0 {all -> 0x0080, blocks: (B:8:0x0046, B:104:0x0306, B:105:0x030e, B:107:0x0314, B:109:0x0324, B:98:0x029d, B:100:0x02a3, B:112:0x0332, B:13:0x0073, B:97:0x0289, B:93:0x024b), top: B:134:0x0012 }] */
        /* JADX WARN: Code duplicated, block: B:103:0x0304  */
        /* JADX WARN: Code duplicated, block: B:107:0x0314 A[Catch: all -> 0x0080, TryCatch #0 {all -> 0x0080, blocks: (B:8:0x0046, B:104:0x0306, B:105:0x030e, B:107:0x0314, B:109:0x0324, B:98:0x029d, B:100:0x02a3, B:112:0x0332, B:13:0x0073, B:97:0x0289, B:93:0x024b), top: B:134:0x0012 }] */
        /* JADX WARN: Code duplicated, block: B:109:0x0324 A[Catch: all -> 0x0080, TryCatch #0 {all -> 0x0080, blocks: (B:8:0x0046, B:104:0x0306, B:105:0x030e, B:107:0x0314, B:109:0x0324, B:98:0x029d, B:100:0x02a3, B:112:0x0332, B:13:0x0073, B:97:0x0289, B:93:0x024b), top: B:134:0x0012 }] */
        /* JADX WARN: Code duplicated, block: B:139:0x032b A[SYNTHETIC] */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r13v2 */
        /* JADX WARN: Type inference failed for: r13v25 */
        /* JADX WARN: Type inference failed for: r13v26 */
        /* JADX WARN: Type inference failed for: r13v27 */
        /* JADX WARN: Type inference failed for: r13v3, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r13v4 */
        /* JADX WARN: Type inference failed for: r4v0 */
        /* JADX WARN: Type inference failed for: r4v1 */
        /* JADX WARN: Type inference failed for: r4v2, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r4v25 */
        /* JADX WARN: Type inference failed for: r4v33 */
        /* JADX WARN: Type inference failed for: r4v34 */
        /* JADX WARN: Type inference failed for: r4v35 */
        /* JADX WARN: Type inference failed for: r4v36 */
        /* JADX WARN: Type inference failed for: r4v37 */
        /* JADX WARN: Type inference failed for: r4v38 */
        /* JADX WARN: Type inference failed for: r4v39 */
        /* JADX WARN: Type inference failed for: r4v4 */
        /* JADX WARN: Type inference failed for: r7v2 */
        /* JADX WARN: Type inference failed for: r7v27 */
        /* JADX WARN: Type inference failed for: r7v4 */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:103:0x0304 -> B:104:0x0306). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r21) {
            /*
                Method dump skipped, instruction units count: 992
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.ChannelSearchFragment.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object loadGeneralSearchPool(Continuation<? super List<Channel>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object getEffectiveSearchPool(Continuation<? super List<Channel>> continuation) {
        AnonymousClass1 anonymousClass1;
        List<Channel> listEmptyList;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object objLoadGeneralSearchPool = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objLoadGeneralSearchPool);
            if (isGeneralSearch()) {
                if (!this.allChannelsPool.isEmpty()) {
                    return this.allChannelsPool;
                }
                anonymousClass1.label = 1;
                objLoadGeneralSearchPool = loadGeneralSearchPool(anonymousClass1);
                if (objLoadGeneralSearchPool == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                MainActivity mainActivity = getMainActivity();
                if (mainActivity == null || (listEmptyList = mainActivity.getAllChannels()) == null) {
                    listEmptyList = CollectionsKt.emptyList();
                }
                if (getSelectedCategory() == null) {
                    return listEmptyList;
                }
                String string = getString(R.string.search_bucket_other);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                ArrayList arrayList = new ArrayList();
                for (Object obj : listEmptyList) {
                    Channel channel = (Channel) obj;
                    String category = channel.getCategory();
                    if (StringsKt.isBlank(category)) {
                        String country = channel.getCountry();
                        if (StringsKt.isBlank(country)) {
                            country = string;
                        }
                        category = country;
                    }
                    if (Intrinsics.areEqual(category, getSelectedCategory())) {
                        arrayList.add(obj);
                    }
                }
                return arrayList;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(objLoadGeneralSearchPool);
        }
        List<Channel> list = (List) objLoadGeneralSearchPool;
        this.allChannelsPool = list;
        return list;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void performSearch(String query, boolean saveToHistory) {
        Job job = this.searchJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        if (saveToHistory && !StringsKt.isBlank(query)) {
            getHistoryManager().saveSearch(query);
            setupHistoryChips();
        }
        if (query.length() != 0) {
            this.searchJob = BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new C05661(query, null), 3, null);
            return;
        }
        ChannelAdapter channelAdapter = this.searchAdapter;
        if (channelAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
            channelAdapter = null;
        }
        ChannelAdapter.updateChannels$default(channelAdapter, CollectionsKt.emptyList(), null, 2, null);
        getBinding().tvNoResults.setVisibility(8);
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelSearchFragment$performSearch$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelSearchFragment$performSearch$1", f = "ChannelSearchFragment.kt", i = {1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2}, l = {1146, 1149, 1172}, m = "invokeSuspend", n = {"searchPool", "searchPool", "liveResults", "trimmedQuery", "rawTerms", "term1", "term2", "term3", "v1", "v2", "v3"}, s = {"L$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9"}, v = 1)
    static final class C05661 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $query;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05661(String str, Continuation<? super C05661> continuation) {
            super(2, continuation);
            this.$query = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return ChannelSearchFragment.this.new C05661(this.$query, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05661) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:102:0x037e  */
        /* JADX WARN: Code duplicated, block: B:103:0x0383  */
        /* JADX WARN: Code duplicated, block: B:111:0x02c5 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:60:0x0270  */
        /* JADX WARN: Code duplicated, block: B:62:0x0275  */
        /* JADX WARN: Code duplicated, block: B:65:0x027b  */
        /* JADX WARN: Code duplicated, block: B:69:0x0284  */
        /* JADX WARN: Code duplicated, block: B:72:0x028b  */
        /* JADX WARN: Code duplicated, block: B:75:0x029e  */
        /* JADX WARN: Code duplicated, block: B:77:0x02b6  */
        /* JADX WARN: Code duplicated, block: B:81:0x02cd  */
        /* JADX WARN: Code duplicated, block: B:83:0x02d3  */
        /* JADX WARN: Code duplicated, block: B:86:0x02f6  */
        /* JADX WARN: Code duplicated, block: B:88:0x02f9  */
        /* JADX WARN: Code duplicated, block: B:90:0x0301  */
        /* JADX WARN: Code duplicated, block: B:92:0x030f  */
        /* JADX WARN: Code duplicated, block: B:94:0x0323  */
        /* JADX WARN: Code duplicated, block: B:95:0x0333  */
        /* JADX WARN: Code duplicated, block: B:97:0x0350  */
        /* JADX WARN: Code duplicated, block: B:99:0x0372  */
        /* JADX WARN: Code restructure failed: missing block: B:18:0x00a2, code lost:
        
            if (r11 == r1) goto L46;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r50) {
            /*
                Method dump skipped, instruction units count: 910
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.ChannelSearchFragment.C05661.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    private final void saveToRecentlyWatched(final Channel channel) {
        Pair pair;
        ArrayList arrayList;
        if (Intrinsics.areEqual(getContentType(), "radio")) {
            pair = TuplesKt.to("recently_watched_radios", "recently_watched_radios");
        } else {
            pair = TuplesKt.to("recently_watched", "recently_watched_channels");
        }
        String str = (String) pair.component1();
        String str2 = (String) pair.component2();
        SharedPreferences sharedPreferences = requireContext().getSharedPreferences(str, 0);
        Intrinsics.checkNotNullExpressionValue(sharedPreferences, "getSharedPreferences(...)");
        Type type = new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.ChannelSearchFragment$saveToRecentlyWatched$listType$1
        }.getType();
        try {
            String string = sharedPreferences.getString(str2, null);
            if (string != null) {
                Object objFromJson = this.gson.fromJson(string, type);
                Intrinsics.checkNotNullExpressionValue(objFromJson, "fromJson(...)");
                arrayList = CollectionsKt.toMutableList((Collection) objFromJson);
            } else {
                arrayList = new ArrayList();
            }
        } catch (Exception unused) {
            arrayList = new ArrayList();
        }
        CollectionsKt.removeAll(arrayList, new Function1() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda25
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(ChannelSearchFragment.saveToRecentlyWatched$lambda$0(channel, (Channel) obj));
            }
        });
        arrayList.add(0, channel);
        sharedPreferences.edit().putString(str2, this.gson.toJson(CollectionsKt.take(arrayList, 20))).apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean saveToRecentlyWatched$lambda$0(Channel channel, Channel it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getId(), channel.getId());
    }

    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
    @Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ(\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0013"}, d2 = {"Lcom/gunes/tv/ChannelSearchFragment$GridSpacingItemDecoration;", "Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;", "spanCount", "", "spacing", "includeEdge", "", "<init>", "(IIZ)V", "getItemOffsets", "", "outRect", "Landroid/graphics/Rect;", "view", "Landroid/view/View;", "parent", "Landroidx/recyclerview/widget/RecyclerView;", RemoteConfigConstants.ResponseFieldKey.STATE, "Landroidx/recyclerview/widget/RecyclerView$State;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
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

    private final void handleKeyLongClick(KeyModel key, View anchorView) {
        int i = WhenMappings.$EnumSwitchMapping$0[key.getType().ordinal()];
        if (i != 1) {
            if (i == 3 && this.currentQuery.length() > 0) {
                StringsKt.clear(this.currentQuery);
                updateSearchDisplay();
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
        getBinding().tvSearchQuery.animate().scaleX(1.08f).scaleY(1.08f).setDuration(120L).withEndAction(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda45
            @Override // java.lang.Runnable
            public final void run() {
                ChannelSearchFragment.pulseSearchQueryView$lambda$0(this.f$0);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void pulseSearchQueryView$lambda$0(ChannelSearchFragment channelSearchFragment) {
        channelSearchFragment.getBinding().tvSearchQuery.animate().scaleX(1.0f).scaleY(1.0f).setDuration(120L).start();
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
        anchorView.animate().scaleX(1.22f).scaleY(1.22f).setDuration(130L).withEndAction(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                ChannelSearchFragment.showKeyPreviewBubble$lambda$3(anchorView);
            }
        }).start();
        try {
            popupWindow2.showAsDropDown(anchorView, width, i2);
            frameLayout.setScaleX(0.5f);
            frameLayout.setScaleY(0.5f);
            frameLayout.setAlpha(0.0f);
            frameLayout.setTranslationY(16 * f);
            frameLayout.animate().scaleX(1.15f).scaleY(1.15f).translationY(0.0f).alpha(1.0f).setDuration(140L).withEndAction(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda27
                @Override // java.lang.Runnable
                public final void run() {
                    ChannelSearchFragment.showKeyPreviewBubble$lambda$4(frameLayout, f, popupWindow2);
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
        frameLayout.animate().scaleX(1.0f).scaleY(1.0f).setDuration(80L).withEndAction(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                ChannelSearchFragment.showKeyPreviewBubble$lambda$4$0(frameLayout, f, popupWindow);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showKeyPreviewBubble$lambda$4$0(FrameLayout frameLayout, float f, final PopupWindow popupWindow) {
        frameLayout.animate().alpha(0.0f).translationY((-12) * f).setDuration(220L).setStartDelay(350L).withEndAction(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                ChannelSearchFragment.showKeyPreviewBubble$lambda$4$0$0(popupWindow);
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
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda14
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ChannelSearchFragment.showAlternateCharPicker$lambda$2$0$1(this.f$0, str, popupWindow, view);
                }
            });
            button.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda15
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    ChannelSearchFragment.showAlternateCharPicker$lambda$2$0$2(view, z);
                }
            });
            linearLayout.addView(button);
            if (i == 0) {
                button.post(new Runnable() { // from class: com.gunes.tv.ChannelSearchFragment$$ExternalSyntheticLambda16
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
    public static final void showAlternateCharPicker$lambda$2$0$1(ChannelSearchFragment channelSearchFragment, String str, PopupWindow popupWindow, View view) {
        channelSearchFragment.currentQuery.append(str);
        channelSearchFragment.updateSearchDisplay();
        popupWindow.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showAlternateCharPicker$lambda$2$0$2(View view, boolean z) {
        view.setScaleX(z ? 1.1f : 1.0f);
        view.setScaleY(z ? 1.1f : 1.0f);
    }

    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
    @Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\b\u0086\u0004\u0018\u00002\u0010\u0012\f\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u0018BC\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\b\u0012\u0018\u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\t0\u000b¢\u0006\u0004\b\r\u0010\u000eJ \u0010\u000f\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J \u0010\u0014\u001a\u00020\t2\u000e\u0010\u0015\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u0013H\u0016J\b\u0010\u0017\u001a\u00020\u0013H\u0016R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\bX\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\t0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;", "Lcom/gunes/tv/ChannelSearchFragment;", UserMetadata.KEYDATA_FILENAME, "", "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;", "onKeyClick", "Lkotlin/Function1;", "", "onKeyLongClick", "Lkotlin/Function2;", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/ChannelSearchFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "", "onBindViewHolder", "holder", "position", "getItemCount", "KeyViewHolder", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public final class KeyboardAdapter extends RecyclerView.Adapter<KeyViewHolder> {
        private final List<KeyModel> keys;
        private final Function1<KeyModel, Unit> onKeyClick;
        private final Function2<KeyModel, View, Unit> onKeyLongClick;
        final /* synthetic */ ChannelSearchFragment this$0;

        /* JADX WARN: Multi-variable type inference failed */
        public KeyboardAdapter(ChannelSearchFragment channelSearchFragment, List<KeyModel> keys, Function1<? super KeyModel, Unit> onKeyClick, Function2<? super KeyModel, ? super View, Unit> onKeyLongClick) {
            Intrinsics.checkNotNullParameter(keys, "keys");
            Intrinsics.checkNotNullParameter(onKeyClick, "onKeyClick");
            Intrinsics.checkNotNullParameter(onKeyLongClick, "onKeyLongClick");
            this.this$0 = channelSearchFragment;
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

        /* JADX INFO: compiled from: ChannelSearchFragment.kt */
        @Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\b\u0010\u0013\u001a\u00020\u0010H\u0002J\b\u0010\u0014\u001a\u00020\u0010H\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "<init>", "(Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;Landroid/view/View;)V", TtmlNode.RUBY_CONTAINER, "Landroidx/constraintlayout/widget/ConstraintLayout;", "tvChar", "Landroid/widget/TextView;", "tvAlt", "ivIcon", "Landroid/widget/ImageView;", "pulseAnimator", "Landroid/animation/AnimatorSet;", "bind", "", "key", "Lcom/gunes/tv/ChannelSearchFragment$KeyModel;", "startPulse", "stopPulse", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public final class KeyViewHolder extends RecyclerView.ViewHolder {
            private final ConstraintLayout container;
            private final ImageView ivIcon;
            private AnimatorSet pulseAnimator;
            final /* synthetic */ KeyboardAdapter this$0;
            private final TextView tvAlt;
            private final TextView tvChar;

            /* JADX INFO: compiled from: ChannelSearchFragment.kt */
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
                AppColors appColors = AppColors.INSTANCE;
                Context context = this.itemView.getContext();
                Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
                final int iAccent = appColors.accent(context);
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
                    this.tvChar.setTextSize((key.getType() == KeyType.SPACE || key.getType() == KeyType.CLEAR || key.getType() == KeyType.MODE_SWITCH) ? 12.0f : 18.0f);
                }
                if (key.getType() == KeyType.VOICE && this.this$0.this$0.isVoiceListening) {
                    startPulse();
                }
                ConstraintLayout constraintLayout = this.container;
                final KeyboardAdapter keyboardAdapter = this.this$0;
                constraintLayout.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda0
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        ChannelSearchFragment.KeyboardAdapter.KeyViewHolder.bind$lambda$0(keyboardAdapter, key, view);
                    }
                });
                ConstraintLayout constraintLayout2 = this.container;
                final KeyboardAdapter keyboardAdapter2 = this.this$0;
                RemoteLongPressHandlerKt.setConsistentLongClickListener(constraintLayout2, new Function1() { // from class: com.gunes.tv.ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return Boolean.valueOf(ChannelSearchFragment.KeyboardAdapter.KeyViewHolder.bind$lambda$1(keyboardAdapter2, key, this, (View) obj));
                    }
                });
                RemoteLongPressHandlerKt.enableRemoteLongClickFallback$default(this.container, null, null, 3, null);
                ConstraintLayout constraintLayout3 = this.container;
                final ChannelSearchFragment channelSearchFragment = this.this$0.this$0;
                constraintLayout3.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2
                    @Override // android.view.View.OnFocusChangeListener
                    public final void onFocusChange(View view, boolean z) {
                        ChannelSearchFragment.KeyboardAdapter.KeyViewHolder.bind$lambda$2(key, channelSearchFragment, iAccent, view, z);
                    }
                });
                ConstraintLayout constraintLayout4 = this.container;
                final ChannelSearchFragment channelSearchFragment2 = this.this$0.this$0;
                constraintLayout4.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda3
                    @Override // android.view.View.OnKeyListener
                    public final boolean onKey(View view, int i2, KeyEvent keyEvent) {
                        return ChannelSearchFragment.KeyboardAdapter.KeyViewHolder.bind$lambda$3(this.f$0, channelSearchFragment2, view, i2, keyEvent);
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
            public static final void bind$lambda$2(KeyModel keyModel, ChannelSearchFragment channelSearchFragment, int i, View view, boolean z) {
                if (keyModel.getType() == KeyType.VOICE && channelSearchFragment.isVoiceListening) {
                    return;
                }
                if (z) {
                    view.setBackgroundTintList(ColorStateList.valueOf(i));
                    view.animate().scaleX(1.1f).scaleY(1.1f).setDuration(150L).start();
                } else {
                    view.setBackgroundTintList(null);
                    view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
                }
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final boolean bind$lambda$3(KeyViewHolder keyViewHolder, ChannelSearchFragment channelSearchFragment, View view, int i, KeyEvent keyEvent) {
                View viewFindViewByPosition;
                if (keyEvent.getAction() != 0) {
                    return false;
                }
                if (i != 19) {
                    if (i == 20 && keyViewHolder.getBindingAdapterPosition() >= channelSearchFragment.keyboardKeys.size() - 5) {
                        ChipGroup chipGroupHistory = channelSearchFragment.getBinding().chipGroupHistory;
                        Intrinsics.checkNotNullExpressionValue(chipGroupHistory, "chipGroupHistory");
                        if (channelSearchFragment.getBinding().layoutHistory.getVisibility() != 0 || chipGroupHistory.getChildCount() <= 0) {
                            if (channelSearchFragment.getBinding().searchResultsRecycler.getVisibility() == 0) {
                                ChannelAdapter channelAdapter = channelSearchFragment.searchAdapter;
                                if (channelAdapter == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("searchAdapter");
                                    channelAdapter = null;
                                }
                                if (channelAdapter.getItemCount() > 0) {
                                    RecyclerView.LayoutManager layoutManager = channelSearchFragment.getBinding().searchResultsRecycler.getLayoutManager();
                                    if (layoutManager == null || (viewFindViewByPosition = layoutManager.findViewByPosition(0)) == null) {
                                        channelSearchFragment.getBinding().searchResultsRecycler.requestFocus();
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
                        channelSearchFragment.getBinding().tvSearchQuery.requestFocus();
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

    /* JADX INFO: compiled from: ChannelSearchFragment.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J&\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\u00052\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010\r\u001a\u00020\u000eR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Lcom/gunes/tv/ChannelSearchFragment$Companion;", "", "<init>", "()V", "TAG", "", "ARG_CONTENT_TYPE", "ARG_SELECTED_CATEGORY", "ARG_IS_GENERAL_SEARCH", "newInstance", "Lcom/gunes/tv/ChannelSearchFragment;", "contentType", "selectedCategory", "isGeneralSearch", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ ChannelSearchFragment newInstance$default(Companion companion, String str, String str2, boolean z, int i, Object obj) {
            if ((i & 1) != 0) {
                str = "live";
            }
            if ((i & 2) != 0) {
                str2 = null;
            }
            if ((i & 4) != 0) {
                z = false;
            }
            return companion.newInstance(str, str2, z);
        }

        public final ChannelSearchFragment newInstance(String contentType, String selectedCategory, boolean isGeneralSearch) {
            Intrinsics.checkNotNullParameter(contentType, "contentType");
            ChannelSearchFragment channelSearchFragment = new ChannelSearchFragment();
            Bundle bundle = new Bundle();
            bundle.putString("content_type", contentType);
            if (selectedCategory != null) {
                bundle.putString(ChannelSearchFragment.ARG_SELECTED_CATEGORY, selectedCategory);
            }
            bundle.putBoolean(ChannelSearchFragment.ARG_IS_GENERAL_SEARCH, isGeneralSearch);
            channelSearchFragment.setArguments(bundle);
            return channelSearchFragment;
        }
    }
}
