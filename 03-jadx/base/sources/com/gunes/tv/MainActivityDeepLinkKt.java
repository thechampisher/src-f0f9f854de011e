package com.gunes.tv;

import android.content.DialogInterface;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.util.Base64;
import android.util.Log;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.fragment.app.FragmentTransaction;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.cast.HlsSegmentFormat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: MainActivityDeepLink.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000:\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000e\u001a\u0016\u0010\u0003\u001a\u00020\u0004*\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0001\u001a\u0016\u0010\b\u001a\u00020\t*\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0003\u001a\u001c\u0010\n\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\fH\u0002\u001a\u0014\u0010\r\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\fH\u0003\u001a(\u0010\u000e\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\u00102\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u0003\u001a0\u0010\u0012\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\u00142\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u0003\u001a\u001c\u0010\u0015\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u0016\u001a\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u0014H\u0002\u001a\u0014\u0010\u0017\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u0014H\u0002\u001a\u0010\u0010\u0018\u001a\u00020\f2\u0006\u0010\u0019\u001a\u00020\fH\u0000\u001a\u001e\u0010\u001a\u001a\u00020\u0010*\u00020\u00052\u0006\u0010\u0019\u001a\u00020\f2\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u0002\u001a\u0016\u0010\u001c\u001a\u0004\u0018\u00010\u0001*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\fH\u0002\u001a\f\u0010\u001d\u001a\u00020\u0001*\u00020\u0001H\u0002\u001a\f\u0010\u001e\u001a\u00020\u0001*\u00020\u0001H\u0002\u001a\u0014\u0010\u001f\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\fH\u0003\u001a\u0014\u0010 \u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\fH\u0003\u001a\u0014\u0010!\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\fH\u0003\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\""}, d2 = {"TAG_DL", "", "TAG_EXTERNAL_OPEN", "handleDeepLinkIntent", "", "Lcom/gunes/tv/MainActivity;", "intent", "Landroid/content/Intent;", "handleExternalOpenIntent", "", "takeReadPermissionIfPossible", "uri", "Landroid/net/Uri;", "openExternalVideo", "showExternalSourceDestinationDialog", "kind", "Lcom/gunes/tv/ExternalOpenKind;", "customTitle", "importExternalSource", FirebaseAnalytics.Param.DESTINATION, "Lcom/gunes/tv/ExternalSourceDestination;", "showExternalImportToast", "sourceName", "showImportedSourceSection", "unwrapAndSanitizeUri", "rawUri", "resolveExternalOpenKind", "intentType", "getExternalDisplayName", "toSourceTitle", "toSafeFileStem", "handleVodDeepLink", "handleChannelDeepLink", "handleWatchlistDeepLink", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityDeepLinkKt {
    private static final String TAG_DL = "DeepLink";
    private static final String TAG_EXTERNAL_OPEN = "ExternalOpen";

    /* JADX INFO: compiled from: MainActivityDeepLink.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[ExternalOpenKind.values().length];
            try {
                iArr[ExternalOpenKind.VIDEO.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ExternalOpenKind.BACKUP.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ExternalOpenKind.M3U.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[ExternalOpenKind.JSON.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[ExternalOpenKind.UNSUPPORTED.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[ExternalSourceDestination.values().length];
            try {
                iArr2[ExternalSourceDestination.LIVE_TV.ordinal()] = 1;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr2[ExternalSourceDestination.RADIO.ordinal()] = 2;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr2[ExternalSourceDestination.MOVIES.ordinal()] = 3;
            } catch (NoSuchFieldError unused8) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    public static final void handleDeepLinkIntent(MainActivity mainActivity, Intent intent) {
        String string;
        Uri data;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (handleExternalOpenIntent(mainActivity, intent)) {
            return;
        }
        if (intent == null || (string = intent.getStringExtra("deep_link_uri")) == null) {
            string = null;
            if (intent != null && (data = intent.getData()) != null) {
                if (!Intrinsics.areEqual(data.getScheme(), "gunestv")) {
                    data = null;
                }
                if (data != null) {
                    string = data.toString();
                }
            }
            if (string == null) {
                return;
            }
        }
        Uri uri = Uri.parse(string);
        if (Intrinsics.areEqual(uri.getScheme(), "gunestv")) {
            if (intent != null) {
                intent.removeExtra("deep_link_uri");
            }
            Log.d(TAG_DL, "Deep link alindi: " + uri);
            String host = uri.getHost();
            if (host != null && host.hashCode() == 3443508 && host.equals("play")) {
                List<String> pathSegments = uri.getPathSegments();
                Intrinsics.checkNotNullExpressionValue(pathSegments, "getPathSegments(...)");
                String str = (String) CollectionsKt.firstOrNull((List) pathSegments);
                if (str != null) {
                    int iHashCode = str.hashCode();
                    if (iHashCode == -279939603) {
                        if (str.equals(HomeSectionsPreferenceManager.ID_WATCHLIST)) {
                            Intrinsics.checkNotNull(uri);
                            handleWatchlistDeepLink(mainActivity, uri);
                            return;
                        }
                        return;
                    }
                    if (iHashCode == 116939) {
                        if (str.equals("vod")) {
                            Intrinsics.checkNotNull(uri);
                            handleVodDeepLink(mainActivity, uri);
                            return;
                        }
                        return;
                    }
                    if (iHashCode == 738950403 && str.equals(TvContractCompat.PARAM_CHANNEL)) {
                        Intrinsics.checkNotNull(uri);
                        handleChannelDeepLink(mainActivity, uri);
                    }
                }
            }
        }
    }

    private static final boolean handleExternalOpenIntent(MainActivity mainActivity, Intent intent) {
        Uri data;
        String str = null;
        if (!Intrinsics.areEqual(intent != null ? intent.getAction() : null, "android.intent.action.VIEW") || (data = intent.getData()) == null || Intrinsics.areEqual(data.getScheme(), "gunestv")) {
            return false;
        }
        Uri uriUnwrapAndSanitizeUri = unwrapAndSanitizeUri(data);
        String stringExtra = intent.getStringExtra("custom_title");
        if (stringExtra != null && !StringsKt.isBlank(stringExtra)) {
            str = stringExtra;
        }
        String str2 = intent.getAction() + "|" + uriUnwrapAndSanitizeUri + "|" + intent.getType() + "|" + str;
        if (Intrinsics.areEqual(mainActivity.getLastHandledExternalOpenIntentSignature(), str2)) {
            return true;
        }
        mainActivity.setLastHandledExternalOpenIntentSignature$app_release(str2);
        takeReadPermissionIfPossible(mainActivity, intent, uriUnwrapAndSanitizeUri);
        ExternalOpenKind externalOpenKindResolveExternalOpenKind = resolveExternalOpenKind(mainActivity, uriUnwrapAndSanitizeUri, intent.getType());
        Log.d(TAG_EXTERNAL_OPEN, "External open: rawUri=" + data + " uri=" + uriUnwrapAndSanitizeUri + " type=" + intent.getType() + " kind=" + externalOpenKindResolveExternalOpenKind + " customTitle=" + str);
        int i = WhenMappings.$EnumSwitchMapping$0[externalOpenKindResolveExternalOpenKind.ordinal()];
        if (i == 1) {
            openExternalVideo(mainActivity, uriUnwrapAndSanitizeUri);
        } else if (i == 2) {
            mainActivity.openSettings(uriUnwrapAndSanitizeUri);
        } else if (i == 3 || i == 4) {
            showExternalSourceDestinationDialog(mainActivity, uriUnwrapAndSanitizeUri, externalOpenKindResolveExternalOpenKind, str);
        } else {
            if (i != 5) {
                throw new NoWhenBranchMatchedException();
            }
            Toast.makeText(mainActivity, R.string.toast_external_file_type_unsupported, 0).show();
        }
        return true;
    }

    private static final void takeReadPermissionIfPossible(MainActivity mainActivity, Intent intent, Uri uri) {
        Object objM11376constructorimpl;
        if (Intrinsics.areEqual(uri.getScheme(), FirebaseAnalytics.Param.CONTENT) && (intent.getFlags() & 1) != 0) {
            try {
                Result.Companion companion = Result.INSTANCE;
                mainActivity.getContentResolver().takePersistableUriPermission(uri, 1);
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
            if (thM11379exceptionOrNullimpl != null) {
                Log.d(TAG_EXTERNAL_OPEN, "Persistable URI izni alinmadi, gecici izinle devam: " + thM11379exceptionOrNullimpl.getMessage());
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:12:0x001d  */
    private static final void openExternalVideo(MainActivity mainActivity, Uri uri) {
        MainActivity mainActivity2;
        String string;
        String externalDisplayName = getExternalDisplayName(mainActivity, uri);
        if (externalDisplayName != null && (string = toSourceTitle(externalDisplayName)) != null) {
            if (StringsKt.isBlank(string)) {
                string = null;
            }
            if (string != null) {
                mainActivity2 = mainActivity;
            } else {
                mainActivity2 = mainActivity;
                string = mainActivity2.getString(R.string.ui_tek_link_oynatma);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            }
        } else {
            mainActivity2 = mainActivity;
            string = mainActivity2.getString(R.string.ui_tek_link_oynatma);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        }
        String str = string;
        FragmentTransaction fragmentTransactionBeginTransaction = mainActivity2.getSupportFragmentManager().beginTransaction();
        int i = R.id.main_content;
        PlayerFragment.Companion companion = PlayerFragment.INSTANCE;
        String string2 = uri.toString();
        Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
        fragmentTransactionBeginTransaction.replace(i, companion.newInstanceForDirectMedia(string2, str, (32468 & 4) != 0 ? null : null, (32468 & 8) != 0 ? CollectionsKt.emptyList() : null, (32468 & 16) != 0 ? 0L : 0L, (32468 & 32) != 0 ? null : null, (32468 & 64) != 0 ? null : null, (32468 & 128) != 0 ? null : null, (32468 & 256) != 0 ? null : null, (32468 & 512) != 0 ? null : null, (32468 & 1024) != 0 ? null : null, (32468 & 2048) != 0 ? null : null, (32468 & 4096) != 0 ? null : null, (32468 & 8192) != 0 ? null : null, (32468 & 16384) != 0 ? null : null, (32468 & 32768) != 0 ? null : null)).addToBackStack(null).commit();
    }

    static /* synthetic */ void showExternalSourceDestinationDialog$default(MainActivity mainActivity, Uri uri, ExternalOpenKind externalOpenKind, String str, int i, Object obj) {
        if ((i & 4) != 0) {
            str = null;
        }
        showExternalSourceDestinationDialog(mainActivity, uri, externalOpenKind, str);
    }

    private static final void showExternalSourceDestinationDialog(final MainActivity mainActivity, final Uri uri, final ExternalOpenKind externalOpenKind, final String str) {
        ExternalSourceDestination[] externalSourceDestinationArrValues = ExternalSourceDestination.values();
        ArrayList arrayList = new ArrayList(externalSourceDestinationArrValues.length);
        for (ExternalSourceDestination externalSourceDestination : externalSourceDestinationArrValues) {
            arrayList.add(mainActivity.getString(externalSourceDestination.getLabelRes()));
        }
        new AlertDialog.Builder(mainActivity).setTitle(R.string.dialog_external_source_destination_title).setItems((String[]) arrayList.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.gunes.tv.MainActivityDeepLinkKt$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivityDeepLinkKt.showExternalSourceDestinationDialog$lambda$1(mainActivity, uri, externalOpenKind, str, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showExternalSourceDestinationDialog$lambda$1(MainActivity mainActivity, Uri uri, ExternalOpenKind externalOpenKind, String str, DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        ExternalSourceDestination externalSourceDestination = (ExternalSourceDestination) ArraysKt.getOrNull(ExternalSourceDestination.values(), i);
        if (externalSourceDestination != null) {
            importExternalSource(mainActivity, uri, externalOpenKind, externalSourceDestination, str);
        }
    }

    static /* synthetic */ void importExternalSource$default(MainActivity mainActivity, Uri uri, ExternalOpenKind externalOpenKind, ExternalSourceDestination externalSourceDestination, String str, int i, Object obj) {
        if ((i & 8) != 0) {
            str = null;
        }
        importExternalSource(mainActivity, uri, externalOpenKind, externalSourceDestination, str);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityDeepLink.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1", f = "MainActivityDeepLink.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3}, l = {168, 184, 220, 227}, m = "invokeSuspend", n = {"displayName", "sourceName", "extension", "copyName", "copiedFile", "displayName", "sourceName", "extension", "copyName", "copiedFile", "storedPath", "isNetworkUrl", "isFileSource", "displayName", "sourceName", "extension", "copyName", "copiedFile", "storedPath", "sourceType", "isNetworkUrl", "isFileSource", "displayName", "sourceName", "extension", "copyName", "copiedFile", "storedPath", "sourceType", "isNetworkUrl", "isFileSource"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "I$0", "I$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "I$0", "I$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "I$0", "I$1"}, v = 1)
    static final class C06081 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $customTitle;
        final /* synthetic */ ExternalSourceDestination $destination;
        final /* synthetic */ ExternalOpenKind $kind;
        final /* synthetic */ MainActivity $this_importExternalSource;
        final /* synthetic */ Uri $uri;
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1$WhenMappings */
        /* JADX INFO: compiled from: MainActivityDeepLink.kt */
        @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
        public static final /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;
            public static final /* synthetic */ int[] $EnumSwitchMapping$1;

            static {
                int[] iArr = new int[ExternalOpenKind.values().length];
                try {
                    iArr[ExternalOpenKind.JSON.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                $EnumSwitchMapping$0 = iArr;
                int[] iArr2 = new int[ExternalSourceDestination.values().length];
                try {
                    iArr2[ExternalSourceDestination.LIVE_TV.ordinal()] = 1;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr2[ExternalSourceDestination.RADIO.ordinal()] = 2;
                } catch (NoSuchFieldError unused3) {
                }
                try {
                    iArr2[ExternalSourceDestination.MOVIES.ordinal()] = 3;
                } catch (NoSuchFieldError unused4) {
                }
                $EnumSwitchMapping$1 = iArr2;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06081(String str, MainActivity mainActivity, Uri uri, ExternalOpenKind externalOpenKind, ExternalSourceDestination externalSourceDestination, Continuation<? super C06081> continuation) {
            super(2, continuation);
            this.$customTitle = str;
            this.$this_importExternalSource = mainActivity;
            this.$uri = uri;
            this.$kind = externalOpenKind;
            this.$destination = externalSourceDestination;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06081(this.$customTitle, this.$this_importExternalSource, this.$uri, this.$kind, this.$destination, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06081) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:41:0x013f, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityDeepLinkKt.C06081.C01451(r28.$this_importExternalSource, null), r28) == r1) goto L74;
         */
        /* JADX WARN: Code restructure failed: missing block: B:68:0x0248, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityDeepLinkKt.C06081.AnonymousClass3(r28.$this_importExternalSource, r28.$destination, r11, null), r28) == r1) goto L74;
         */
        /* JADX WARN: Code restructure failed: missing block: B:73:0x02a1, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityDeepLinkKt.C06081.AnonymousClass2(r28.$destination, r28.$kind, r15, r17, r11, r28.$this_importExternalSource, null), r28) == r1) goto L74;
         */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r29) {
            /*
                Method dump skipped, instruction units count: 679
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityDeepLinkKt.C06081.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: MainActivityDeepLink.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1$1", f = "MainActivityDeepLink.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01451 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ MainActivity $this_importExternalSource;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01451(MainActivity mainActivity, Continuation<? super C01451> continuation) {
                super(2, continuation);
                this.$this_importExternalSource = mainActivity;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01451(this.$this_importExternalSource, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01451) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Toast.makeText(this.$this_importExternalSource, R.string.toast_external_source_import_failed, 0).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityDeepLink.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1$2", f = "MainActivityDeepLink.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ ExternalSourceDestination $destination;
            final /* synthetic */ boolean $isFileSource;
            final /* synthetic */ ExternalOpenKind $kind;
            final /* synthetic */ String $sourceName;
            final /* synthetic */ String $storedPath;
            final /* synthetic */ MainActivity $this_importExternalSource;
            int label;

            /* JADX INFO: renamed from: com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1$2$WhenMappings */
            /* JADX INFO: compiled from: MainActivityDeepLink.kt */
            @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
            public static final /* synthetic */ class WhenMappings {
                public static final /* synthetic */ int[] $EnumSwitchMapping$0;

                static {
                    int[] iArr = new int[ExternalOpenKind.values().length];
                    try {
                        iArr[ExternalOpenKind.JSON.ordinal()] = 1;
                    } catch (NoSuchFieldError unused) {
                    }
                    $EnumSwitchMapping$0 = iArr;
                }
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(ExternalSourceDestination externalSourceDestination, ExternalOpenKind externalOpenKind, String str, String str2, boolean z, MainActivity mainActivity, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$destination = externalSourceDestination;
                this.$kind = externalOpenKind;
                this.$sourceName = str;
                this.$storedPath = str2;
                this.$isFileSource = z;
                this.$this_importExternalSource = mainActivity;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$destination, this.$kind, this.$sourceName, this.$storedPath, this.$isFileSource, this.$this_importExternalSource, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Provider.M3u8 m3u8;
                boolean zEquals;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                String providerSource = this.$destination.getProviderSource();
                if (providerSource == null) {
                    return Unit.INSTANCE;
                }
                if (WhenMappings.$EnumSwitchMapping$0[this.$kind.ordinal()] == 1) {
                    String str = this.$sourceName;
                    String str2 = this.$storedPath;
                    Intrinsics.checkNotNull(str2);
                    m3u8 = new Provider.Service(new ServiceProvider(str, str2, null, null, null, null, null, null, 252, null), providerSource);
                } else {
                    String str3 = this.$sourceName;
                    String str4 = this.$storedPath;
                    Intrinsics.checkNotNull(str4);
                    m3u8 = new Provider.M3u8(new M3u8Provider(str3, str4, this.$isFileSource, null, null, null, null, null, null, TypedValues.PositionType.TYPE_PERCENT_HEIGHT, null), providerSource);
                }
                List<Provider> providers = this.$this_importExternalSource.getProviders();
                String str5 = this.$storedPath;
                Iterator<Provider> it = providers.iterator();
                int i = 0;
                while (true) {
                    if (!it.hasNext()) {
                        i = -1;
                        break;
                    }
                    Provider next = it.next();
                    if (next instanceof Provider.Service) {
                        zEquals = StringsKt.equals(((Provider.Service) next).getServiceProvider().getUrl(), str5, true);
                    } else if (next instanceof Provider.M3u8) {
                        zEquals = StringsKt.equals(((Provider.M3u8) next).getM3u8Provider().getSource(), str5, true);
                    } else {
                        zEquals = next instanceof Provider.MediaHub ? StringsKt.equals(((Provider.MediaHub) next).getMediaHubProvider().getServerUrl(), str5, true) : false;
                    }
                    if (zEquals) {
                        break;
                    }
                    i++;
                }
                if (i != -1) {
                    this.$this_importExternalSource.getProviders().set(i, m3u8);
                } else {
                    Boxing.boxBoolean(this.$this_importExternalSource.getProviders().add(m3u8));
                }
                MainActivityProviderRepoKt.saveProviders(this.$this_importExternalSource);
                MainActivityDeepLinkKt.showImportedSourceSection(this.$this_importExternalSource, this.$destination);
                MainActivityDeepLinkKt.showExternalImportToast(this.$this_importExternalSource, this.$sourceName, this.$destination);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityDeepLink.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1$3", f = "MainActivityDeepLink.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ ExternalSourceDestination $destination;
            final /* synthetic */ String $sourceName;
            final /* synthetic */ MainActivity $this_importExternalSource;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(MainActivity mainActivity, ExternalSourceDestination externalSourceDestination, String str, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.$this_importExternalSource = mainActivity;
                this.$destination = externalSourceDestination;
                this.$sourceName = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.$this_importExternalSource, this.$destination, this.$sourceName, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    MainActivityDeepLinkKt.showImportedSourceSection(this.$this_importExternalSource, this.$destination);
                    MainActivityDeepLinkKt.showExternalImportToast(this.$this_importExternalSource, this.$sourceName, this.$destination);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    private static final void importExternalSource(MainActivity mainActivity, Uri uri, ExternalOpenKind externalOpenKind, ExternalSourceDestination externalSourceDestination, String str) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new C06081(str, mainActivity, uri, externalOpenKind, externalSourceDestination, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showExternalImportToast(MainActivity mainActivity, String str, ExternalSourceDestination externalSourceDestination) {
        Toast.makeText(mainActivity, mainActivity.getString(R.string.toast_external_source_added_to_format, new Object[]{str, mainActivity.getString(externalSourceDestination.getLabelRes())}), 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showImportedSourceSection(MainActivity mainActivity, ExternalSourceDestination externalSourceDestination) {
        LiveTvFragment liveTvFragment;
        mainActivity.getSupportFragmentManager().popBackStack((String) null, 1);
        int i = WhenMappings.$EnumSwitchMapping$1[externalSourceDestination.ordinal()];
        if (i == 1) {
            liveTvFragment = new LiveTvFragment();
        } else if (i == 2) {
            liveTvFragment = new RadioFragment();
        } else {
            if (i != 3) {
                throw new NoWhenBranchMatchedException();
            }
            liveTvFragment = new MoviesSeriesFragment();
        }
        mainActivity.getSupportFragmentManager().beginTransaction().replace(R.id.main_content, liveTvFragment).commit();
        CustomBottomNavBar.FakeMenuItem fakeMenuItemFindItem = mainActivity.getBottomNavigation$app_release().getMenu().findItem(externalSourceDestination.getNavItemId());
        if (fakeMenuItemFindItem != null) {
            fakeMenuItemFindItem.setChecked(true);
        }
    }

    public static final Uri unwrapAndSanitizeUri(Uri rawUri) {
        String str;
        Intrinsics.checkNotNullParameter(rawUri, "rawUri");
        if (!Intrinsics.areEqual(rawUri.getScheme(), ProxyConfig.MATCH_HTTP) && !Intrinsics.areEqual(rawUri.getScheme(), ProxyConfig.MATCH_HTTPS)) {
            return rawUri;
        }
        int i = 0;
        while (i < 5) {
            i++;
            Iterator it = CollectionsKt.listOf((Object[]) new String[]{TypedValues.TransitionType.S_TO, ImagesContract.URL, "link", "redirect", TypedValues.AttributesType.S_TARGET, "dest", "out", "u", "href"}).iterator();
            while (true) {
                str = null;
                if (!it.hasNext()) {
                    break;
                }
                String queryParameter = rawUri.getQueryParameter((String) it.next());
                if (queryParameter != null) {
                    if (!StringsKt.startsWith$default(queryParameter, "http://", false, 2, (Object) null) && !StringsKt.startsWith$default(queryParameter, "https://", false, 2, (Object) null)) {
                        if (queryParameter.length() > 8) {
                            try {
                                byte[] bArrDecode = Base64.decode(queryParameter, 8);
                                Intrinsics.checkNotNull(bArrDecode);
                                Charset UTF_8 = StandardCharsets.UTF_8;
                                Intrinsics.checkNotNullExpressionValue(UTF_8, "UTF_8");
                                queryParameter = StringsKt.trim((CharSequence) new String(bArrDecode, UTF_8)).toString();
                                if (StringsKt.startsWith$default(queryParameter, "http://", false, 2, (Object) null) || StringsKt.startsWith$default(queryParameter, "https://", false, 2, (Object) null)) {
                                }
                            } catch (Exception unused) {
                                continue;
                            }
                        } else {
                            continue;
                        }
                    }
                    str = queryParameter;
                    break;
                }
            }
            if (str == null) {
                break;
            }
            rawUri = Uri.parse(str);
            Intrinsics.checkNotNullExpressionValue(rawUri, "parse(...)");
        }
        return rawUri;
    }

    private static final ExternalOpenKind resolveExternalOpenKind(MainActivity mainActivity, Uri uri, String str) {
        String strSubstringAfterLast;
        String lowerCase;
        Uri uriUnwrapAndSanitizeUri = unwrapAndSanitizeUri(uri);
        String type = str == null ? mainActivity.getContentResolver().getType(uriUnwrapAndSanitizeUri) : str;
        if (type == null) {
            type = "";
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase2 = type.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        String externalDisplayName = getExternalDisplayName(mainActivity, uriUnwrapAndSanitizeUri);
        if (externalDisplayName == null) {
            externalDisplayName = "";
        }
        String lastPathSegment = uriUnwrapAndSanitizeUri.getLastPathSegment();
        if (lastPathSegment == null) {
            lastPathSegment = "";
        }
        Iterator it = CollectionsKt.listOf((Object[]) new String[]{externalDisplayName, lastPathSegment}).iterator();
        do {
            if (!it.hasNext()) {
                strSubstringAfterLast = null;
                break;
            }
            strSubstringAfterLast = StringsKt.substringAfterLast((String) it.next(), '.', "");
            if (StringsKt.isBlank(strSubstringAfterLast)) {
                strSubstringAfterLast = null;
            }
        } while (strSubstringAfterLast == null);
        if (strSubstringAfterLast != null) {
            Locale ROOT2 = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
            lowerCase = strSubstringAfterLast.toLowerCase(ROOT2);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        String str2 = lowerCase != null ? lowerCase : "";
        if (Intrinsics.areEqual(str2, "gunesbackup")) {
            return ExternalOpenKind.BACKUP;
        }
        if (Intrinsics.areEqual(str2, "zip") && (StringsKt.contains((CharSequence) externalDisplayName, (CharSequence) "gunes", true) || StringsKt.contains((CharSequence) lastPathSegment, (CharSequence) "gunes", true))) {
            return ExternalOpenKind.BACKUP;
        }
        if (SetsKt.setOf((Object[]) new String[]{"m3u", "m3u8"}).contains(str2)) {
            return ExternalOpenKind.M3U;
        }
        if (Intrinsics.areEqual(str2, "json")) {
            return ExternalOpenKind.JSON;
        }
        if (SetsKt.setOf((Object[]) new String[]{"application/vnd.apple.mpegurl", "application/x-mpegurl", "application/mpegurl", "audio/mpegurl", "audio/x-mpegurl", "audio/m3u", "audio/x-m3u"}).contains(lowerCase2)) {
            return ExternalOpenKind.M3U;
        }
        if (SetsKt.setOf((Object[]) new String[]{"application/json", "text/json"}).contains(lowerCase2)) {
            return ExternalOpenKind.JSON;
        }
        if (StringsKt.startsWith$default(lowerCase2, "video/", false, 2, (Object) null)) {
            return ExternalOpenKind.VIDEO;
        }
        if (SetsKt.setOf((Object[]) new String[]{"mp4", "mkv", "avi", "mov", "webm", "m4v", "3gp", HlsSegmentFormat.TS, "mpg", "mpeg"}).contains(str2)) {
            return ExternalOpenKind.VIDEO;
        }
        if (Intrinsics.areEqual(uriUnwrapAndSanitizeUri.getScheme(), ProxyConfig.MATCH_HTTP) || Intrinsics.areEqual(uriUnwrapAndSanitizeUri.getScheme(), ProxyConfig.MATCH_HTTPS)) {
            return ExternalOpenKind.M3U;
        }
        return ExternalOpenKind.UNSUPPORTED;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String getExternalDisplayName(MainActivity mainActivity, Uri uri) {
        Object objM11376constructorimpl;
        String string;
        try {
            Result.Companion companion = Result.INSTANCE;
            Cursor cursorQuery = mainActivity.getContentResolver().query(uri, new String[]{"_display_name"}, null, null, null);
            if (cursorQuery != null) {
                Cursor cursor = cursorQuery;
                try {
                    Cursor cursor2 = cursor;
                    int columnIndex = cursor2.getColumnIndex("_display_name");
                    string = (columnIndex < 0 || !cursor2.moveToFirst()) ? null : cursor2.getString(columnIndex);
                    CloseableKt.closeFinally(cursor, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(cursor, th);
                        throw th2;
                    }
                }
            } else {
                string = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(string);
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String toSourceTitle(String str) {
        return StringsKt.trim((CharSequence) StringsKt.substringBeforeLast(str, '.', str)).toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String toSafeFileStem(String str) {
        String strTake = StringsKt.take(StringsKt.trim(new Regex("[^A-Za-z0-9._-]+").replace(str, "_"), '_'), 48);
        if (StringsKt.isBlank(strTake)) {
            strTake = "external_source";
        }
        return strTake;
    }

    private static final void handleVodDeepLink(MainActivity mainActivity, Uri uri) {
        Integer intOrNull;
        Long longOrNull;
        String queryParameter = uri.getQueryParameter("sourceId");
        if (queryParameter == null || (intOrNull = StringsKt.toIntOrNull(queryParameter)) == null) {
            return;
        }
        int iIntValue = intOrNull.intValue();
        String queryParameter2 = uri.getQueryParameter("streamId");
        if (queryParameter2 == null) {
            return;
        }
        String queryParameter3 = uri.getQueryParameter("startMs");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new AnonymousClass1(queryParameter2, mainActivity, iIntValue, (queryParameter3 == null || (longOrNull = StringsKt.toLongOrNull(queryParameter3)) == null) ? 0L : longOrNull.longValue(), null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDeepLinkKt$handleVodDeepLink$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityDeepLink.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDeepLinkKt$handleVodDeepLink$1", f = "MainActivityDeepLink.kt", i = {0, 1, 1}, l = {365, 367}, m = "invokeSuspend", n = {"mainStreamId", "mainStreamId", "vodItem"}, s = {"L$0", "L$0", "L$1"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $sourceId;
        final /* synthetic */ long $startMs;
        final /* synthetic */ String $streamId;
        final /* synthetic */ MainActivity $this_handleVodDeepLink;
        Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, MainActivity mainActivity, int i, long j, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$streamId = str;
            this.$this_handleVodDeepLink = mainActivity;
            this.$sourceId = i;
            this.$startMs = j;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$streamId, this.$this_handleVodDeepLink, this.$sourceId, this.$startMs, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x007f, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityDeepLinkKt.AnonymousClass1.C01441(r4, r11.$this_handleVodDeepLink, r11.$sourceId, r11.$streamId, r11.$startMs, null), r11) == r0) goto L15;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r12) {
            /*
                r11 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r11.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L2a
                if (r1 == r3) goto L22
                if (r1 != r2) goto L1a
                java.lang.Object r0 = r11.L$1
                com.gunes.tv.VodItem r0 = (com.gunes.tv.VodItem) r0
                java.lang.Object r0 = r11.L$0
                java.lang.String r0 = (java.lang.String) r0
                kotlin.ResultKt.throwOnFailure(r12)
                goto L82
            L1a:
                java.lang.IllegalStateException r12 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r12.<init>(r0)
                throw r12
            L22:
                java.lang.Object r1 = r11.L$0
                java.lang.String r1 = (java.lang.String) r1
                kotlin.ResultKt.throwOnFailure(r12)
                goto L51
            L2a:
                kotlin.ResultKt.throwOnFailure(r12)
                java.lang.String r12 = r11.$streamId
                java.lang.String r1 = com.gunes.tv.VodStreamIdsKt.extractScopedVodItemStreamId(r12)
                com.gunes.tv.MainActivity r12 = r11.$this_handleVodDeepLink
                com.gunes.tv.VodDatabase r12 = r12.getVodDatabase$app_release()
                com.gunes.tv.VodDao r12 = r12.vodDao()
                int r4 = r11.$sourceId
                r5 = r11
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                java.lang.Object r6 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r1)
                r11.L$0 = r6
                r11.label = r3
                java.lang.Object r12 = com.gunes.tv.VodPlaybackResolverKt.resolveVodItemForSourceStream(r12, r4, r1, r5)
                if (r12 != r0) goto L51
                goto L81
            L51:
                r4 = r12
                com.gunes.tv.VodItem r4 = (com.gunes.tv.VodItem) r4
                kotlinx.coroutines.MainCoroutineDispatcher r12 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r12 = (kotlin.coroutines.CoroutineContext) r12
                com.gunes.tv.MainActivityDeepLinkKt$handleVodDeepLink$1$1 r3 = new com.gunes.tv.MainActivityDeepLinkKt$handleVodDeepLink$1$1
                com.gunes.tv.MainActivity r5 = r11.$this_handleVodDeepLink
                int r6 = r11.$sourceId
                java.lang.String r7 = r11.$streamId
                long r8 = r11.$startMs
                r10 = 0
                r3.<init>(r4, r5, r6, r7, r8, r10)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r5 = r11
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                java.lang.Object r1 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r1)
                r11.L$0 = r1
                java.lang.Object r1 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r4)
                r11.L$1 = r1
                r11.label = r2
                java.lang.Object r12 = kotlinx.coroutines.BuildersKt.withContext(r12, r3, r5)
                if (r12 != r0) goto L82
            L81:
                return r0
            L82:
                kotlin.Unit r12 = kotlin.Unit.INSTANCE
                return r12
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityDeepLinkKt.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityDeepLinkKt$handleVodDeepLink$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: MainActivityDeepLink.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityDeepLinkKt$handleVodDeepLink$1$1", f = "MainActivityDeepLink.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01441 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ int $sourceId;
            final /* synthetic */ long $startMs;
            final /* synthetic */ String $streamId;
            final /* synthetic */ MainActivity $this_handleVodDeepLink;
            final /* synthetic */ VodItem $vodItem;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01441(VodItem vodItem, MainActivity mainActivity, int i, String str, long j, Continuation<? super C01441> continuation) {
                super(2, continuation);
                this.$vodItem = vodItem;
                this.$this_handleVodDeepLink = mainActivity;
                this.$sourceId = i;
                this.$streamId = str;
                this.$startMs = j;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01441(this.$vodItem, this.$this_handleVodDeepLink, this.$sourceId, this.$streamId, this.$startMs, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01441) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.$vodItem == null) {
                    MainActivity mainActivity = this.$this_handleVodDeepLink;
                    Toast.makeText(mainActivity, mainActivity.getString(R.string.toast_content_not_found_source_must_be_loaded), 1).show();
                    return Unit.INSTANCE;
                }
                this.$this_handleVodDeepLink.getSupportFragmentManager().beginTransaction().replace(R.id.main_content, PlayerFragment.Companion.newInstanceForVod$default(PlayerFragment.INSTANCE, this.$sourceId, this.$streamId, this.$startMs, null, null, null, null, null, false, null, null, 2040, null)).addToBackStack(null).commit();
                return Unit.INSTANCE;
            }
        }
    }

    private static final void handleChannelDeepLink(MainActivity mainActivity, Uri uri) {
        String queryParameter = uri.getQueryParameter("channelId");
        if (queryParameter == null) {
            return;
        }
        String queryParameter2 = uri.getQueryParameter("name");
        if (queryParameter2 == null) {
            queryParameter2 = "";
        }
        String str = queryParameter2;
        String queryParameter3 = uri.getQueryParameter(ImagesContract.URL);
        if (queryParameter3 == null) {
            return;
        }
        String queryParameter4 = uri.getQueryParameter(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
        PlayerViewModel.load$default(mainActivity.getPlayerViewModel$app_release(), new ChannelGenerator(CollectionsKt.arrayListOf(new Channel(queryParameter, str, queryParameter3, "", 0, (queryParameter4 == null || queryParameter4.length() <= 0) ? null : queryParameter4, "", null, null, null, null, null, null, null, null, null, null, null, false, null, null, null, null, 8388480, null)), 0), null, false, null, 8, null);
        mainActivity.getSupportFragmentManager().beginTransaction().replace(R.id.main_content, PlayerFragment.Companion.newInstance$default(PlayerFragment.INSTANCE, null, 1, null)).addToBackStack(null).commit();
    }

    private static final void handleWatchlistDeepLink(MainActivity mainActivity, Uri uri) {
        Integer intOrNull;
        String queryParameter = uri.getQueryParameter("sourceId");
        if (queryParameter == null || (intOrNull = StringsKt.toIntOrNull(queryParameter)) == null) {
            return;
        }
        int iIntValue = intOrNull.intValue();
        String queryParameter2 = uri.getQueryParameter("streamId");
        if (queryParameter2 == null) {
            return;
        }
        mainActivity.getSupportFragmentManager().beginTransaction().replace(R.id.main_content, VodDetailFragment.INSTANCE.newInstance(iIntValue, queryParameter2)).addToBackStack(null).commit();
    }
}
