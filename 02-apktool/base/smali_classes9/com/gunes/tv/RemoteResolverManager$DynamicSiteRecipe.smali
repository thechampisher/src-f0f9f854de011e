.class public final Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;
.super Ljava/lang/Object;
.source "RemoteResolverManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/RemoteResolverManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DynamicSiteRecipe"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRemoteResolverManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RemoteResolverManager.kt\ncom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,524:1\n1761#2,3:525\n1#3:528\n*S KotlinDebug\n*F\n+ 1 RemoteResolverManager.kt\ncom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe\n*L\n114#1:525,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0003\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\r\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001Bq\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0014\u0008\u0002\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t\u0012\u000e\u0008\u0002\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\u0005\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ\u0010\u0010$\u001a\u00020%2\u0008\u0010&\u001a\u0004\u0018\u00010\u0003J\t\u0010\'\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010(\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005H\u00c6\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010*\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\tH\u00c6\u0003J\u000f\u0010,\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\u0005H\u00c6\u0003J\t\u0010-\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010.\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003Jw\u0010/\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\u0014\u0008\u0002\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t2\u000e\u0008\u0002\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\u00052\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u00100\u001a\u00020%2\u0008\u00101\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00102\u001a\u000203H\u00d6\u0001J\t\u00104\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0011R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0011R\u001d\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0017\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0013R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0011R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0011R\u001d\u0010\u001b\u001a\u0004\u0018\u00010\u001c8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001f\u0010 \u001a\u0004\u0008\u001d\u0010\u001eR\u001d\u0010!\u001a\u0004\u0018\u00010\u001c8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008#\u0010 \u001a\u0004\u0008\"\u0010\u001e\u00a8\u00065"
    }
    d2 = {
        "Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;",
        "",
        "id",
        "",
        "domains",
        "",
        "iframeRegex",
        "streamRegex",
        "headers",
        "",
        "steps",
        "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;",
        "resultVar",
        "refererVar",
        "<init>",
        "(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V",
        "getId",
        "()Ljava/lang/String;",
        "getDomains",
        "()Ljava/util/List;",
        "getIframeRegex",
        "getStreamRegex",
        "getHeaders",
        "()Ljava/util/Map;",
        "getSteps",
        "getResultVar",
        "getRefererVar",
        "iframeRegexObj",
        "Lkotlin/text/Regex;",
        "getIframeRegexObj",
        "()Lkotlin/text/Regex;",
        "iframeRegexObj$delegate",
        "Lkotlin/Lazy;",
        "streamRegexObj",
        "getStreamRegexObj",
        "streamRegexObj$delegate",
        "matches",
        "",
        "url",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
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
.field private final domains:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final id:Ljava/lang/String;

.field private final iframeRegex:Ljava/lang/String;

.field private final iframeRegexObj$delegate:Lkotlin/Lazy;

.field private final refererVar:Ljava/lang/String;

.field private final resultVar:Ljava/lang/String;

.field private final steps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;",
            ">;"
        }
    .end annotation
.end field

.field private final streamRegex:Ljava/lang/String;

.field private final streamRegexObj$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$B7UzySmEVhUmnioE3sTA3yLM8ak(Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;)Lkotlin/text/Regex;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegexObj_delegate$lambda$0(Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;)Lkotlin/text/Regex;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LRbkNiHrOiHCCDSPVqyc47JS37w(Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;)Lkotlin/text/Regex;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegexObj_delegate$lambda$0(Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;)Lkotlin/text/Regex;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "domains"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "steps"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "resultVar"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->id:Ljava/lang/String;

    .line 100
    iput-object p2, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->domains:Ljava/util/List;

    .line 101
    iput-object p3, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegex:Ljava/lang/String;

    .line 102
    iput-object p4, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegex:Ljava/lang/String;

    .line 103
    iput-object p5, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->headers:Ljava/util/Map;

    .line 104
    iput-object p6, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->steps:Ljava/util/List;

    .line 105
    iput-object p7, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->resultVar:Ljava/lang/String;

    .line 106
    iput-object p8, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->refererVar:Ljava/lang/String;

    .line 108
    new-instance p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegexObj$delegate:Lkotlin/Lazy;

    .line 109
    new-instance p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegexObj$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p10, p9, 0x4

    const/4 v0, 0x0

    if-eqz p10, :cond_0

    move-object p3, v0

    :cond_0
    and-int/lit8 p10, p9, 0x8

    if-eqz p10, :cond_1

    move-object p4, v0

    :cond_1
    and-int/lit8 p10, p9, 0x10

    if-eqz p10, :cond_2

    .line 103
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p5

    :cond_2
    and-int/lit8 p10, p9, 0x20

    if-eqz p10, :cond_3

    .line 104
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p6

    :cond_3
    and-int/lit8 p10, p9, 0x40

    if-eqz p10, :cond_4

    .line 105
    const-string/jumbo p7, "stream_url"

    :cond_4
    and-int/lit16 p9, p9, 0x80

    if-eqz p9, :cond_5

    move-object p9, v0

    goto :goto_0

    :cond_5
    move-object p9, p8

    :goto_0
    move-object p8, p7

    move-object p7, p6

    move-object p6, p5

    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    .line 98
    invoke-direct/range {p1 .. p9}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;
    .locals 0

    and-int/lit8 p10, p9, 0x1

    if-eqz p10, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->id:Ljava/lang/String;

    :cond_0
    and-int/lit8 p10, p9, 0x2

    if-eqz p10, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->domains:Ljava/util/List;

    :cond_1
    and-int/lit8 p10, p9, 0x4

    if-eqz p10, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegex:Ljava/lang/String;

    :cond_2
    and-int/lit8 p10, p9, 0x8

    if-eqz p10, :cond_3

    iget-object p4, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegex:Ljava/lang/String;

    :cond_3
    and-int/lit8 p10, p9, 0x10

    if-eqz p10, :cond_4

    iget-object p5, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->headers:Ljava/util/Map;

    :cond_4
    and-int/lit8 p10, p9, 0x20

    if-eqz p10, :cond_5

    iget-object p6, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->steps:Ljava/util/List;

    :cond_5
    and-int/lit8 p10, p9, 0x40

    if-eqz p10, :cond_6

    iget-object p7, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->resultVar:Ljava/lang/String;

    :cond_6
    and-int/lit16 p9, p9, 0x80

    if-eqz p9, :cond_7

    iget-object p8, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->refererVar:Ljava/lang/String;

    :cond_7
    move-object p9, p7

    move-object p10, p8

    move-object p7, p5

    move-object p8, p6

    move-object p5, p3

    move-object p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p10}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->copy(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;

    move-result-object p0

    return-object p0
.end method

.method private static final iframeRegexObj_delegate$lambda$0(Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;)Lkotlin/text/Regex;
    .locals 2

    .line 108
    iget-object p0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegex:Ljava/lang/String;

    if-eqz p0, :cond_0

    new-instance v0, Lkotlin/text/Regex;

    sget-object v1, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, p0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static final streamRegexObj_delegate$lambda$0(Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;)Lkotlin/text/Regex;
    .locals 2

    .line 109
    iget-object p0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegex:Ljava/lang/String;

    if-eqz p0, :cond_0

    new-instance v0, Lkotlin/text/Regex;

    sget-object v1, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, p0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->id:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->domains:Ljava/util/List;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegex:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegex:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->headers:Ljava/util/Map;

    return-object v0
.end method

.method public final component6()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->steps:Ljava/util/List;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->resultVar:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->refererVar:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;"
        }
    .end annotation

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "domains"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "steps"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "resultVar"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->id:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->domains:Ljava/util/List;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->domains:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegex:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegex:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegex:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegex:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->headers:Ljava/util/Map;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->headers:Ljava/util/Map;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->steps:Ljava/util/List;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->steps:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->resultVar:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->resultVar:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->refererVar:Ljava/lang/String;

    iget-object p1, p1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->refererVar:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getDomains()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->domains:Ljava/util/List;

    return-object v0
.end method

.method public final getHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->headers:Ljava/util/Map;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getIframeRegex()Ljava/lang/String;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegex:Ljava/lang/String;

    return-object v0
.end method

.method public final getIframeRegexObj()Lkotlin/text/Regex;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegexObj$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/text/Regex;

    return-object v0
.end method

.method public final getRefererVar()Ljava/lang/String;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->refererVar:Ljava/lang/String;

    return-object v0
.end method

.method public final getResultVar()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->resultVar:Ljava/lang/String;

    return-object v0
.end method

.method public final getSteps()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;",
            ">;"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->steps:Ljava/util/List;

    return-object v0
.end method

.method public final getStreamRegex()Ljava/lang/String;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegex:Ljava/lang/String;

    return-object v0
.end method

.method public final getStreamRegexObj()Lkotlin/text/Regex;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegexObj$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/text/Regex;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->domains:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegex:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegex:Ljava/lang/String;

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->headers:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->steps:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->resultVar:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->refererVar:Ljava/lang/String;

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    return v0
.end method

.method public final matches(Ljava/lang/String;)Z
    .locals 7

    .line 112
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    iget-object v2, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->domains:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .line 525
    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_1

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    .line 526
    :cond_1
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 114
    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v4, v3, v1, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_0
    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 10

    iget-object v0, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->domains:Ljava/util/List;

    iget-object v2, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->iframeRegex:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->streamRegex:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->headers:Ljava/util/Map;

    iget-object v5, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->steps:Ljava/util/List;

    iget-object v6, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->resultVar:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->refererVar:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "DynamicSiteRecipe(id="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", domains="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", iframeRegex="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", streamRegex="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", headers="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", steps="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", resultVar="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", refererVar="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
