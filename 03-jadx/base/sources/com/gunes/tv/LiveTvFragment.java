package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.Toast;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.appcompat.app.AlertDialog;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.NotificationCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.gunes.tv.databinding.FragmentLiveTvBinding;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: LiveTvFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0007\u0018\u0000 42\u00020\u0001:\u00014B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J$\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0016J\u001a\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00102\b\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0016J\b\u0010\u001a\u001a\u00020\u0018H\u0016J\u0010\u0010\u001b\u001a\u00020\u00182\u0006\u0010\u001c\u001a\u00020\u001dH\u0016J\u0010\u0010\u001e\u001a\u00020\u00182\u0006\u0010\u001f\u001a\u00020 H\u0002J\b\u0010!\u001a\u00020\u0018H\u0002J\u0012\u0010\"\u001a\u00020\u00182\b\b\u0002\u0010#\u001a\u00020 H\u0002J\u0010\u0010$\u001a\u00020\u00182\u0006\u0010%\u001a\u00020&H\u0002J\b\u0010'\u001a\u00020\u0018H\u0002J\b\u0010(\u001a\u00020\u0018H\u0002J\b\u0010)\u001a\u00020\u0018H\u0002J\u0010\u0010*\u001a\u00020\u00182\u0006\u0010%\u001a\u00020&H\u0002J\u0010\u0010+\u001a\u00020\u00182\u0006\u0010%\u001a\u00020&H\u0002J\u0010\u0010,\u001a\u00020\u00182\u0006\u0010%\u001a\u00020&H\u0002J\u0010\u0010-\u001a\u00020\u00182\u0006\u0010%\u001a\u00020&H\u0002J\u0010\u0010.\u001a\u00020 2\u0006\u0010%\u001a\u00020&H\u0002J\u0014\u0010/\u001a\u00020\u00182\f\u00100\u001a\b\u0012\u0004\u0012\u00020201J\b\u00103\u001a\u00020\u0018H\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082.¢\u0006\u0002\n\u0000R\u001c\u0010\u000b\u001a\u0010\u0012\f\u0012\n \u000e*\u0004\u0018\u00010\r0\r0\fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u00065"}, d2 = {"Lcom/gunes/tv/LiveTvFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentLiveTvBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentLiveTvBinding;", "serviceAdapter", "Lcom/gunes/tv/ServiceCardAdapter;", "pickM3u8File", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "kotlin.jvm.PlatformType", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "", "view", "onResume", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "updateHeaderOrientation", "isLandscape", "", "setupServiceRecyclerView", "refreshServiceCards", "requestFocus", "openUserChannelList", NotificationCompat.CATEGORY_SERVICE, "Lcom/gunes/tv/Service;", "setupButtons", "updateButtonStates", "setupTouchListener", "showRemoveDialog", "showRemoveManagedM3uDialog", "showRemoveUserListDialog", "showShareIntent", "showManagedUserListMenu", "updateChannels", "channels", "", "Lcom/gunes/tv/Channel;", "onDestroyView", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class LiveTvFragment extends Fragment {
    private FragmentLiveTvBinding _binding;
    private final ActivityResultLauncher<Intent> pickM3u8File;
    private ServiceCardAdapter serviceAdapter;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public final void updateChannels(List<Channel> channels) {
        Intrinsics.checkNotNullParameter(channels, "channels");
    }

    public LiveTvFragment() {
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda17
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                LiveTvFragment.pickM3u8File$lambda$0(this.f$0, (ActivityResult) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResult(...)");
        this.pickM3u8File = activityResultLauncherRegisterForActivityResult;
    }

    private final FragmentLiveTvBinding getBinding() {
        FragmentLiveTvBinding fragmentLiveTvBinding = this._binding;
        Intrinsics.checkNotNull(fragmentLiveTvBinding);
        return fragmentLiveTvBinding;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void pickM3u8File$lambda$0(LiveTvFragment liveTvFragment, ActivityResult result) {
        Intent data;
        Uri data2;
        String strSubstringAfterLast$default;
        List<Provider> providers;
        Intrinsics.checkNotNullParameter(result, "result");
        if (result.getResultCode() != -1 || (data = result.getData()) == null || (data2 = data.getData()) == null) {
            return;
        }
        String lastPathSegment = data2.getLastPathSegment();
        ServiceCardAdapter serviceCardAdapter = null;
        if (lastPathSegment == null || (strSubstringAfterLast$default = StringsKt.substringAfterLast$default(lastPathSegment, "/", (String) null, 2, (Object) null)) == null) {
            strSubstringAfterLast$default = "ChannelM3U8_" + System.currentTimeMillis();
        }
        String str = strSubstringAfterLast$default;
        FragmentActivity activity = liveTvFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        String string = data2.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        M3u8Provider m3u8Provider = new M3u8Provider(str, string, true, null, null, null, null, null, null, TypedValues.PositionType.TYPE_PERCENT_HEIGHT, null);
        if (mainActivity != null && (providers = mainActivity.getProviders()) != null) {
            providers.add(new Provider.M3u8(m3u8Provider, "TV"));
        }
        if (mainActivity != null) {
            MainActivityProviderRepoKt.saveProviders(mainActivity);
        }
        ServiceCardAdapter serviceCardAdapter2 = liveTvFragment.serviceAdapter;
        if (serviceCardAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
        } else {
            serviceCardAdapter = serviceCardAdapter2;
        }
        serviceCardAdapter.addItem(new Service(String.valueOf(m3u8Provider.getSource().hashCode()), str, null, null, null, null, null, null, 252, null));
        Toast.makeText(liveTvFragment.getContext(), liveTvFragment.getString(R.string.toast_item_added_format, str), 0).show();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = FragmentLiveTvBinding.inflate(inflater, container, false);
        ConstraintLayout root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        setupServiceRecyclerView();
        setupButtons();
        setupTouchListener();
        updateButtonStates();
        updateHeaderOrientation(getResources().getConfiguration().orientation == 2);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        refreshServiceCards$default(this, false, 1, null);
    }

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onConfigurationChanged(newConfig);
        FragmentLiveTvBinding fragmentLiveTvBinding = this._binding;
        if (fragmentLiveTvBinding == null) {
            return;
        }
        RecyclerView.LayoutManager layoutManager = fragmentLiveTvBinding.serviceRecyclerView.getLayoutManager();
        GridLayoutManager gridLayoutManager = layoutManager instanceof GridLayoutManager ? (GridLayoutManager) layoutManager : null;
        if (gridLayoutManager == null) {
            return;
        }
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        gridLayoutManager.setSpanCount(ServiceGridSpanKt.serviceGridSpanCount(contextRequireContext));
        updateHeaderOrientation(newConfig.orientation == 2);
    }

    private final void updateHeaderOrientation(boolean isLandscape) {
        ViewGroup.MarginLayoutParams marginLayoutParams;
        FragmentLiveTvBinding fragmentLiveTvBinding = this._binding;
        if (fragmentLiveTvBinding == null) {
            return;
        }
        float f = getResources().getDisplayMetrics().density;
        if (isLandscape) {
            fragmentLiveTvBinding.buttonContainer.setOrientation(0);
            fragmentLiveTvBinding.buttonContainer.setGravity(17);
            int i = (int) (8 * f);
            int i2 = (int) (4 * f);
            fragmentLiveTvBinding.buttonContainer.setPadding(i, i2, i, i2);
            ViewGroup.LayoutParams layoutParams = fragmentLiveTvBinding.tvLiveTvTitle.getLayoutParams();
            marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
            if (marginLayoutParams != null) {
                marginLayoutParams.setMarginEnd((int) (16 * f));
                marginLayoutParams.bottomMargin = 0;
                fragmentLiveTvBinding.tvLiveTvTitle.setLayoutParams(marginLayoutParams);
                return;
            }
            return;
        }
        fragmentLiveTvBinding.buttonContainer.setOrientation(1);
        fragmentLiveTvBinding.buttonContainer.setGravity(1);
        int i3 = (int) (12 * f);
        int i4 = (int) (8 * f);
        fragmentLiveTvBinding.buttonContainer.setPadding(i3, i3, i3, i4);
        ViewGroup.LayoutParams layoutParams2 = fragmentLiveTvBinding.tvLiveTvTitle.getLayoutParams();
        marginLayoutParams = layoutParams2 instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams2 : null;
        if (marginLayoutParams != null) {
            marginLayoutParams.setMarginEnd(0);
            marginLayoutParams.bottomMargin = i4;
            fragmentLiveTvBinding.tvLiveTvTitle.setLayoutParams(marginLayoutParams);
        }
    }

    private final void setupServiceRecyclerView() {
        this.serviceAdapter = new ServiceCardAdapter(new ArrayList(), new Function1() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return LiveTvFragment.setupServiceRecyclerView$lambda$0(this.f$0, (Service) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return LiveTvFragment.setupServiceRecyclerView$lambda$1(this.f$0, (Service) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return LiveTvFragment.setupServiceRecyclerView$lambda$2(this.f$0, (Service) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda16
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(LiveTvFragment.setupServiceRecyclerView$lambda$3(this.f$0, (Service) obj));
            }
        });
        RecyclerView recyclerView = getBinding().serviceRecyclerView;
        Context context = getContext();
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        recyclerView.setLayoutManager(new GridLayoutManager(context, ServiceGridSpanKt.serviceGridSpanCount(contextRequireContext)));
        RecyclerView recyclerView2 = getBinding().serviceRecyclerView;
        ServiceCardAdapter serviceCardAdapter = this.serviceAdapter;
        if (serviceCardAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            serviceCardAdapter = null;
        }
        recyclerView2.setAdapter(serviceCardAdapter);
        refreshServiceCards(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupServiceRecyclerView$lambda$0(LiveTvFragment liveTvFragment, Service service) {
        Intrinsics.checkNotNullParameter(service, "service");
        if (service.getKind() == ServiceKind.USER_LIST) {
            liveTvFragment.openUserChannelList(service);
        } else {
            liveTvFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, ChannelListFragment.INSTANCE.newInstance(service.getId())).addToBackStack(null).commit();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupServiceRecyclerView$lambda$1(LiveTvFragment liveTvFragment, Service service) {
        Intrinsics.checkNotNullParameter(service, "service");
        String managedFilePath = service.getManagedFilePath();
        if (managedFilePath != null && !StringsKt.isBlank(managedFilePath)) {
            liveTvFragment.showRemoveManagedM3uDialog(service);
        } else if (service.getKind() == ServiceKind.USER_LIST) {
            liveTvFragment.showRemoveUserListDialog(service);
        } else {
            liveTvFragment.showRemoveDialog(service);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupServiceRecyclerView$lambda$2(LiveTvFragment liveTvFragment, Service service) {
        int i;
        List<Provider> providers;
        Intrinsics.checkNotNullParameter(service, "service");
        if (service.getKind() == ServiceKind.USER_LIST) {
            Toast.makeText(liveTvFragment.getContext(), liveTvFragment.getString(R.string.toast_user_channel_list_edit_not_supported), 0).show();
        } else {
            FragmentActivity activity = liveTvFragment.getActivity();
            ServiceCardAdapter serviceCardAdapter = null;
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity != null && (providers = mainActivity.getProviders()) != null) {
                Iterator<Provider> it = providers.iterator();
                i = 0;
                while (true) {
                    if (!it.hasNext()) {
                        i = -1;
                        break;
                    }
                    if (Intrinsics.areEqual(it.next().getId(), service.getId())) {
                        break;
                    }
                    i++;
                }
            } else {
                i = -1;
                break;
            }
            if (i != -1) {
                liveTvFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, AddChannelListFragment.Companion.newInstance$default(AddChannelListFragment.INSTANCE, i, false, 2, null)).addToBackStack(null).commit();
                ServiceCardAdapter serviceCardAdapter2 = liveTvFragment.serviceAdapter;
                if (serviceCardAdapter2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
                } else {
                    serviceCardAdapter = serviceCardAdapter2;
                }
                serviceCardAdapter.toggleEditMode(false);
                liveTvFragment.updateButtonStates();
            } else {
                Toast.makeText(liveTvFragment.getContext(), liveTvFragment.getString(R.string.toast_list_not_found), 0).show();
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupServiceRecyclerView$lambda$3(LiveTvFragment liveTvFragment, Service service) {
        Intrinsics.checkNotNullParameter(service, "service");
        return liveTvFragment.showManagedUserListMenu(service);
    }

    static /* synthetic */ void refreshServiceCards$default(LiveTvFragment liveTvFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        liveTvFragment.refreshServiceCards(z);
    }

    private final void refreshServiceCards(boolean requestFocus) {
        Context context;
        FragmentActivity activity = getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity == null || (context = getContext()) == null) {
            return;
        }
        if (mainActivity.getProviders().isEmpty()) {
            MainActivityProviderRepoKt.loadProviders(mainActivity);
        }
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass1(mainActivity, this, requestFocus, context, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.LiveTvFragment$refreshServiceCards$1, reason: invalid class name */
    /* JADX INFO: compiled from: LiveTvFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.LiveTvFragment$refreshServiceCards$1", f = "LiveTvFragment.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {190}, m = "invokeSuspend", n = {"$this$mapNotNull$iv", "$this$mapNotNullTo$iv$iv", "destination$iv$iv", "$this$forEach$iv$iv$iv", "element$iv$iv$iv", "element$iv$iv", "provider", "serviceName", "serviceId", "$i$f$mapNotNull", "$i$f$mapNotNullTo", "$i$f$forEach", "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv", "$i$a$-mapNotNull-LiveTvFragment$refreshServiceCards$1$providerServices$2"}, s = {"L$0", "L$3", "L$4", "L$5", "L$7", "L$8", "L$9", "L$10", "L$11", "I$0", "I$1", "I$2", "I$3", "I$4"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $currentContext;
        final /* synthetic */ MainActivity $mainActivity;
        final /* synthetic */ boolean $requestFocus;
        int I$0;
        int I$1;
        int I$2;
        int I$3;
        int I$4;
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
        final /* synthetic */ LiveTvFragment this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(MainActivity mainActivity, LiveTvFragment liveTvFragment, boolean z, Context context, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$mainActivity = mainActivity;
            this.this$0 = liveTvFragment;
            this.$requestFocus = z;
            this.$currentContext = context;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$mainActivity, this.this$0, this.$requestFocus, this.$currentContext, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:17:0x00a3  */
        /* JADX WARN: Code duplicated, block: B:20:0x00b9  */
        /* JADX WARN: Code duplicated, block: B:23:0x00d2  */
        /* JADX WARN: Code duplicated, block: B:24:0x00d5  */
        /* JADX WARN: Code duplicated, block: B:26:0x00d8 A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:59:0x01c8  */
        /* JADX WARN: Code duplicated, block: B:61:0x01ec  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:31:0x0133 -> B:32:0x013a). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r30) {
            /*
                Method dump skipped, instruction units count: 591
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.LiveTvFragment.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$2(LiveTvFragment liveTvFragment) {
            RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition;
            View view;
            FragmentLiveTvBinding fragmentLiveTvBinding = liveTvFragment._binding;
            if (fragmentLiveTvBinding == null || (viewHolderFindViewHolderForAdapterPosition = fragmentLiveTvBinding.serviceRecyclerView.findViewHolderForAdapterPosition(0)) == null || (view = viewHolderFindViewHolderForAdapterPosition.itemView) == null) {
                return;
            }
            view.requestFocus();
        }
    }

    private final void openUserChannelList(Service service) {
        Long userListId = service.getUserListId();
        if (userListId != null) {
            getParentFragmentManager().beginTransaction().replace(R.id.main_content, UserChannelListViewerFragment.INSTANCE.newInstance(userListId.longValue(), service.getName(), "tv")).addToBackStack(null).commit();
        }
    }

    private final void setupButtons() {
        ImageButton imageButton = getBinding().btnLiveTvSearch;
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LiveTvFragment.setupButtons$lambda$0$0(this.f$0, view);
            }
        });
        imageButton.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda5
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                LiveTvFragment.setupButtons$lambda$0$1(this.f$0, view, z);
            }
        });
        getBinding().btnAddChannelList.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LiveTvFragment.setupButtons$lambda$1(this.f$0, view);
            }
        });
        Button btnAddChannelList = getBinding().btnAddChannelList;
        Intrinsics.checkNotNullExpressionValue(btnAddChannelList, "btnAddChannelList");
        ViewExtensionsKt.setupFocusEffect$default(btnAddChannelList, null, 1, null);
        getBinding().btnRemoveChannelList.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LiveTvFragment.setupButtons$lambda$2(this.f$0, view);
            }
        });
        Button btnRemoveChannelList = getBinding().btnRemoveChannelList;
        Intrinsics.checkNotNullExpressionValue(btnRemoveChannelList, "btnRemoveChannelList");
        ViewExtensionsKt.setupFocusEffect(btnRemoveChannelList, new Function0() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda8
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(LiveTvFragment.setupButtons$lambda$3(this.f$0));
            }
        });
        try {
            getBinding().btnEditChannelList.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LiveTvFragment.setupButtons$lambda$4(this.f$0, view);
                }
            });
            Button btnEditChannelList = getBinding().btnEditChannelList;
            Intrinsics.checkNotNullExpressionValue(btnEditChannelList, "btnEditChannelList");
            ViewExtensionsKt.setupFocusEffect(btnEditChannelList, new Function0() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda10
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return Boolean.valueOf(LiveTvFragment.setupButtons$lambda$5(this.f$0));
                }
            });
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$0$0(LiveTvFragment liveTvFragment, View view) {
        liveTvFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, ChannelSearchFragment.Companion.newInstance$default(ChannelSearchFragment.INSTANCE, "live", null, true, 2, null)).addToBackStack(null).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$0$1(LiveTvFragment liveTvFragment, View view, boolean z) {
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = liveTvFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iAccent = appColors.accent(contextRequireContext);
        AppColors appColors2 = AppColors.INSTANCE;
        Context contextRequireContext2 = liveTvFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext2, "requireContext(...)");
        int iText = appColors2.text(contextRequireContext2);
        ImageButton imageButton = view instanceof ImageButton ? (ImageButton) view : null;
        if (imageButton != null) {
            if (!z) {
                iAccent = iText;
            }
            imageButton.setImageTintList(ColorStateList.valueOf(iAccent));
        }
        view.animate().scaleX(z ? 1.15f : 1.0f).scaleY(z ? 1.15f : 1.0f).setDuration(150L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$1(LiveTvFragment liveTvFragment, View view) {
        liveTvFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, AddChannelListFragment.Companion.newInstance$default(AddChannelListFragment.INSTANCE, 0, false, 3, null)).addToBackStack(null).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$2(LiveTvFragment liveTvFragment, View view) {
        ServiceCardAdapter serviceCardAdapter = liveTvFragment.serviceAdapter;
        ServiceCardAdapter serviceCardAdapter2 = null;
        if (serviceCardAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            serviceCardAdapter = null;
        }
        boolean z = !serviceCardAdapter.getIsRemoveMode();
        ServiceCardAdapter serviceCardAdapter3 = liveTvFragment.serviceAdapter;
        if (serviceCardAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
        } else {
            serviceCardAdapter2 = serviceCardAdapter3;
        }
        serviceCardAdapter2.toggleRemoveMode(z);
        liveTvFragment.updateButtonStates();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupButtons$lambda$3(LiveTvFragment liveTvFragment) {
        ServiceCardAdapter serviceCardAdapter = liveTvFragment.serviceAdapter;
        if (serviceCardAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            serviceCardAdapter = null;
        }
        return serviceCardAdapter.getIsRemoveMode();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$4(LiveTvFragment liveTvFragment, View view) {
        ServiceCardAdapter serviceCardAdapter = liveTvFragment.serviceAdapter;
        ServiceCardAdapter serviceCardAdapter2 = null;
        if (serviceCardAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            serviceCardAdapter = null;
        }
        boolean z = !serviceCardAdapter.getIsEditMode();
        ServiceCardAdapter serviceCardAdapter3 = liveTvFragment.serviceAdapter;
        if (serviceCardAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
        } else {
            serviceCardAdapter2 = serviceCardAdapter3;
        }
        serviceCardAdapter2.toggleEditMode(z);
        liveTvFragment.updateButtonStates();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupButtons$lambda$5(LiveTvFragment liveTvFragment) {
        ServiceCardAdapter serviceCardAdapter = liveTvFragment.serviceAdapter;
        if (serviceCardAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            serviceCardAdapter = null;
        }
        return serviceCardAdapter.getIsEditMode();
    }

    private final void updateButtonStates() {
        FragmentLiveTvBinding fragmentLiveTvBinding = this._binding;
        if (fragmentLiveTvBinding == null) {
            return;
        }
        Button button = fragmentLiveTvBinding.btnRemoveChannelList;
        ServiceCardAdapter serviceCardAdapter = this.serviceAdapter;
        ServiceCardAdapter serviceCardAdapter2 = null;
        if (serviceCardAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            serviceCardAdapter = null;
        }
        button.setText(getString(serviceCardAdapter.getIsRemoveMode() ? R.string.common_cancel : R.string.common_remove));
        Button btnRemoveChannelList = fragmentLiveTvBinding.btnRemoveChannelList;
        Intrinsics.checkNotNullExpressionValue(btnRemoveChannelList, "btnRemoveChannelList");
        Button button2 = btnRemoveChannelList;
        ServiceCardAdapter serviceCardAdapter3 = this.serviceAdapter;
        if (serviceCardAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            serviceCardAdapter3 = null;
        }
        ViewExtensionsKt.applyVodStyle(button2, serviceCardAdapter3.getIsRemoveMode());
        try {
            Button button3 = fragmentLiveTvBinding.btnEditChannelList;
            ServiceCardAdapter serviceCardAdapter4 = this.serviceAdapter;
            if (serviceCardAdapter4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
                serviceCardAdapter4 = null;
            }
            button3.setText(getString(serviceCardAdapter4.getIsEditMode() ? R.string.common_cancel : R.string.common_edit));
            Button btnEditChannelList = fragmentLiveTvBinding.btnEditChannelList;
            Intrinsics.checkNotNullExpressionValue(btnEditChannelList, "btnEditChannelList");
            Button button4 = btnEditChannelList;
            ServiceCardAdapter serviceCardAdapter5 = this.serviceAdapter;
            if (serviceCardAdapter5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            } else {
                serviceCardAdapter2 = serviceCardAdapter5;
            }
            ViewExtensionsKt.applyVodStyle(button4, serviceCardAdapter2.getIsEditMode());
        } catch (Exception unused) {
        }
        Button btnAddChannelList = fragmentLiveTvBinding.btnAddChannelList;
        Intrinsics.checkNotNullExpressionValue(btnAddChannelList, "btnAddChannelList");
        ViewExtensionsKt.applyVodStyle(btnAddChannelList, false);
    }

    private final void setupTouchListener() {
        getBinding().getRoot().setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda3
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return LiveTvFragment.setupTouchListener$lambda$0(this.f$0, view, motionEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:15:0x0026  */
    /* JADX WARN: Code duplicated, block: B:17:0x002c  */
    /* JADX WARN: Code duplicated, block: B:19:0x004a  */
    /* JADX WARN: Code duplicated, block: B:21:0x004e  */
    /* JADX WARN: Code duplicated, block: B:24:0x0059  */
    /* JADX WARN: Code duplicated, block: B:25:0x005d  */
    public static final boolean setupTouchListener$lambda$0(LiveTvFragment liveTvFragment, View view, MotionEvent motionEvent) {
        Rect rect;
        ServiceCardAdapter serviceCardAdapter;
        ServiceCardAdapter serviceCardAdapter2;
        if (liveTvFragment._binding == null) {
            return false;
        }
        ServiceCardAdapter serviceCardAdapter3 = liveTvFragment.serviceAdapter;
        ServiceCardAdapter serviceCardAdapter4 = null;
        if (serviceCardAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            serviceCardAdapter3 = null;
        }
        if (!serviceCardAdapter3.getIsRemoveMode()) {
            ServiceCardAdapter serviceCardAdapter5 = liveTvFragment.serviceAdapter;
            if (serviceCardAdapter5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
                serviceCardAdapter5 = null;
            }
            if (serviceCardAdapter5.getIsEditMode()) {
                if (motionEvent.getAction() == 0) {
                    rect = new Rect();
                    liveTvFragment.getBinding().serviceRecyclerView.getGlobalVisibleRect(rect);
                    if (!rect.contains((int) motionEvent.getRawX(), (int) motionEvent.getRawY())) {
                        serviceCardAdapter = liveTvFragment.serviceAdapter;
                        if (serviceCardAdapter == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
                            serviceCardAdapter = null;
                        }
                        serviceCardAdapter.toggleRemoveMode(false);
                        serviceCardAdapter2 = liveTvFragment.serviceAdapter;
                        if (serviceCardAdapter2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
                        } else {
                            serviceCardAdapter4 = serviceCardAdapter2;
                        }
                        serviceCardAdapter4.toggleEditMode(false);
                        liveTvFragment.updateButtonStates();
                    }
                }
            }
        } else if (motionEvent.getAction() == 0) {
            rect = new Rect();
            liveTvFragment.getBinding().serviceRecyclerView.getGlobalVisibleRect(rect);
            if (!rect.contains((int) motionEvent.getRawX(), (int) motionEvent.getRawY())) {
                serviceCardAdapter = liveTvFragment.serviceAdapter;
                if (serviceCardAdapter == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
                    serviceCardAdapter = null;
                }
                serviceCardAdapter.toggleRemoveMode(false);
                serviceCardAdapter2 = liveTvFragment.serviceAdapter;
                if (serviceCardAdapter2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
                } else {
                    serviceCardAdapter4 = serviceCardAdapter2;
                }
                serviceCardAdapter4.toggleEditMode(false);
                liveTvFragment.updateButtonStates();
            }
        }
        return false;
    }

    private final void showRemoveDialog(final Service service) {
        if (getContext() == null) {
            return;
        }
        new AlertDialog.Builder(requireContext()).setTitle(R.string.dialog_remove_provider_title).setMessage(getString(R.string.dialog_remove_provider_message_format, service.getName())).setPositiveButton(R.string.common_yes, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LiveTvFragment.showRemoveDialog$lambda$0(this.f$0, service, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showRemoveDialog$lambda$0(LiveTvFragment liveTvFragment, Service service, DialogInterface dialogInterface, int i) {
        FragmentActivity activity = liveTvFragment.getActivity();
        ServiceCardAdapter serviceCardAdapter = null;
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            MainActivityProviderRepoKt.removeProvider(mainActivity, service.getId());
        }
        ServiceCardAdapter serviceCardAdapter2 = liveTvFragment.serviceAdapter;
        if (serviceCardAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            serviceCardAdapter2 = null;
        }
        serviceCardAdapter2.removeItem(service);
        Toast.makeText(liveTvFragment.getContext(), liveTvFragment.getString(R.string.toast_provider_removed_format, service.getName()), 0).show();
        ServiceCardAdapter serviceCardAdapter3 = liveTvFragment.serviceAdapter;
        if (serviceCardAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            serviceCardAdapter3 = null;
        }
        if (serviceCardAdapter3.getItemCount() == 0) {
            ServiceCardAdapter serviceCardAdapter4 = liveTvFragment.serviceAdapter;
            if (serviceCardAdapter4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            } else {
                serviceCardAdapter = serviceCardAdapter4;
            }
            serviceCardAdapter.toggleRemoveMode(false);
            liveTvFragment.updateButtonStates();
        }
    }

    private final void showRemoveManagedM3uDialog(final Service service) {
        final String managedFilePath = service.getManagedFilePath();
        if (managedFilePath == null) {
            return;
        }
        new AlertDialog.Builder(requireContext()).setTitle(R.string.dialog_remove_provider_title).setMessage(getString(R.string.dialog_remove_provider_message_format, service.getName())).setPositiveButton(R.string.common_yes, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LiveTvFragment.showRemoveManagedM3uDialog$lambda$0(this.f$0, managedFilePath, service, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showRemoveManagedM3uDialog$lambda$0(LiveTvFragment liveTvFragment, String str, Service service, DialogInterface dialogInterface, int i) {
        FragmentActivity activity = liveTvFragment.getActivity();
        ServiceCardAdapter serviceCardAdapter = null;
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            UserM3uListManagerKt.deleteManagedUserM3uFile(str);
            MainActivityProviderRepoKt.removeProvider(mainActivity, service.getId());
            ServiceCardAdapter serviceCardAdapter2 = liveTvFragment.serviceAdapter;
            if (serviceCardAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            } else {
                serviceCardAdapter = serviceCardAdapter2;
            }
            serviceCardAdapter.removeItem(service);
            Toast.makeText(liveTvFragment.getContext(), liveTvFragment.getString(R.string.toast_provider_removed_format, service.getName()), 0).show();
        }
    }

    private final void showRemoveUserListDialog(final Service service) {
        Long userListId = service.getUserListId();
        if (userListId != null) {
            final long jLongValue = userListId.longValue();
            new AlertDialog.Builder(requireContext()).setTitle(R.string.dialog_remove_user_channel_list_title).setMessage(getString(R.string.dialog_remove_user_channel_list_message_format, service.getName())).setPositiveButton(R.string.common_yes, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda12
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LiveTvFragment.showRemoveUserListDialog$lambda$0(this.f$0, service, jLongValue, dialogInterface, i);
                }
            }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showRemoveUserListDialog$lambda$0(LiveTvFragment liveTvFragment, Service service, long j, DialogInterface dialogInterface, int i) {
        LifecycleOwner viewLifecycleOwner = liveTvFragment.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new LiveTvFragment$showRemoveUserListDialog$1$1(liveTvFragment, service, j, null), 3, null);
    }

    private final void showShareIntent(Service service) {
        String managedFilePath = service.getManagedFilePath();
        if (managedFilePath == null) {
            return;
        }
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        Intent intentBuildManagedUserM3uShareIntent = UserM3uListManagerKt.buildManagedUserM3uShareIntent(contextRequireContext, managedFilePath, service.getName());
        if (intentBuildManagedUserM3uShareIntent != null) {
            startActivity(Intent.createChooser(intentBuildManagedUserM3uShareIntent, service.getName()));
        } else {
            Toast.makeText(requireContext(), getString(R.string.toast_user_channel_list_share_failed), 0).show();
        }
    }

    private final boolean showManagedUserListMenu(final Service service) {
        Context context;
        String managedFilePath = service.getManagedFilePath();
        if (managedFilePath == null || (context = getContext()) == null || StringsKt.isBlank(managedFilePath)) {
            return false;
        }
        AlertDialog alertDialogCreate = new AlertDialog.Builder(context).setTitle(service.getName()).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        float f = getResources().getDisplayMetrics().density;
        final LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        int i = (int) (24 * f);
        int i2 = (int) (12 * f);
        linearLayout.setPadding(i, i2, i, i2);
        String string = getString(R.string.common_share);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        showManagedUserListMenu$addButton(linearLayout, context, alertDialogCreate, string, new Function0() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda18
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return LiveTvFragment.showManagedUserListMenu$lambda$2(this.f$0, service);
            }
        });
        String string2 = getString(R.string.common_remove);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        showManagedUserListMenu$addButton(linearLayout, context, alertDialogCreate, string2, new Function0() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda19
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return LiveTvFragment.showManagedUserListMenu$lambda$3(this.f$0, service);
            }
        });
        String string3 = getString(R.string.common_cancel);
        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
        showManagedUserListMenu$addButton(linearLayout, context, alertDialogCreate, string3, new Function0() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda20
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Unit.INSTANCE;
            }
        });
        alertDialogCreate.setView(linearLayout);
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                LiveTvFragment.showManagedUserListMenu$lambda$5(linearLayout, dialogInterface);
            }
        });
        alertDialogCreate.show();
        return true;
    }

    private static final void showManagedUserListMenu$addButton(LinearLayout linearLayout, Context context, final AlertDialog alertDialog, String str, final Function0<Unit> function0) {
        Button button = new Button(context);
        button.setText(str);
        button.setBackground(context.getDrawable(R.drawable.channel_card_selector));
        button.setAllCaps(false);
        button.setTextColor(AppColors.INSTANCE.text(context));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.LiveTvFragment$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LiveTvFragment.showManagedUserListMenu$addButton$lambda$1$0(alertDialog, function0, view);
            }
        });
        linearLayout.addView(button);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showManagedUserListMenu$addButton$lambda$1$0(AlertDialog alertDialog, Function0 function0, View view) {
        alertDialog.dismiss();
        function0.invoke();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showManagedUserListMenu$lambda$2(LiveTvFragment liveTvFragment, Service service) {
        liveTvFragment.showShareIntent(service);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit showManagedUserListMenu$lambda$3(LiveTvFragment liveTvFragment, Service service) {
        liveTvFragment.showRemoveManagedM3uDialog(service);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showManagedUserListMenu$lambda$5(LinearLayout linearLayout, DialogInterface dialogInterface) {
        View childAt = linearLayout.getChildAt(0);
        if (childAt != null) {
            childAt.requestFocus();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        this._binding = null;
    }

    /* JADX INFO: compiled from: LiveTvFragment.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\u0004\u001a\u00020\u0005¨\u0006\u0006"}, d2 = {"Lcom/gunes/tv/LiveTvFragment$Companion;", "", "<init>", "()V", "newInstance", "Lcom/gunes/tv/LiveTvFragment;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final LiveTvFragment newInstance() {
            return new LiveTvFragment();
        }
    }
}
