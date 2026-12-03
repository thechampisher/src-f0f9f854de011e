.class public final Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;
.super Ljava/lang/Object;
.source "RemoteResolverManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/RemoteResolverManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CloseLoadConfig"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0087\u0008\u0018\u00002\u00020\u0001B_\u0012\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0004\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0004\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\t\u0012\u000e\u0008\u0002\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0003\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\u000f\u0010\"\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u000f\u0010#\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\t\u0010$\u001a\u00020\u0004H\u00c6\u0003J\t\u0010%\u001a\u00020\u0004H\u00c6\u0003J\t\u0010&\u001a\u00020\tH\u00c6\u0003J\t\u0010\'\u001a\u00020\tH\u00c6\u0003J\u000f\u0010(\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0003H\u00c6\u0003Ja\u0010)\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\t2\u000e\u0008\u0002\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0003H\u00c6\u0001J\u0013\u0010*\u001a\u00020+2\u0008\u0010,\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010-\u001a\u00020\tH\u00d6\u0001J\t\u0010.\u001a\u00020\u0004H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0017\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0016R\u0017\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0010R\u001b\u0010\u0019\u001a\u00020\u001a8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001d\u0010\u001e\u001a\u0004\u0008\u001b\u0010\u001cR\u001b\u0010\u001f\u001a\u00020\u001a8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008!\u0010\u001e\u001a\u0004\u0008 \u0010\u001c\u00a8\u0006/"
    }
    d2 = {
        "Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;",
        "",
        "embedHostKeywords",
        "",
        "",
        "pageDomains",
        "pageIframeRegex",
        "dcHelloRegex",
        "shiftMod",
        "",
        "shiftOffset",
        "pipelines",
        "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
        "<init>",
        "(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;)V",
        "getEmbedHostKeywords",
        "()Ljava/util/List;",
        "getPageDomains",
        "getPageIframeRegex",
        "()Ljava/lang/String;",
        "getDcHelloRegex",
        "getShiftMod",
        "()I",
        "getShiftOffset",
        "getPipelines",
        "pageIframeRegexObj",
        "Lkotlin/text/Regex;",
        "getPageIframeRegexObj",
        "()Lkotlin/text/Regex;",
        "pageIframeRegexObj$delegate",
        "Lkotlin/Lazy;",
        "dcHelloRegexObj",
        "getDcHelloRegexObj",
        "dcHelloRegexObj$delegate",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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
.field private final dcHelloRegex:Ljava/lang/String;

.field private final dcHelloRegexObj$delegate:Lkotlin/Lazy;

.field private final embedHostKeywords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final pageDomains:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final pageIframeRegex:Ljava/lang/String;

.field private final pageIframeRegexObj$delegate:Lkotlin/Lazy;

.field private final pipelines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
            ">;"
        }
    .end annotation
.end field

.field private final shiftMod:I

.field private final shiftOffset:I


# direct methods
.method public static synthetic $r8$lambda$eHUdihbcEI5hlXyfxcs9iyvOArk(Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lkotlin/text/Regex;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegexObj_delegate$lambda$0(Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lkotlin/text/Regex;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$t0daYJDmmFwqYKWYrEaWvZzqf2c(Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lkotlin/text/Regex;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegexObj_delegate$lambda$0(Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lkotlin/text/Regex;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 10

    const/16 v8, 0x7f

    const/4 v9, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
            ">;)V"
        }
    .end annotation

    const-string v0, "embedHostKeywords"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pageDomains"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pageIframeRegex"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dcHelloRegex"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pipelines"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->embedHostKeywords:Ljava/util/List;

    .line 74
    iput-object p2, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageDomains:Ljava/util/List;

    .line 75
    iput-object p3, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegex:Ljava/lang/String;

    .line 76
    iput-object p4, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegex:Ljava/lang/String;

    .line 77
    iput p5, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftMod:I

    .line 78
    iput p6, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftOffset:I

    .line 79
    iput-object p7, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pipelines:Ljava/util/List;

    .line 81
    new-instance p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegexObj$delegate:Lkotlin/Lazy;

    .line 82
    new-instance p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegexObj$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    .line 73
    const-string p1, "closeload."

    const-string p9, "closeload.filmmakinesi."

    filled-new-array {p1, p9}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    .line 74
    const-string p2, "filmmakinesi."

    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    .line 75
    const-string p3, "(?:data-src|data-embed|data-url|src)\\s*=\\s*[\"\']((?:https?:)?//[^\"\']*(?:closeload|/video/embed/)[^\"\']*)[\"\']"

    :cond_2
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_3

    .line 76
    const-string p4, "(?:dc_hello|getSC|atob)\\s*\\(\\s*[\"\']([A-Za-z0-9+/=_-]{20,})[\"\']\\s*\\)"

    :cond_3
    and-int/lit8 p9, p8, 0x10

    if-eqz p9, :cond_4

    const p5, 0x3cff81

    :cond_4
    and-int/lit8 p9, p8, 0x20

    if-eqz p9, :cond_5

    const/4 p6, 0x5

    :cond_5
    and-int/lit8 p8, p8, 0x40

    if-eqz p8, :cond_6

    .line 79
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p7

    :cond_6
    move p8, p6

    move-object p9, p7

    move-object p6, p4

    move p7, p5

    move-object p4, p2

    move-object p5, p3

    move-object p2, p0

    move-object p3, p1

    .line 72
    invoke-direct/range {p2 .. p9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;ILjava/lang/Object;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;
    .locals 0

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->embedHostKeywords:Ljava/util/List;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageDomains:Ljava/util/List;

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegex:Ljava/lang/String;

    :cond_2
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_3

    iget-object p4, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegex:Ljava/lang/String;

    :cond_3
    and-int/lit8 p9, p8, 0x10

    if-eqz p9, :cond_4

    iget p5, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftMod:I

    :cond_4
    and-int/lit8 p9, p8, 0x20

    if-eqz p9, :cond_5

    iget p6, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftOffset:I

    :cond_5
    and-int/lit8 p8, p8, 0x40

    if-eqz p8, :cond_6

    iget-object p7, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pipelines:Ljava/util/List;

    :cond_6
    move p8, p6

    move-object p9, p7

    move-object p6, p4

    move p7, p5

    move-object p4, p2

    move-object p5, p3

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p9}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->copy(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-result-object p0

    return-object p0
.end method

.method private static final dcHelloRegexObj_delegate$lambda$0(Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lkotlin/text/Regex;
    .locals 2

    .line 82
    new-instance v0, Lkotlin/text/Regex;

    iget-object p0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegex:Ljava/lang/String;

    sget-object v1, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, p0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    return-object v0
.end method

.method private static final pageIframeRegexObj_delegate$lambda$0(Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;)Lkotlin/text/Regex;
    .locals 2

    .line 81
    new-instance v0, Lkotlin/text/Regex;

    iget-object p0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegex:Ljava/lang/String;

    sget-object v1, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, p0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->embedHostKeywords:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageDomains:Ljava/util/List;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegex:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegex:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftMod:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftOffset:I

    return v0
.end method

.method public final component7()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pipelines:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;)Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
            ">;)",
            "Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;"
        }
    .end annotation

    const-string v0, "embedHostKeywords"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pageDomains"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pageIframeRegex"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dcHelloRegex"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pipelines"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->embedHostKeywords:Ljava/util/List;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->embedHostKeywords:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageDomains:Ljava/util/List;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageDomains:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegex:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegex:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegex:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegex:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftMod:I

    iget v3, p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftMod:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftOffset:I

    iget v3, p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftOffset:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pipelines:Ljava/util/List;

    iget-object p1, p1, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pipelines:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getDcHelloRegex()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegex:Ljava/lang/String;

    return-object v0
.end method

.method public final getDcHelloRegexObj()Lkotlin/text/Regex;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegexObj$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/text/Regex;

    return-object v0
.end method

.method public final getEmbedHostKeywords()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->embedHostKeywords:Ljava/util/List;

    return-object v0
.end method

.method public final getPageDomains()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageDomains:Ljava/util/List;

    return-object v0
.end method

.method public final getPageIframeRegex()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegex:Ljava/lang/String;

    return-object v0
.end method

.method public final getPageIframeRegexObj()Lkotlin/text/Regex;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegexObj$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/text/Regex;

    return-object v0
.end method

.method public final getPipelines()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pipelines:Ljava/util/List;

    return-object v0
.end method

.method public final getShiftMod()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftMod:I

    return v0
.end method

.method public final getShiftOffset()I
    .locals 1

    .line 78
    iget v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftOffset:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->embedHostKeywords:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageDomains:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegex:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegex:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftMod:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftOffset:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pipelines:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->embedHostKeywords:Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageDomains:Ljava/util/List;

    iget-object v2, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pageIframeRegex:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->dcHelloRegex:Ljava/lang/String;

    iget v4, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftMod:I

    iget v5, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->shiftOffset:I

    iget-object v6, p0, Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;->pipelines:Ljava/util/List;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "CloseLoadConfig(embedHostKeywords="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", pageDomains="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", pageIframeRegex="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", dcHelloRegex="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", shiftMod="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", shiftOffset="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", pipelines="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
