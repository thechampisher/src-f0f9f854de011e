package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.os.Build;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.text.method.KeyListener;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.BaseRequestOptions;
import com.bumptech.glide.request.RequestOptions;
import com.google.android.material.textfield.TextInputEditText;
import com.gunes.tv.databinding.FragmentAddChannelToUserListBinding;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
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

/* JADX INFO: compiled from: AddChannelToUserListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000x\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0007\u0018\u0000 P2\u00020\u0001:\u0001PB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J$\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020+2\b\u0010,\u001a\u0004\u0018\u00010-2\b\u0010.\u001a\u0004\u0018\u00010/H\u0016J\u001a\u00100\u001a\u0002012\u0006\u00102\u001a\u00020)2\b\u0010.\u001a\u0004\u0018\u00010/H\u0016J\b\u00103\u001a\u000201H\u0016J\b\u00104\u001a\u000201H\u0002J\b\u00105\u001a\u000201H\u0002J\b\u00106\u001a\u000201H\u0002J\b\u00107\u001a\u000201H\u0002J\u0010\u00108\u001a\u0002012\u0006\u00109\u001a\u00020\rH\u0002J\b\u0010:\u001a\u000201H\u0002J\b\u0010;\u001a\u000201H\u0002J2\u0010<\u001a\u0002012\u0006\u0010=\u001a\u00020\r2\f\u0010>\u001a\b\u0012\u0004\u0012\u00020\r0\n2\u0012\u0010?\u001a\u000e\u0012\u0004\u0012\u00020A\u0012\u0004\u0012\u0002010@H\u0002J\b\u0010B\u001a\u000201H\u0002J\u0012\u0010C\u001a\u0002012\b\b\u0002\u0010D\u001a\u00020\u0013H\u0002J\b\u0010E\u001a\u000201H\u0002J\b\u0010F\u001a\u000201H\u0002J\b\u0010G\u001a\u000201H\u0002J\u001e\u0010H\u001a\u0002012\u0006\u0010I\u001a\u00020)2\f\u0010J\u001a\b\u0012\u0004\u0012\u00020\u00130KH\u0002J\u0010\u0010L\u001a\u0002012\u0006\u0010I\u001a\u00020)H\u0002J\b\u0010M\u001a\u000201H\u0002J\b\u0010N\u001a\u000201H\u0002J\n\u0010O\u001a\u0004\u0018\u00010\u0018H\u0002R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u001b\u0010\u0017\u001a\u00020\u00188BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001b\u0010\u001c\u001a\u0004\b\u0019\u0010\u001aR\u001b\u0010\u001d\u001a\u00020\r8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b \u0010\u001c\u001a\u0004\b\u001e\u0010\u001fR\u001d\u0010!\u001a\u0004\u0018\u00010\r8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b#\u0010\u001c\u001a\u0004\b\"\u0010\u001fR\u0016\u0010$\u001a\u0004\u0018\u00010%8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b&\u0010'¨\u0006Q"}, d2 = {"Lcom/gunes/tv/AddChannelToUserListFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;", "availableLists", "", "Lcom/gunes/tv/ManagedUserM3uListSummary;", "availableCategories", "", "selectedList", "selectedCategory", "channelNameKeyListener", "Landroid/text/method/KeyListener;", "isCreatingNewList", "", "isCreatingNewCategory", "listNameKeyListener", "categoryNameKeyListener", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "getChannel", "()Lcom/gunes/tv/Channel;", "channel$delegate", "Lkotlin/Lazy;", "contentType", "getContentType", "()Ljava/lang/String;", "contentType$delegate", "sourceProviderId", "getSourceProviderId", "sourceProviderId$delegate", "mainActivity", "Lcom/gunes/tv/MainActivity;", "getMainActivity", "()Lcom/gunes/tv/MainActivity;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "", "view", "onDestroyView", "bindChannelPreview", "setupListeners", "setupTvNavigation", "loadLists", "loadCategoriesForSelectedList", "filePath", "showListSelectionDialog", "showCategorySelectionDialog", "showSelectionDialog", TvContractCompat.ProgramColumns.COLUMN_TITLE, "options", "onSelected", "Lkotlin/Function1;", "", "switchToNewListMode", "switchToNewCategoryMode", "preserveExistingText", "refreshListInput", "refreshChannelNameInput", "refreshCategoryInput", "configureTvInputKeyboard", TvContractCompat.PARAM_INPUT, "isEditable", "Lkotlin/Function0;", "showKeyboardForInput", "commitTextInputs", "saveSelection", "readChannelArg", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AddChannelToUserListFragment extends Fragment {
    private static final String ARG_CHANNEL = "arg_channel";
    private static final String ARG_CONTENT_TYPE = "arg_content_type";
    private static final String ARG_SOURCE_PROVIDER_ID = "arg_source_provider_id";
    private FragmentAddChannelToUserListBinding _binding;
    private KeyListener categoryNameKeyListener;
    private KeyListener channelNameKeyListener;
    private boolean isCreatingNewCategory;
    private boolean isCreatingNewList;
    private KeyListener listNameKeyListener;
    private String selectedCategory;
    private ManagedUserM3uListSummary selectedList;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private List<ManagedUserM3uListSummary> availableLists = CollectionsKt.emptyList();
    private List<String> availableCategories = CollectionsKt.emptyList();

    /* JADX INFO: renamed from: channel$delegate, reason: from kotlin metadata */
    private final Lazy channel = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda8
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return AddChannelToUserListFragment.channel_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: contentType$delegate, reason: from kotlin metadata */
    private final Lazy contentType = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda9
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return AddChannelToUserListFragment.contentType_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: sourceProviderId$delegate, reason: from kotlin metadata */
    private final Lazy sourceProviderId = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda10
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return AddChannelToUserListFragment.sourceProviderId_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupTvNavigation$lambda$1() {
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final FragmentAddChannelToUserListBinding getBinding() {
        FragmentAddChannelToUserListBinding fragmentAddChannelToUserListBinding = this._binding;
        Intrinsics.checkNotNull(fragmentAddChannelToUserListBinding);
        return fragmentAddChannelToUserListBinding;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Channel channel_delegate$lambda$0(AddChannelToUserListFragment addChannelToUserListFragment) {
        Channel channelArg = addChannelToUserListFragment.readChannelArg();
        if (channelArg != null) {
            return channelArg;
        }
        throw new IllegalArgumentException("Required value was null.".toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Channel getChannel() {
        return (Channel) this.channel.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getContentType() {
        return (String) this.contentType.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String contentType_delegate$lambda$0(AddChannelToUserListFragment addChannelToUserListFragment) {
        Bundle arguments = addChannelToUserListFragment.getArguments();
        return UserChannelListsDatabaseKt.normalizeLiveContentType(arguments != null ? arguments.getString(ARG_CONTENT_TYPE) : null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getSourceProviderId() {
        return (String) this.sourceProviderId.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String sourceProviderId_delegate$lambda$0(AddChannelToUserListFragment addChannelToUserListFragment) {
        Bundle arguments = addChannelToUserListFragment.getArguments();
        if (arguments != null) {
            return arguments.getString(ARG_SOURCE_PROVIDER_ID);
        }
        return null;
    }

    private final MainActivity getMainActivity() {
        FragmentActivity activity = getActivity();
        if (activity instanceof MainActivity) {
            return (MainActivity) activity;
        }
        return null;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = FragmentAddChannelToUserListBinding.inflate(inflater, container, false);
        ScrollView root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        this.channelNameKeyListener = getBinding().etChannelName.getKeyListener();
        this.listNameKeyListener = getBinding().etListName.getKeyListener();
        this.categoryNameKeyListener = getBinding().etCategoryName.getKeyListener();
        bindChannelPreview();
        setupListeners();
        refreshChannelNameInput();
        refreshListInput();
        refreshCategoryInput();
        loadLists();
        setupTvNavigation();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        this._binding = null;
    }

    private final void bindChannelPreview() {
        String string;
        getBinding().tvChannelName.setText(getChannel().getName());
        TextView textView = getBinding().tvChannelMeta;
        if (Intrinsics.areEqual(getContentType(), "radio")) {
            string = getString(R.string.ui_radyo);
        } else {
            string = getString(R.string.ui_canl_tv);
        }
        textView.setText(string);
        getBinding().etChannelName.setText(getChannel().getName());
        TextInputEditText etChannelName = getBinding().etChannelName;
        Intrinsics.checkNotNullExpressionValue(etChannelName, "etChannelName");
        etChannelName.addTextChangedListener(new TextWatcher() { // from class: com.gunes.tv.AddChannelToUserListFragment$bindChannelPreview$$inlined$doAfterTextChanged$1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence text, int start, int count, int after) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence text, int start, int before, int count) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable s) {
                String string2;
                TextView textView2 = this.this$0.getBinding().tvChannelName;
                String string3 = (s == null || (string2 = s.toString()) == null) ? null : StringsKt.trim((CharSequence) string2).toString();
                String str = string3;
                boolean z = str == null || str.length() == 0;
                Boolean.valueOf(z).getClass();
                String str2 = z ? null : string3;
                textView2.setText(str2 != null ? str2 : this.this$0.getChannel().getName());
            }
        });
        Glide.with(this).load(getChannel().getLogo()).apply((BaseRequestOptions<?>) new RequestOptions().placeholder(R.drawable.ic_default_logo).error(R.drawable.ic_default_logo)).into(getBinding().ivChannelLogo);
    }

    private final void setupListeners() {
        getBinding().btnSelectList.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showListSelectionDialog();
            }
        });
        getBinding().btnSelectCategory.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showCategorySelectionDialog();
            }
        });
        getBinding().btnSave.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.saveSelection();
            }
        });
        getBinding().btnCancel.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelToUserListFragment.setupListeners$lambda$3(this.f$0, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupListeners$lambda$3(AddChannelToUserListFragment addChannelToUserListFragment, View view) {
        addChannelToUserListFragment.getParentFragmentManager().popBackStack();
    }

    private final void setupTvNavigation() {
        Context context = getContext();
        if (context != null && MainActivity.INSTANCE.isTvDevice(context)) {
            getBinding().btnSelectList.post(new Runnable() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    AddChannelToUserListFragment.setupTvNavigation$lambda$0(this.f$0);
                }
            });
            TextInputEditText etChannelName = getBinding().etChannelName;
            Intrinsics.checkNotNullExpressionValue(etChannelName, "etChannelName");
            configureTvInputKeyboard(etChannelName, new Function0() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda12
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return Boolean.valueOf(AddChannelToUserListFragment.setupTvNavigation$lambda$1());
                }
            });
            TextInputEditText etListName = getBinding().etListName;
            Intrinsics.checkNotNullExpressionValue(etListName, "etListName");
            configureTvInputKeyboard(etListName, new Function0() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda13
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return Boolean.valueOf(this.f$0.isCreatingNewList);
                }
            });
            TextInputEditText etCategoryName = getBinding().etCategoryName;
            Intrinsics.checkNotNullExpressionValue(etCategoryName, "etCategoryName");
            configureTvInputKeyboard(etCategoryName, new Function0() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda14
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return Boolean.valueOf(this.f$0.isCreatingNewCategory);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTvNavigation$lambda$0(AddChannelToUserListFragment addChannelToUserListFragment) {
        addChannelToUserListFragment.getBinding().btnSelectList.requestFocus();
    }

    /* JADX INFO: renamed from: com.gunes.tv.AddChannelToUserListFragment$loadLists$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AddChannelToUserListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AddChannelToUserListFragment$loadLists$1", f = "AddChannelToUserListFragment.kt", i = {}, l = {130}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05531 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MainActivity $activity;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05531(MainActivity mainActivity, Continuation<? super C05531> continuation) {
            super(2, continuation);
            this.$activity = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return AddChannelToUserListFragment.this.new C05531(this.$activity, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05531) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX INFO: renamed from: com.gunes.tv.AddChannelToUserListFragment$loadLists$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: AddChannelToUserListFragment.kt */
        @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/ManagedUserM3uListSummary;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.AddChannelToUserListFragment$loadLists$1$1", f = "AddChannelToUserListFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01361 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends ManagedUserM3uListSummary>>, Object> {
            final /* synthetic */ MainActivity $activity;
            int label;
            final /* synthetic */ AddChannelToUserListFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01361(MainActivity mainActivity, AddChannelToUserListFragment addChannelToUserListFragment, Continuation<? super C01361> continuation) {
                super(2, continuation);
                this.$activity = mainActivity;
                this.this$0 = addChannelToUserListFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01361(this.$activity, this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends ManagedUserM3uListSummary>> continuation) {
                return invoke2(coroutineScope, (Continuation<? super List<ManagedUserM3uListSummary>>) continuation);
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<ManagedUserM3uListSummary>> continuation) {
                return ((C01361) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    return UserM3uListManagerKt.loadManagedUserM3uLists(this.$activity, this.this$0.getContentType());
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            AddChannelToUserListFragment addChannelToUserListFragment;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                AddChannelToUserListFragment addChannelToUserListFragment2 = AddChannelToUserListFragment.this;
                this.L$0 = addChannelToUserListFragment2;
                this.label = 1;
                Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new C01361(this.$activity, AddChannelToUserListFragment.this, null), this);
                if (objWithContext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                addChannelToUserListFragment = addChannelToUserListFragment2;
                obj = objWithContext;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                addChannelToUserListFragment = (AddChannelToUserListFragment) this.L$0;
                ResultKt.throwOnFailure(obj);
            }
            addChannelToUserListFragment.availableLists = (List) obj;
            if (AddChannelToUserListFragment.this.availableLists.isEmpty()) {
                AddChannelToUserListFragment.this.switchToNewListMode();
                Editable text = AddChannelToUserListFragment.this.getBinding().etCategoryName.getText();
                if (text == null || StringsKt.isBlank(text)) {
                    AddChannelToUserListFragment.this.getBinding().etCategoryName.setText(AddChannelToUserListFragment.this.getChannel().getCategory());
                }
            }
            return Unit.INSTANCE;
        }
    }

    private final void loadLists() {
        MainActivity mainActivity = getMainActivity();
        if (mainActivity == null) {
            return;
        }
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C05531(mainActivity, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.AddChannelToUserListFragment$loadCategoriesForSelectedList$1, reason: invalid class name */
    /* JADX INFO: compiled from: AddChannelToUserListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AddChannelToUserListFragment$loadCategoriesForSelectedList$1", f = "AddChannelToUserListFragment.kt", i = {}, l = {144}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $filePath;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$filePath = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return AddChannelToUserListFragment.this.new AnonymousClass1(this.$filePath, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX INFO: renamed from: com.gunes.tv.AddChannelToUserListFragment$loadCategoriesForSelectedList$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: AddChannelToUserListFragment.kt */
        @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.AddChannelToUserListFragment$loadCategoriesForSelectedList$1$1", f = "AddChannelToUserListFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01351 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends String>>, Object> {
            final /* synthetic */ String $filePath;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01351(String str, Continuation<? super C01351> continuation) {
                super(2, continuation);
                this.$filePath = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01351(this.$filePath, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends String>> continuation) {
                return invoke2(coroutineScope, (Continuation<? super List<String>>) continuation);
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<String>> continuation) {
                return ((C01351) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                return UserM3uListManagerKt.loadManagedUserM3uCategories(this.$filePath);
            }
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            AddChannelToUserListFragment addChannelToUserListFragment;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                AddChannelToUserListFragment addChannelToUserListFragment2 = AddChannelToUserListFragment.this;
                this.L$0 = addChannelToUserListFragment2;
                this.label = 1;
                Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new C01351(this.$filePath, null), this);
                if (objWithContext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                addChannelToUserListFragment = addChannelToUserListFragment2;
                obj = objWithContext;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                addChannelToUserListFragment = (AddChannelToUserListFragment) this.L$0;
                ResultKt.throwOnFailure(obj);
            }
            addChannelToUserListFragment.availableCategories = (List) obj;
            if (AddChannelToUserListFragment.this.availableCategories.isEmpty()) {
                AddChannelToUserListFragment.switchToNewCategoryMode$default(AddChannelToUserListFragment.this, false, 1, null);
                Editable text = AddChannelToUserListFragment.this.getBinding().etCategoryName.getText();
                if (text == null || StringsKt.isBlank(text)) {
                    AddChannelToUserListFragment.this.getBinding().etCategoryName.setText(AddChannelToUserListFragment.this.getChannel().getCategory());
                }
            }
            return Unit.INSTANCE;
        }
    }

    private final void loadCategoriesForSelectedList(String filePath) {
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass1(filePath, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showListSelectionDialog() {
        List listCreateListBuilder = CollectionsKt.createListBuilder();
        String string = getString(R.string.channel_action_create_new_list);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        listCreateListBuilder.add(string);
        List<ManagedUserM3uListSummary> list = this.availableLists;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((ManagedUserM3uListSummary) it.next()).getName());
        }
        listCreateListBuilder.addAll(arrayList);
        List<String> listBuild = CollectionsKt.build(listCreateListBuilder);
        String string2 = getString(R.string.ui_select_list);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        showSelectionDialog(string2, listBuild, new Function1() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AddChannelToUserListFragment.showListSelectionDialog$lambda$1(this.f$0, ((Integer) obj).intValue());
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showListSelectionDialog$lambda$1(AddChannelToUserListFragment addChannelToUserListFragment, int i) {
        if (i == 0) {
            addChannelToUserListFragment.switchToNewListMode();
            return Unit.INSTANCE;
        }
        ManagedUserM3uListSummary managedUserM3uListSummary = (ManagedUserM3uListSummary) CollectionsKt.getOrNull(addChannelToUserListFragment.availableLists, i - 1);
        if (managedUserM3uListSummary == null) {
            return Unit.INSTANCE;
        }
        addChannelToUserListFragment.selectedList = managedUserM3uListSummary;
        addChannelToUserListFragment.selectedCategory = null;
        addChannelToUserListFragment.isCreatingNewList = false;
        addChannelToUserListFragment.availableCategories = CollectionsKt.emptyList();
        addChannelToUserListFragment.refreshListInput();
        addChannelToUserListFragment.switchToNewCategoryMode(false);
        addChannelToUserListFragment.loadCategoriesForSelectedList(managedUserM3uListSummary.getFilePath());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showCategorySelectionDialog() {
        boolean z = this.isCreatingNewList;
        if (!z && this.selectedList == null) {
            Toast.makeText(requireContext(), getString(R.string.toast_select_list_first), 0).show();
            return;
        }
        if (z) {
            switchToNewCategoryMode$default(this, false, 1, null);
            return;
        }
        List listCreateListBuilder = CollectionsKt.createListBuilder();
        String string = getString(R.string.channel_action_create_new_category);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        listCreateListBuilder.add(string);
        listCreateListBuilder.addAll(this.availableCategories);
        List<String> listBuild = CollectionsKt.build(listCreateListBuilder);
        String string2 = getString(R.string.ui_select_category);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        showSelectionDialog(string2, listBuild, new Function1() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AddChannelToUserListFragment.showCategorySelectionDialog$lambda$1(this.f$0, ((Integer) obj).intValue());
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showCategorySelectionDialog$lambda$1(AddChannelToUserListFragment addChannelToUserListFragment, int i) {
        if (i == 0) {
            switchToNewCategoryMode$default(addChannelToUserListFragment, false, 1, null);
            return Unit.INSTANCE;
        }
        addChannelToUserListFragment.selectedCategory = (String) CollectionsKt.getOrNull(addChannelToUserListFragment.availableCategories, i - 1);
        addChannelToUserListFragment.isCreatingNewCategory = false;
        addChannelToUserListFragment.refreshCategoryInput();
        return Unit.INSTANCE;
    }

    private final void showSelectionDialog(String title, List<String> options, final Function1<? super Integer, Unit> onSelected) {
        Context context = getContext();
        if (context == null) {
            return;
        }
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setTitle(title).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        float f = getResources().getDisplayMetrics().density;
        final LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        int i = (int) (24 * f);
        int i2 = (int) (12 * f);
        linearLayout.setPadding(i, i2, i, i2);
        final int i3 = 0;
        for (Object obj : options) {
            int i4 = i3 + 1;
            if (i3 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Button button = new Button(context);
            button.setText((String) obj);
            button.setBackground(context.getDrawable(R.drawable.channel_card_selector));
            button.setAllCaps(false);
            button.setTextSize(14.0f);
            button.setTextColor(AppColors.INSTANCE.text(context));
            button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda19
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    AddChannelToUserListFragment.showSelectionDialog$lambda$1$0$0(onSelected, i3, alertDialogCreate, view);
                }
            });
            linearLayout.addView(button);
            i3 = i4;
        }
        Button button2 = new Button(context);
        button2.setText(getString(R.string.common_cancel));
        button2.setBackground(context.getDrawable(R.drawable.channel_card_selector));
        button2.setAllCaps(false);
        button2.setTextSize(14.0f);
        button2.setTextColor(AppColors.INSTANCE.text(context));
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        linearLayout.addView(button2);
        alertDialogCreate.setView(linearLayout);
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                AddChannelToUserListFragment.showSelectionDialog$lambda$3(linearLayout, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSelectionDialog$lambda$1$0$0(Function1 function1, int i, AlertDialog alertDialog, View view) {
        function1.invoke(Integer.valueOf(i));
        alertDialog.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showSelectionDialog$lambda$3(LinearLayout linearLayout, DialogInterface dialogInterface) {
        View childAt = linearLayout.getChildAt(0);
        if (childAt != null) {
            childAt.requestFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void switchToNewListMode() {
        this.selectedList = null;
        this.isCreatingNewList = true;
        refreshListInput();
        switchToNewCategoryMode$default(this, false, 1, null);
    }

    static /* synthetic */ void switchToNewCategoryMode$default(AddChannelToUserListFragment addChannelToUserListFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        addChannelToUserListFragment.switchToNewCategoryMode(z);
    }

    private final void switchToNewCategoryMode(boolean preserveExistingText) {
        this.selectedCategory = null;
        this.isCreatingNewCategory = true;
        if (!preserveExistingText) {
            getBinding().etCategoryName.setText(getChannel().getCategory());
        }
        refreshCategoryInput();
    }

    private final void refreshListInput() {
        getBinding().etListName.setEnabled(true);
        getBinding().etListName.setFocusable(true);
        getBinding().etListName.setFocusableInTouchMode(true);
        getBinding().etListName.setClickable(true);
        getBinding().etListName.setCursorVisible(this.isCreatingNewList);
        getBinding().etListName.setLongClickable(this.isCreatingNewList);
        getBinding().etListName.setKeyListener(this.isCreatingNewList ? this.listNameKeyListener : null);
        getBinding().etListName.setAlpha(this.isCreatingNewList ? 1.0f : 0.85f);
        if (this.isCreatingNewList) {
            Editable text = getBinding().etListName.getText();
            if (text == null || StringsKt.isBlank(text)) {
                getBinding().etListName.setText("");
            }
            getBinding().etListName.setHint(getString(R.string.ui_custom_list_name_hint));
            return;
        }
        TextInputEditText textInputEditText = getBinding().etListName;
        ManagedUserM3uListSummary managedUserM3uListSummary = this.selectedList;
        String name = managedUserM3uListSummary != null ? managedUserM3uListSummary.getName() : null;
        textInputEditText.setText(name != null ? name : "");
    }

    private final void refreshChannelNameInput() {
        getBinding().etChannelName.setEnabled(true);
        getBinding().etChannelName.setFocusable(true);
        getBinding().etChannelName.setFocusableInTouchMode(true);
        getBinding().etChannelName.setClickable(true);
        getBinding().etChannelName.setCursorVisible(true);
        getBinding().etChannelName.setLongClickable(true);
        getBinding().etChannelName.setKeyListener(this.channelNameKeyListener);
        getBinding().etChannelName.setAlpha(1.0f);
        Editable text = getBinding().etChannelName.getText();
        if (text == null || StringsKt.isBlank(text)) {
            getBinding().etChannelName.setText(getChannel().getName());
        }
        getBinding().etChannelName.setHint(getString(R.string.ui_custom_channel_name_hint));
    }

    private final void refreshCategoryInput() {
        getBinding().etCategoryName.setEnabled(true);
        getBinding().etCategoryName.setFocusable(true);
        getBinding().etCategoryName.setFocusableInTouchMode(true);
        getBinding().etCategoryName.setClickable(true);
        getBinding().etCategoryName.setCursorVisible(this.isCreatingNewCategory);
        getBinding().etCategoryName.setLongClickable(this.isCreatingNewCategory);
        getBinding().etCategoryName.setKeyListener(this.isCreatingNewCategory ? this.categoryNameKeyListener : null);
        getBinding().etCategoryName.setAlpha(this.isCreatingNewCategory ? 1.0f : 0.85f);
        if (this.isCreatingNewCategory) {
            Editable text = getBinding().etCategoryName.getText();
            if (text == null || StringsKt.isBlank(text)) {
                getBinding().etCategoryName.setText(getChannel().getCategory());
            }
            getBinding().etCategoryName.setHint(getString(R.string.ui_custom_category_name_hint));
            return;
        }
        TextInputEditText textInputEditText = getBinding().etCategoryName;
        String str = this.selectedCategory;
        if (str == null) {
            str = "";
        }
        textInputEditText.setText(str);
    }

    private final void configureTvInputKeyboard(final View input, final Function0<Boolean> isEditable) {
        input.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AddChannelToUserListFragment.configureTvInputKeyboard$lambda$0(isEditable, this, input, view);
            }
        });
        input.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda18
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return AddChannelToUserListFragment.configureTvInputKeyboard$lambda$1(isEditable, this, input, view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void configureTvInputKeyboard$lambda$0(Function0 function0, AddChannelToUserListFragment addChannelToUserListFragment, View view, View view2) {
        if (((Boolean) function0.invoke()).booleanValue()) {
            addChannelToUserListFragment.showKeyboardForInput(view);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean configureTvInputKeyboard$lambda$1(Function0 function0, AddChannelToUserListFragment addChannelToUserListFragment, View view, View view2, int i, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 0 || !((Boolean) function0.invoke()).booleanValue()) {
            return false;
        }
        if (i != 23 && i != 66 && i != 160) {
            return false;
        }
        addChannelToUserListFragment.showKeyboardForInput(view);
        return true;
    }

    private final void showKeyboardForInput(final View input) {
        input.requestFocus();
        Object systemService = requireContext().getSystemService("input_method");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        final InputMethodManager inputMethodManager = (InputMethodManager) systemService;
        input.post(new Runnable() { // from class: com.gunes.tv.AddChannelToUserListFragment$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                inputMethodManager.showSoftInput(input, 1);
            }
        });
    }

    private final void commitTextInputs() {
        getBinding().getRoot().requestFocus();
        getBinding().etChannelName.clearFocus();
        getBinding().etListName.clearFocus();
        getBinding().etCategoryName.clearFocus();
        Object systemService = requireContext().getSystemService("input_method");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        ((InputMethodManager) systemService).hideSoftInputFromWindow(getBinding().getRoot().getWindowToken(), 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:29:0x005f  */
    /* JADX WARN: Code duplicated, block: B:41:0x0087  */
    /* JADX WARN: Code duplicated, block: B:42:0x0089 A[PHI: r1
      0x0089: PHI (r1v25 java.lang.String) = (r1v1 java.lang.String), (r1v26 java.lang.String) binds: [B:40:0x0085, B:37:0x0080] A[DONT_GENERATE, DONT_INLINE]] */
    public final void saveSelection() {
        String name;
        String str;
        String string;
        String string2;
        String string3;
        MainActivity mainActivity = getMainActivity();
        if (mainActivity == null) {
            return;
        }
        commitTextInputs();
        Editable text = getBinding().etChannelName.getText();
        String string4 = null;
        String string5 = (text == null || (string3 = text.toString()) == null) ? null : StringsKt.trim((CharSequence) string3).toString();
        if (string5 == null) {
            string5 = "";
        }
        if (this.isCreatingNewList) {
            Editable text2 = getBinding().etListName.getText();
            name = (text2 == null || (string2 = text2.toString()) == null) ? null : StringsKt.trim((CharSequence) string2).toString();
            if (name == null) {
                name = "";
            }
        } else {
            ManagedUserM3uListSummary managedUserM3uListSummary = this.selectedList;
            name = managedUserM3uListSummary != null ? managedUserM3uListSummary.getName() : null;
            if (name == null) {
                name = "";
            }
        }
        if (this.isCreatingNewCategory) {
            Editable text3 = getBinding().etCategoryName.getText();
            if (text3 != null && (string = text3.toString()) != null) {
                string4 = StringsKt.trim((CharSequence) string).toString();
            }
            if (string4 == null) {
                str = "";
            } else {
                str = string4;
            }
        } else {
            string4 = this.selectedCategory;
            if (string4 == null) {
                str = "";
            } else {
                str = string4;
            }
        }
        if (StringsKt.isBlank(string5)) {
            Toast.makeText(requireContext(), getString(R.string.toast_enter_custom_channel_name), 0).show();
            return;
        }
        if (StringsKt.isBlank(name)) {
            Toast.makeText(requireContext(), getString(R.string.toast_enter_custom_list_name), 0).show();
            return;
        }
        if (StringsKt.isBlank(str)) {
            Toast.makeText(requireContext(), getString(R.string.toast_enter_custom_category_name), 0).show();
            return;
        }
        getBinding().btnSave.setEnabled(false);
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new C05541(string5, mainActivity, name, str, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.AddChannelToUserListFragment$saveSelection$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AddChannelToUserListFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AddChannelToUserListFragment$saveSelection$1", f = "AddChannelToUserListFragment.kt", i = {0}, l = {418}, m = "invokeSuspend", n = {"sourceProviderStableId"}, s = {"L$0"}, v = 1)
    static final class C05541 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MainActivity $activity;
        final /* synthetic */ String $categoryName;
        final /* synthetic */ String $channelName;
        final /* synthetic */ String $listName;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05541(String str, MainActivity mainActivity, String str2, String str3, Continuation<? super C05541> continuation) {
            super(2, continuation);
            this.$channelName = str;
            this.$activity = mainActivity;
            this.$listName = str2;
            this.$categoryName = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return AddChannelToUserListFragment.this.new C05541(this.$channelName, this.$activity, this.$listName, this.$categoryName, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C05541) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object next;
            int i;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i2 = this.label;
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                String sourceProviderId = AddChannelToUserListFragment.this.getSourceProviderId();
                String stableId = null;
                if (sourceProviderId != null) {
                    Iterator<T> it = this.$activity.getProviders().iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!Intrinsics.areEqual(((Provider) next).getId(), sourceProviderId));
                    Provider provider = (Provider) next;
                    if (provider != null) {
                        stableId = provider.getStableId();
                    }
                }
                String str = stableId;
                this.L$0 = SpillingKt.nullOutSpilledVariable(str);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new AddChannelToUserListFragment$saveSelection$1$result$1(this.$activity, this.$listName, this.$categoryName, AddChannelToUserListFragment.this, this.$channelName, str, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i2 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            SaveChannelToManagedUserM3uListResult saveChannelToManagedUserM3uListResult = (SaveChannelToManagedUserM3uListResult) obj;
            AddChannelToUserListFragment.this.getBinding().btnSave.setEnabled(true);
            if (saveChannelToManagedUserM3uListResult.getInserted()) {
                i = R.string.toast_channel_saved_to_user_list;
            } else {
                i = R.string.toast_channel_updated_in_user_list;
            }
            Toast.makeText(AddChannelToUserListFragment.this.requireContext(), AddChannelToUserListFragment.this.getString(i, this.$channelName, saveChannelToManagedUserM3uListResult.getListName()), 0).show();
            AddChannelToUserListFragment.this.getParentFragmentManager().popBackStack();
            return Unit.INSTANCE;
        }
    }

    private final Channel readChannelArg() {
        Bundle arguments = getArguments();
        if (arguments == null) {
            return null;
        }
        if (Build.VERSION.SDK_INT >= 33) {
            return (Channel) arguments.getParcelable(ARG_CHANNEL, Channel.class);
        }
        return (Channel) arguments.getParcelable(ARG_CHANNEL);
    }

    /* JADX INFO: compiled from: AddChannelToUserListFragment.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\"\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u00052\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"Lcom/gunes/tv/AddChannelToUserListFragment$Companion;", "", "<init>", "()V", "ARG_CHANNEL", "", "ARG_CONTENT_TYPE", "ARG_SOURCE_PROVIDER_ID", "newInstance", "Lcom/gunes/tv/AddChannelToUserListFragment;", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "contentType", "sourceProviderId", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ AddChannelToUserListFragment newInstance$default(Companion companion, Channel channel, String str, String str2, int i, Object obj) {
            if ((i & 4) != 0) {
                str2 = null;
            }
            return companion.newInstance(channel, str, str2);
        }

        public final AddChannelToUserListFragment newInstance(Channel channel, String contentType, String sourceProviderId) {
            Intrinsics.checkNotNullParameter(channel, "channel");
            Intrinsics.checkNotNullParameter(contentType, "contentType");
            AddChannelToUserListFragment addChannelToUserListFragment = new AddChannelToUserListFragment();
            Bundle bundle = new Bundle();
            bundle.putParcelable(AddChannelToUserListFragment.ARG_CHANNEL, channel);
            bundle.putString(AddChannelToUserListFragment.ARG_CONTENT_TYPE, contentType);
            bundle.putString(AddChannelToUserListFragment.ARG_SOURCE_PROVIDER_ID, sourceProviderId);
            addChannelToUserListFragment.setArguments(bundle);
            return addChannelToUserListFragment;
        }
    }
}
