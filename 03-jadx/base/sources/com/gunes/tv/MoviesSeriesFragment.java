package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageButton;
import androidx.appcompat.app.AlertDialog;
import androidx.compose.ui.spatial.RectListKt;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.SimpleItemAnimator;
import com.gunes.tv.databinding.FragmentMoviesSeriesBinding;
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
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: compiled from: MoviesSeriesFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000h\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0007\u0018\u0000 72\u00020\u0001:\u00017B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J$\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\b\u0010\u001f\u001a\u0004\u0018\u00010 2\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u001a\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\u001c2\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u0010\u0010&\u001a\u00020$2\u0006\u0010'\u001a\u00020(H\u0016J\u0010\u0010)\u001a\u00020$2\u0006\u0010*\u001a\u00020\u001aH\u0002J\b\u0010+\u001a\u00020$H\u0002J\b\u0010,\u001a\u00020$H\u0002J\b\u0010-\u001a\u00020$H\u0002J\b\u0010.\u001a\u00020$H\u0002J\u0010\u0010/\u001a\u00020$2\u0006\u00100\u001a\u000201H\u0002J\u000f\u00102\u001a\u0004\u0018\u00010\u0017H\u0002¢\u0006\u0002\u00103J\u0010\u00104\u001a\u00020$2\u0006\u00105\u001a\u00020\u0017H\u0002J\b\u00106\u001a\u00020$H\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082.¢\u0006\u0002\n\u0000R\u001d\u0010\u000b\u001a\u0004\u0018\u00010\f8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000f\u0010\u0010\u001a\u0004\b\r\u0010\u000eR\u001d\u0010\u0011\u001a\u0004\u0018\u00010\u00128BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0015\u0010\u0010\u001a\u0004\b\u0013\u0010\u0014R\u0012\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0018R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000¨\u00068"}, d2 = {"Lcom/gunes/tv/MoviesSeriesFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "_binding", "Lcom/gunes/tv/databinding/FragmentMoviesSeriesBinding;", "binding", "getBinding", "()Lcom/gunes/tv/databinding/FragmentMoviesSeriesBinding;", "vodSourceAdapter", "Lcom/gunes/tv/VodSourceAdapter;", "mainActivity", "Lcom/gunes/tv/MainActivity;", "getMainActivity", "()Lcom/gunes/tv/MainActivity;", "mainActivity$delegate", "Lkotlin/Lazy;", "vodDao", "Lcom/gunes/tv/VodDao;", "getVodDao", "()Lcom/gunes/tv/VodDao;", "vodDao$delegate", "pendingRestoreSourceId", "", "Ljava/lang/Integer;", "hasAppliedInitialRecyclerFocus", "", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "", "view", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "updateHeaderOrientation", "isLandscape", "setupRecyclerView", "setupButtons", "updateButtonStates", "setupTouchListener", "showRemoveDialog", "source", "Lcom/gunes/tv/VodSource;", "findFocusedSourceId", "()Ljava/lang/Integer;", "requestFocusForSource", "sourceId", "onDestroyView", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class MoviesSeriesFragment extends Fragment {
    private FragmentMoviesSeriesBinding _binding;
    private boolean hasAppliedInitialRecyclerFocus;
    private Integer pendingRestoreSourceId;
    private VodSourceAdapter vodSourceAdapter;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    /* JADX INFO: renamed from: mainActivity$delegate, reason: from kotlin metadata */
    private final Lazy mainActivity = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda4
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MoviesSeriesFragment.mainActivity_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: renamed from: vodDao$delegate, reason: from kotlin metadata */
    private final Lazy vodDao = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda5
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MoviesSeriesFragment.vodDao_delegate$lambda$0(this.f$0);
        }
    });

    private final FragmentMoviesSeriesBinding getBinding() {
        FragmentMoviesSeriesBinding fragmentMoviesSeriesBinding = this._binding;
        Intrinsics.checkNotNull(fragmentMoviesSeriesBinding);
        return fragmentMoviesSeriesBinding;
    }

    private final MainActivity getMainActivity() {
        return (MainActivity) this.mainActivity.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MainActivity mainActivity_delegate$lambda$0(MoviesSeriesFragment moviesSeriesFragment) {
        FragmentActivity activity = moviesSeriesFragment.getActivity();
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
    public static final VodDao vodDao_delegate$lambda$0(MoviesSeriesFragment moviesSeriesFragment) {
        VodDatabase vodDatabase$app_release;
        MainActivity mainActivity = moviesSeriesFragment.getMainActivity();
        if (mainActivity == null || (vodDatabase$app_release = mainActivity.getVodDatabase$app_release()) == null) {
            return null;
        }
        return vodDatabase$app_release.vodDao();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        this._binding = FragmentMoviesSeriesBinding.inflate(inflater, container, false);
        this.hasAppliedInitialRecyclerFocus = false;
        ConstraintLayout root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        setupRecyclerView();
        setupButtons();
        setupTouchListener();
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass1(null), 3, null);
        updateButtonStates();
        updateHeaderOrientation(getResources().getConfiguration().orientation == 2);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MoviesSeriesFragment$onViewCreated$1, reason: invalid class name */
    /* JADX INFO: compiled from: MoviesSeriesFragment.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MoviesSeriesFragment$onViewCreated$1", f = "MoviesSeriesFragment.kt", i = {}, l = {RectListKt.BitOffsetForGesturable}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return MoviesSeriesFragment.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Flow<List<VodSourceCardSummary>> allSourceCardSummaries;
            Flow flowDebounce;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                VodDao vodDao = MoviesSeriesFragment.this.getVodDao();
                if (vodDao != null && (allSourceCardSummaries = vodDao.getAllSourceCardSummaries()) != null && (flowDebounce = FlowKt.debounce(allSourceCardSummaries, 300L)) != null) {
                    this.label = 1;
                    if (FlowKt.collectLatest(flowDebounce, new C01501(MoviesSeriesFragment.this, null), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: renamed from: com.gunes.tv.MoviesSeriesFragment$onViewCreated$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: MoviesSeriesFragment.kt */
        @Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003H\n"}, d2 = {"<anonymous>", "", "summaries", "", "Lcom/gunes/tv/VodSourceCardSummary;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MoviesSeriesFragment$onViewCreated$1$1", f = "MoviesSeriesFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01501 extends SuspendLambda implements Function2<List<? extends VodSourceCardSummary>, Continuation<? super Unit>, Object> {
            /* synthetic */ Object L$0;
            int label;
            final /* synthetic */ MoviesSeriesFragment this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01501(MoviesSeriesFragment moviesSeriesFragment, Continuation<? super C01501> continuation) {
                super(2, continuation);
                this.this$0 = moviesSeriesFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                C01501 c01501 = new C01501(this.this$0, continuation);
                c01501.L$0 = obj;
                return c01501;
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ Object invoke(List<? extends VodSourceCardSummary> list, Continuation<? super Unit> continuation) {
                return invoke2((List<VodSourceCardSummary>) list, continuation);
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final Object invoke2(List<VodSourceCardSummary> list, Continuation<? super Unit> continuation) {
                return ((C01501) create(list, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                List list = (List) this.L$0;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.this$0._binding == null) {
                        return Unit.INSTANCE;
                    }
                    Log.d("MoviesSeriesFragment", list.size() + " VOD kaynağı yüklendi.");
                    VodSourceAdapter vodSourceAdapter = this.this$0.vodSourceAdapter;
                    if (vodSourceAdapter == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
                        vodSourceAdapter = null;
                    }
                    Context contextRequireContext = this.this$0.requireContext();
                    Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
                    vodSourceAdapter.updateSources(VodSourceCardMetadataKt.buildVodSourceCardUiModels(contextRequireContext, list));
                    this.this$0.updateButtonStates();
                    if (list.isEmpty()) {
                        this.this$0.pendingRestoreSourceId = null;
                        this.this$0.hasAppliedInitialRecyclerFocus = false;
                    } else if (this.this$0.pendingRestoreSourceId == null) {
                        if (!this.this$0.hasAppliedInitialRecyclerFocus) {
                            this.this$0.requestFocusForSource(((VodSourceCardSummary) CollectionsKt.first(list)).getSource().getId());
                        }
                    } else {
                        MoviesSeriesFragment moviesSeriesFragment = this.this$0;
                        Integer num = moviesSeriesFragment.pendingRestoreSourceId;
                        Intrinsics.checkNotNull(num);
                        moviesSeriesFragment.requestFocusForSource(num.intValue());
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onConfigurationChanged(newConfig);
        FragmentMoviesSeriesBinding fragmentMoviesSeriesBinding = this._binding;
        if (fragmentMoviesSeriesBinding == null) {
            return;
        }
        RecyclerView.LayoutManager layoutManager = fragmentMoviesSeriesBinding.serviceRecyclerView.getLayoutManager();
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
        FragmentMoviesSeriesBinding fragmentMoviesSeriesBinding = this._binding;
        if (fragmentMoviesSeriesBinding == null) {
            return;
        }
        float f = getResources().getDisplayMetrics().density;
        if (isLandscape) {
            fragmentMoviesSeriesBinding.buttonContainer.setOrientation(0);
            fragmentMoviesSeriesBinding.buttonContainer.setGravity(17);
            int i = (int) (8 * f);
            int i2 = (int) (4 * f);
            fragmentMoviesSeriesBinding.buttonContainer.setPadding(i, i2, i, i2);
            ViewGroup.LayoutParams layoutParams = fragmentMoviesSeriesBinding.tvVodTitle.getLayoutParams();
            marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
            if (marginLayoutParams != null) {
                marginLayoutParams.setMarginEnd((int) (16 * f));
                marginLayoutParams.bottomMargin = 0;
                fragmentMoviesSeriesBinding.tvVodTitle.setLayoutParams(marginLayoutParams);
                return;
            }
            return;
        }
        fragmentMoviesSeriesBinding.buttonContainer.setOrientation(1);
        fragmentMoviesSeriesBinding.buttonContainer.setGravity(1);
        int i3 = (int) (12 * f);
        int i4 = (int) (8 * f);
        fragmentMoviesSeriesBinding.buttonContainer.setPadding(i3, i3, i3, i4);
        ViewGroup.LayoutParams layoutParams2 = fragmentMoviesSeriesBinding.tvVodTitle.getLayoutParams();
        marginLayoutParams = layoutParams2 instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams2 : null;
        if (marginLayoutParams != null) {
            marginLayoutParams.setMarginEnd(0);
            marginLayoutParams.bottomMargin = i4;
            fragmentMoviesSeriesBinding.tvVodTitle.setLayoutParams(marginLayoutParams);
        }
    }

    private final void setupRecyclerView() {
        this.vodSourceAdapter = new VodSourceAdapter(CollectionsKt.emptyList(), new Function1() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MoviesSeriesFragment.setupRecyclerView$lambda$0(this.f$0, (VodSourceCardUiModel) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MoviesSeriesFragment.setupRecyclerView$lambda$1(this.f$0, (VodSource) obj);
            }
        }, new Function1() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda7
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MoviesSeriesFragment.setupRecyclerView$lambda$2(this.f$0, (VodSource) obj);
            }
        });
        RecyclerView recyclerView = getBinding().serviceRecyclerView;
        Context context = getContext();
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        recyclerView.setLayoutManager(new GridLayoutManager(context, ServiceGridSpanKt.serviceGridSpanCount(contextRequireContext)));
        RecyclerView.ItemAnimator itemAnimator = getBinding().serviceRecyclerView.getItemAnimator();
        VodSourceAdapter vodSourceAdapter = null;
        SimpleItemAnimator simpleItemAnimator = itemAnimator instanceof SimpleItemAnimator ? (SimpleItemAnimator) itemAnimator : null;
        if (simpleItemAnimator != null) {
            simpleItemAnimator.setSupportsChangeAnimations(false);
        }
        RecyclerView recyclerView2 = getBinding().serviceRecyclerView;
        VodSourceAdapter vodSourceAdapter2 = this.vodSourceAdapter;
        if (vodSourceAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
        } else {
            vodSourceAdapter = vodSourceAdapter2;
        }
        recyclerView2.setAdapter(vodSourceAdapter);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerView$lambda$0(MoviesSeriesFragment moviesSeriesFragment, VodSourceCardUiModel item) {
        Intrinsics.checkNotNullParameter(item, "item");
        moviesSeriesFragment.pendingRestoreSourceId = Integer.valueOf(item.getSource().getId());
        moviesSeriesFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, VodListFragment.INSTANCE.newInstance(item.getSource().getId(), (item.getMovieCount() != 0 || item.getSeriesCount() <= 0) ? "movie" : "series")).addToBackStack(null).commit();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerView$lambda$1(MoviesSeriesFragment moviesSeriesFragment, VodSource source) {
        Intrinsics.checkNotNullParameter(source, "source");
        moviesSeriesFragment.showRemoveDialog(source);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupRecyclerView$lambda$2(MoviesSeriesFragment moviesSeriesFragment, VodSource source) {
        Intrinsics.checkNotNullParameter(source, "source");
        moviesSeriesFragment.pendingRestoreSourceId = Integer.valueOf(source.getId());
        VodSourceAdapter vodSourceAdapter = null;
        moviesSeriesFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, AddVodSourceFragment.INSTANCE.newInstance(source.getId())).addToBackStack(null).commit();
        VodSourceAdapter vodSourceAdapter2 = moviesSeriesFragment.vodSourceAdapter;
        if (vodSourceAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
        } else {
            vodSourceAdapter = vodSourceAdapter2;
        }
        vodSourceAdapter.toggleEditMode(false);
        moviesSeriesFragment.updateButtonStates();
        return Unit.INSTANCE;
    }

    private final void setupButtons() {
        ImageButton imageButton = getBinding().btnMoviesSeriesSearch;
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MoviesSeriesFragment.setupButtons$lambda$0$0(this.f$0, view);
            }
        });
        imageButton.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda12
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                MoviesSeriesFragment.setupButtons$lambda$0$1(this.f$0, view, z);
            }
        });
        getBinding().btnAddChannelList.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MoviesSeriesFragment.setupButtons$lambda$1(this.f$0, view);
            }
        });
        Button btnAddChannelList = getBinding().btnAddChannelList;
        Intrinsics.checkNotNullExpressionValue(btnAddChannelList, "btnAddChannelList");
        ViewExtensionsKt.setupFocusEffect$default(btnAddChannelList, null, 1, null);
        getBinding().btnRemoveChannelList.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MoviesSeriesFragment.setupButtons$lambda$2(this.f$0, view);
            }
        });
        Button btnRemoveChannelList = getBinding().btnRemoveChannelList;
        Intrinsics.checkNotNullExpressionValue(btnRemoveChannelList, "btnRemoveChannelList");
        ViewExtensionsKt.setupFocusEffect(btnRemoveChannelList, new Function0() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(MoviesSeriesFragment.setupButtons$lambda$3(this.f$0));
            }
        });
        getBinding().btnEditChannelList.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MoviesSeriesFragment.setupButtons$lambda$4(this.f$0, view);
            }
        });
        Button btnEditChannelList = getBinding().btnEditChannelList;
        Intrinsics.checkNotNullExpressionValue(btnEditChannelList, "btnEditChannelList");
        ViewExtensionsKt.setupFocusEffect(btnEditChannelList, new Function0() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(MoviesSeriesFragment.setupButtons$lambda$5(this.f$0));
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$0$0(MoviesSeriesFragment moviesSeriesFragment, View view) {
        moviesSeriesFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, VodSearchFragment.INSTANCE.newInstance(-1)).addToBackStack(null).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$0$1(MoviesSeriesFragment moviesSeriesFragment, View view, boolean z) {
        AppColors appColors = AppColors.INSTANCE;
        Context contextRequireContext = moviesSeriesFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        int iAccent = appColors.accent(contextRequireContext);
        AppColors appColors2 = AppColors.INSTANCE;
        Context contextRequireContext2 = moviesSeriesFragment.requireContext();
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
    public static final void setupButtons$lambda$1(MoviesSeriesFragment moviesSeriesFragment, View view) {
        moviesSeriesFragment.getParentFragmentManager().beginTransaction().replace(R.id.main_content, AddVodSourceFragment.Companion.newInstance$default(AddVodSourceFragment.INSTANCE, 0, 1, null)).addToBackStack(null).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$2(MoviesSeriesFragment moviesSeriesFragment, View view) {
        VodSourceAdapter vodSourceAdapter = moviesSeriesFragment.vodSourceAdapter;
        VodSourceAdapter vodSourceAdapter2 = null;
        if (vodSourceAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            vodSourceAdapter = null;
        }
        boolean z = !vodSourceAdapter.getIsRemoveMode();
        VodSourceAdapter vodSourceAdapter3 = moviesSeriesFragment.vodSourceAdapter;
        if (vodSourceAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
        } else {
            vodSourceAdapter2 = vodSourceAdapter3;
        }
        vodSourceAdapter2.toggleRemoveMode(z);
        moviesSeriesFragment.updateButtonStates();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupButtons$lambda$3(MoviesSeriesFragment moviesSeriesFragment) {
        VodSourceAdapter vodSourceAdapter = moviesSeriesFragment.vodSourceAdapter;
        if (vodSourceAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            vodSourceAdapter = null;
        }
        return vodSourceAdapter.getIsRemoveMode();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$4(MoviesSeriesFragment moviesSeriesFragment, View view) {
        VodSourceAdapter vodSourceAdapter = moviesSeriesFragment.vodSourceAdapter;
        VodSourceAdapter vodSourceAdapter2 = null;
        if (vodSourceAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            vodSourceAdapter = null;
        }
        boolean z = !vodSourceAdapter.getIsEditMode();
        VodSourceAdapter vodSourceAdapter3 = moviesSeriesFragment.vodSourceAdapter;
        if (vodSourceAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
        } else {
            vodSourceAdapter2 = vodSourceAdapter3;
        }
        vodSourceAdapter2.toggleEditMode(z);
        moviesSeriesFragment.updateButtonStates();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupButtons$lambda$5(MoviesSeriesFragment moviesSeriesFragment) {
        VodSourceAdapter vodSourceAdapter = moviesSeriesFragment.vodSourceAdapter;
        if (vodSourceAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            vodSourceAdapter = null;
        }
        return vodSourceAdapter.getIsEditMode();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateButtonStates() {
        String string;
        FragmentMoviesSeriesBinding fragmentMoviesSeriesBinding = this._binding;
        if (fragmentMoviesSeriesBinding == null) {
            return;
        }
        Button button = fragmentMoviesSeriesBinding.btnRemoveChannelList;
        VodSourceAdapter vodSourceAdapter = this.vodSourceAdapter;
        VodSourceAdapter vodSourceAdapter2 = null;
        if (vodSourceAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            vodSourceAdapter = null;
        }
        if (vodSourceAdapter.getIsRemoveMode()) {
            string = getString(R.string.common_cancel);
        } else {
            string = getString(R.string.common_remove);
        }
        button.setText(string);
        Button btnRemoveChannelList = fragmentMoviesSeriesBinding.btnRemoveChannelList;
        Intrinsics.checkNotNullExpressionValue(btnRemoveChannelList, "btnRemoveChannelList");
        Button button2 = btnRemoveChannelList;
        VodSourceAdapter vodSourceAdapter3 = this.vodSourceAdapter;
        if (vodSourceAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            vodSourceAdapter3 = null;
        }
        ViewExtensionsKt.applyVodStyle(button2, vodSourceAdapter3.getIsRemoveMode());
        Button button3 = fragmentMoviesSeriesBinding.btnEditChannelList;
        VodSourceAdapter vodSourceAdapter4 = this.vodSourceAdapter;
        if (vodSourceAdapter4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            vodSourceAdapter4 = null;
        }
        button3.setText(getString(vodSourceAdapter4.getIsEditMode() ? R.string.common_cancel : R.string.common_edit));
        Button btnEditChannelList = fragmentMoviesSeriesBinding.btnEditChannelList;
        Intrinsics.checkNotNullExpressionValue(btnEditChannelList, "btnEditChannelList");
        Button button4 = btnEditChannelList;
        VodSourceAdapter vodSourceAdapter5 = this.vodSourceAdapter;
        if (vodSourceAdapter5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
        } else {
            vodSourceAdapter2 = vodSourceAdapter5;
        }
        ViewExtensionsKt.applyVodStyle(button4, vodSourceAdapter2.getIsEditMode());
        Button btnAddChannelList = fragmentMoviesSeriesBinding.btnAddChannelList;
        Intrinsics.checkNotNullExpressionValue(btnAddChannelList, "btnAddChannelList");
        ViewExtensionsKt.applyVodStyle(btnAddChannelList, false);
    }

    private final void setupTouchListener() {
        getBinding().getRoot().setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda9
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return MoviesSeriesFragment.setupTouchListener$lambda$0(this.f$0, view, motionEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:12:0x0021  */
    public static final boolean setupTouchListener$lambda$0(MoviesSeriesFragment moviesSeriesFragment, View view, MotionEvent motionEvent) {
        VodSourceAdapter vodSourceAdapter = moviesSeriesFragment.vodSourceAdapter;
        VodSourceAdapter vodSourceAdapter2 = null;
        if (vodSourceAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            vodSourceAdapter = null;
        }
        if (!vodSourceAdapter.getIsRemoveMode()) {
            VodSourceAdapter vodSourceAdapter3 = moviesSeriesFragment.vodSourceAdapter;
            if (vodSourceAdapter3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
                vodSourceAdapter3 = null;
            }
            if (vodSourceAdapter3.getIsEditMode()) {
                if (motionEvent.getAction() == 0) {
                    return false;
                }
            }
        } else {
            if (motionEvent.getAction() == 0 || moviesSeriesFragment._binding == null) {
                return false;
            }
            Rect rect = new Rect();
            moviesSeriesFragment.getBinding().serviceRecyclerView.getGlobalVisibleRect(rect);
            if (!rect.contains((int) motionEvent.getRawX(), (int) motionEvent.getRawY())) {
                VodSourceAdapter vodSourceAdapter4 = moviesSeriesFragment.vodSourceAdapter;
                if (vodSourceAdapter4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
                    vodSourceAdapter4 = null;
                }
                vodSourceAdapter4.toggleRemoveMode(false);
                VodSourceAdapter vodSourceAdapter5 = moviesSeriesFragment.vodSourceAdapter;
                if (vodSourceAdapter5 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
                } else {
                    vodSourceAdapter2 = vodSourceAdapter5;
                }
                vodSourceAdapter2.toggleEditMode(false);
                moviesSeriesFragment.updateButtonStates();
            }
        }
        return false;
    }

    private final void showRemoveDialog(final VodSource source) {
        if (getContext() == null) {
            return;
        }
        new AlertDialog.Builder(requireContext()).setTitle(R.string.dialog_remove_vod_source_title).setMessage(getString(R.string.dialog_remove_vod_source_message_format, source.getName())).setPositiveButton(R.string.common_yes, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda8
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MoviesSeriesFragment.showRemoveDialog$lambda$0(this.f$0, source, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showRemoveDialog$lambda$0(MoviesSeriesFragment moviesSeriesFragment, VodSource vodSource, DialogInterface dialogInterface, int i) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(moviesSeriesFragment), null, null, new MoviesSeriesFragment$showRemoveDialog$1$1(moviesSeriesFragment, vodSource, null), 3, null);
    }

    private final Integer findFocusedSourceId() {
        View viewFindFocus;
        RecyclerView.ViewHolder viewHolderFindContainingViewHolder;
        FragmentMoviesSeriesBinding fragmentMoviesSeriesBinding = this._binding;
        VodSourceAdapter vodSourceAdapter = null;
        if (fragmentMoviesSeriesBinding == null || (viewFindFocus = fragmentMoviesSeriesBinding.serviceRecyclerView.findFocus()) == null || (viewHolderFindContainingViewHolder = fragmentMoviesSeriesBinding.serviceRecyclerView.findContainingViewHolder(viewFindFocus)) == null) {
            return null;
        }
        VodSourceAdapter vodSourceAdapter2 = this.vodSourceAdapter;
        if (vodSourceAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
        } else {
            vodSourceAdapter = vodSourceAdapter2;
        }
        return vodSourceAdapter.getSourceIdAt(viewHolderFindContainingViewHolder.getBindingAdapterPosition());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void requestFocusForSource(int sourceId) {
        FragmentMoviesSeriesBinding fragmentMoviesSeriesBinding = this._binding;
        if (fragmentMoviesSeriesBinding == null) {
            return;
        }
        VodSourceAdapter vodSourceAdapter = this.vodSourceAdapter;
        if (vodSourceAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            vodSourceAdapter = null;
        }
        final int iFindPositionBySourceId = vodSourceAdapter.findPositionBySourceId(sourceId);
        if (iFindPositionBySourceId == -1) {
            this.pendingRestoreSourceId = null;
        } else {
            fragmentMoviesSeriesBinding.serviceRecyclerView.scrollToPosition(iFindPositionBySourceId);
            fragmentMoviesSeriesBinding.serviceRecyclerView.post(new Runnable() { // from class: com.gunes.tv.MoviesSeriesFragment$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    MoviesSeriesFragment.requestFocusForSource$lambda$0(this.f$0, iFindPositionBySourceId);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestFocusForSource$lambda$0(MoviesSeriesFragment moviesSeriesFragment, int i) {
        FragmentMoviesSeriesBinding fragmentMoviesSeriesBinding = moviesSeriesFragment._binding;
        if (fragmentMoviesSeriesBinding == null) {
            return;
        }
        RecyclerView.ViewHolder viewHolderFindViewHolderForAdapterPosition = fragmentMoviesSeriesBinding.serviceRecyclerView.findViewHolderForAdapterPosition(i);
        View view = viewHolderFindViewHolderForAdapterPosition != null ? viewHolderFindViewHolderForAdapterPosition.itemView : null;
        if (view == null || !view.requestFocus()) {
            return;
        }
        moviesSeriesFragment.pendingRestoreSourceId = null;
        moviesSeriesFragment.hasAppliedInitialRecyclerFocus = true;
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        this._binding = null;
    }

    /* JADX INFO: compiled from: MoviesSeriesFragment.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\u0004\u001a\u00020\u0005¨\u0006\u0006"}, d2 = {"Lcom/gunes/tv/MoviesSeriesFragment$Companion;", "", "<init>", "()V", "newInstance", "Lcom/gunes/tv/MoviesSeriesFragment;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final MoviesSeriesFragment newInstance() {
            return new MoviesSeriesFragment();
        }
    }
}
