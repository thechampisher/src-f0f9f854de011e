.class public final Lcom/gunes/tv/SmartCronetDataSource$Companion;
.super Ljava/lang/Object;
.source "SmartCronetDataSource.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SmartCronetDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010$\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u0019\u001a\u00020\nR7\u0010\u0004\u001a\u001f\u0012\u0013\u0012\u00110\u0006\u00a2\u0006\u000c\u0008\u0007\u0012\u0008\u0008\u0008\u0012\u0004\u0008\u0008(\t\u0012\u0004\u0012\u00020\n\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\u0012\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0006@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R:\u0010\u0016\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u00152\u0014\u0010\u0011\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0015@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R&\u0010\u001a\u001a\u001a\u0012\u0004\u0012\u00020\u0006\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u001d0\u001c0\u001bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001dX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/gunes/tv/SmartCronetDataSource$Companion;",
        "",
        "<init>",
        "()V",
        "thumbnailUrlObserver",
        "Lkotlin/Function1;",
        "",
        "Lkotlin/ParameterName;",
        "name",
        "baseUrl",
        "",
        "getThumbnailUrlObserver",
        "()Lkotlin/jvm/functions/Function1;",
        "setThumbnailUrlObserver",
        "(Lkotlin/jvm/functions/Function1;)V",
        "thumbnailBaseDetected",
        "",
        "value",
        "lastDetectedThumbnailBaseUrl",
        "getLastDetectedThumbnailBaseUrl",
        "()Ljava/lang/String;",
        "",
        "lastDetectedThumbnailHeaders",
        "getLastDetectedThumbnailHeaders",
        "()Ljava/util/Map;",
        "resetThumbnailDetection",
        "cookieCache",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "Lkotlin/Pair;",
        "",
        "COOKIE_CACHE_TTL_MS",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/SmartCronetDataSource$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLastDetectedThumbnailBaseUrl()Ljava/lang/String;
    .locals 1

    .line 36
    invoke-static {}, Lcom/gunes/tv/SmartCronetDataSource;->access$getLastDetectedThumbnailBaseUrl$cp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getLastDetectedThumbnailHeaders()Ljava/util/Map;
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

    .line 40
    invoke-static {}, Lcom/gunes/tv/SmartCronetDataSource;->access$getLastDetectedThumbnailHeaders$cp()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final getThumbnailUrlObserver()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 32
    invoke-static {}, Lcom/gunes/tv/SmartCronetDataSource;->access$getThumbnailUrlObserver$cp()Lkotlin/jvm/functions/Function1;

    move-result-object v0

    return-object v0
.end method

.method public final resetThumbnailDetection()V
    .locals 1

    const/4 v0, 0x0

    .line 45
    invoke-static {v0}, Lcom/gunes/tv/SmartCronetDataSource;->access$setThumbnailBaseDetected$cp(Z)V

    const/4 v0, 0x0

    .line 46
    invoke-static {v0}, Lcom/gunes/tv/SmartCronetDataSource;->access$setLastDetectedThumbnailBaseUrl$cp(Ljava/lang/String;)V

    .line 47
    invoke-static {v0}, Lcom/gunes/tv/SmartCronetDataSource;->access$setLastDetectedThumbnailHeaders$cp(Ljava/util/Map;)V

    return-void
.end method

.method public final setThumbnailUrlObserver(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 32
    invoke-static {p1}, Lcom/gunes/tv/SmartCronetDataSource;->access$setThumbnailUrlObserver$cp(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
