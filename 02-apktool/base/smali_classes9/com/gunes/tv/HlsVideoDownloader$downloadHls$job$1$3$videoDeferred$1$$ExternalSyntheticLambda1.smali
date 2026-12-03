.class public final synthetic Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function0;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda1;->f$2:Lkotlin/jvm/functions/Function0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1$$ExternalSyntheticLambda1;->f$2:Lkotlin/jvm/functions/Function0;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, v1, v2, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$3$videoDeferred$1;->$r8$lambda$iZEim04RH4AiLIEQ0C1WAvh9Xlg(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Lkotlin/jvm/functions/Function0;II)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
