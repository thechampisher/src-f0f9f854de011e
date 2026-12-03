package com.gunes.tv;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Bundle;
import android.text.Editable;
import android.util.DisplayMetrics;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.webkit.MimeTypeMap;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.appcompat.app.AlertDialog;
import androidx.autofill.HintConstants;
import androidx.core.content.FileProvider;
import androidx.fragment.app.DialogFragment;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.mediarouter.media.GlobalMediaRouter;
import com.google.android.gms.cast.HlsSegmentFormat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.material.button.MaterialButton;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import org.json.JSONObject;

/* JADX INFO: compiled from: WifiTransferDialog.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000ê\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\t\n\u0002\b\u0005\b\u0007\u0018\u00002\u00020\u00012\u00020\u0002B\u0007¢\u0006\u0004\b\u0003\u0010\u0004J\u0012\u00105\u001a\u0002062\b\u00107\u001a\u0004\u0018\u000108H\u0016J&\u00109\u001a\u0004\u0018\u00010\u00112\u0006\u0010:\u001a\u00020;2\b\u0010<\u001a\u0004\u0018\u00010=2\b\u00107\u001a\u0004\u0018\u000108H\u0016J\u0012\u0010>\u001a\u00020?2\b\u00107\u001a\u0004\u0018\u000108H\u0016J\b\u0010@\u001a\u000206H\u0016J\b\u0010A\u001a\u000206H\u0002J\u0010\u0010B\u001a\u0002062\u0006\u0010C\u001a\u00020DH\u0002J\b\u0010E\u001a\u000206H\u0002J\u0010\u0010F\u001a\u0002062\u0006\u0010G\u001a\u00020HH\u0002J\b\u0010I\u001a\u000206H\u0002J\u0010\u0010J\u001a\u0002062\u0006\u0010K\u001a\u000201H\u0016J\u0010\u0010L\u001a\u0002062\u0006\u0010K\u001a\u000201H\u0016J3\u0010M\u001a\u0002062\u0006\u0010N\u001a\u00020O2!\u0010P\u001a\u001d\u0012\u0013\u0012\u00110D¢\u0006\f\bR\u0012\b\bS\u0012\u0004\b\b(T\u0012\u0004\u0012\u0002060QH\u0016J\u0010\u0010U\u001a\u0002062\u0006\u0010V\u001a\u00020WH\u0016J \u0010X\u001a\u0002062\u0006\u0010Y\u001a\u00020,2\u0006\u0010Z\u001a\u00020[2\u0006\u0010\\\u001a\u00020.H\u0016J\u0010\u0010]\u001a\u0002062\u0006\u0010\\\u001a\u00020.H\u0016J\u0010\u0010^\u001a\u0002062\u0006\u0010_\u001a\u00020.H\u0016J\u0010\u0010`\u001a\u0002062\u0006\u0010a\u001a\u00020,H\u0002J\u0018\u0010b\u001a\u0002062\u0006\u0010a\u001a\u00020,2\u0006\u0010c\u001a\u00020dH\u0002J\"\u0010e\u001a\u0002062\u0006\u0010a\u001a\u00020,2\u0006\u0010c\u001a\u00020d2\b\u0010f\u001a\u0004\u0018\u00010.H\u0002J0\u0010g\u001a\u0002062\u0006\u0010a\u001a\u00020,2\f\u0010h\u001a\b\u0012\u0004\u0012\u00020j0i2\u0006\u0010k\u001a\u00020l2\b\u0010f\u001a\u0004\u0018\u00010.H\u0002J\u001c\u0010m\u001a\u0002062\u0006\u0010a\u001a\u00020,2\n\b\u0002\u0010n\u001a\u0004\u0018\u00010.H\u0002J\u0010\u0010o\u001a\u0002062\u0006\u0010a\u001a\u00020,H\u0002J\u0010\u0010p\u001a\u0002062\u0006\u0010a\u001a\u00020,H\u0002J\u0010\u0010q\u001a\u0002062\u0006\u0010a\u001a\u00020,H\u0002J\b\u0010r\u001a\u000206H\u0002J\u0018\u0010s\u001a\u0002062\u0006\u0010t\u001a\u00020.2\u0006\u0010u\u001a\u00020.H\u0002J\u0010\u0010v\u001a\u0002062\u0006\u0010Y\u001a\u00020,H\u0002J\u001c\u0010w\u001a\u0002062\u0006\u0010t\u001a\u00020.2\n\b\u0002\u0010n\u001a\u0004\u0018\u00010.H\u0002J\u0010\u0010x\u001a\u00020.2\u0006\u0010y\u001a\u00020zH\u0002J\b\u0010{\u001a\u000206H\u0016J\"\u0010|\u001a\u0002062\u0006\u0010}\u001a\u00020.2\u0006\u0010a\u001a\u00020,2\b\u0010~\u001a\u0004\u0018\u00010.H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.¢\u0006\u0002\n\u0000R\u001b\u0010\u0007\u001a\u00020\b8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000b\u0010\f\u001a\u0004\b\t\u0010\nR\u000e\u0010\r\u001a\u00020\u000eX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0019X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0019X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0019X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\"X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0019X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020(X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010.X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010/\u001a\b\u0012\u0004\u0012\u00020100X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u00102\u001a\u0010\u0012\f\u0012\n 4*\u0004\u0018\u00010.0.03X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u007f"}, d2 = {"Lcom/gunes/tv/WifiTransferDialog;", "Landroidx/fragment/app/DialogFragment;", "Lcom/gunes/tv/WifiTransferListener;", "<init>", "()V", "transferManager", "Lcom/gunes/tv/WifiTransferManager;", "backupManager", "Lcom/gunes/tv/AppBackupManager;", "getBackupManager", "()Lcom/gunes/tv/AppBackupManager;", "backupManager$delegate", "Lkotlin/Lazy;", "btnModeReceive", "Lcom/google/android/material/button/MaterialButton;", "btnModeSend", "containerReceiveMode", "Landroid/view/View;", "containerSendMode", "containerTransferProgress", "tvReceiveStatus", "Landroid/widget/TextView;", "tvLocalWebUrl", "tvPairingCode", "btnPickM3u", "Landroid/widget/Button;", "btnPickBackup", "btnPickFile", "btnPickUrl", "tvSelectedFileInfo", "llDiscoveredDevices", "Landroid/widget/LinearLayout;", "tvSearchingDevices", "etManualIp", "Landroid/widget/EditText;", "btnSendManualIp", "etRemoteCode", "btnSendRemoteCode", "tvProgressFilename", "pbTransfer", "Landroid/widget/ProgressBar;", "tvProgressPercent", "tvProgressSpeed", "selectedFileToSend", "Ljava/io/File;", "selectedFileNameCustom", "", "discoveredDevicesList", "", "Lcom/gunes/tv/DiscoveredDevice;", "pickFileLauncher", "Landroidx/activity/result/ActivityResultLauncher;", "kotlin.jvm.PlatformType", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "inflater", "Landroid/view/LayoutInflater;", TtmlNode.RUBY_CONTAINER, "Landroid/view/ViewGroup;", "onCreateDialog", "Landroid/app/Dialog;", "onStart", "setupClickListeners", "switchMode", "isReceiveMode", "", "generateAndSelectBackupFile", "handlePickedUri", "uri", "Landroid/net/Uri;", "updateDiscoveredDevicesUI", "onDeviceDiscovered", "device", "onDeviceLost", "onIncomingTransferRequest", "request", "Lcom/gunes/tv/IncomingTransferRequest;", "onDecision", "Lkotlin/Function1;", "Lkotlin/ParameterName;", "name", "accepted", "onTransferProgress", "progress", "Lcom/gunes/tv/TransferProgress;", "onTransferCompleted", "savedFile", "fileType", "Lcom/gunes/tv/TransferredFileType;", "fileName", "onSendCompleted", "onError", "errorMessage", "restoreBackupFromFile", "file", "showPasswordPromptForWifiBackup", "preview", "Lcom/gunes/tv/BackupPreviewResult;", "showRestoreModePromptForWifiBackup", HintConstants.AUTOFILL_HINT_PASSWORD, "executeWifiBackupRestore", "sections", "", "Lcom/gunes/tv/BackupSection;", "restoreMode", "Lcom/gunes/tv/RestoreMode;", "importM3uFromFile", "customTitle", "installApkFile", "playVideoFile", "openGenericFile", "showUrlInputDialog", "createAndSelectUrlPayloadFile", ImagesContract.URL, "listName", "handleIncomingUrlPayload", "importUrlLinkToApp", "formatSize", "bytes", "", "onDestroyView", "showLargeFileCloudConfirmDialog", "codeInput", "customFileName", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class WifiTransferDialog extends DialogFragment implements WifiTransferListener {
    public static final int $stable = 8;
    private MaterialButton btnModeReceive;
    private MaterialButton btnModeSend;
    private Button btnPickBackup;
    private Button btnPickFile;
    private Button btnPickM3u;
    private Button btnPickUrl;
    private Button btnSendManualIp;
    private Button btnSendRemoteCode;
    private View containerReceiveMode;
    private View containerSendMode;
    private View containerTransferProgress;
    private EditText etManualIp;
    private EditText etRemoteCode;
    private LinearLayout llDiscoveredDevices;
    private ProgressBar pbTransfer;
    private final ActivityResultLauncher<String> pickFileLauncher;
    private String selectedFileNameCustom;
    private File selectedFileToSend;
    private WifiTransferManager transferManager;
    private TextView tvLocalWebUrl;
    private TextView tvPairingCode;
    private TextView tvProgressFilename;
    private TextView tvProgressPercent;
    private TextView tvProgressSpeed;
    private TextView tvReceiveStatus;
    private TextView tvSearchingDevices;
    private TextView tvSelectedFileInfo;

    /* JADX INFO: renamed from: backupManager$delegate, reason: from kotlin metadata */
    private final Lazy backupManager = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda3
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return WifiTransferDialog.backupManager_delegate$lambda$0(this.f$0);
        }
    });
    private final List<DiscoveredDevice> discoveredDevicesList = new ArrayList();

    /* JADX INFO: compiled from: WifiTransferDialog.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[TransferredFileType.values().length];
            try {
                iArr[TransferredFileType.BACKUP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[TransferredFileType.M3U_PLAYLIST.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[TransferredFileType.JSON_PLAYLIST.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[TransferredFileType.URL_LINK.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[TransferredFileType.APK.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[TransferredFileType.IMAGE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr[TransferredFileType.VIDEO.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr[TransferredFileType.AUDIO.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr[TransferredFileType.DOCUMENT.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                iArr[TransferredFileType.UNKNOWN.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public WifiTransferDialog() {
        ActivityResultLauncher<String> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.GetContent(), new ActivityResultCallback() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda4
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                WifiTransferDialog.pickFileLauncher$lambda$0(this.f$0, (Uri) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResult(...)");
        this.pickFileLauncher = activityResultLauncherRegisterForActivityResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AppBackupManager backupManager_delegate$lambda$0(WifiTransferDialog wifiTransferDialog) {
        Context contextRequireContext = wifiTransferDialog.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        return new AppBackupManager(contextRequireContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final AppBackupManager getBackupManager() {
        return (AppBackupManager) this.backupManager.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void pickFileLauncher$lambda$0(WifiTransferDialog wifiTransferDialog, Uri uri) {
        if (uri != null) {
            wifiTransferDialog.handlePickedUri(uri);
        }
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setStyle(1, R.style.AppTheme);
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        WifiTransferManager wifiTransferManager = new WifiTransferManager(contextRequireContext);
        wifiTransferManager.setListener(this);
        this.transferManager = wifiTransferManager;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        View viewInflate = inflater.inflate(R.layout.dialog_wifi_transfer, container, false);
        View viewFindViewById = viewInflate.findViewById(R.id.btn_mode_receive);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
        this.btnModeReceive = (MaterialButton) viewFindViewById;
        View viewFindViewById2 = viewInflate.findViewById(R.id.btn_mode_send);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
        this.btnModeSend = (MaterialButton) viewFindViewById2;
        View viewFindViewById3 = viewInflate.findViewById(R.id.container_receive_mode);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
        this.containerReceiveMode = viewFindViewById3;
        View viewFindViewById4 = viewInflate.findViewById(R.id.container_send_mode);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
        this.containerSendMode = viewFindViewById4;
        View viewFindViewById5 = viewInflate.findViewById(R.id.container_transfer_progress);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
        this.containerTransferProgress = viewFindViewById5;
        View viewFindViewById6 = viewInflate.findViewById(R.id.tv_receive_status);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById6, "findViewById(...)");
        this.tvReceiveStatus = (TextView) viewFindViewById6;
        View viewFindViewById7 = viewInflate.findViewById(R.id.tv_local_web_url);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById7, "findViewById(...)");
        this.tvLocalWebUrl = (TextView) viewFindViewById7;
        View viewFindViewById8 = viewInflate.findViewById(R.id.tv_pairing_code);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById8, "findViewById(...)");
        this.tvPairingCode = (TextView) viewFindViewById8;
        View viewFindViewById9 = viewInflate.findViewById(R.id.btn_pick_m3u);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById9, "findViewById(...)");
        this.btnPickM3u = (Button) viewFindViewById9;
        View viewFindViewById10 = viewInflate.findViewById(R.id.btn_pick_backup);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById10, "findViewById(...)");
        this.btnPickBackup = (Button) viewFindViewById10;
        View viewFindViewById11 = viewInflate.findViewById(R.id.btn_pick_file);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById11, "findViewById(...)");
        this.btnPickFile = (Button) viewFindViewById11;
        View viewFindViewById12 = viewInflate.findViewById(R.id.btn_pick_url);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById12, "findViewById(...)");
        this.btnPickUrl = (Button) viewFindViewById12;
        View viewFindViewById13 = viewInflate.findViewById(R.id.tv_selected_file_info);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById13, "findViewById(...)");
        this.tvSelectedFileInfo = (TextView) viewFindViewById13;
        View viewFindViewById14 = viewInflate.findViewById(R.id.ll_discovered_devices);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById14, "findViewById(...)");
        this.llDiscoveredDevices = (LinearLayout) viewFindViewById14;
        View viewFindViewById15 = viewInflate.findViewById(R.id.tv_searching_devices);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById15, "findViewById(...)");
        this.tvSearchingDevices = (TextView) viewFindViewById15;
        View viewFindViewById16 = viewInflate.findViewById(R.id.et_manual_ip);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById16, "findViewById(...)");
        this.etManualIp = (EditText) viewFindViewById16;
        View viewFindViewById17 = viewInflate.findViewById(R.id.btn_send_manual_ip);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById17, "findViewById(...)");
        this.btnSendManualIp = (Button) viewFindViewById17;
        View viewFindViewById18 = viewInflate.findViewById(R.id.et_remote_code);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById18, "findViewById(...)");
        this.etRemoteCode = (EditText) viewFindViewById18;
        View viewFindViewById19 = viewInflate.findViewById(R.id.btn_send_remote_code);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById19, "findViewById(...)");
        this.btnSendRemoteCode = (Button) viewFindViewById19;
        View viewFindViewById20 = viewInflate.findViewById(R.id.tv_progress_filename);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById20, "findViewById(...)");
        this.tvProgressFilename = (TextView) viewFindViewById20;
        View viewFindViewById21 = viewInflate.findViewById(R.id.pb_transfer);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById21, "findViewById(...)");
        this.pbTransfer = (ProgressBar) viewFindViewById21;
        View viewFindViewById22 = viewInflate.findViewById(R.id.tv_progress_percent);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById22, "findViewById(...)");
        this.tvProgressPercent = (TextView) viewFindViewById22;
        View viewFindViewById23 = viewInflate.findViewById(R.id.tv_progress_speed);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById23, "findViewById(...)");
        this.tvProgressSpeed = (TextView) viewFindViewById23;
        viewInflate.findViewById(R.id.btn_dialog_close).setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.dismiss();
            }
        });
        setupClickListeners();
        switchMode(true);
        return viewInflate;
    }

    @Override // androidx.fragment.app.DialogFragment
    public Dialog onCreateDialog(Bundle savedInstanceState) {
        Dialog dialogOnCreateDialog = super.onCreateDialog(savedInstanceState);
        Intrinsics.checkNotNullExpressionValue(dialogOnCreateDialog, "onCreateDialog(...)");
        Window window = dialogOnCreateDialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
        }
        return dialogOnCreateDialog;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onStart() {
        Window window;
        super.onStart();
        Dialog dialog = getDialog();
        if (dialog == null || (window = dialog.getWindow()) == null) {
            return;
        }
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        window.setLayout(RangesKt.coerceAtMost((int) (((double) displayMetrics.widthPixels) * 0.96d), (int) (600 * displayMetrics.density)), -2);
    }

    private final void setupClickListeners() {
        MaterialButton materialButton = this.btnModeReceive;
        Button button = null;
        if (materialButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnModeReceive");
            materialButton = null;
        }
        materialButton.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.switchMode(true);
            }
        });
        MaterialButton materialButton2 = this.btnModeSend;
        if (materialButton2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnModeSend");
            materialButton2 = null;
        }
        materialButton2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda23
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.switchMode(false);
            }
        });
        Button button2 = this.btnPickFile;
        if (button2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPickFile");
            button2 = null;
        }
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WifiTransferDialog.setupClickListeners$lambda$2(this.f$0, view);
            }
        });
        Button button3 = this.btnPickM3u;
        if (button3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPickM3u");
            button3 = null;
        }
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda25
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WifiTransferDialog.setupClickListeners$lambda$3(this.f$0, view);
            }
        });
        Button button4 = this.btnPickBackup;
        if (button4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPickBackup");
            button4 = null;
        }
        button4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.generateAndSelectBackupFile();
            }
        });
        Button button5 = this.btnPickUrl;
        if (button5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnPickUrl");
            button5 = null;
        }
        button5.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.showUrlInputDialog();
            }
        });
        Button button6 = this.btnSendManualIp;
        if (button6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnSendManualIp");
            button6 = null;
        }
        button6.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WifiTransferDialog.setupClickListeners$lambda$6(this.f$0, view);
            }
        });
        Button button7 = this.btnSendRemoteCode;
        if (button7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnSendRemoteCode");
        } else {
            button = button7;
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WifiTransferDialog.setupClickListeners$lambda$7(this.f$0, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupClickListeners$lambda$2(WifiTransferDialog wifiTransferDialog, View view) {
        wifiTransferDialog.pickFileLauncher.launch("*/*");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupClickListeners$lambda$3(WifiTransferDialog wifiTransferDialog, View view) {
        wifiTransferDialog.pickFileLauncher.launch("*/*");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupClickListeners$lambda$6(WifiTransferDialog wifiTransferDialog, View view) {
        String string;
        WifiTransferManager wifiTransferManager;
        Integer intOrNull;
        EditText editText = wifiTransferDialog.etManualIp;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etManualIp");
            editText = null;
        }
        String string2 = StringsKt.trim((CharSequence) editText.getText().toString()).toString();
        File file = wifiTransferDialog.selectedFileToSend;
        if (file == null || !file.exists()) {
            Toast.makeText(wifiTransferDialog.requireContext(), "Lütfen önce gönderilecek bir dosya seçin", 0).show();
            return;
        }
        if (StringsKt.isBlank(string2)) {
            Toast.makeText(wifiTransferDialog.requireContext(), "Lütfen hedef cihaz IP adresini girin", 0).show();
            return;
        }
        String string3 = StringsKt.trim((CharSequence) StringsKt.removePrefix(StringsKt.removePrefix(string2, (CharSequence) "http://"), (CharSequence) "https://")).toString();
        String str = string3;
        int iIntValue = 8888;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) ":", false, 2, (Object) null)) {
            List listSplit$default = StringsKt.split$default((CharSequence) str, new String[]{":"}, false, 0, 6, (Object) null);
            string = StringsKt.trim((CharSequence) listSplit$default.get(0)).toString();
            String str2 = (String) CollectionsKt.getOrNull(listSplit$default, 1);
            if (str2 != null && (intOrNull = StringsKt.toIntOrNull(str2)) != null) {
                iIntValue = intOrNull.intValue();
            }
        } else {
            string = string3;
        }
        int i = iIntValue;
        View view2 = wifiTransferDialog.containerTransferProgress;
        if (view2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
            view2 = null;
        }
        view2.setVisibility(0);
        TextView textView = wifiTransferDialog.tvProgressFilename;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvProgressFilename");
            textView = null;
        }
        String name = wifiTransferDialog.selectedFileNameCustom;
        if (name == null) {
            name = file.getName();
        }
        textView.setText("Gönderiliyor: " + name);
        WifiTransferManager wifiTransferManager2 = wifiTransferDialog.transferManager;
        if (wifiTransferManager2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("transferManager");
            wifiTransferManager = null;
        } else {
            wifiTransferManager = wifiTransferManager2;
        }
        WifiTransferManager.sendFileToDevice$default(wifiTransferManager, string, i, file, wifiTransferDialog.selectedFileNameCustom, null, 16, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupClickListeners$lambda$7(WifiTransferDialog wifiTransferDialog, View view) {
        EditText editText = wifiTransferDialog.etRemoteCode;
        WifiTransferManager wifiTransferManager = null;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("etRemoteCode");
            editText = null;
        }
        String string = StringsKt.trim((CharSequence) editText.getText().toString()).toString();
        File file = wifiTransferDialog.selectedFileToSend;
        if (file == null || !file.exists()) {
            Toast.makeText(wifiTransferDialog.requireContext(), "Lütfen önce gönderilecek bir dosya seçin", 0).show();
            return;
        }
        if (StringsKt.isBlank(string)) {
            Toast.makeText(wifiTransferDialog.requireContext(), "Lütfen alıcı cihazdaki 6 haneli eşleşme kodunu girin", 0).show();
            return;
        }
        if (!Intrinsics.areEqual(file.getName(), "playlist_link.url") && !Intrinsics.areEqual(FilesKt.getExtension(file), ImagesContract.URL) && file.length() > 10485760) {
            wifiTransferDialog.showLargeFileCloudConfirmDialog(string, file, wifiTransferDialog.selectedFileNameCustom);
            return;
        }
        View view2 = wifiTransferDialog.containerTransferProgress;
        if (view2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
            view2 = null;
        }
        view2.setVisibility(0);
        TextView textView = wifiTransferDialog.tvProgressFilename;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvProgressFilename");
            textView = null;
        }
        textView.setText("Uzaktan Gönderiliyor (" + string + ")...");
        WifiTransferManager wifiTransferManager2 = wifiTransferDialog.transferManager;
        if (wifiTransferManager2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("transferManager");
        } else {
            wifiTransferManager = wifiTransferManager2;
        }
        wifiTransferManager.sendRemoteFileWithCode(string, file, wifiTransferDialog.selectedFileNameCustom, "gofile");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void switchMode(boolean isReceiveMode) {
        WifiTransferManager wifiTransferManager = null;
        TextView textView = null;
        TextView textView2 = null;
        if (isReceiveMode) {
            View view = this.containerReceiveMode;
            if (view == null) {
                Intrinsics.throwUninitializedPropertyAccessException("containerReceiveMode");
                view = null;
            }
            view.setVisibility(0);
            View view2 = this.containerSendMode;
            if (view2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("containerSendMode");
                view2 = null;
            }
            view2.setVisibility(8);
            View view3 = this.containerTransferProgress;
            if (view3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
                view3 = null;
            }
            view3.setVisibility(8);
            MaterialButton materialButton = this.btnModeReceive;
            if (materialButton == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnModeReceive");
                materialButton = null;
            }
            materialButton.setAlpha(1.0f);
            MaterialButton materialButton2 = this.btnModeSend;
            if (materialButton2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("btnModeSend");
                materialButton2 = null;
            }
            materialButton2.setAlpha(0.6f);
            WifiTransferManager wifiTransferManager2 = this.transferManager;
            if (wifiTransferManager2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("transferManager");
                wifiTransferManager2 = null;
            }
            boolean zStartReceiverMode$default = WifiTransferManager.startReceiverMode$default(wifiTransferManager2, 0, 1, null);
            WifiTransferManager wifiTransferManager3 = this.transferManager;
            if (wifiTransferManager3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("transferManager");
                wifiTransferManager3 = null;
            }
            String localIpAddress = wifiTransferManager3.getLocalIpAddress();
            if (localIpAddress == null) {
                localIpAddress = "IP Alınamadı";
            }
            if (WifiTransferManager.INSTANCE.isEmulator()) {
                TextView textView3 = this.tvLocalWebUrl;
                if (textView3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvLocalWebUrl");
                    textView3 = null;
                }
                textView3.setText("http://" + localIpAddress + ":8888\n(🖥️ Emülatör Uyarısı: PC IP'si ile bağlanın)");
            } else {
                TextView textView4 = this.tvLocalWebUrl;
                if (textView4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvLocalWebUrl");
                    textView4 = null;
                }
                textView4.setText("http://" + localIpAddress + ":8888");
            }
            TextView textView5 = this.tvPairingCode;
            if (textView5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvPairingCode");
                textView5 = null;
            }
            WifiTransferManager wifiTransferManager4 = this.transferManager;
            if (wifiTransferManager4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("transferManager");
                wifiTransferManager4 = null;
            }
            textView5.setText(wifiTransferManager4.getPairingCode());
            if (zStartReceiverMode$default) {
                if (WifiTransferManager.INSTANCE.isEmulator()) {
                    TextView textView6 = this.tvReceiveStatus;
                    if (textView6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvReceiveStatus");
                        textView6 = null;
                    }
                    textView6.setText(getString(R.string.wifi_transfer_receive_status_active_emulator));
                } else {
                    TextView textView7 = this.tvReceiveStatus;
                    if (textView7 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("tvReceiveStatus");
                        textView7 = null;
                    }
                    textView7.setText(getString(R.string.wifi_transfer_receive_status_active));
                }
                TextView textView8 = this.tvReceiveStatus;
                if (textView8 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvReceiveStatus");
                } else {
                    textView = textView8;
                }
                textView.setBackgroundColor(-15681151);
                return;
            }
            TextView textView9 = this.tvReceiveStatus;
            if (textView9 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvReceiveStatus");
                textView9 = null;
            }
            textView9.setText(getString(R.string.wifi_transfer_receive_status_error));
            TextView textView10 = this.tvReceiveStatus;
            if (textView10 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvReceiveStatus");
            } else {
                textView2 = textView10;
            }
            textView2.setBackgroundColor(-1096636);
            return;
        }
        View view4 = this.containerReceiveMode;
        if (view4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerReceiveMode");
            view4 = null;
        }
        view4.setVisibility(8);
        View view5 = this.containerSendMode;
        if (view5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerSendMode");
            view5 = null;
        }
        view5.setVisibility(0);
        MaterialButton materialButton3 = this.btnModeReceive;
        if (materialButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnModeReceive");
            materialButton3 = null;
        }
        materialButton3.setAlpha(0.6f);
        MaterialButton materialButton4 = this.btnModeSend;
        if (materialButton4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("btnModeSend");
            materialButton4 = null;
        }
        materialButton4.setAlpha(1.0f);
        this.discoveredDevicesList.clear();
        updateDiscoveredDevicesUI();
        WifiTransferManager wifiTransferManager5 = this.transferManager;
        if (wifiTransferManager5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("transferManager");
        } else {
            wifiTransferManager = wifiTransferManager5;
        }
        wifiTransferManager.startSenderDiscovery();
    }

    /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$generateAndSelectBackupFile$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WifiTransferDialog.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$generateAndSelectBackupFile$1", f = "WifiTransferDialog.kt", i = {0, 1, 1, 2}, l = {GlobalMediaRouter.CallbackHandler.MSG_ROUTE_DISCONNECTED, 268, 276}, m = "invokeSuspend", n = {"tempBackupFile", "tempBackupFile", "result", "e"}, s = {"L$0", "L$0", "L$1", "L$0"}, v = 1)
    static final class C07491 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        Object L$1;
        int label;

        C07491(Continuation<? super C07491> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WifiTransferDialog.this.new C07491(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07491) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:21:0x009e, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WifiTransferDialog.C07491.C01891(r13.this$0, r0, r14, null), r13) == r1) goto L26;
         */
        /* JADX WARN: Code restructure failed: missing block: B:25:0x00c3, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WifiTransferDialog.C07491.AnonymousClass2(r13.this$0, r0, null), r13) == r1) goto L26;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r14) {
            /*
                Method dump skipped, instruction units count: 201
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WifiTransferDialog.C07491.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$generateAndSelectBackupFile$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: WifiTransferDialog.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$generateAndSelectBackupFile$1$1", f = "WifiTransferDialog.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01891 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ BackupExportResult $result;
            final /* synthetic */ File $tempBackupFile;
            int label;
            final /* synthetic */ WifiTransferDialog this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01891(WifiTransferDialog wifiTransferDialog, File file, BackupExportResult backupExportResult, Continuation<? super C01891> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferDialog;
                this.$tempBackupFile = file;
                this.$result = backupExportResult;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01891(this.this$0, this.$tempBackupFile, this.$result, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01891) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.this$0.selectedFileToSend = this.$tempBackupFile;
                this.this$0.selectedFileNameCustom = this.$tempBackupFile.getName();
                TextView textView = this.this$0.tvSelectedFileInfo;
                if (textView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvSelectedFileInfo");
                    textView = null;
                }
                textView.setText("Seçilen YEDEK Dosyası: " + this.$tempBackupFile.getName() + " (" + this.this$0.formatSize(this.$tempBackupFile.length()) + ")\n" + this.$result.getPreferenceFileCount() + " ayar dosyası, " + this.$result.getVodSourceCount() + " VOD kaynağı yüklendi.");
                Toast.makeText(this.this$0.requireContext(), "Uygulama yedeği oluşturuldu ve seçildi!", 0).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$generateAndSelectBackupFile$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferDialog.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$generateAndSelectBackupFile$1$2", f = "WifiTransferDialog.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ WifiTransferDialog this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(WifiTransferDialog wifiTransferDialog, Exception exc, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferDialog;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$e, continuation);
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
                Toast.makeText(this.this$0.requireContext(), "Yedek oluşturma hatası: " + this.$e.getLocalizedMessage(), 1).show();
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void generateAndSelectBackupFile() {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C07491(null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$handlePickedUri$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WifiTransferDialog.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$handlePickedUri$1", f = "WifiTransferDialog.kt", i = {0, 0, 0, 1}, l = {303, 309}, m = "invokeSuspend", n = {"contentResolver", "name", "tempFile", "e"}, s = {"L$0", "L$1", "L$2", "L$0"}, v = 1)
    static final class C07501 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Uri $uri;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07501(Uri uri, Continuation<? super C07501> continuation) {
            super(2, continuation);
            this.$uri = uri;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WifiTransferDialog.this.new C07501(this.$uri, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07501) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:51:0x0106, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WifiTransferDialog.C07501.AnonymousClass3(r12.this$0, r0, r13, null), r12) == r1) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:55:0x012d, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WifiTransferDialog.C07501.AnonymousClass4(r12.this$0, r0, null), r12) == r1) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:56:0x012f, code lost:
        
            return r1;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v16, types: [T, java.lang.Object, java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v4, types: [T, java.lang.String] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r13) {
            /*
                Method dump skipped, instruction units count: 307
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WifiTransferDialog.C07501.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$handlePickedUri$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferDialog.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$handlePickedUri$1$3", f = "WifiTransferDialog.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<String> $name;
            final /* synthetic */ File $tempFile;
            int label;
            final /* synthetic */ WifiTransferDialog this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(WifiTransferDialog wifiTransferDialog, File file, Ref.ObjectRef<String> objectRef, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferDialog;
                this.$tempFile = file;
                this.$name = objectRef;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, this.$tempFile, this.$name, continuation);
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
                this.this$0.selectedFileToSend = this.$tempFile;
                this.this$0.selectedFileNameCustom = this.$name.element;
                TextView textView = this.this$0.tvSelectedFileInfo;
                if (textView == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("tvSelectedFileInfo");
                    textView = null;
                }
                String str = this.$name.element;
                textView.setText("Seçilen Dosya: " + ((Object) str) + " (" + this.this$0.formatSize(this.$tempFile.length()) + ")");
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$handlePickedUri$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferDialog.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$handlePickedUri$1$4", f = "WifiTransferDialog.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ WifiTransferDialog this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(WifiTransferDialog wifiTransferDialog, Exception exc, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferDialog;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.this$0, this.$e, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Toast.makeText(this.this$0.requireContext(), "Dosya okuma hatası: " + this.$e.getLocalizedMessage(), 0).show();
                return Unit.INSTANCE;
            }
        }
    }

    private final void handlePickedUri(Uri uri) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C07501(uri, null), 2, null);
    }

    private final void updateDiscoveredDevicesUI() {
        LinearLayout linearLayout = this.llDiscoveredDevices;
        TextView textView = null;
        if (linearLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("llDiscoveredDevices");
            linearLayout = null;
        }
        linearLayout.removeAllViews();
        if (this.discoveredDevicesList.isEmpty()) {
            TextView textView2 = this.tvSearchingDevices;
            if (textView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvSearchingDevices");
                textView2 = null;
            }
            textView2.setText("🔍 Aynı Wi-Fi ağındaki Güneş TV alıcı cihazları aranıyor...");
            LinearLayout linearLayout2 = this.llDiscoveredDevices;
            if (linearLayout2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("llDiscoveredDevices");
                linearLayout2 = null;
            }
            TextView textView3 = this.tvSearchingDevices;
            if (textView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvSearchingDevices");
            } else {
                textView = textView3;
            }
            linearLayout2.addView(textView);
            return;
        }
        for (final DiscoveredDevice discoveredDevice : this.discoveredDevicesList) {
            TextView textView4 = new TextView(requireContext());
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = 8;
            textView4.setLayoutParams(layoutParams);
            textView4.setText("📺 " + discoveredDevice.getName() + "\nIP: " + discoveredDevice.getIpAddress() + ":" + discoveredDevice.getPort());
            textView4.setTextSize(13.0f);
            textView4.setTextColor(-1);
            textView4.setBackgroundResource(R.drawable.channel_card_selector);
            textView4.setPadding(28, 20, 28, 20);
            textView4.setFocusable(true);
            textView4.setClickable(true);
            textView4.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda17
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WifiTransferDialog.updateDiscoveredDevicesUI$lambda$0$1(this.f$0, discoveredDevice, view);
                }
            });
            LinearLayout linearLayout3 = this.llDiscoveredDevices;
            if (linearLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("llDiscoveredDevices");
                linearLayout3 = null;
            }
            linearLayout3.addView(textView4);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateDiscoveredDevicesUI$lambda$0$1(WifiTransferDialog wifiTransferDialog, DiscoveredDevice discoveredDevice, View view) {
        WifiTransferManager wifiTransferManager;
        File file = wifiTransferDialog.selectedFileToSend;
        if (file == null || !file.exists()) {
            Toast.makeText(wifiTransferDialog.requireContext(), "Lütfen gönderilecek bir dosya veya yedek seçin", 0).show();
            return;
        }
        View view2 = wifiTransferDialog.containerTransferProgress;
        if (view2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
            view2 = null;
        }
        view2.setVisibility(0);
        TextView textView = wifiTransferDialog.tvProgressFilename;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvProgressFilename");
            textView = null;
        }
        String name = wifiTransferDialog.selectedFileNameCustom;
        if (name == null) {
            name = file.getName();
        }
        textView.setText("Gönderiliyor: " + name);
        WifiTransferManager wifiTransferManager2 = wifiTransferDialog.transferManager;
        if (wifiTransferManager2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("transferManager");
            wifiTransferManager = null;
        } else {
            wifiTransferManager = wifiTransferManager2;
        }
        WifiTransferManager.sendFileToDevice$default(wifiTransferManager, discoveredDevice.getIpAddress(), discoveredDevice.getPort(), file, wifiTransferDialog.selectedFileNameCustom, null, 16, null);
    }

    @Override // com.gunes.tv.WifiTransferListener
    public void onDeviceDiscovered(DiscoveredDevice device) {
        Intrinsics.checkNotNullParameter(device, "device");
        WifiTransferManager wifiTransferManager = this.transferManager;
        WifiTransferManager wifiTransferManager2 = null;
        if (wifiTransferManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("transferManager");
            wifiTransferManager = null;
        }
        String localIpAddress = wifiTransferManager.getLocalIpAddress();
        WifiTransferManager wifiTransferManager3 = this.transferManager;
        if (wifiTransferManager3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("transferManager");
        } else {
            wifiTransferManager2 = wifiTransferManager3;
        }
        String deviceName = wifiTransferManager2.getDeviceName();
        if (Intrinsics.areEqual(device.getIpAddress(), localIpAddress) || Intrinsics.areEqual(device.getIpAddress(), "127.0.0.1") || StringsKt.equals(device.getName(), deviceName, true)) {
            return;
        }
        List<DiscoveredDevice> list = this.discoveredDevicesList;
        if (!(list instanceof Collection) || !list.isEmpty()) {
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                if (Intrinsics.areEqual(((DiscoveredDevice) it.next()).getIpAddress(), device.getIpAddress())) {
                    return;
                }
            }
        }
        this.discoveredDevicesList.add(device);
        updateDiscoveredDevicesUI();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onDeviceLost$lambda$0(DiscoveredDevice discoveredDevice, DiscoveredDevice it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return Intrinsics.areEqual(it.getIpAddress(), discoveredDevice.getIpAddress());
    }

    @Override // com.gunes.tv.WifiTransferListener
    public void onDeviceLost(final DiscoveredDevice device) {
        Intrinsics.checkNotNullParameter(device, "device");
        CollectionsKt.removeAll((List) this.discoveredDevicesList, new Function1() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda13
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return Boolean.valueOf(WifiTransferDialog.onDeviceLost$lambda$0(device, (DiscoveredDevice) obj));
            }
        });
        updateDiscoveredDevicesUI();
    }

    @Override // com.gunes.tv.WifiTransferListener
    public void onIncomingTransferRequest(IncomingTransferRequest request, final Function1<? super Boolean, Unit> onDecision) {
        Intrinsics.checkNotNullParameter(request, "request");
        Intrinsics.checkNotNullParameter(onDecision, "onDecision");
        new AlertDialog.Builder(requireContext()).setTitle("📥 Gelen Transfer İsteği").setMessage(request.getSenderName() + " size bir dosya göndermek istiyor:\n\n📄 Dosya: " + request.getFileName() + "\n📊 Boyut: " + formatSize(request.getFileSize()) + "\n\nKabul ediyor musunuz?").setPositiveButton("Kabul Et", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WifiTransferDialog.onIncomingTransferRequest$lambda$0(onDecision, dialogInterface, i);
            }
        }).setNegativeButton("Reddet", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda21
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WifiTransferDialog.onIncomingTransferRequest$lambda$1(onDecision, dialogInterface, i);
            }
        }).setCancelable(false).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onIncomingTransferRequest$lambda$0(Function1 function1, DialogInterface dialogInterface, int i) {
        function1.invoke(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onIncomingTransferRequest$lambda$1(Function1 function1, DialogInterface dialogInterface, int i) {
        function1.invoke(false);
    }

    @Override // com.gunes.tv.WifiTransferListener
    public void onTransferProgress(TransferProgress progress) {
        Intrinsics.checkNotNullParameter(progress, "progress");
        View view = this.containerTransferProgress;
        TextView textView = null;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
            view = null;
        }
        view.setVisibility(0);
        TextView textView2 = this.tvProgressFilename;
        if (textView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvProgressFilename");
            textView2 = null;
        }
        textView2.setText("Aktarılıyor: " + progress.getFileName());
        int bytesTransferred = progress.getTotalBytes() > 0 ? (int) ((progress.getBytesTransferred() / progress.getTotalBytes()) * ((double) 100)) : 0;
        ProgressBar progressBar = this.pbTransfer;
        if (progressBar == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pbTransfer");
            progressBar = null;
        }
        progressBar.setProgress(bytesTransferred);
        TextView textView3 = this.tvProgressPercent;
        if (textView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvProgressPercent");
            textView3 = null;
        }
        textView3.setText("%" + bytesTransferred + " (" + formatSize(progress.getBytesTransferred()) + " / " + formatSize(progress.getTotalBytes()) + ")");
        TextView textView4 = this.tvProgressSpeed;
        if (textView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvProgressSpeed");
        } else {
            textView = textView4;
        }
        textView.setText(formatSize(progress.getSpeedBytesPerSec()) + "/s");
    }

    @Override // com.gunes.tv.WifiTransferListener
    public void onTransferCompleted(final File savedFile, TransferredFileType fileType, final String fileName) {
        String str;
        Intrinsics.checkNotNullParameter(savedFile, "savedFile");
        Intrinsics.checkNotNullParameter(fileType, "fileType");
        Intrinsics.checkNotNullParameter(fileName, "fileName");
        View view = this.containerTransferProgress;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
            view = null;
        }
        view.setVisibility(8);
        if (fileType == TransferredFileType.URL_LINK) {
            handleIncomingUrlPayload(savedFile);
            return;
        }
        switch (WhenMappings.$EnumSwitchMapping$0[fileType.ordinal()]) {
            case 1:
                str = "💾 Güneş TV Yedeği Alındı!";
                break;
            case 2:
                str = "📋 M3U Kanal Listesi Alındı!";
                break;
            case 3:
                str = "📋 JSON Kanal Listesi Alındı!";
                break;
            case 4:
                str = "🔗 Liste Linki Alındı!";
                break;
            case 5:
                str = "📦 APK Uygulaması Alındı!";
                break;
            case 6:
                str = "🖼️ Fotoğraf / Resim Alındı!";
                break;
            case 7:
                str = "🎬 Film / Video Alındı!";
                break;
            case 8:
                str = "🎵 Müzik / Ses Dosyası Alındı!";
                break;
            case 9:
                str = "📄 Doküman Alındı!";
                break;
            case 10:
                str = "📁 Dosya Başarıyla Alındı!";
                break;
            default:
                throw new NoWhenBranchMatchedException();
        }
        AlertDialog.Builder message = new AlertDialog.Builder(requireContext()).setTitle(str).setMessage("Dosya '" + savedFile.getName() + "' başarıyla indirildi.\n\nNe yapmak istersiniz?");
        int i = WhenMappings.$EnumSwitchMapping$0[fileType.ordinal()];
        if (i == 1) {
            message.setPositiveButton("Güneş TV Yedeğini Yükle", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda5
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    this.f$0.restoreBackupFromFile(savedFile);
                }
            });
        } else if (i == 2 || i == 3) {
            message.setPositiveButton("Kanal Listesine Ekle", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda6
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    this.f$0.importM3uFromFile(savedFile, fileName);
                }
            });
        } else if (i == 5) {
            message.setPositiveButton("Uygulamayı Kur (Install)", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda7
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    this.f$0.installApkFile(savedFile);
                }
            });
        } else if (i == 6) {
            message.setPositiveButton("Fotoğrafı Aç / Galeri", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda8
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    this.f$0.openGenericFile(savedFile);
                }
            });
        } else if (i == 7) {
            message.setPositiveButton("Güneş TV'de Oynat", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda9
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    this.f$0.playVideoFile(savedFile);
                }
            });
            message.setNeutralButton("Başka Uygulamada Aç", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda10
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    this.f$0.openGenericFile(savedFile);
                }
            });
        } else {
            message.setPositiveButton("Dosyayı Aç / Paylaş", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda12
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    this.f$0.openGenericFile(savedFile);
                }
            });
        }
        message.setNegativeButton("Tamam (Kapat)", (DialogInterface.OnClickListener) null);
        message.show();
    }

    @Override // com.gunes.tv.WifiTransferListener
    public void onSendCompleted(String fileName) {
        Intrinsics.checkNotNullParameter(fileName, "fileName");
        View view = this.containerTransferProgress;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
            view = null;
        }
        view.setVisibility(8);
        Toast.makeText(requireContext(), "✅ '" + fileName + "' başarıyla gönderildi!", 1).show();
    }

    @Override // com.gunes.tv.WifiTransferListener
    public void onError(String errorMessage) {
        Intrinsics.checkNotNullParameter(errorMessage, "errorMessage");
        View view = this.containerTransferProgress;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
            view = null;
        }
        view.setVisibility(8);
        Toast.makeText(requireContext(), "Hata: " + errorMessage, 1).show();
    }

    /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$restoreBackupFromFile$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WifiTransferDialog.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$restoreBackupFromFile$1", f = "WifiTransferDialog.kt", i = {1, 2}, l = {491, 492, 500}, m = "invokeSuspend", n = {"preview", "e"}, s = {"L$0", "L$0"}, v = 1)
    static final class C07511 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ File $file;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07511(File file, Continuation<? super C07511> continuation) {
            super(2, continuation);
            this.$file = file;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WifiTransferDialog.this.new C07511(this.$file, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07511) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:21:0x0073, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WifiTransferDialog.C07511.C01901(r9, r8.this$0, r8.$file, null), r8) == r0) goto L25;
         */
        /* JADX WARN: Code restructure failed: missing block: B:24:0x0094, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WifiTransferDialog.C07511.AnonymousClass2(r8.this$0, r9, null), r8) == r0) goto L25;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r9) {
            /*
                r8 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r8.label
                r2 = 0
                r3 = 3
                r4 = 2
                r5 = 1
                if (r1 == 0) goto L31
                if (r1 == r5) goto L2b
                if (r1 == r4) goto L23
                if (r1 != r3) goto L1b
                java.lang.Object r0 = r8.L$0
                java.lang.Exception r0 = (java.lang.Exception) r0
                kotlin.ResultKt.throwOnFailure(r9)
                goto L97
            L1b:
                java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r9.<init>(r0)
                throw r9
            L23:
                java.lang.Object r1 = r8.L$0
                com.gunes.tv.BackupPreviewResult r1 = (com.gunes.tv.BackupPreviewResult) r1
                kotlin.ResultKt.throwOnFailure(r9)     // Catch: java.lang.Exception -> L2f
                goto L97
            L2b:
                kotlin.ResultKt.throwOnFailure(r9)     // Catch: java.lang.Exception -> L2f
                goto L51
            L2f:
                r9 = move-exception
                goto L76
            L31:
                kotlin.ResultKt.throwOnFailure(r9)
                com.gunes.tv.WifiTransferDialog r9 = com.gunes.tv.WifiTransferDialog.this     // Catch: java.lang.Exception -> L2f
                com.gunes.tv.AppBackupManager r9 = com.gunes.tv.WifiTransferDialog.access$getBackupManager(r9)     // Catch: java.lang.Exception -> L2f
                java.io.File r1 = r8.$file     // Catch: java.lang.Exception -> L2f
                android.net.Uri r1 = android.net.Uri.fromFile(r1)     // Catch: java.lang.Exception -> L2f
                java.lang.String r6 = "fromFile(...)"
                kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r1, r6)     // Catch: java.lang.Exception -> L2f
                r6 = r8
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6     // Catch: java.lang.Exception -> L2f
                r8.label = r5     // Catch: java.lang.Exception -> L2f
                java.lang.Object r9 = r9.readBackupPreview(r1, r6)     // Catch: java.lang.Exception -> L2f
                if (r9 != r0) goto L51
                goto L96
            L51:
                com.gunes.tv.BackupPreviewResult r9 = (com.gunes.tv.BackupPreviewResult) r9     // Catch: java.lang.Exception -> L2f
                kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()     // Catch: java.lang.Exception -> L2f
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1     // Catch: java.lang.Exception -> L2f
                com.gunes.tv.WifiTransferDialog$restoreBackupFromFile$1$1 r5 = new com.gunes.tv.WifiTransferDialog$restoreBackupFromFile$1$1     // Catch: java.lang.Exception -> L2f
                com.gunes.tv.WifiTransferDialog r6 = com.gunes.tv.WifiTransferDialog.this     // Catch: java.lang.Exception -> L2f
                java.io.File r7 = r8.$file     // Catch: java.lang.Exception -> L2f
                r5.<init>(r9, r6, r7, r2)     // Catch: java.lang.Exception -> L2f
                kotlin.jvm.functions.Function2 r5 = (kotlin.jvm.functions.Function2) r5     // Catch: java.lang.Exception -> L2f
                r6 = r8
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6     // Catch: java.lang.Exception -> L2f
                java.lang.Object r9 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r9)     // Catch: java.lang.Exception -> L2f
                r8.L$0 = r9     // Catch: java.lang.Exception -> L2f
                r8.label = r4     // Catch: java.lang.Exception -> L2f
                java.lang.Object r9 = kotlinx.coroutines.BuildersKt.withContext(r1, r5, r6)     // Catch: java.lang.Exception -> L2f
                if (r9 != r0) goto L97
                goto L96
            L76:
                kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                com.gunes.tv.WifiTransferDialog$restoreBackupFromFile$1$2 r4 = new com.gunes.tv.WifiTransferDialog$restoreBackupFromFile$1$2
                com.gunes.tv.WifiTransferDialog r5 = com.gunes.tv.WifiTransferDialog.this
                r4.<init>(r5, r9, r2)
                kotlin.jvm.functions.Function2 r4 = (kotlin.jvm.functions.Function2) r4
                r2 = r8
                kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
                java.lang.Object r9 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r9)
                r8.L$0 = r9
                r8.label = r3
                java.lang.Object r9 = kotlinx.coroutines.BuildersKt.withContext(r1, r4, r2)
                if (r9 != r0) goto L97
            L96:
                return r0
            L97:
                kotlin.Unit r9 = kotlin.Unit.INSTANCE
                return r9
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WifiTransferDialog.C07511.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$restoreBackupFromFile$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: WifiTransferDialog.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$restoreBackupFromFile$1$1", f = "WifiTransferDialog.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01901 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ File $file;
            final /* synthetic */ BackupPreviewResult $preview;
            int label;
            final /* synthetic */ WifiTransferDialog this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01901(BackupPreviewResult backupPreviewResult, WifiTransferDialog wifiTransferDialog, File file, Continuation<? super C01901> continuation) {
                super(2, continuation);
                this.$preview = backupPreviewResult;
                this.this$0 = wifiTransferDialog;
                this.$file = file;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01901(this.$preview, this.this$0, this.$file, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01901) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.$preview.isPasswordProtected()) {
                    this.this$0.showPasswordPromptForWifiBackup(this.$file, this.$preview);
                } else {
                    this.this$0.showRestoreModePromptForWifiBackup(this.$file, this.$preview, null);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$restoreBackupFromFile$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferDialog.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$restoreBackupFromFile$1$2", f = "WifiTransferDialog.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ WifiTransferDialog this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(WifiTransferDialog wifiTransferDialog, Exception exc, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferDialog;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$e, continuation);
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
                Toast.makeText(this.this$0.requireContext(), "Yedek okunamadı: " + this.$e.getLocalizedMessage(), 1).show();
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void restoreBackupFromFile(File file) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new C07511(file, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showPasswordPromptForWifiBackup(final File file, final BackupPreviewResult preview) {
        final EditText editText = new EditText(requireContext());
        editText.setInputType(129);
        editText.setHint("Parola");
        LinearLayout linearLayout = new LinearLayout(requireContext());
        linearLayout.setOrientation(1);
        linearLayout.setPadding(48, 24, 48, 16);
        linearLayout.addView(editText);
        new AlertDialog.Builder(requireContext()).setTitle("Yedek Parolası Gerekli").setMessage("Bu yedek parola ile korunmaktadır. Lütfen parolanızı girin:").setView(linearLayout).setPositiveButton("Devam", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WifiTransferDialog.showPasswordPromptForWifiBackup$lambda$2(editText, this, file, preview, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showPasswordPromptForWifiBackup$lambda$2(EditText editText, WifiTransferDialog wifiTransferDialog, File file, BackupPreviewResult backupPreviewResult, DialogInterface dialogInterface, int i) {
        String string;
        Editable text = editText.getText();
        String string2 = (text == null || (string = text.toString()) == null) ? null : StringsKt.trim((CharSequence) string).toString();
        String str = string2;
        if (str == null || StringsKt.isBlank(str)) {
            Toast.makeText(wifiTransferDialog.requireContext(), "Parola boş bırakılamaz", 0).show();
        } else {
            wifiTransferDialog.showRestoreModePromptForWifiBackup(file, backupPreviewResult, string2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showRestoreModePromptForWifiBackup(final File file, final BackupPreviewResult preview, final String password) {
        final Ref.IntRef intRef = new Ref.IntRef();
        new AlertDialog.Builder(requireContext()).setTitle("Geri Yükleme Yöntemi").setSingleChoiceItems(new String[]{"Mevcut Verilerle Birleştir (Tavsiye Edilen)\nMevcut listelerinizi korur, yedekten gelenleri ekler.", "Üzerine Yaz (Temiz Kurulum)\nMevcut verileri siler ve yedeği yükler."}, 0, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda14
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                intRef.element = i;
            }
        }).setPositiveButton("Yükle", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda15
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WifiTransferDialog.showRestoreModePromptForWifiBackup$lambda$1(intRef, this, file, preview, password, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showRestoreModePromptForWifiBackup$lambda$1(Ref.IntRef intRef, WifiTransferDialog wifiTransferDialog, File file, BackupPreviewResult backupPreviewResult, String str, DialogInterface dialogInterface, int i) {
        wifiTransferDialog.executeWifiBackupRestore(file, backupPreviewResult.getAvailableSections(), intRef.element == 0 ? RestoreMode.MERGE : RestoreMode.OVERWRITE, str);
    }

    private final void executeWifiBackupRestore(File file, Set<? extends BackupSection> sections, RestoreMode restoreMode, String password) {
        View view = this.containerTransferProgress;
        TextView textView = null;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
            view = null;
        }
        view.setVisibility(0);
        TextView textView2 = this.tvProgressFilename;
        if (textView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvProgressFilename");
        } else {
            textView = textView2;
        }
        textView.setText("Yedek yükleniyor...");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getIO(), null, new AnonymousClass1(file, sections, restoreMode, password, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1, reason: invalid class name */
    /* JADX INFO: compiled from: WifiTransferDialog.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1", f = "WifiTransferDialog.kt", i = {1, 2}, l = {562, 563, 579}, m = "invokeSuspend", n = {"result", "e"}, s = {"L$0", "L$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ File $file;
        final /* synthetic */ String $password;
        final /* synthetic */ RestoreMode $restoreMode;
        final /* synthetic */ Set<BackupSection> $sections;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass1(File file, Set<? extends BackupSection> set, RestoreMode restoreMode, String str, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$file = file;
            this.$sections = set;
            this.$restoreMode = restoreMode;
            this.$password = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WifiTransferDialog.this.new AnonymousClass1(this.$file, this.$sections, this.$restoreMode, this.$password, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:21:0x0079, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WifiTransferDialog.AnonymousClass1.C01881(r12.this$0, r13, null), r12) == r1) goto L25;
         */
        /* JADX WARN: Code restructure failed: missing block: B:24:0x009a, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.WifiTransferDialog.AnonymousClass1.AnonymousClass2(r12.this$0, r0, null), r12) == r1) goto L25;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r13) {
            /*
                r12 = this;
                java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r0 = r12.label
                r2 = 0
                r3 = 3
                r4 = 2
                r5 = 1
                if (r0 == 0) goto L33
                if (r0 == r5) goto L2c
                if (r0 == r4) goto L23
                if (r0 != r3) goto L1b
                java.lang.Object r0 = r12.L$0
                java.lang.Exception r0 = (java.lang.Exception) r0
                kotlin.ResultKt.throwOnFailure(r13)
                goto L9d
            L1b:
                java.lang.IllegalStateException r13 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r13.<init>(r0)
                throw r13
            L23:
                java.lang.Object r0 = r12.L$0
                com.gunes.tv.BackupImportResult r0 = (com.gunes.tv.BackupImportResult) r0
                kotlin.ResultKt.throwOnFailure(r13)     // Catch: java.lang.Exception -> L30
                goto L9d
            L2c:
                kotlin.ResultKt.throwOnFailure(r13)     // Catch: java.lang.Exception -> L30
                goto L59
            L30:
                r0 = move-exception
                r13 = r0
                goto L7c
            L33:
                kotlin.ResultKt.throwOnFailure(r13)
                com.gunes.tv.WifiTransferDialog r13 = com.gunes.tv.WifiTransferDialog.this     // Catch: java.lang.Exception -> L30
                com.gunes.tv.AppBackupManager r6 = com.gunes.tv.WifiTransferDialog.access$getBackupManager(r13)     // Catch: java.lang.Exception -> L30
                java.io.File r13 = r12.$file     // Catch: java.lang.Exception -> L30
                android.net.Uri r7 = android.net.Uri.fromFile(r13)     // Catch: java.lang.Exception -> L30
                java.lang.String r13 = "fromFile(...)"
                kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r7, r13)     // Catch: java.lang.Exception -> L30
                java.util.Set<com.gunes.tv.BackupSection> r8 = r12.$sections     // Catch: java.lang.Exception -> L30
                com.gunes.tv.RestoreMode r9 = r12.$restoreMode     // Catch: java.lang.Exception -> L30
                java.lang.String r10 = r12.$password     // Catch: java.lang.Exception -> L30
                r11 = r12
                kotlin.coroutines.Continuation r11 = (kotlin.coroutines.Continuation) r11     // Catch: java.lang.Exception -> L30
                r12.label = r5     // Catch: java.lang.Exception -> L30
                java.lang.Object r13 = r6.importFromUri(r7, r8, r9, r10, r11)     // Catch: java.lang.Exception -> L30
                if (r13 != r1) goto L59
                goto L9c
            L59:
                com.gunes.tv.BackupImportResult r13 = (com.gunes.tv.BackupImportResult) r13     // Catch: java.lang.Exception -> L30
                kotlinx.coroutines.MainCoroutineDispatcher r0 = kotlinx.coroutines.Dispatchers.getMain()     // Catch: java.lang.Exception -> L30
                kotlin.coroutines.CoroutineContext r0 = (kotlin.coroutines.CoroutineContext) r0     // Catch: java.lang.Exception -> L30
                com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1$1 r5 = new com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1$1     // Catch: java.lang.Exception -> L30
                com.gunes.tv.WifiTransferDialog r6 = com.gunes.tv.WifiTransferDialog.this     // Catch: java.lang.Exception -> L30
                r5.<init>(r6, r13, r2)     // Catch: java.lang.Exception -> L30
                kotlin.jvm.functions.Function2 r5 = (kotlin.jvm.functions.Function2) r5     // Catch: java.lang.Exception -> L30
                r6 = r12
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6     // Catch: java.lang.Exception -> L30
                java.lang.Object r13 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r13)     // Catch: java.lang.Exception -> L30
                r12.L$0 = r13     // Catch: java.lang.Exception -> L30
                r12.label = r4     // Catch: java.lang.Exception -> L30
                java.lang.Object r13 = kotlinx.coroutines.BuildersKt.withContext(r0, r5, r6)     // Catch: java.lang.Exception -> L30
                if (r13 != r1) goto L9d
                goto L9c
            L7c:
                kotlinx.coroutines.MainCoroutineDispatcher r0 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r0 = (kotlin.coroutines.CoroutineContext) r0
                com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1$2 r4 = new com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1$2
                com.gunes.tv.WifiTransferDialog r5 = com.gunes.tv.WifiTransferDialog.this
                r4.<init>(r5, r13, r2)
                kotlin.jvm.functions.Function2 r4 = (kotlin.jvm.functions.Function2) r4
                r2 = r12
                kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
                java.lang.Object r13 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r13)
                r12.L$0 = r13
                r12.label = r3
                java.lang.Object r13 = kotlinx.coroutines.BuildersKt.withContext(r0, r4, r2)
                if (r13 != r1) goto L9d
            L9c:
                return r1
            L9d:
                kotlin.Unit r13 = kotlin.Unit.INSTANCE
                return r13
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WifiTransferDialog.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: WifiTransferDialog.kt */
        @Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "Landroidx/appcompat/app/AlertDialog;", "kotlin.jvm.PlatformType", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1$1", f = "WifiTransferDialog.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01881 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super AlertDialog>, Object> {
            final /* synthetic */ BackupImportResult $result;
            int label;
            final /* synthetic */ WifiTransferDialog this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01881(WifiTransferDialog wifiTransferDialog, BackupImportResult backupImportResult, Continuation<? super C01881> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferDialog;
                this.$result = backupImportResult;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01881(this.this$0, this.$result, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super AlertDialog> continuation) {
                return ((C01881) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    View view = this.this$0.containerTransferProgress;
                    if (view == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
                        view = null;
                    }
                    view.setVisibility(8);
                    AlertDialog.Builder title = new AlertDialog.Builder(this.this$0.requireContext()).setTitle("Yeniden Başlatma Gerekli");
                    int preferenceFileCount = this.$result.getPreferenceFileCount();
                    int vodSourceCount = this.$result.getVodSourceCount();
                    int restoredFileCount = this.$result.getRestoredFileCount();
                    final WifiTransferDialog wifiTransferDialog = this.this$0;
                    return title.setMessage("Yedek başarıyla geri yüklendi (" + preferenceFileCount + " ayar, " + vodSourceCount + " VOD kaynağı, " + restoredFileCount + " dosya).\n\nDeğişikliklerin tam uygulanması için uygulama yeniden başlatılacak.").setCancelable(false).setPositiveButton("Yeniden Başlat", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1$1$$ExternalSyntheticLambda0
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i) {
                            WifiTransferDialog.AnonymousClass1.C01881.invokeSuspend$lambda$0(wifiTransferDialog, dialogInterface, i);
                        }
                    }).show();
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final void invokeSuspend$lambda$0(WifiTransferDialog wifiTransferDialog, DialogInterface dialogInterface, int i) {
                Intent intent = new Intent(wifiTransferDialog.requireContext(), (Class<?>) SplashActivity.class);
                intent.addFlags(268468224);
                wifiTransferDialog.startActivity(intent);
                wifiTransferDialog.requireActivity().finish();
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferDialog.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferDialog$executeWifiBackupRestore$1$2", f = "WifiTransferDialog.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ WifiTransferDialog this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(WifiTransferDialog wifiTransferDialog, Exception exc, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferDialog;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$e, continuation);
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
                    View view = this.this$0.containerTransferProgress;
                    if (view == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
                        view = null;
                    }
                    view.setVisibility(8);
                    Toast.makeText(this.this$0.requireContext(), "Geri yükleme hatası: " + this.$e.getLocalizedMessage(), 1).show();
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    static /* synthetic */ void importM3uFromFile$default(WifiTransferDialog wifiTransferDialog, File file, String str, int i, Object obj) {
        if ((i & 2) != 0) {
            str = null;
        }
        wifiTransferDialog.importM3uFromFile(file, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void importM3uFromFile(File file, String customTitle) {
        try {
            Intent intent = new Intent(requireContext(), (Class<?>) MainActivity.class);
            intent.setAction("android.intent.action.VIEW");
            intent.setDataAndType(Uri.fromFile(file), "audio/x-mpegurl");
            String str = customTitle;
            if (str != null && !StringsKt.isBlank(str)) {
                intent.putExtra("custom_title", StringsKt.trim((CharSequence) customTitle).toString());
            }
            startActivity(intent);
            Toast.makeText(requireContext(), "Kanal listesi aktarılıyor...", 0).show();
        } catch (Exception e) {
            Toast.makeText(requireContext(), "Liste açma hatası: " + e.getLocalizedMessage(), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void installApkFile(File file) {
        try {
            Uri uriForFile = FileProvider.getUriForFile(requireContext(), requireContext().getPackageName() + ".fileprovider", file);
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setDataAndType(uriForFile, "application/vnd.android.package-archive");
            intent.setFlags(268435457);
            startActivity(intent);
        } catch (Exception e) {
            Toast.makeText(requireContext(), "APK yükleme başlatılamadı: " + e.getLocalizedMessage(), 1).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void playVideoFile(File file) {
        try {
            Uri uriForFile = FileProvider.getUriForFile(requireContext(), requireContext().getPackageName() + ".fileprovider", file);
            Intent intent = new Intent(requireContext(), (Class<?>) MainActivity.class);
            intent.setAction("android.intent.action.VIEW");
            intent.setDataAndType(uriForFile, "video/*");
            intent.setFlags(1);
            startActivity(intent);
        } catch (Exception e) {
            Toast.makeText(requireContext(), "Video oynatılamadı: " + e.getLocalizedMessage(), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:54:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:70:0x012d  */
    /* JADX WARN: Code duplicated, block: B:81:0x014e  */
    /* JADX WARN: Code duplicated, block: B:85:0x015b  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void openGenericFile(File file) {
        try {
            MediaScannerConnection.scanFile(requireContext().getApplicationContext(), new String[]{file.getAbsolutePath()}, null, null);
        } catch (Exception unused) {
        }
        try {
            Uri uriForFile = FileProvider.getUriForFile(requireContext(), requireContext().getPackageName() + ".fileprovider", file);
            String extension = FilesKt.getExtension(file);
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            String lowerCase = extension.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            String mimeTypeFromExtension = MimeTypeMap.getSingleton().getMimeTypeFromExtension(lowerCase);
            if (mimeTypeFromExtension == null) {
                switch (lowerCase.hashCode()) {
                    case 3711:
                        if (lowerCase.equals(HlsSegmentFormat.TS)) {
                            mimeTypeFromExtension = "video/*";
                        }
                        break;
                    case 96323:
                        if (lowerCase.equals(HlsSegmentFormat.AAC)) {
                            mimeTypeFromExtension = "audio/*";
                        }
                        break;
                    case 96796:
                        mimeTypeFromExtension = !lowerCase.equals("apk") ? "*/*" : "application/vnd.android.package-archive";
                        break;
                    case 96980:
                        if (lowerCase.equals("avi")) {
                            mimeTypeFromExtension = "video/*";
                        }
                        break;
                    case 97669:
                        if (lowerCase.equals("bmp")) {
                            mimeTypeFromExtension = "image/*";
                        }
                        break;
                    case 102340:
                        if (lowerCase.equals("gif")) {
                            mimeTypeFromExtension = "image/*";
                        }
                        break;
                    case 105441:
                        if (lowerCase.equals("jpg")) {
                            mimeTypeFromExtension = "image/*";
                        }
                        break;
                    case 106458:
                        if (lowerCase.equals("m4a")) {
                            mimeTypeFromExtension = "audio/*";
                        }
                        break;
                    case 106479:
                        if (lowerCase.equals("m4v")) {
                            mimeTypeFromExtension = "video/*";
                        }
                        break;
                    case 107332:
                        if (lowerCase.equals("log")) {
                            mimeTypeFromExtension = "text/plain";
                        }
                        break;
                    case 108184:
                        if (lowerCase.equals("mkv")) {
                            mimeTypeFromExtension = "video/*";
                        }
                        break;
                    case 108272:
                        if (lowerCase.equals(HlsSegmentFormat.MP3)) {
                            mimeTypeFromExtension = "audio/*";
                        }
                        break;
                    case 108273:
                        if (lowerCase.equals("mp4")) {
                            mimeTypeFromExtension = "video/*";
                        }
                        break;
                    case 108308:
                        if (lowerCase.equals("mov")) {
                            mimeTypeFromExtension = "video/*";
                        }
                        break;
                    case 109967:
                        if (lowerCase.equals("ogg")) {
                            mimeTypeFromExtension = "audio/*";
                        }
                        break;
                    case 110834:
                        if (lowerCase.equals("pdf")) {
                            mimeTypeFromExtension = "application/pdf";
                        }
                        break;
                    case 111145:
                        if (lowerCase.equals("png")) {
                            mimeTypeFromExtension = "image/*";
                        }
                        break;
                    case 115312:
                        if (lowerCase.equals("txt")) {
                            mimeTypeFromExtension = "text/plain";
                        }
                        break;
                    case 117484:
                        if (lowerCase.equals("wav")) {
                            mimeTypeFromExtension = "audio/*";
                        }
                        break;
                    case 3145576:
                        if (lowerCase.equals("flac")) {
                            mimeTypeFromExtension = "audio/*";
                        }
                        break;
                    case 3198679:
                        if (lowerCase.equals("heic")) {
                            mimeTypeFromExtension = "image/*";
                        }
                        break;
                    case 3268712:
                        if (lowerCase.equals("jpeg")) {
                            mimeTypeFromExtension = "image/*";
                        }
                        break;
                    case 3645337:
                        if (lowerCase.equals("webm")) {
                            mimeTypeFromExtension = "video/*";
                        }
                        break;
                    case 3645340:
                        if (lowerCase.equals("webp")) {
                            mimeTypeFromExtension = "image/*";
                        }
                        break;
                    default:
                        break;
                }
            }
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setDataAndType(uriForFile, mimeTypeFromExtension);
            intent.addFlags(1);
            intent.addFlags(268435456);
            List<ResolveInfo> listQueryIntentActivities = requireContext().getPackageManager().queryIntentActivities(intent, 65536);
            Intrinsics.checkNotNullExpressionValue(listQueryIntentActivities, "queryIntentActivities(...)");
            Iterator<ResolveInfo> it = listQueryIntentActivities.iterator();
            while (it.hasNext()) {
                requireContext().grantUriPermission(it.next().activityInfo.packageName, uriForFile, 1);
            }
            Intent intentCreateChooser = Intent.createChooser(intent, "Dosyayı Aç");
            intentCreateChooser.addFlags(1);
            startActivity(intentCreateChooser);
        } catch (Exception e) {
            Toast.makeText(requireContext(), "Dosya açılamadı: " + e.getLocalizedMessage(), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showUrlInputDialog() {
        final Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        LinearLayout linearLayout = new LinearLayout(contextRequireContext);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(40, 20, 40, 20);
        final EditText editText = new EditText(contextRequireContext);
        editText.setHint(getString(R.string.wifi_transfer_url_dialog_hint));
        editText.setInputType(16);
        editText.setSingleLine(true);
        final EditText editText2 = new EditText(contextRequireContext);
        editText2.setHint("Liste Adı (Opsiyonel - Örn: Spor Kanalları)");
        editText2.setInputType(1);
        editText2.setSingleLine(true);
        TextView textView = new TextView(contextRequireContext);
        textView.setText("M3U veya JSON Liste Web Bağlantısı (URL):");
        textView.setPadding(0, 0, 0, 10);
        textView.setTextColor(-1);
        linearLayout.addView(textView);
        linearLayout.addView(editText);
        TextView textView2 = new TextView(contextRequireContext);
        textView2.setText("Liste İsmi:");
        textView2.setPadding(0, 20, 0, 10);
        textView2.setTextColor(-1);
        linearLayout.addView(textView2);
        linearLayout.addView(editText2);
        new AlertDialog.Builder(contextRequireContext).setTitle(getString(R.string.wifi_transfer_url_dialog_title)).setView(linearLayout).setPositiveButton("Tamam (Seç)", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda16
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WifiTransferDialog.showUrlInputDialog$lambda$5(editText, contextRequireContext, editText2, this, dialogInterface, i);
            }
        }).setNegativeButton("İptal", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showUrlInputDialog$lambda$5(EditText editText, Context context, EditText editText2, WifiTransferDialog wifiTransferDialog, DialogInterface dialogInterface, int i) {
        String string = StringsKt.trim((CharSequence) editText.getText().toString()).toString();
        if (StringsKt.isBlank(string)) {
            Toast.makeText(context, "Lütfen geçerli bir URL adresi girin", 0).show();
            return;
        }
        String string2 = StringsKt.trim((CharSequence) editText2.getText().toString()).toString();
        if (StringsKt.isBlank(string2)) {
            string2 = "Web Kanal Listesi";
        }
        wifiTransferDialog.createAndSelectUrlPayloadFile(string, string2);
    }

    private final void createAndSelectUrlPayloadFile(String url, String listName) {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("type", "URL");
            jSONObject.put(ImagesContract.URL, url);
            jSONObject.put("listName", listName);
            File file = new File(requireContext().getCacheDir(), "playlist_link.url");
            String string = jSONObject.toString(2);
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            TextView textView = null;
            FilesKt.writeText$default(file, string, null, 2, null);
            this.selectedFileToSend = file;
            this.selectedFileNameCustom = "playlist_link.url";
            TextView textView2 = this.tvSelectedFileInfo;
            if (textView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("tvSelectedFileInfo");
            } else {
                textView = textView2;
            }
            textView.setText("🔗 Seçilen Link: \"" + listName + "\"\n(" + url + ")");
        } catch (Exception e) {
            Toast.makeText(requireContext(), "Link hazırlama hatası: " + e.getLocalizedMessage(), 0).show();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v13, types: [T, java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference failed for: r10v15, types: [T, java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v3, types: [T, java.lang.String] */
    private final void handleIncomingUrlPayload(File savedFile) {
        try {
            String text$default = FilesKt.readText$default(savedFile, null, 1, null);
            final Ref.ObjectRef objectRef = new Ref.ObjectRef();
            objectRef.element = StringsKt.trim((CharSequence) text$default).toString();
            final Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
            objectRef2.element = "Gelen Kanal Listesi";
            if (StringsKt.startsWith$default(StringsKt.trim((CharSequence) text$default).toString(), "{", false, 2, (Object) null)) {
                JSONObject jSONObject = new JSONObject(text$default);
                ?? OptString = jSONObject.optString(ImagesContract.URL, (String) objectRef.element);
                Intrinsics.checkNotNullExpressionValue(OptString, "optString(...)");
                objectRef.element = OptString;
                ?? OptString2 = jSONObject.optString("listName", (String) objectRef2.element);
                Intrinsics.checkNotNullExpressionValue(OptString2, "optString(...)");
                objectRef2.element = OptString2;
            }
            new AlertDialog.Builder(requireContext()).setTitle("🔗 Kanal Listesi Linki Alındı!").setMessage("Alıcı cihazınıza yeni bir liste linki ulaştı:\n\n📌 '" + objectRef2.element + "'\n🌐 " + objectRef.element + "\n\nKanal listenize eklenmesini ister misiniz?").setPositiveButton("Kanal Listenize Ekle", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda2
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    WifiTransferDialog.handleIncomingUrlPayload$lambda$0(this.f$0, objectRef, objectRef2, dialogInterface, i);
                }
            }).setNegativeButton("İptal", (DialogInterface.OnClickListener) null).show();
        } catch (Exception e) {
            Toast.makeText(requireContext(), "Link işleme hatası: " + e.getLocalizedMessage(), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void handleIncomingUrlPayload$lambda$0(WifiTransferDialog wifiTransferDialog, Ref.ObjectRef objectRef, Ref.ObjectRef objectRef2, DialogInterface dialogInterface, int i) {
        wifiTransferDialog.importUrlLinkToApp((String) objectRef.element, (String) objectRef2.element);
    }

    static /* synthetic */ void importUrlLinkToApp$default(WifiTransferDialog wifiTransferDialog, String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = null;
        }
        wifiTransferDialog.importUrlLinkToApp(str, str2);
    }

    private final void importUrlLinkToApp(String url, String customTitle) {
        try {
            Uri uri = Uri.parse(url);
            Intrinsics.checkNotNullExpressionValue(uri, "parse(...)");
            Uri uriUnwrapAndSanitizeUri = MainActivityDeepLinkKt.unwrapAndSanitizeUri(uri);
            Intent intent = new Intent(requireContext(), (Class<?>) MainActivity.class);
            intent.setAction("android.intent.action.VIEW");
            intent.setData(uriUnwrapAndSanitizeUri);
            String str = customTitle;
            if (str != null && !StringsKt.isBlank(str)) {
                intent.putExtra("custom_title", StringsKt.trim((CharSequence) customTitle).toString());
            }
            startActivity(intent);
            Toast.makeText(requireContext(), "Kanal listesi aktarılıyor...", 0).show();
        } catch (Exception e) {
            Toast.makeText(requireContext(), "Link yükleme hatası: " + e.getLocalizedMessage(), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String formatSize(long bytes) {
        if (bytes <= 0) {
            return "0 B";
        }
        double d = bytes;
        int iLog10 = (int) (Math.log10(d) / Math.log10(1024.0d));
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.US, "%.2f %s", Arrays.copyOf(new Object[]{Double.valueOf(d / Math.pow(1024.0d, iLog10)), new String[]{"B", "KB", "MB", "GB"}[iLog10]}, 2));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        WifiTransferManager wifiTransferManager = this.transferManager;
        if (wifiTransferManager == null) {
            Intrinsics.throwUninitializedPropertyAccessException("transferManager");
            wifiTransferManager = null;
        }
        wifiTransferManager.stopAll();
    }

    private final void showLargeFileCloudConfirmDialog(final String codeInput, final File file, final String customFileName) {
        final Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        final String[] strArr = {"gofile", "litterbox", "tmpfiles"};
        String[] strArr2 = {getString(R.string.cloud_server_gofile), getString(R.string.cloud_server_litterbox), getString(R.string.cloud_server_tmpfiles)};
        LinearLayout linearLayout = new LinearLayout(contextRequireContext);
        linearLayout.setOrientation(1);
        int i = (int) (18 * linearLayout.getResources().getDisplayMetrics().density);
        linearLayout.setPadding(i, i / 2, i, i / 4);
        TextView textView = new TextView(contextRequireContext);
        textView.setText(getString(R.string.cloud_large_file_desc, formatSize(file.length())));
        textView.setTextColor(-3418655);
        textView.setTextSize(14.0f);
        textView.setPadding(0, 0, 0, (int) (12 * textView.getResources().getDisplayMetrics().density));
        linearLayout.addView(textView);
        final RadioGroup radioGroup = new RadioGroup(contextRequireContext);
        int i2 = 0;
        int i3 = 0;
        while (i2 < 3) {
            String str = strArr2[i2];
            int i4 = i3 + 1;
            RadioButton radioButton = new RadioButton(contextRequireContext);
            radioButton.setId(View.generateViewId());
            radioButton.setText(str);
            radioButton.setTextColor(-1);
            radioButton.setTextSize(13.5f);
            radioButton.setChecked(i3 == 0);
            float f = 6;
            radioButton.setPadding((int) (8 * radioButton.getResources().getDisplayMetrics().density), (int) (radioButton.getResources().getDisplayMetrics().density * f), 0, (int) (f * radioButton.getResources().getDisplayMetrics().density));
            radioGroup.addView(radioButton);
            i2++;
            i3 = i4;
        }
        linearLayout.addView(radioGroup);
        new AlertDialog.Builder(contextRequireContext).setTitle(getString(R.string.cloud_large_file_title)).setView(linearLayout).setPositiveButton(getString(R.string.cloud_confirm_send), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda18
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i5) {
                WifiTransferDialog.showLargeFileCloudConfirmDialog$lambda$3(radioGroup, strArr, this, codeInput, file, customFileName, dialogInterface, i5);
            }
        }).setNegativeButton(getString(R.string.cloud_cancel_wifi), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.WifiTransferDialog$$ExternalSyntheticLambda19
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i5) {
                WifiTransferDialog.showLargeFileCloudConfirmDialog$lambda$4(contextRequireContext, this, dialogInterface, i5);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLargeFileCloudConfirmDialog$lambda$3(RadioGroup radioGroup, String[] strArr, WifiTransferDialog wifiTransferDialog, String str, File file, String str2, DialogInterface dialogInterface, int i) {
        int checkedRadioButtonId = radioGroup.getCheckedRadioButtonId();
        Iterator<Integer> it = RangesKt.until(0, radioGroup.getChildCount()).iterator();
        int i2 = 0;
        while (true) {
            if (!it.hasNext()) {
                i2 = -1;
                break;
            }
            int iNextInt = ((IntIterator) it).nextInt();
            if (i2 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            if (radioGroup.getChildAt(iNextInt).getId() == checkedRadioButtonId) {
                break;
            } else {
                i2++;
            }
        }
        String str3 = strArr[RangesKt.coerceAtLeast(i2, 0)];
        View view = wifiTransferDialog.containerTransferProgress;
        WifiTransferManager wifiTransferManager = null;
        if (view == null) {
            Intrinsics.throwUninitializedPropertyAccessException("containerTransferProgress");
            view = null;
        }
        view.setVisibility(0);
        TextView textView = wifiTransferDialog.tvProgressFilename;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("tvProgressFilename");
            textView = null;
        }
        textView.setText(wifiTransferDialog.getString(R.string.cloud_uploading_to, str3));
        WifiTransferManager wifiTransferManager2 = wifiTransferDialog.transferManager;
        if (wifiTransferManager2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("transferManager");
        } else {
            wifiTransferManager = wifiTransferManager2;
        }
        wifiTransferManager.sendRemoteFileWithCode(str, file, str2, str3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLargeFileCloudConfirmDialog$lambda$4(Context context, WifiTransferDialog wifiTransferDialog, DialogInterface dialogInterface, int i) {
        Toast.makeText(context, wifiTransferDialog.getString(R.string.cloud_cancel_hint), 1).show();
    }
}
