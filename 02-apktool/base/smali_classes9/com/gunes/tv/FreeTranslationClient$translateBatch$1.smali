.class final Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "AiSubtitleProviderClients.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/FreeTranslationClient;->translateBatch(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.FreeTranslationClient"
    f = "AiSubtitleProviderClients.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x224,
        0x22f,
        0x23a
    }
    m = "translateBatch"
    n = {
        "texts",
        "sourceLangCode",
        "targetLangCode",
        "onModelStatus",
        "src",
        "tgt",
        "mlSrc",
        "mlTgt",
        "pairKey",
        "options",
        "translator",
        "$this$translateBatch_u24lambda_u241",
        "$i$a$-runCatching-FreeTranslationClient$translateBatch$downloaded$1",
        "texts",
        "sourceLangCode",
        "targetLangCode",
        "onModelStatus",
        "src",
        "tgt",
        "mlSrc",
        "mlTgt",
        "pairKey",
        "options",
        "translator",
        "$this$map$iv",
        "$this$mapTo$iv$iv",
        "destination$iv$iv",
        "item$iv$iv",
        "line",
        "$this$translateBatch_u24lambda_u242_u240",
        "$i$f$map",
        "$i$f$mapTo",
        "$i$a$-map-FreeTranslationClient$translateBatch$2",
        "$i$a$-runCatching-FreeTranslationClient$translateBatch$2$1",
        "texts",
        "sourceLangCode",
        "targetLangCode",
        "onModelStatus",
        "src",
        "tgt",
        "mlSrc",
        "mlTgt"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "L$12",
        "L$13",
        "L$15",
        "L$16",
        "L$17",
        "I$0",
        "I$1",
        "I$2",
        "I$3",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7"
    }
    v = 0x1
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field I$2:I

.field I$3:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$10:Ljava/lang/Object;

.field L$11:Ljava/lang/Object;

.field L$12:Ljava/lang/Object;

.field L$13:Ljava/lang/Object;

.field L$14:Ljava/lang/Object;

.field L$15:Ljava/lang/Object;

.field L$16:Ljava/lang/Object;

.field L$17:Ljava/lang/Object;

.field L$18:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/gunes/tv/FreeTranslationClient;


# direct methods
.method constructor <init>(Lcom/gunes/tv/FreeTranslationClient;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/FreeTranslationClient;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->this$0:Lcom/gunes/tv/FreeTranslationClient;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iput-object p1, p0, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->label:I

    iget-object v0, p0, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->this$0:Lcom/gunes/tv/FreeTranslationClient;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/FreeTranslationClient;->translateBatch(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
