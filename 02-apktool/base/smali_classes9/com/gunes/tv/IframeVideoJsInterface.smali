.class public final Lcom/gunes/tv/IframeVideoJsInterface;
.super Ljava/lang/Object;
.source "IframeVideoExtractorJs.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/gunes/tv/IframeVideoJsInterface;",
        "",
        "extractor",
        "Lcom/gunes/tv/IframeVideoExtractor;",
        "<init>",
        "(Lcom/gunes/tv/IframeVideoExtractor;)V",
        "onVideoUrlsFound",
        "",
        "jsonResults",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final extractor:Lcom/gunes/tv/IframeVideoExtractor;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/IframeVideoExtractor;)V
    .locals 1

    const-string v0, "extractor"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/gunes/tv/IframeVideoJsInterface;->extractor:Lcom/gunes/tv/IframeVideoExtractor;

    return-void
.end method


# virtual methods
.method public final onVideoUrlsFound(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "jsonResults"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoJsInterface;->extractor:Lcom/gunes/tv/IframeVideoExtractor;

    invoke-static {v0, p1}, Lcom/gunes/tv/IframeVideoExtractorJsKt;->onVideoUrlsFound(Lcom/gunes/tv/IframeVideoExtractor;Ljava/lang/String;)V

    return-void
.end method
