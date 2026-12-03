.class public final Lcom/gunes/tv/AiSubtitleHttpClient;
.super Ljava/lang/Object;
.source "AiSubtitleProviderClients.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001b\u0010\u0004\u001a\u00020\u00058FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0008\u0010\t\u001a\u0004\u0008\u0006\u0010\u0007R\u001b\u0010\n\u001a\u00020\u00058FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000c\u0010\t\u001a\u0004\u0008\u000b\u0010\u0007\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/gunes/tv/AiSubtitleHttpClient;",
        "",
        "<init>",
        "()V",
        "client",
        "Lokhttp3/OkHttpClient;",
        "getClient",
        "()Lokhttp3/OkHttpClient;",
        "client$delegate",
        "Lkotlin/Lazy;",
        "fastGeminiAttemptClient",
        "getFastGeminiAttemptClient",
        "fastGeminiAttemptClient$delegate",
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
.field public static final $stable:I

.field public static final INSTANCE:Lcom/gunes/tv/AiSubtitleHttpClient;

.field private static final client$delegate:Lkotlin/Lazy;

.field private static final fastGeminiAttemptClient$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$3Wm1t_DOcLYJHD6vafA1qOogiXI()Lokhttp3/OkHttpClient;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/AiSubtitleHttpClient;->fastGeminiAttemptClient_delegate$lambda$0()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$skRH9nJio2FprtPud7OrLTvFj1A()Lokhttp3/OkHttpClient;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/AiSubtitleHttpClient;->client_delegate$lambda$0()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/AiSubtitleHttpClient;

    invoke-direct {v0}, Lcom/gunes/tv/AiSubtitleHttpClient;-><init>()V

    sput-object v0, Lcom/gunes/tv/AiSubtitleHttpClient;->INSTANCE:Lcom/gunes/tv/AiSubtitleHttpClient;

    .line 194
    new-instance v0, Lcom/gunes/tv/AiSubtitleHttpClient$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/gunes/tv/AiSubtitleHttpClient$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AiSubtitleHttpClient;->client$delegate:Lkotlin/Lazy;

    .line 202
    new-instance v0, Lcom/gunes/tv/AiSubtitleHttpClient$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/gunes/tv/AiSubtitleHttpClient$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AiSubtitleHttpClient;->fastGeminiAttemptClient$delegate:Lkotlin/Lazy;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/AiSubtitleHttpClient;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final client_delegate$lambda$0()Lokhttp3/OkHttpClient;
    .locals 4

    .line 195
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    const-wide/16 v1, 0xa

    .line 196
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0x14

    .line 197
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0x19

    .line 198
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 199
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method private static final fastGeminiAttemptClient_delegate$lambda$0()Lokhttp3/OkHttpClient;
    .locals 4

    .line 203
    sget-object v0, Lcom/gunes/tv/AiSubtitleHttpClient;->INSTANCE:Lcom/gunes/tv/AiSubtitleHttpClient;

    invoke-virtual {v0}, Lcom/gunes/tv/AiSubtitleHttpClient;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0xe

    .line 204
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->callTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0xd

    .line 205
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 206
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final getClient()Lokhttp3/OkHttpClient;
    .locals 1

    .line 194
    sget-object v0, Lcom/gunes/tv/AiSubtitleHttpClient;->client$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method public final getFastGeminiAttemptClient()Lokhttp3/OkHttpClient;
    .locals 1

    .line 202
    sget-object v0, Lcom/gunes/tv/AiSubtitleHttpClient;->fastGeminiAttemptClient$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    return-object v0
.end method
