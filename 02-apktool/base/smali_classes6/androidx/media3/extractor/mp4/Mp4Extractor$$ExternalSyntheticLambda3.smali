.class public final synthetic Landroidx/media3/extractor/mp4/Mp4Extractor$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/common/base/Function;


# instance fields
.field public final synthetic f$0:Landroidx/media3/extractor/mp4/Mp4Extractor;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/extractor/mp4/Mp4Extractor;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$$ExternalSyntheticLambda3;->f$0:Landroidx/media3/extractor/mp4/Mp4Extractor;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/media3/extractor/mp4/Mp4Extractor$$ExternalSyntheticLambda3;->f$0:Landroidx/media3/extractor/mp4/Mp4Extractor;

    check-cast p1, Landroidx/media3/extractor/mp4/Track;

    invoke-virtual {v0, p1}, Landroidx/media3/extractor/mp4/Mp4Extractor;->lambda$processMoovAtom$2$androidx-media3-extractor-mp4-Mp4Extractor(Landroidx/media3/extractor/mp4/Track;)Landroidx/media3/extractor/mp4/Track;

    move-result-object p1

    return-object p1
.end method
