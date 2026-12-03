package com.gunes.tv;

import android.app.Dialog;
import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.ImageButton;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.compose.runtime.GapComposerKt;
import androidx.fragment.app.DialogFragment;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import com.google.android.material.button.MaterialButton;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.util.Arrays;
import java.util.Locale;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: compiled from: SpeedTestDialog.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010!\u001a\u00020\"2\b\u0010#\u001a\u0004\u0018\u00010$H\u0016J&\u0010%\u001a\u0004\u0018\u00010\u00182\u0006\u0010&\u001a\u00020'2\b\u0010(\u001a\u0004\u0018\u00010)2\b\u0010#\u001a\u0004\u0018\u00010$H\u0016J\u001a\u0010*\u001a\u00020\"2\u0006\u0010+\u001a\u00020\u00182\b\u0010#\u001a\u0004\u0018\u00010$H\u0016J\b\u0010,\u001a\u00020\"H\u0016J\b\u0010-\u001a\u00020\"H\u0002J\b\u0010.\u001a\u00020\"H\u0002J\u0010\u0010/\u001a\u00020\"2\u0006\u00100\u001a\u000201H\u0002J\u0010\u00102\u001a\u0002032\u0006\u00104\u001a\u000205H\u0002J\b\u00106\u001a\u00020\"H\u0016R\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\b\u0010\t\u001a\u0004\b\u0006\u0010\u0007R\u000e\u0010\n\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u000bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001cX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001cX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082.¢\u0006\u0002\n\u0000¨\u00067"}, d2 = {"Lcom/gunes/tv/SpeedTestDialog;", "Landroidx/fragment/app/DialogFragment;", "<init>", "()V", "speedTestManager", "Lcom/gunes/tv/SpeedTestManager;", "getSpeedTestManager", "()Lcom/gunes/tv/SpeedTestManager;", "speedTestManager$delegate", "Lkotlin/Lazy;", "tvStatusBadge", "Landroid/widget/TextView;", "tvSpeedValue", "tvSpeedUnit", "tvSpeedMbs", "pbSpeedTest", "Landroid/widget/ProgressBar;", "tvPingValue", "tvPingStatus", "tvJitterValue", "tvJitterStatus", "tvPeakValue", "tvPeakStatus", "containerVerdict", "Landroid/view/View;", "tvVerdictTitle", "tvVerdictDesc", "btnRestartTest", "Lcom/google/android/material/button/MaterialButton;", "btnFastCom", "btnDialogCloseBottom", "btnCloseTop", "Landroid/widget/ImageButton;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onViewCreated", "view", "onStart", "setupButtons", "observeSpeedTestState", "updateUiWithState", RemoteConfigConstants.ResponseFieldKey.STATE, "Lcom/gunes/tv/SpeedTestState;", "dp", "", "value", "", "onDestroyView", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SpeedTestDialog extends DialogFragment {
    public static final int $stable = 8;
    private ImageButton btnCloseTop;
    private MaterialButton btnDialogCloseBottom;
    private MaterialButton btnFastCom;
    private MaterialButton btnRestartTest;
    private View containerVerdict;
    private ProgressBar pbSpeedTest;

    /* JADX INFO: renamed from: speedTestManager$delegate, reason: from kotlin metadata */
    private final Lazy speedTestManager = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.SpeedTestDialog$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return SpeedTestDialog.speedTestManager_delegate$lambda$0();
        }
    });
    private TextView tvJitterStatus;
    private TextView tvJitterValue;
    private TextView tvPeakStatus;
    private TextView tvPeakValue;
    private TextView tvPingStatus;
    private TextView tvPingValue;
    private TextView tvSpeedMbs;
    private TextView tvSpeedUnit;
    private TextView tvSpeedValue;
    private TextView tvStatusBadge;
    private TextView tvVerdictDesc;
    private TextView tvVerdictTitle;

    /* JADX INFO: compiled from: SpeedTestDialog.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[StreamQualityVerdict.values().length];
            try {
                iArr[StreamQualityVerdict.EXCELLENT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[StreamQualityVerdict.GOOD.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[StreamQualityVerdict.POOR.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[SpeedTestStage.values().length];
            try {
                iArr2[SpeedTestStage.IDLE.ordinal()] = 1;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr2[SpeedTestStage.PING.ordinal()] = 2;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[SpeedTestStage.DOWNLOAD.ordinal()] = 3;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr2[SpeedTestStage.COMPLETED.ordinal()] = 4;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr2[SpeedTestStage.ERROR.ordinal()] = 5;
            } catch (NoSuchFieldError unused8) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final SpeedTestManager getSpeedTestManager() {
        return (SpeedTestManager) this.speedTestManager.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final SpeedTestManager speedTestManager_delegate$lambda$0() {
        return new SpeedTestManager();
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setStyle(1, R.style.AppTheme);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        View viewInflate = inflater.inflate(R.layout.dialog_speed_test, container, false);
        View viewFindViewById = viewInflate.findViewById(R.id.tv_status_badge);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
        this.tvStatusBadge = (TextView) viewFindViewById;
        View viewFindViewById2 = viewInflate.findViewById(R.id.tv_speed_value);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
        this.tvSpeedValue = (TextView) viewFindViewById2;
        View viewFindViewById3 = viewInflate.findViewById(R.id.tv_speed_unit);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
        this.tvSpeedUnit = (TextView) viewFindViewById3;
        View viewFindViewById4 = viewInflate.findViewById(R.id.tv_speed_mbs);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
        this.tvSpeedMbs = (TextView) viewFindViewById4;
        View viewFindViewById5 = viewInflate.findViewById(R.id.pb_speed_test);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
        this.pbSpeedTest = (ProgressBar) viewFindViewById5;
        View viewFindViewById6 = viewInflate.findViewById(R.id.tv_ping_value);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById6, "findViewById(...)");
        this.tvPingValue = (TextView) viewFindViewById6;
        View viewFindViewById7 = viewInflate.findViewById(R.id.tv_ping_status);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById7, "findViewById(...)");
        this.tvPingStatus = (TextView) viewFindViewById7;
        View viewFindViewById8 = viewInflate.findViewById(R.id.tv_jitter_value);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById8, "findViewById(...)");
        this.tvJitterValue = (TextView) viewFindViewById8;
        View viewFindViewById9 = viewInflate.findViewById(R.id.tv_jitter_status);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById9, "findViewById(...)");
        this.tvJitterStatus = (TextView) viewFindViewById9;
        View viewFindViewById10 = viewInflate.findViewById(R.id.tv_peak_value);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById10, "findViewById(...)");
        this.tvPeakValue = (TextView) viewFindViewById10;
        View viewFindViewById11 = viewInflate.findViewById(R.id.tv_peak_status);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById11, "findViewById(...)");
        this.tvPeakStatus = (TextView) viewFindViewById11;
        View viewFindViewById12 = viewInflate.findViewById(R.id.container_verdict);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById12, "findViewById(...)");
        this.containerVerdict = viewFindViewById12;
        View viewFindViewById13 = viewInflate.findViewById(R.id.tv_verdict_title);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById13, "findViewById(...)");
        this.tvVerdictTitle = (TextView) viewFindViewById13;
        View viewFindViewById14 = viewInflate.findViewById(R.id.tv_verdict_desc);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById14, "findViewById(...)");
        this.tvVerdictDesc = (TextView) viewFindViewById14;
        View viewFindViewById15 = viewInflate.findViewById(R.id.btn_restart_test);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById15, "findViewById(...)");
        this.btnRestartTest = (MaterialButton) viewFindViewById15;
        View viewFindViewById16 = viewInflate.findViewById(R.id.btn_fast_com);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById16, "findViewById(...)");
        this.btnFastCom = (MaterialButton) viewFindViewById16;
        View viewFindViewById17 = viewInflate.findViewById(R.id.btn_dialog_close_bottom);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById17, "findViewById(...)");
        this.btnDialogCloseBottom = (MaterialButton) viewFindViewById17;
        View viewFindViewById18 = viewInflate.findViewById(R.id.btn_close_top);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById18, "findViewById(...)");
        this.btnCloseTop = (ImageButton) viewFindViewById18;
        setupButtons();
        observeSpeedTestState();
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        SpeedTestManager speedTestManager = getSpeedTestManager();
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        speedTestManager.startTest(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner));
        MaterialButton materialButton = this.btnRestartTest;
        if (materialButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnRestartTest");
            materialButton = null;
        }
        materialButton.requestFocus();
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onStart() {
        Window window;
        super.onStart();
        Dialog dialog = getDialog();
        if (dialog == null || (window = dialog.getWindow()) == null) {
            return;
        }
        window.setLayout(RangesKt.coerceAtMost((int) (getResources().getDisplayMetrics().widthPixels * 0.9f), dp(650.0f)), -2);
    }

    private final void setupButtons() {
        MaterialButton materialButton = this.btnRestartTest;
        ImageButton imageButton = null;
        if (materialButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnRestartTest");
            materialButton = null;
        }
        materialButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SpeedTestDialog$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SpeedTestDialog.setupButtons$lambda$0(this.f$0, view);
            }
        });
        MaterialButton materialButton2 = this.btnFastCom;
        if (materialButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnFastCom");
            materialButton2 = null;
        }
        materialButton2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SpeedTestDialog$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SpeedTestDialog.setupButtons$lambda$1(this.f$0, view);
            }
        });
        MaterialButton materialButton3 = this.btnDialogCloseBottom;
        if (materialButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnDialogCloseBottom");
            materialButton3 = null;
        }
        materialButton3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SpeedTestDialog$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.dismiss();
            }
        });
        ImageButton imageButton2 = this.btnCloseTop;
        if (imageButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnCloseTop");
        } else {
            imageButton = imageButton2;
        }
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.SpeedTestDialog$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.dismiss();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$0(SpeedTestDialog speedTestDialog, View view) {
        SpeedTestManager speedTestManager = speedTestDialog.getSpeedTestManager();
        LifecycleOwner viewLifecycleOwner = speedTestDialog.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        speedTestManager.startTest(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupButtons$lambda$1(SpeedTestDialog speedTestDialog, View view) {
        try {
            speedTestDialog.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://fast.com")));
        } catch (Exception unused) {
            Toast.makeText(speedTestDialog.getContext(), speedTestDialog.getString(R.string.settings_browser_not_found), 0).show();
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.SpeedTestDialog$observeSpeedTestState$1, reason: invalid class name */
    /* JADX INFO: compiled from: SpeedTestDialog.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SpeedTestDialog$observeSpeedTestState$1", f = "SpeedTestDialog.kt", i = {}, l = {GapComposerKt.nodeKey}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return SpeedTestDialog.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX INFO: renamed from: com.gunes.tv.SpeedTestDialog$observeSpeedTestState$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: SpeedTestDialog.kt */
        @Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"}, d2 = {"<anonymous>", "", RemoteConfigConstants.ResponseFieldKey.STATE, "Lcom/gunes/tv/SpeedTestState;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.SpeedTestDialog$observeSpeedTestState$1$1", f = "SpeedTestDialog.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01651 extends SuspendLambda implements Function2<SpeedTestState, Continuation<? super Unit>, Object> {
            /* synthetic */ Object L$0;
            int label;
            final /* synthetic */ SpeedTestDialog this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01651(SpeedTestDialog speedTestDialog, Continuation<? super C01651> continuation) {
                super(2, continuation);
                this.this$0 = speedTestDialog;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                C01651 c01651 = new C01651(this.this$0, continuation);
                c01651.L$0 = obj;
                return c01651;
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(SpeedTestState speedTestState, Continuation<? super Unit> continuation) {
                return ((C01651) create(speedTestState, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                SpeedTestState speedTestState = (SpeedTestState) this.L$0;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.updateUiWithState(speedTestState);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (FlowKt.collectLatest(SpeedTestDialog.this.getSpeedTestManager().getState(), new C01651(SpeedTestDialog.this, null), this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }
    }

    private final void observeSpeedTestState() {
        LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), null, null, new AnonymousClass1(null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateUiWithState(SpeedTestState state) {
        String str;
        TextView textView;
        TextView textView2;
        TextView textView3;
        TextView textView4;
        ProgressBar progressBar = this.pbSpeedTest;
        if (progressBar == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pbSpeedTest");
            progressBar = null;
        }
        progressBar.setProgress(state.getProgressPercent());
        TextView textView5 = this.tvSpeedValue;
        if (textView5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvSpeedValue");
            textView5 = null;
        }
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str2 = String.format(Locale.US, "%.1f", Arrays.copyOf(new Object[]{Double.valueOf(state.getCurrentSpeedMbps())}, 1));
        Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
        textView5.setText(str2);
        TextView textView6 = this.tvSpeedMbs;
        if (textView6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvSpeedMbs");
            textView6 = null;
        }
        textView6.setText(getString(R.string.speed_test_mbs_format, Double.valueOf(state.getCurrentSpeedMbs())));
        if (state.getPingMs() > 0) {
            TextView textView7 = this.tvPingValue;
            if (textView7 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvPingValue");
                textView7 = null;
            }
            textView7.setText(getString(R.string.speed_test_ms_format, Long.valueOf(state.getPingMs())));
            if (state.getPingMs() < 50) {
                TextView textView8 = this.tvPingValue;
                if (textView8 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvPingValue");
                    textView8 = null;
                }
                textView8.setTextColor(Color.parseColor("#4ADE80"));
                TextView textView9 = this.tvPingStatus;
                if (textView9 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvPingStatus");
                    textView9 = null;
                }
                textView9.setText(getString(R.string.speed_test_ping_good));
                TextView textView10 = this.tvPingStatus;
                if (textView10 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvPingStatus");
                    textView10 = null;
                }
                textView10.setTextColor(Color.parseColor("#4ADE80"));
            } else if (state.getPingMs() <= 100) {
                TextView textView11 = this.tvPingValue;
                if (textView11 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvPingValue");
                    textView11 = null;
                }
                textView11.setTextColor(Color.parseColor("#FACC15"));
                TextView textView12 = this.tvPingStatus;
                if (textView12 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvPingStatus");
                    textView12 = null;
                }
                textView12.setText(getString(R.string.speed_test_ping_medium));
                TextView textView13 = this.tvPingStatus;
                if (textView13 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvPingStatus");
                    textView13 = null;
                }
                textView13.setTextColor(Color.parseColor("#FACC15"));
            } else {
                TextView textView14 = this.tvPingValue;
                if (textView14 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvPingValue");
                    textView14 = null;
                }
                textView14.setTextColor(Color.parseColor("#F87171"));
                TextView textView15 = this.tvPingStatus;
                if (textView15 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvPingStatus");
                    textView15 = null;
                }
                textView15.setText(getString(R.string.speed_test_ping_poor));
                TextView textView16 = this.tvPingStatus;
                if (textView16 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvPingStatus");
                    textView16 = null;
                }
                textView16.setTextColor(Color.parseColor("#F87171"));
            }
        } else {
            TextView textView17 = this.tvPingValue;
            if (textView17 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvPingValue");
                textView17 = null;
            }
            textView17.setText("-- ms");
            TextView textView18 = this.tvPingValue;
            if (textView18 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvPingValue");
                textView18 = null;
            }
            textView18.setTextColor(Color.parseColor("#F8FAFC"));
            TextView textView19 = this.tvPingStatus;
            if (textView19 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvPingStatus");
                textView19 = null;
            }
            textView19.setText(getString(R.string.speed_test_ping_desc_default));
            TextView textView20 = this.tvPingStatus;
            if (textView20 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvPingStatus");
                textView20 = null;
            }
            textView20.setTextColor(Color.parseColor("#94A3B8"));
        }
        if (state.getJitterMs() > 0) {
            TextView textView21 = this.tvJitterValue;
            if (textView21 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvJitterValue");
                textView21 = null;
            }
            textView21.setText(getString(R.string.speed_test_ms_format, Long.valueOf(state.getJitterMs())));
            if (state.getJitterMs() < 15) {
                TextView textView22 = this.tvJitterValue;
                if (textView22 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvJitterValue");
                    textView22 = null;
                }
                textView22.setTextColor(Color.parseColor("#4ADE80"));
                TextView textView23 = this.tvJitterStatus;
                if (textView23 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvJitterStatus");
                    textView23 = null;
                }
                textView23.setText(getString(R.string.speed_test_jitter_good));
                TextView textView24 = this.tvJitterStatus;
                if (textView24 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvJitterStatus");
                    textView24 = null;
                }
                textView24.setTextColor(Color.parseColor("#4ADE80"));
            } else if (state.getJitterMs() <= 35) {
                TextView textView25 = this.tvJitterValue;
                if (textView25 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvJitterValue");
                    textView25 = null;
                }
                textView25.setTextColor(Color.parseColor("#FACC15"));
                TextView textView26 = this.tvJitterStatus;
                if (textView26 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvJitterStatus");
                    textView26 = null;
                }
                textView26.setText(getString(R.string.speed_test_jitter_medium));
                TextView textView27 = this.tvJitterStatus;
                if (textView27 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvJitterStatus");
                    textView27 = null;
                }
                textView27.setTextColor(Color.parseColor("#FACC15"));
            } else {
                TextView textView28 = this.tvJitterValue;
                if (textView28 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvJitterValue");
                    textView28 = null;
                }
                textView28.setTextColor(Color.parseColor("#F87171"));
                TextView textView29 = this.tvJitterStatus;
                if (textView29 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvJitterStatus");
                    textView29 = null;
                }
                textView29.setText(getString(R.string.speed_test_jitter_poor));
                TextView textView30 = this.tvJitterStatus;
                if (textView30 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvJitterStatus");
                    textView30 = null;
                }
                textView30.setTextColor(Color.parseColor("#F87171"));
            }
        } else {
            TextView textView31 = this.tvJitterValue;
            if (textView31 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvJitterValue");
                textView31 = null;
            }
            textView31.setText("-- ms");
            TextView textView32 = this.tvJitterValue;
            if (textView32 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvJitterValue");
                textView32 = null;
            }
            textView32.setTextColor(Color.parseColor("#F8FAFC"));
            TextView textView33 = this.tvJitterStatus;
            if (textView33 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvJitterStatus");
                textView33 = null;
            }
            textView33.setText(getString(R.string.speed_test_jitter_desc_default));
            TextView textView34 = this.tvJitterStatus;
            if (textView34 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvJitterStatus");
                textView34 = null;
            }
            textView34.setTextColor(Color.parseColor("#94A3B8"));
        }
        TextView textView35 = this.tvPeakValue;
        if (textView35 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvPeakValue");
            textView35 = null;
        }
        if (state.getPeakSpeedMbps() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
            StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
            str = String.format(Locale.US, "%.1f Mbps", Arrays.copyOf(new Object[]{Double.valueOf(state.getPeakSpeedMbps())}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        } else {
            str = "-- Mbps";
        }
        textView35.setText(str);
        TextView textView36 = this.tvPeakStatus;
        if (textView36 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvPeakStatus");
            textView36 = null;
        }
        textView36.setText(getString(R.string.speed_test_peak_desc));
        int i = WhenMappings.$EnumSwitchMapping$1[state.getStage().ordinal()];
        if (i == 1) {
            TextView textView37 = this.tvStatusBadge;
            if (textView37 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvStatusBadge");
                textView37 = null;
            }
            textView37.setText(getString(R.string.speed_test_status_idle));
            TextView textView38 = this.tvStatusBadge;
            if (textView38 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvStatusBadge");
                textView38 = null;
            }
            textView38.setBackgroundResource(R.drawable.bg_badge_green);
            TextView textView39 = this.tvVerdictTitle;
            if (textView39 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView39 = null;
            }
            textView39.setText(getString(R.string.speed_test_verdict_testing));
            TextView textView40 = this.tvVerdictDesc;
            if (textView40 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictDesc");
                textView40 = null;
            }
            textView40.setText(getString(R.string.speed_test_verdict_initial_desc));
            TextView textView41 = this.tvVerdictTitle;
            if (textView41 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView41 = null;
            }
            textView41.setTextColor(Color.parseColor("#38BDF8"));
            Unit unit = Unit.INSTANCE;
            return;
        }
        if (i == 2) {
            TextView textView42 = this.tvStatusBadge;
            if (textView42 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvStatusBadge");
                textView42 = null;
            }
            textView42.setText(getString(R.string.speed_test_status_ping));
            TextView textView43 = this.tvStatusBadge;
            if (textView43 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvStatusBadge");
                textView43 = null;
            }
            textView43.setBackgroundResource(R.drawable.bg_badge_green);
            TextView textView44 = this.tvVerdictTitle;
            if (textView44 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView44 = null;
            }
            textView44.setText(getString(R.string.speed_test_verdict_testing));
            TextView textView45 = this.tvVerdictDesc;
            if (textView45 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictDesc");
                textView45 = null;
            }
            textView45.setText(getString(R.string.speed_test_verdict_initial_desc));
            TextView textView46 = this.tvVerdictTitle;
            if (textView46 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView46 = null;
            }
            textView46.setTextColor(Color.parseColor("#38BDF8"));
            Unit unit2 = Unit.INSTANCE;
            return;
        }
        if (i == 3) {
            TextView textView47 = this.tvStatusBadge;
            if (textView47 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvStatusBadge");
                textView47 = null;
            }
            textView47.setText(getString(R.string.speed_test_status_download));
            TextView textView48 = this.tvStatusBadge;
            if (textView48 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvStatusBadge");
                textView48 = null;
            }
            textView48.setBackgroundResource(R.drawable.bg_badge_green);
            TextView textView49 = this.tvVerdictTitle;
            if (textView49 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView49 = null;
            }
            textView49.setText(getString(R.string.speed_test_verdict_testing));
            TextView textView50 = this.tvVerdictDesc;
            if (textView50 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictDesc");
                textView50 = null;
            }
            textView50.setText(getString(R.string.speed_test_verdict_initial_desc));
            TextView textView51 = this.tvVerdictTitle;
            if (textView51 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView51 = null;
            }
            textView51.setTextColor(Color.parseColor("#38BDF8"));
            Unit unit3 = Unit.INSTANCE;
            return;
        }
        if (i != 4) {
            if (i != 5) {
                throw new NoWhenBranchMatchedException();
            }
            TextView textView52 = this.tvStatusBadge;
            if (textView52 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvStatusBadge");
                textView52 = null;
            }
            textView52.setText(getString(R.string.speed_test_status_error));
            TextView textView53 = this.tvStatusBadge;
            if (textView53 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvStatusBadge");
                textView53 = null;
            }
            textView53.setBackgroundResource(R.drawable.bg_chip_meta);
            TextView textView54 = this.tvVerdictTitle;
            if (textView54 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView54 = null;
            }
            textView54.setText(getString(R.string.speed_test_status_error));
            TextView textView55 = this.tvVerdictTitle;
            if (textView55 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView55 = null;
            }
            textView55.setTextColor(Color.parseColor("#F87171"));
            TextView textView56 = this.tvVerdictDesc;
            if (textView56 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictDesc");
                textView4 = null;
            } else {
                textView4 = textView56;
            }
            String errorMessage = state.getErrorMessage();
            if (errorMessage == null) {
                errorMessage = getString(R.string.speed_test_status_error);
                Intrinsics.checkNotNullExpressionValue(errorMessage, "getString(...)");
            }
            textView4.setText(errorMessage);
            Unit unit4 = Unit.INSTANCE;
            return;
        }
        TextView textView57 = this.tvStatusBadge;
        if (textView57 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvStatusBadge");
            textView57 = null;
        }
        textView57.setText(getString(R.string.speed_test_status_completed));
        TextView textView58 = this.tvStatusBadge;
        if (textView58 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvStatusBadge");
            textView58 = null;
        }
        textView58.setBackgroundResource(R.drawable.bg_badge_green);
        int i2 = WhenMappings.$EnumSwitchMapping$0[state.getVerdict().ordinal()];
        if (i2 == 1) {
            TextView textView59 = this.tvVerdictTitle;
            if (textView59 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView59 = null;
            }
            textView59.setText(getString(R.string.speed_test_verdict_excellent_title));
            TextView textView60 = this.tvVerdictTitle;
            if (textView60 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView60 = null;
            }
            textView60.setTextColor(Color.parseColor("#4ADE80"));
            TextView textView61 = this.tvVerdictDesc;
            if (textView61 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictDesc");
                textView = null;
            } else {
                textView = textView61;
            }
            textView.setText(getString(R.string.speed_test_verdict_excellent_desc));
            Unit unit5 = Unit.INSTANCE;
            return;
        }
        if (i2 == 2) {
            TextView textView62 = this.tvVerdictTitle;
            if (textView62 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView62 = null;
            }
            textView62.setText(getString(R.string.speed_test_verdict_good_title));
            TextView textView63 = this.tvVerdictTitle;
            if (textView63 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
                textView63 = null;
            }
            textView63.setTextColor(Color.parseColor("#FACC15"));
            TextView textView64 = this.tvVerdictDesc;
            if (textView64 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvVerdictDesc");
                textView2 = null;
            } else {
                textView2 = textView64;
            }
            textView2.setText(getString(R.string.speed_test_verdict_good_desc));
            Unit unit6 = Unit.INSTANCE;
            return;
        }
        if (i2 != 3) {
            throw new NoWhenBranchMatchedException();
        }
        TextView textView65 = this.tvVerdictTitle;
        if (textView65 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
            textView65 = null;
        }
        textView65.setText(getString(R.string.speed_test_verdict_poor_title));
        TextView textView66 = this.tvVerdictTitle;
        if (textView66 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvVerdictTitle");
            textView66 = null;
        }
        textView66.setTextColor(Color.parseColor("#F87171"));
        TextView textView67 = this.tvVerdictDesc;
        if (textView67 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvVerdictDesc");
            textView3 = null;
        } else {
            textView3 = textView67;
        }
        textView3.setText(getString(R.string.speed_test_verdict_poor_desc));
        Unit unit7 = Unit.INSTANCE;
    }

    private final int dp(float value) {
        return (int) (value * getResources().getDisplayMetrics().density);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        getSpeedTestManager().cancelTest();
    }
}
