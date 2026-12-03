.class public final synthetic Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$10:Lcom/gunes/tv/VodDao;

.field public final synthetic f$11:Ljava/lang/String;

.field public final synthetic f$12:Ljava/util/Map;

.field public final synthetic f$13:Lcom/gunes/tv/VodSource;

.field public final synthetic f$14:J

.field public final synthetic f$15:Ljava/lang/String;

.field public final synthetic f$16:Ljava/util/Set;

.field public final synthetic f$17:Lkotlin/jvm/internal/Ref$BooleanRef;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/util/concurrent/Semaphore;

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Ljava/util/Map;

.field public final synthetic f$8:Lokhttp3/OkHttpClient;

.field public final synthetic f$9:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public synthetic constructor <init>(ILjava/util/concurrent/atomic/AtomicInteger;ILjava/lang/String;ILjava/util/concurrent/Semaphore;Ljava/lang/String;Ljava/util/Map;Lokhttp3/OkHttpClient;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodDao;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$0:I

    iput-object p2, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iput p3, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$2:I

    iput-object p4, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    iput p5, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$4:I

    iput-object p6, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$5:Ljava/util/concurrent/Semaphore;

    iput-object p7, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$6:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$7:Ljava/util/Map;

    iput-object p9, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$8:Lokhttp3/OkHttpClient;

    iput-object p10, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$9:Lkotlinx/coroutines/CoroutineScope;

    iput-object p11, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$10:Lcom/gunes/tv/VodDao;

    iput-object p12, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$11:Ljava/lang/String;

    iput-object p13, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$12:Ljava/util/Map;

    iput-object p14, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$13:Lcom/gunes/tv/VodSource;

    move-wide p1, p15

    iput-wide p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$14:J

    move-object/from16 p1, p17

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$15:Ljava/lang/String;

    move-object/from16 p1, p18

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$16:Ljava/util/Set;

    move-object/from16 p1, p19

    iput-object p1, p0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$17:Lkotlin/jvm/internal/Ref$BooleanRef;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 23

    .line 0
    move-object/from16 v0, p0

    iget v1, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$0:I

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iget v3, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$2:I

    iget-object v4, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    iget v5, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$4:I

    iget-object v6, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$5:Ljava/util/concurrent/Semaphore;

    iget-object v7, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$6:Ljava/lang/String;

    iget-object v8, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$7:Ljava/util/Map;

    iget-object v9, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$8:Lokhttp3/OkHttpClient;

    iget-object v10, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$9:Lkotlinx/coroutines/CoroutineScope;

    iget-object v11, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$10:Lcom/gunes/tv/VodDao;

    iget-object v12, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$11:Ljava/lang/String;

    iget-object v13, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$12:Ljava/util/Map;

    iget-object v14, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$13:Lcom/gunes/tv/VodSource;

    move v15, v1

    move-object/from16 v16, v2

    iget-wide v1, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$14:J

    move-wide/from16 v17, v1

    iget-object v1, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$15:Ljava/lang/String;

    iget-object v2, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$16:Ljava/util/Set;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2$$ExternalSyntheticLambda1;->f$17:Lkotlin/jvm/internal/Ref$BooleanRef;

    move-object/from16 v20, v19

    move-object/from16 v19, v1

    move v1, v15

    move-wide/from16 v21, v17

    move-object/from16 v18, v2

    move-object/from16 v2, v16

    move-wide/from16 v15, v21

    move-object/from16 v17, v20

    invoke-static/range {v1 .. v19}, Lcom/gunes/tv/MainActivityMacVodKt$streamParseMacVodItems$2;->$r8$lambda$ZmrrhTzqpgsxjMPDNC3mR-OKkfA(ILjava/util/concurrent/atomic/AtomicInteger;ILjava/lang/String;ILjava/util/concurrent/Semaphore;Ljava/lang/String;Ljava/util/Map;Lokhttp3/OkHttpClient;Lkotlinx/coroutines/CoroutineScope;Lcom/gunes/tv/VodDao;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;JLjava/lang/String;Ljava/util/Set;Lkotlin/jvm/internal/Ref$BooleanRef;)V

    return-void
.end method
