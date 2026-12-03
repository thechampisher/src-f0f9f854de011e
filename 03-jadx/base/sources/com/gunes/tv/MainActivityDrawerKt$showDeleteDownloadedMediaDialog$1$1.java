package com.gunes.tv;

import android.widget.Toast;
import java.io.File;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: MainActivityDrawer.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.MainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1", f = "MainActivityDrawer.kt", i = {0}, l = {556}, m = "invokeSuspend", n = {"$this$launch"}, s = {"L$0"}, v = 1)
final class MainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ VideoDownloadManager.DownloadedMediaItem $item;
    final /* synthetic */ MainActivity $this_showDeleteDownloadedMediaDialog;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1(MainActivity mainActivity, VideoDownloadManager.DownloadedMediaItem downloadedMediaItem, Continuation<? super MainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1> continuation) {
        super(2, continuation);
        this.$this_showDeleteDownloadedMediaDialog = mainActivity;
        this.$item = downloadedMediaItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        MainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1 mainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1 = new MainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1(this.$this_showDeleteDownloadedMediaDialog, this.$item, continuation);
        mainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1.L$0 = obj;
        return mainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((MainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objM11376constructorimpl;
        CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            VideoDownloadManager.INSTANCE.deleteDownloadedFiles(this.$this_showDeleteDownloadedMediaDialog, this.$item.getTitle());
            String filePath = this.$item.getFilePath();
            if (filePath != null) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    File file = new File(filePath);
                    if (file.exists()) {
                        file.delete();
                    }
                    objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                Result.m11375boximpl(objM11376constructorimpl);
            }
            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
            this.label = 1;
            if (BuildersKt.withContext(Dispatchers.getMain(), new AnonymousClass2(this.$this_showDeleteDownloadedMediaDialog, this.$item, null), this) == coroutine_suspended) {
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

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityDrawer.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDrawerKt$showDeleteDownloadedMediaDialog$1$1$2", f = "MainActivityDrawer.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ VideoDownloadManager.DownloadedMediaItem $item;
        final /* synthetic */ MainActivity $this_showDeleteDownloadedMediaDialog;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(MainActivity mainActivity, VideoDownloadManager.DownloadedMediaItem downloadedMediaItem, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$this_showDeleteDownloadedMediaDialog = mainActivity;
            this.$item = downloadedMediaItem;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$this_showDeleteDownloadedMediaDialog, this.$item, continuation);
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
            MainActivity mainActivity = this.$this_showDeleteDownloadedMediaDialog;
            Toast.makeText(mainActivity, mainActivity.getString(R.string.toast_download_deleted, new Object[]{this.$item.getTitle()}), 0).show();
            MainActivityDrawerKt.loadDrawerDownloads$default(this.$this_showDeleteDownloadedMediaDialog, null, null, 3, null);
            return Unit.INSTANCE;
        }
    }
}
