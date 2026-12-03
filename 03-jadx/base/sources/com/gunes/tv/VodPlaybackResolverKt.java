package com.gunes.tv;

import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;

/* JADX INFO: compiled from: VodPlaybackResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000.\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u001c\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0080@¢\u0006\u0002\u0010\u0005\u001a$\u0010\u0006\u001a\u0004\u0018\u00010\u0001*\u00020\u00022\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u0004H\u0080@¢\u0006\u0002\u0010\n\u001a$\u0010\u000b\u001a\u0004\u0018\u00010\f*\u00020\u00022\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u0004H\u0080@¢\u0006\u0002\u0010\n\u001a\"\u0010\r\u001a\u00020\u000e*\u00020\u00022\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u0004H\u0080@¢\u0006\u0002\u0010\n\u001a\u001c\u0010\u000f\u001a\u0004\u0018\u00010\u0010*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0080@¢\u0006\u0002\u0010\u0005¨\u0006\u0011"}, d2 = {"resolveVodItemForPlaybackStream", "Lcom/gunes/tv/VodItem;", "Lcom/gunes/tv/VodDao;", "playbackStreamId", "", "(Lcom/gunes/tv/VodDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveVodItemForSourceStream", "sourceId", "", "streamId", "(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveWatchlistItemForStream", "Lcom/gunes/tv/WatchlistItem;", "isInWatchlistForStream", "", "resolvePlaybackStateForStream", "Lcom/gunes/tv/PlaybackState;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class VodPlaybackResolverKt {

    /* JADX INFO: renamed from: com.gunes.tv.VodPlaybackResolverKt$isInWatchlistForStream$1, reason: invalid class name */
    /* JADX INFO: compiled from: VodPlaybackResolver.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodPlaybackResolverKt", f = "VodPlaybackResolver.kt", i = {0, 0, 0}, l = {58}, m = "isInWatchlistForStream", n = {"$this$isInWatchlistForStream", "streamId", "sourceId"}, s = {"L$0", "L$1", "I$0"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodPlaybackResolverKt.isInWatchlistForStream(null, 0, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodPlaybackResolverKt$resolvePlaybackStateForStream$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodPlaybackResolver.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodPlaybackResolverKt", f = "VodPlaybackResolver.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2}, l = {66, 71, 72}, m = "resolvePlaybackStateForStream", n = {"$this$resolvePlaybackStateForStream", "playbackStreamId", "candidates", "candidate", "$this$resolvePlaybackStateForStream", "playbackStreamId", "candidates", "candidate", "$this$resolvePlaybackStateForStream", "playbackStreamId", "candidates", "candidate"}, s = {"L$0", "L$1", "L$2", "L$4", "L$0", "L$1", "L$2", "L$4", "L$0", "L$1", "L$2", "L$4"}, v = 1)
    static final class C07291 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C07291(Continuation<? super C07291> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodPlaybackResolverKt.resolvePlaybackStateForStream(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodPlaybackResolver.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodPlaybackResolverKt", f = "VodPlaybackResolver.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2}, l = {9, 14, 15}, m = "resolveVodItemForPlaybackStream", n = {"$this$resolveVodItemForPlaybackStream", "playbackStreamId", "candidates", "candidate", "$this$resolveVodItemForPlaybackStream", "playbackStreamId", "candidates", "candidate", "$this$resolveVodItemForPlaybackStream", "playbackStreamId", "candidates", "candidate"}, s = {"L$0", "L$1", "L$2", "L$4", "L$0", "L$1", "L$2", "L$4", "L$0", "L$1", "L$2", "L$4"}, v = 1)
    static final class C07301 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C07301(Continuation<? super C07301> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodPlaybackResolverKt.resolveVodItemForPlaybackStream(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodPlaybackResolverKt$resolveVodItemForSourceStream$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodPlaybackResolver.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodPlaybackResolverKt", f = "VodPlaybackResolver.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2}, l = {27, 32, 33}, m = "resolveVodItemForSourceStream", n = {"$this$resolveVodItemForSourceStream", "streamId", "candidates", "candidate", "sourceId", "$this$resolveVodItemForSourceStream", "streamId", "candidates", "candidate", "sourceId", "$this$resolveVodItemForSourceStream", "streamId", "candidates", "candidate", "sourceId"}, s = {"L$0", "L$1", "L$2", "L$4", "I$0", "L$0", "L$1", "L$2", "L$4", "I$0", "L$0", "L$1", "L$2", "L$4", "I$0"}, v = 1)
    static final class C07311 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C07311(Continuation<? super C07311> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodPlaybackResolverKt.resolveVodItemForSourceStream(null, 0, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodPlaybackResolverKt$resolveWatchlistItemForStream$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodPlaybackResolver.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodPlaybackResolverKt", f = "VodPlaybackResolver.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2}, l = {45, 50, 51}, m = "resolveWatchlistItemForStream", n = {"$this$resolveWatchlistItemForStream", "streamId", "candidates", "candidate", "sourceId", "$this$resolveWatchlistItemForStream", "streamId", "candidates", "candidate", "sourceId", "$this$resolveWatchlistItemForStream", "streamId", "candidates", "candidate", "sourceId"}, s = {"L$0", "L$1", "L$2", "L$4", "I$0", "L$0", "L$1", "L$2", "L$4", "I$0", "L$0", "L$1", "L$2", "L$4", "I$0"}, v = 1)
    static final class C07321 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C07321(Continuation<? super C07321> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return VodPlaybackResolverKt.resolveWatchlistItemForStream(null, 0, null, this);
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:27:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:30:0x00d8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:31:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:27:0x00cf -> B:28:0x00d4). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:45:0x0179 -> B:46:0x017f). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object resolveVodItemForPlaybackStream(com.gunes.tv.VodDao r11, java.lang.String r12, kotlin.coroutines.Continuation<? super com.gunes.tv.VodItem> r13) {
        /*
            Method dump skipped, instruction units count: 394
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodPlaybackResolverKt.resolveVodItemForPlaybackStream(com.gunes.tv.VodDao, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:27:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:30:0x00de A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:31:0x00df  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:27:0x00d5 -> B:28:0x00da). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:45:0x0184 -> B:46:0x018b). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object resolveVodItemForSourceStream(com.gunes.tv.VodDao r11, int r12, java.lang.String r13, kotlin.coroutines.Continuation<? super com.gunes.tv.VodItem> r14) {
        /*
            Method dump skipped, instruction units count: 406
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodPlaybackResolverKt.resolveVodItemForSourceStream(com.gunes.tv.VodDao, int, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:27:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:30:0x00de A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:31:0x00df  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:27:0x00d5 -> B:28:0x00da). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:45:0x0184 -> B:46:0x018b). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object resolveWatchlistItemForStream(com.gunes.tv.VodDao r11, int r12, java.lang.String r13, kotlin.coroutines.Continuation<? super com.gunes.tv.WatchlistItem> r14) {
        /*
            Method dump skipped, instruction units count: 406
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodPlaybackResolverKt.resolveWatchlistItemForStream(com.gunes.tv.VodDao, int, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public static final Object isInWatchlistForStream(VodDao vodDao, int i, String str, Continuation<? super Boolean> continuation) {
        AnonymousClass1 anonymousClass1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object objResolveWatchlistItemForStream = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = anonymousClass1.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(objResolveWatchlistItemForStream);
            anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(vodDao);
            anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(str);
            anonymousClass1.I$0 = i;
            anonymousClass1.label = 1;
            objResolveWatchlistItemForStream = resolveWatchlistItemForStream(vodDao, i, str, anonymousClass1);
            if (objResolveWatchlistItemForStream == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i3 = anonymousClass1.I$0;
            ResultKt.throwOnFailure(objResolveWatchlistItemForStream);
        }
        return Boxing.boxBoolean(objResolveWatchlistItemForStream != null);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:27:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:30:0x00d4 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:31:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:27:0x00cb -> B:28:0x00d0). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:45:0x0175 -> B:46:0x017b). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object resolvePlaybackStateForStream(com.gunes.tv.VodDao r11, java.lang.String r12, kotlin.coroutines.Continuation<? super com.gunes.tv.PlaybackState> r13) {
        /*
            Method dump skipped, instruction units count: 390
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodPlaybackResolverKt.resolvePlaybackStateForStream(com.gunes.tv.VodDao, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
