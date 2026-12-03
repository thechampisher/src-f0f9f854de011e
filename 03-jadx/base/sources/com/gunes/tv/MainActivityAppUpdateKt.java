package com.gunes.tv;

import android.content.ActivityNotFoundException;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.util.Log;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.exifinterface.media.ExifInterface;
import androidx.lifecycle.LifecycleOwnerKt;
import com.google.common.net.HttpHeaders;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.sequences.SequencesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: MainActivityAppUpdate.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0010\b\n\u0002\b\u0003\u001a\f\u0010\u0003\u001a\u00020\u0004*\u00020\u0005H\u0001\u001a\b\u0010\u0006\u001a\u00020\u0001H\u0002\u001a\u0010\u0010\u0007\u001a\u00020\u00012\u0006\u0010\b\u001a\u00020\u0001H\u0000\u001a\u0018\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00012\u0006\u0010\f\u001a\u00020\u0001H\u0000\u001a\u0012\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u000f0\u000e*\u00020\u0001H\u0002\u001a\f\u0010\u0010\u001a\u00020\u0004*\u00020\u0005H\u0002\u001a\f\u0010\u0011\u001a\u00020\u0004*\u00020\u0005H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0012"}, d2 = {"VERSION_CHECK_TAG", "", "LATEST_VERSION_URL", "checkAppVersion", "", "Lcom/gunes/tv/MainActivity;", "fetchLatestVersionName", "parseRemoteVersion", "rawVersionText", "isNewerAppVersion", "", "latestVersion", "currentVersion", "toVersionParts", "", "", "showUpdateDialog", "openGooglePlayForUpdate", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityAppUpdateKt {
    private static final String LATEST_VERSION_URL = "https://raw.githubusercontent.com/Oktay2617/gunestv/refs/heads/main/surum.txt";
    private static final String VERSION_CHECK_TAG = "VersionCheck";

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityAppUpdateKt$checkAppVersion$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityAppUpdate.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityAppUpdateKt$checkAppVersion$1", f = "MainActivityAppUpdate.kt", i = {}, l = {25}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MainActivity $this_checkAppVersion;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(MainActivity mainActivity, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$this_checkAppVersion = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$this_checkAppVersion, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.label = 1;
                    obj = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityAppUpdateKt$checkAppVersion$1$latestVersion$1(null), this);
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                }
                if (MainActivityAppUpdateKt.isNewerAppVersion((String) obj, BuildConfig.VERSION_NAME) && !this.$this_checkAppVersion.isFinishing() && !this.$this_checkAppVersion.isDestroyed()) {
                    MainActivityAppUpdateKt.showUpdateDialog(this.$this_checkAppVersion);
                }
            } catch (Exception e) {
                Log.e(MainActivityAppUpdateKt.VERSION_CHECK_TAG, "Surum kontrolu yapilamadi.", e);
            }
            return Unit.INSTANCE;
        }
    }

    public static final void checkAppVersion(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), null, null, new AnonymousClass1(mainActivity, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String fetchLatestVersionName() throws IOException {
        Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url(LATEST_VERSION_URL).header("Cache-Control", "no-cache").header(HttpHeaders.PRAGMA, "no-cache").build()).execute();
        try {
            Response response = responseExecute;
            if (!response.getIsSuccessful()) {
                throw new IOException("GitHub surum dosyasi okunamadi: HTTP " + response.code());
            }
            ResponseBody responseBodyBody = response.body();
            String strString = responseBodyBody != null ? responseBodyBody.string() : null;
            if (strString == null) {
                strString = "";
            }
            String remoteVersion = parseRemoteVersion(strString);
            CloseableKt.closeFinally(responseExecute, null);
            return remoteVersion;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(responseExecute, th);
                throw th2;
            }
        }
    }

    public static final String parseRemoteVersion(String rawVersionText) {
        String strRemovePrefix;
        Object next;
        String strRemovePrefix2;
        Intrinsics.checkNotNullParameter(rawVersionText, "rawVersionText");
        Iterator it = SequencesKt.map(StringsKt.lineSequence(rawVersionText), new Function1() { // from class: com.gunes.tv.MainActivityAppUpdateKt$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return MainActivityAppUpdateKt.parseRemoteVersion$lambda$0((String) obj);
            }
        }).iterator();
        do {
            strRemovePrefix = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (((String) next).length() <= 0);
        String str = (String) next;
        if (str != null && (strRemovePrefix2 = StringsKt.removePrefix(str, (CharSequence) "v")) != null) {
            strRemovePrefix = StringsKt.removePrefix(strRemovePrefix2, (CharSequence) ExifInterface.GPS_MEASUREMENT_INTERRUPTED);
        }
        return strRemovePrefix == null ? "" : strRemovePrefix;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String parseRemoteVersion$lambda$0(String it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return StringsKt.trim((CharSequence) it).toString();
    }

    public static final boolean isNewerAppVersion(String latestVersion, String currentVersion) {
        Intrinsics.checkNotNullParameter(latestVersion, "latestVersion");
        Intrinsics.checkNotNullParameter(currentVersion, "currentVersion");
        if (!StringsKt.isBlank(latestVersion) && !StringsKt.isBlank(currentVersion)) {
            List<Integer> versionParts = toVersionParts(latestVersion);
            List<Integer> versionParts2 = toVersionParts(currentVersion);
            if (!versionParts.isEmpty() && !versionParts2.isEmpty()) {
                int iMax = Math.max(versionParts.size(), versionParts2.size());
                int i = 0;
                while (i < iMax) {
                    int iIntValue = ((i < 0 || i >= versionParts.size()) ? 0 : versionParts.get(i)).intValue();
                    int iIntValue2 = ((i < 0 || i >= versionParts2.size()) ? 0 : versionParts2.get(i)).intValue();
                    if (iIntValue > iIntValue2) {
                        return true;
                    }
                    if (iIntValue < iIntValue2) {
                        return false;
                    }
                    i++;
                }
            }
        }
        return false;
    }

    private static final List<Integer> toVersionParts(String str) {
        List<String> listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(StringsKt.removePrefix(StringsKt.trim((CharSequence) str).toString(), (CharSequence) "v"), (CharSequence) ExifInterface.GPS_MEASUREMENT_INTERRUPTED), new char[]{'.', '-', '_', ' '}, false, 0, 6, (Object) null);
        ArrayList arrayList = new ArrayList();
        for (String strSubstring : listSplit$default) {
            int length = strSubstring.length();
            for (int i = 0; i < length; i++) {
                if (!Character.isDigit(strSubstring.charAt(i))) {
                    strSubstring = strSubstring.substring(0, i);
                    Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                    break;
                }
            }
            if (strSubstring.length() <= 0) {
                strSubstring = null;
            }
            Integer intOrNull = strSubstring != null ? StringsKt.toIntOrNull(strSubstring) : null;
            if (intOrNull != null) {
                arrayList.add(intOrNull);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showUpdateDialog(final MainActivity mainActivity) {
        new AlertDialog.Builder(mainActivity).setTitle(R.string.dialog_update_available_title).setMessage(R.string.dialog_update_available_message).setPositiveButton(R.string.dialog_update_now, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.MainActivityAppUpdateKt$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivityAppUpdateKt.openGooglePlayForUpdate(mainActivity);
            }
        }).setNegativeButton(R.string.common_close, (DialogInterface.OnClickListener) null).setCancelable(true).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void openGooglePlayForUpdate(MainActivity mainActivity) {
        try {
            try {
                mainActivity.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("market://details?id=" + mainActivity.getPackageName())));
            } catch (ActivityNotFoundException unused) {
                mainActivity.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://play.google.com/store/apps/details?id=" + mainActivity.getPackageName())));
            }
        } catch (ActivityNotFoundException unused2) {
            Toast.makeText(mainActivity, mainActivity.getString(R.string.settings_market_not_found), 1).show();
        }
    }
}
