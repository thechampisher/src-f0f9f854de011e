package com.gunes.tv;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.net.Uri;
import android.util.Log;
import android.view.View;
import android.widget.ImageButton;
import androidx.compose.foundation.style.ResolvedStyleKt;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.common.MediaItem;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.gms.location.LocationRequest;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;

/* JADX INFO: compiled from: PlayerFragmentDlna.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000<\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0014\u0010\u0002\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0000\u001a\f\u0010\u0007\u001a\u00020\u0003*\u00020\u0004H\u0000\u001aB\u0010\b\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0016\b\u0002\u0010\r\u001a\u0010\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f\u0018\u00010\u000e2\b\b\u0002\u0010\u000f\u001a\u00020\u0010H\u0000\u001a\u0016\u0010\u0011\u001a\u00020\u0003*\u00020\u00042\b\b\u0002\u0010\u000f\u001a\u00020\u0010H\u0000\u001a\f\u0010\u0012\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u000e\u0010\u0013\u001a\u0004\u0018\u00010\f*\u00020\u0004H\u0002\u001a*\u0010\u0014\u001a\u0004\u0018\u00010\f*\u00020\u00042\u0006\u0010\u000b\u001a\u00020\f2\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u000eH\u0002\u001a\u0010\u0010\u0015\u001a\u00020\u00102\u0006\u0010\u0016\u001a\u00020\fH\u0002\u001a\"\u0010\u0017\u001a\u0004\u0018\u00010\u0018*\u00020\u00042\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u000eH\u0002\u001a\f\u0010\u0019\u001a\u00020\u0003*\u00020\u0004H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u001a"}, d2 = {"DLNA_PROXY_PORT", "", "setupDlna", "", "Lcom/gunes/tv/PlayerFragment;", "ctx", "Landroid/content/Context;", "showDlnaDeviceDialog", "sendCurrentPlaybackToDlna", "device", "Lcom/gunes/tv/DlnaDevice;", "sourceUrl", "", "headers", "", "showToast", "", "stopDlnaCasting", "releaseDlna", "getCurrentPlaybackUrlForDlna", "buildDlnaPlaybackUrl", "isLoopbackUrl", ImagesContract.URL, "ensureDlnaProxyServer", "Lcom/gunes/tv/HlsProxyServer;", "stopDlnaProxyServer", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class PlayerFragmentDlnaKt {
    private static final int DLNA_PROXY_PORT = 18080;

    public static final void setupDlna(final PlayerFragment playerFragment, Context ctx) {
        ImageButton btnDlna;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Context applicationContext = ctx.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        playerFragment.setDlnaController$app_release(new DlnaController(applicationContext));
        ImageButton btnDlna2 = playerFragment.getBtnDlna();
        if (btnDlna2 != null) {
            btnDlna2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentDlnaKt$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PlayerFragmentDlnaKt.showDlnaDeviceDialog(playerFragment);
                }
            });
        }
        if (!MainActivity.INSTANCE.isTvDevice(ctx) || (btnDlna = playerFragment.getBtnDlna()) == null) {
            return;
        }
        btnDlna.setVisibility(8);
    }

    public static final void showDlnaDeviceDialog(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        DlnaController dlnaController = playerFragment.getDlnaController();
        if (dlnaController == null) {
            return;
        }
        ImageButton btnDlna = playerFragment.getBtnDlna();
        if (btnDlna != null) {
            btnDlna.setEnabled(false);
        }
        PlayerFragmentPlaybackStateKt.showErrorToast(playerFragment, "DLNA cihazlari araniyor...");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(playerFragment), null, null, new C06451(playerFragment, dlnaController, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentDlnaKt$showDlnaDeviceDialog$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentDlna.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentDlnaKt$showDlnaDeviceDialog$1", f = "PlayerFragmentDlna.kt", i = {}, l = {32}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06451 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ DlnaController $controller;
        final /* synthetic */ PlayerFragment $this_showDlnaDeviceDialog;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06451(PlayerFragment playerFragment, DlnaController dlnaController, Continuation<? super C06451> continuation) {
            super(2, continuation);
            this.$this_showDlnaDeviceDialog = playerFragment;
            this.$controller = dlnaController;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06451(this.$this_showDlnaDeviceDialog, this.$controller, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06451) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1(this.$controller, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            Object value = ((Result) obj).getValue();
            ImageButton btnDlna = this.$this_showDlnaDeviceDialog.getBtnDlna();
            if (btnDlna != null) {
                btnDlna.setEnabled(true);
            }
            if (!this.$this_showDlnaDeviceDialog.isAdded() || this.$this_showDlnaDeviceDialog.getView() == null) {
                return Unit.INSTANCE;
            }
            PlayerFragment playerFragment = this.$this_showDlnaDeviceDialog;
            Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(value);
            if (thM11379exceptionOrNullimpl != null) {
                Log.e(playerFragment.getTAG_PLAYER(), "DLNA discovery hatasi", thM11379exceptionOrNullimpl);
                PlayerFragmentPlaybackStateKt.showErrorToast(playerFragment, "DLNA cihaz aramasi basarisiz.");
                return Unit.INSTANCE;
            }
            List<DlnaDevice> list = (List) value;
            if (list.isEmpty()) {
                PlayerFragmentPlaybackStateKt.showErrorToast(this.$this_showDlnaDeviceDialog, "DLNA cihaz bulunamadi.");
                return Unit.INSTANCE;
            }
            final DlnaDevice selectedDlnaDevice = this.$this_showDlnaDeviceDialog.getSelectedDlnaDevice();
            ArrayList arrayList = new ArrayList();
            final ArrayList arrayList2 = new ArrayList();
            if (selectedDlnaDevice != null) {
                arrayList.add("Aktif DLNA aktarimini durdur (" + selectedDlnaDevice.getFriendlyName() + ")");
            }
            for (DlnaDevice dlnaDevice : list) {
                String str = Intrinsics.areEqual(selectedDlnaDevice != null ? selectedDlnaDevice.getUsn() : null, dlnaDevice.getUsn()) ? " [Bagli]" : "";
                arrayList.add(dlnaDevice.getFriendlyName() + str);
                arrayList2.add(dlnaDevice);
            }
            AlertDialog.Builder title = new AlertDialog.Builder(this.$this_showDlnaDeviceDialog.requireContext()).setTitle(R.string.dialog_dlna_select_device_title);
            CharSequence[] charSequenceArr = (CharSequence[]) arrayList.toArray(new String[0]);
            final PlayerFragment playerFragment2 = this.$this_showDlnaDeviceDialog;
            title.setItems(charSequenceArr, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$$ExternalSyntheticLambda0
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    PlayerFragmentDlnaKt.C06451.invokeSuspend$lambda$2(selectedDlnaDevice, playerFragment2, arrayList2, dialogInterface, i2);
                }
            }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$2(DlnaDevice dlnaDevice, PlayerFragment playerFragment, List list, DialogInterface dialogInterface, int i) {
            if (dlnaDevice != null && i == 0) {
                PlayerFragmentDlnaKt.stopDlnaCasting(playerFragment, true);
                return;
            }
            if (dlnaDevice != null) {
                i--;
            }
            DlnaDevice dlnaDevice2 = (DlnaDevice) CollectionsKt.getOrNull(list, i);
            if (dlnaDevice2 == null) {
                return;
            }
            PlayerFragmentDlnaKt.sendCurrentPlaybackToDlna$default(playerFragment, dlnaDevice2, null, null, true, 6, null);
        }
    }

    public static /* synthetic */ void sendCurrentPlaybackToDlna$default(PlayerFragment playerFragment, DlnaDevice dlnaDevice, String str, Map map, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            str = null;
        }
        if ((i & 4) != 0) {
            map = null;
        }
        if ((i & 8) != 0) {
            z = true;
        }
        sendCurrentPlaybackToDlna(playerFragment, dlnaDevice, str, map, z);
    }

    /* JADX WARN: Code duplicated, block: B:9:0x001b  */
    public static final void sendCurrentPlaybackToDlna(PlayerFragment playerFragment, DlnaDevice device, String str, Map<String, String> map, boolean z) {
        String currentPlaybackUrlForDlna;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(device, "device");
        if (str == null) {
            currentPlaybackUrlForDlna = getCurrentPlaybackUrlForDlna(playerFragment);
        } else {
            currentPlaybackUrlForDlna = !StringsKt.isBlank(str) ? str : null;
            if (currentPlaybackUrlForDlna == null) {
                currentPlaybackUrlForDlna = getCurrentPlaybackUrlForDlna(playerFragment);
            }
        }
        String str2 = currentPlaybackUrlForDlna;
        String str3 = str2;
        if (str3 == null || StringsKt.isBlank(str3)) {
            if (z) {
                PlayerFragmentPlaybackStateKt.showErrorToast(playerFragment, "Aktarim icin uygun yayin bulunamadi.");
            }
        } else {
            Map<String, String> headersForCurrentChannel = map == null ? PlayerFragmentChannelsKt.getHeadersForCurrentChannel(playerFragment) : map;
            Job dlnaSendJob = playerFragment.getDlnaSendJob();
            if (dlnaSendJob != null) {
                Job.DefaultImpls.cancel$default(dlnaSendJob, (CancellationException) null, 1, (Object) null);
            }
            playerFragment.setDlnaSendJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(playerFragment), null, null, new AnonymousClass1(z, playerFragment, str2, headersForCurrentChannel, device, null), 3, null));
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentDlna.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1", f = "PlayerFragmentDlna.kt", i = {1}, l = {ResolvedStyleKt.InheritedFlags, LocationRequest.PRIORITY_NO_POWER}, m = "invokeSuspend", n = {"dlnaUrl"}, s = {"L$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ DlnaDevice $device;
        final /* synthetic */ Map<String, String> $effectiveHeaders;
        final /* synthetic */ String $rawUrl;
        final /* synthetic */ boolean $showToast;
        final /* synthetic */ PlayerFragment $this_sendCurrentPlaybackToDlna;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(boolean z, PlayerFragment playerFragment, String str, Map<String, String> map, DlnaDevice dlnaDevice, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$showToast = z;
            this.$this_sendCurrentPlaybackToDlna = playerFragment;
            this.$rawUrl = str;
            this.$effectiveHeaders = map;
            this.$device = dlnaDevice;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$showToast, this.$this_sendCurrentPlaybackToDlna, this.$rawUrl, this.$effectiveHeaders, this.$device, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:19:0x0074, code lost:
        
            if (r9 == r0) goto L20;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r9) {
            /*
                Method dump skipped, instruction units count: 302
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentDlnaKt.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public static /* synthetic */ void stopDlnaCasting$default(PlayerFragment playerFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        stopDlnaCasting(playerFragment, z);
    }

    public static final void stopDlnaCasting(PlayerFragment playerFragment, boolean z) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Job dlnaSendJob = playerFragment.getDlnaSendJob();
        if (dlnaSendJob != null) {
            Job.DefaultImpls.cancel$default(dlnaSendJob, (CancellationException) null, 1, (Object) null);
        }
        playerFragment.setDlnaSendJob$app_release(null);
        DlnaDevice selectedDlnaDevice = playerFragment.getSelectedDlnaDevice();
        playerFragment.setSelectedDlnaDevice$app_release(null);
        playerFragment.setDlnaLastSentUrl$app_release(null);
        playerFragment.setDlnaLastSentHeadersHash$app_release(0);
        stopDlnaProxyServer(playerFragment);
        if (selectedDlnaDevice != null) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(playerFragment), null, null, new C06461(playerFragment, z, selectedDlnaDevice, null), 3, null);
        } else if (z) {
            PlayerFragmentPlaybackStateKt.showErrorToast(playerFragment, "Aktif DLNA aktarimi yok.");
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentDlnaKt$stopDlnaCasting$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentDlna.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentDlnaKt$stopDlnaCasting$1", f = "PlayerFragmentDlna.kt", i = {}, l = {148}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06461 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ DlnaDevice $activeDevice;
        final /* synthetic */ boolean $showToast;
        final /* synthetic */ PlayerFragment $this_stopDlnaCasting;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06461(PlayerFragment playerFragment, boolean z, DlnaDevice dlnaDevice, Continuation<? super C06461> continuation) {
            super(2, continuation);
            this.$this_stopDlnaCasting = playerFragment;
            this.$showToast = z;
            this.$activeDevice = dlnaDevice;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06461(this.$this_stopDlnaCasting, this.$showToast, this.$activeDevice, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06461) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new PlayerFragmentDlnaKt$stopDlnaCasting$1$result$1(this.$this_stopDlnaCasting, this.$activeDevice, null), this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            Result result = (Result) obj;
            if (!this.$this_stopDlnaCasting.isAdded() || this.$this_stopDlnaCasting.getView() == null) {
                return Unit.INSTANCE;
            }
            if (this.$showToast) {
                if (result != null && Result.m11383isSuccessimpl(result.getValue())) {
                    PlayerFragmentPlaybackStateKt.showErrorToast(this.$this_stopDlnaCasting, "DLNA aktarimi durduruldu.");
                } else {
                    PlayerFragmentPlaybackStateKt.showErrorToast(this.$this_stopDlnaCasting, "DLNA aktarimi durdurulamadi.");
                }
            }
            return Unit.INSTANCE;
        }
    }

    public static final void releaseDlna(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Job dlnaSendJob = playerFragment.getDlnaSendJob();
        if (dlnaSendJob != null) {
            Job.DefaultImpls.cancel$default(dlnaSendJob, (CancellationException) null, 1, (Object) null);
        }
        playerFragment.setDlnaSendJob$app_release(null);
        stopDlnaProxyServer(playerFragment);
        playerFragment.setSelectedDlnaDevice$app_release(null);
        playerFragment.setDlnaLastSentUrl$app_release(null);
        playerFragment.setDlnaLastSentHeadersHash$app_release(0);
        playerFragment.setDlnaController$app_release(null);
    }

    private static final String getCurrentPlaybackUrlForDlna(PlayerFragment playerFragment) {
        Object objM11376constructorimpl;
        MediaItem currentMediaItem;
        MediaItem.LocalConfiguration localConfiguration;
        Uri uri;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl((!playerFragment.isPlayerInitialized$app_release() || (currentMediaItem = playerFragment.getPlayer$app_release().getCurrentMediaItem()) == null || (localConfiguration = currentMediaItem.localConfiguration) == null || (uri = localConfiguration.uri) == null) ? null : uri.toString());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        String str = (String) objM11376constructorimpl;
        String str2 = str;
        if (str2 != null && !StringsKt.isBlank(str2) && !StringsKt.startsWith$default(str, "android.resource://", false, 2, (Object) null)) {
            return str;
        }
        String playUrl = playerFragment.getPlayUrl();
        if (playUrl == null || StringsKt.isBlank(playUrl)) {
            return null;
        }
        return playerFragment.getPlayUrl();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String buildDlnaPlaybackUrl(PlayerFragment playerFragment, String str, Map<String, String> map) {
        String localIpv4Address;
        HlsProxyServer hlsProxyServerEnsureDlnaProxyServer;
        String string = StringsKt.trim((CharSequence) str).toString();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            if (!StringsKt.isBlank(entry.getValue())) {
                linkedHashMap.put(entry.getKey(), entry.getValue());
            }
        }
        LinkedHashMap linkedHashMap2 = linkedHashMap;
        if (linkedHashMap2.isEmpty() && !isLoopbackUrl(string)) {
            return string;
        }
        DlnaController dlnaController = playerFragment.getDlnaController();
        if (dlnaController != null && (localIpv4Address = dlnaController.getLocalIpv4Address()) != null) {
            if (StringsKt.isBlank(localIpv4Address)) {
                localIpv4Address = null;
            }
            if (localIpv4Address == null || (hlsProxyServerEnsureDlnaProxyServer = ensureDlnaProxyServer(playerFragment, linkedHashMap2)) == null) {
                return null;
            }
            return hlsProxyServerEnsureDlnaProxyServer.getProxyUrl(string, localIpv4Address);
        }
        return null;
    }

    private static final boolean isLoopbackUrl(String str) {
        Object objM11376constructorimpl;
        String lowerCase;
        try {
            Result.Companion companion = Result.INSTANCE;
            String host = Uri.parse(str).getHost();
            if (host != null) {
                Locale US = Locale.US;
                Intrinsics.checkNotNullExpressionValue(US, "US");
                lowerCase = host.toLowerCase(US);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(lowerCase);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        String str2 = (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
        String str3 = str2;
        return str3 == null || StringsKt.isBlank(str3) || Intrinsics.areEqual(str2, "127.0.0.1") || Intrinsics.areEqual(str2, "localhost") || Intrinsics.areEqual(str2, "::1");
    }

    private static final HlsProxyServer ensureDlnaProxyServer(PlayerFragment playerFragment, Map<String, String> map) {
        HlsProxyServer dlnaProxyServer;
        if (playerFragment.getDlnaProxyServer() != null && Intrinsics.areEqual(playerFragment.getDlnaProxyHeaders$app_release(), map) && (dlnaProxyServer = playerFragment.getDlnaProxyServer()) != null && dlnaProxyServer.getIsRunning()) {
            return playerFragment.getDlnaProxyServer();
        }
        HlsProxyServer dlnaProxyServer2 = playerFragment.getDlnaProxyServer();
        if (dlnaProxyServer2 != null) {
            dlnaProxyServer2.stopServer();
        }
        playerFragment.setDlnaProxyHeaders$app_release(map);
        HlsProxyServer hlsProxyServer = new HlsProxyServer(DLNA_PROXY_PORT, map);
        hlsProxyServer.startServer();
        playerFragment.setDlnaProxyServer$app_release(hlsProxyServer);
        HlsProxyServer dlnaProxyServer3 = playerFragment.getDlnaProxyServer();
        if (dlnaProxyServer3 == null || !dlnaProxyServer3.getIsRunning()) {
            return null;
        }
        return dlnaProxyServer3;
    }

    private static final void stopDlnaProxyServer(PlayerFragment playerFragment) {
        HlsProxyServer dlnaProxyServer = playerFragment.getDlnaProxyServer();
        if (dlnaProxyServer != null) {
            dlnaProxyServer.stopServer();
        }
        playerFragment.setDlnaProxyServer$app_release(null);
        playerFragment.setDlnaProxyHeaders$app_release(MapsKt.emptyMap());
    }
}
