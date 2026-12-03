package com.gunes.tv;

import android.content.Context;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1", f = "ChannelStreamHealthManager.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2}, l = {850, 860, 881}, m = "invokeSuspend", n = {"hostGroups", "results", "groupSources", "source", "hostGroups", "results", "groupSources", "source", "record", "hostGroups", "results", "currentPref", "currentPrefHealth"}, s = {"L$0", "L$1", "L$3", "L$5", "L$0", "L$1", "L$3", "L$5", "L$6", "L$0", "L$1", "L$2", "L$3"}, v = 1)
final class ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $appContext;
    final /* synthetic */ Channel $channel;
    final /* synthetic */ String $channelKey;
    final /* synthetic */ boolean $forceRefresh;
    final /* synthetic */ Function1<List<StreamHealthRecord>, Unit> $onComplete;
    final /* synthetic */ Map<String, String> $providerHeaders;
    final /* synthetic */ String $providerId;
    final /* synthetic */ List<ChannelStreamSource> $sources;
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1(List<ChannelStreamSource> list, Channel channel, Map<String, String> map, boolean z, String str, String str2, Context context, Function1<? super List<StreamHealthRecord>, Unit> function1, Continuation<? super ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1> continuation) {
        super(2, continuation);
        this.$sources = list;
        this.$channel = channel;
        this.$providerHeaders = map;
        this.$forceRefresh = z;
        this.$providerId = str;
        this.$channelKey = str2;
        this.$appContext = context;
        this.$onComplete = function1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1(this.$sources, this.$channel, this.$providerHeaders, this.$forceRefresh, this.$providerId, this.$channelKey, this.$appContext, this.$onComplete, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:28:0x0128  */
    /* JADX WARN: Code duplicated, block: B:32:0x0162  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:22:0x00d1 -> B:23:0x00e1). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:32:0x0162 -> B:33:0x0169). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r23) {
        /*
            Method dump skipped, instruction units count: 601
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1$1, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1$1", f = "ChannelStreamHealthManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function1<List<StreamHealthRecord>, Unit> $onComplete;
        final /* synthetic */ List<StreamHealthRecord> $results;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass1(Function1<? super List<StreamHealthRecord>, Unit> function1, List<StreamHealthRecord> list, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$onComplete = function1;
            this.$results = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$onComplete, this.$results, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            this.$onComplete.invoke(this.$results);
            return Unit.INSTANCE;
        }
    }
}
