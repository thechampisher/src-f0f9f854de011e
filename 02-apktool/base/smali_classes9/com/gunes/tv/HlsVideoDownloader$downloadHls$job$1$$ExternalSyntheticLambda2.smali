.class public final synthetic Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function3;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function3;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda2;->f$0:Lkotlin/jvm/functions/Function3;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1$$ExternalSyntheticLambda2;->f$0:Lkotlin/jvm/functions/Function3;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {v0, p1, p2, p3}, Lcom/gunes/tv/HlsVideoDownloader$downloadHls$job$1;->$r8$lambda$AF4ImUvWm2jxPqfX89xw7fsYh3s(Lkotlin/jvm/functions/Function3;III)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
