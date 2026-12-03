package com.gunes.tv;

import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.recyclerview.widget.RecyclerView;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: SubtitleManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$2$1", f = "SubtitleManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ SubtitleManager.OnlineSubtitleAdapter $adapter;
    final /* synthetic */ String $currentLangs;
    final /* synthetic */ String $name;
    final /* synthetic */ ProgressBar $progressBar;
    final /* synthetic */ RecyclerView $recyclerView;
    final /* synthetic */ List<SubtitleManager.OnlineSubtitle> $results;
    final /* synthetic */ TextView $txtResultInfo;
    int label;
    final /* synthetic */ SubtitleManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$2$1(ProgressBar progressBar, RecyclerView recyclerView, SubtitleManager.OnlineSubtitleAdapter onlineSubtitleAdapter, List<SubtitleManager.OnlineSubtitle> list, TextView textView, SubtitleManager subtitleManager, String str, String str2, Continuation<? super SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$2$1> continuation) {
        super(2, continuation);
        this.$progressBar = progressBar;
        this.$recyclerView = recyclerView;
        this.$adapter = onlineSubtitleAdapter;
        this.$results = list;
        this.$txtResultInfo = textView;
        this.this$0 = subtitleManager;
        this.$currentLangs = str;
        this.$name = str2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$2$1(this.$progressBar, this.$recyclerView, this.$adapter, this.$results, this.$txtResultInfo, this.this$0, this.$currentLangs, this.$name, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$2$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        this.$progressBar.setVisibility(8);
        this.$recyclerView.setVisibility(0);
        this.$adapter.updateList(this.$results);
        if (this.$results.isEmpty()) {
            this.$txtResultInfo.setText(this.this$0.context.getString(R.string.toast_no_results_for_languages_format, this.$currentLangs));
            Toast.makeText(this.this$0.context, this.$txtResultInfo.getText(), 0).show();
        } else {
            this.$txtResultInfo.setText("\"" + this.$name + "\" için " + this.$results.size() + " altyazı bulundu:");
            final RecyclerView recyclerView = this.$recyclerView;
            Boxing.boxBoolean(recyclerView.post(new Runnable() { // from class: com.gunes.tv.SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$2$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    recyclerView.requestFocus();
                }
            }));
        }
        return Unit.INSTANCE;
    }
}
