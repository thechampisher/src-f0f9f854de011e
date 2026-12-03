.class public final synthetic Landroidx/media3/extractor/text/SubtitleExtractor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/common/util/Consumer;


# instance fields
.field public final synthetic f$0:Landroidx/media3/extractor/text/SubtitleExtractor;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/extractor/text/SubtitleExtractor;Ljava/util/concurrent/atomic/AtomicLong;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/extractor/text/SubtitleExtractor$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/extractor/text/SubtitleExtractor;

    iput-object p2, p0, Landroidx/media3/extractor/text/SubtitleExtractor$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/media3/extractor/text/SubtitleExtractor$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/extractor/text/SubtitleExtractor;

    iget-object v1, p0, Landroidx/media3/extractor/text/SubtitleExtractor$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/atomic/AtomicLong;

    check-cast p1, Landroidx/media3/extractor/text/CuesWithTiming;

    invoke-virtual {v0, v1, p1}, Landroidx/media3/extractor/text/SubtitleExtractor;->lambda$parseAndWriteToOutput$0$androidx-media3-extractor-text-SubtitleExtractor(Ljava/util/concurrent/atomic/AtomicLong;Landroidx/media3/extractor/text/CuesWithTiming;)V

    return-void
.end method
