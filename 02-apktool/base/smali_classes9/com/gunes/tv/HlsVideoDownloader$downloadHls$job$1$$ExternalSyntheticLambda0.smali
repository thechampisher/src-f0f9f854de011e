.class public final synthetic Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Lkotlin/jvm/internal/Ref$LongRef;

.field public final synthetic f$2:Ljava/util/concurrent/atomic/AtomicLong;

.field public final synthetic f$3:Lkotlin/jvm/internal/Ref$LongRef;

.field public final synthetic f$4:Lkotlin/jvm/internal/Ref$ObjectRef;

.field public final synthetic f$5:Lkotlin/jvm/internal/Ref$LongRef;

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Landroidx/core/app/NotificationCompat$Builder;

.field public final synthetic f$8:Landroidx/core/app/NotificationManagerCompat;

.field public final synthetic f$9:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lkotlin/jvm/internal/Ref$LongRef;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;Landroidx/core/app/NotificationManagerCompat;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$1:Lkotlin/jvm/internal/Ref$LongRef;

    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$2:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$3:Lkotlin/jvm/internal/Ref$LongRef;

    iput-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$4:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$5:Lkotlin/jvm/internal/Ref$LongRef;

    iput-object p7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$6:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$7:Landroidx/core/app/NotificationCompat$Builder;

    iput-object p9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$8:Landroidx/core/app/NotificationManagerCompat;

    iput p10, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$9:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$1:Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$2:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$3:Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$4:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$5:Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$6:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$7:Landroidx/core/app/NotificationCompat$Builder;

    iget-object v8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$8:Landroidx/core/app/NotificationManagerCompat;

    iget v9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda0;->f$9:I

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v10

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v11

    move-object/from16 p1, p3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-static/range {v0 .. v12}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$r8$lambda$pEGgGctGgpvdpvshKq1g66Eb5-o(Ljava/lang/Object;Lkotlin/jvm/internal/Ref$LongRef;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;Ljava/lang/String;Landroidx/core/app/NotificationCompat$Builder;Landroidx/core/app/NotificationManagerCompat;IIII)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
