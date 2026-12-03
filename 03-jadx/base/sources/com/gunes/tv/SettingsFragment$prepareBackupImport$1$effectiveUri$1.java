package com.gunes.tv;

import android.net.Uri;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: SettingsFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "Landroid/net/Uri;", "kotlin.jvm.PlatformType", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.SettingsFragment$prepareBackupImport$1$effectiveUri$1", f = "SettingsFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class SettingsFragment$prepareBackupImport$1$effectiveUri$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Uri>, Object> {
    final /* synthetic */ Uri $uri;
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ SettingsFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    SettingsFragment$prepareBackupImport$1$effectiveUri$1(Uri uri, SettingsFragment settingsFragment, Continuation<? super SettingsFragment$prepareBackupImport$1$effectiveUri$1> continuation) {
        super(2, continuation);
        this.$uri = uri;
        this.this$0 = settingsFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        SettingsFragment$prepareBackupImport$1$effectiveUri$1 settingsFragment$prepareBackupImport$1$effectiveUri$1 = new SettingsFragment$prepareBackupImport$1$effectiveUri$1(this.$uri, this.this$0, continuation);
        settingsFragment$prepareBackupImport$1$effectiveUri$1.L$0 = obj;
        return settingsFragment$prepareBackupImport$1$effectiveUri$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Uri> continuation) {
        return ((SettingsFragment$prepareBackupImport$1$effectiveUri$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objM11376constructorimpl;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        if (Intrinsics.areEqual(this.$uri.getScheme(), FirebaseAnalytics.Param.CONTENT)) {
            SettingsFragment settingsFragment = this.this$0;
            Uri uriFromFile = this.$uri;
            try {
                Result.Companion companion = Result.INSTANCE;
                File file = new File(settingsFragment.requireContext().getCacheDir(), "staged_import.gunesbackup");
                InputStream inputStreamOpenInputStream = settingsFragment.requireContext().getContentResolver().openInputStream(uriFromFile);
                if (inputStreamOpenInputStream != null) {
                    InputStream inputStream = inputStreamOpenInputStream;
                    try {
                        InputStream inputStream2 = inputStream;
                        FileOutputStream fileOutputStream = new FileOutputStream(file);
                        try {
                            long jCopyTo$default = ByteStreamsKt.copyTo$default(inputStream2, fileOutputStream, 0, 2, null);
                            CloseableKt.closeFinally(fileOutputStream, null);
                            Boxing.boxLong(jCopyTo$default);
                            CloseableKt.closeFinally(inputStream, null);
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(fileOutputStream, th);
                                throw th2;
                            }
                        }
                    } catch (Throwable th3) {
                        try {
                            throw th3;
                        } catch (Throwable th4) {
                            CloseableKt.closeFinally(inputStream, th3);
                            throw th4;
                        }
                    }
                }
                if (file.exists() && file.length() > 0) {
                    uriFromFile = Uri.fromFile(file);
                }
                objM11376constructorimpl = Result.m11376constructorimpl(uriFromFile);
            } catch (Throwable th5) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th5));
            }
            Uri uri = this.$uri;
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = uri;
            }
            return (Uri) objM11376constructorimpl;
        }
        return this.$uri;
    }
}
