.class public final Lcom/gunes/tv/ContinuousLiveTsDataSource;
.super Ljava/lang/Object;
.source "ContinuousLiveTsDataSource.kt"

# interfaces
.implements Landroidx/media3/datasource/DataSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/ContinuousLiveTsDataSource$Companion;,
        Lcom/gunes/tv/ContinuousLiveTsDataSource$Factory;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nContinuousLiveTsDataSource.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ContinuousLiveTsDataSource.kt\ncom/gunes/tv/ContinuousLiveTsDataSource\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,138:1\n1#2:139\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0006\u0008\u0007\u0018\u0000 !2\u00020\u0001:\u0002!\"B#\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u0004\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0010\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0016J\u0010\u0010\u0013\u001a\u00020\u00062\u0006\u0010\u0014\u001a\u00020\nH\u0016J\n\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0016J\u001a\u0010\u0017\u001a\u0014\u0012\u0004\u0012\u00020\u0019\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00190\u001a0\u0018H\u0016J \u0010\u001b\u001a\u00020\u00042\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u00042\u0006\u0010\u001f\u001a\u00020\u0004H\u0016J\u0008\u0010 \u001a\u00020\u0010H\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006#"
    }
    d2 = {
        "Lcom/gunes/tv/ContinuousLiveTsDataSource;",
        "Landroidx/media3/datasource/DataSource;",
        "upstream",
        "maxConsecutiveRetries",
        "",
        "retryBackoffMs",
        "",
        "<init>",
        "(Landroidx/media3/datasource/DataSource;IJ)V",
        "currentDataSpec",
        "Landroidx/media3/datasource/DataSpec;",
        "isOpened",
        "",
        "consecutiveReconnectCount",
        "totalBytesReadSinceOpen",
        "addTransferListener",
        "",
        "transferListener",
        "Landroidx/media3/datasource/TransferListener;",
        "open",
        "dataSpec",
        "getUri",
        "Landroid/net/Uri;",
        "getResponseHeaders",
        "",
        "",
        "",
        "read",
        "buffer",
        "",
        "offset",
        "length",
        "close",
        "Companion",
        "Factory",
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

.field public static final Companion:Lcom/gunes/tv/ContinuousLiveTsDataSource$Companion;

.field private static final TAG:Ljava/lang/String; = "ContinuousLiveTsDS"


# instance fields
.field private consecutiveReconnectCount:I

.field private currentDataSpec:Landroidx/media3/datasource/DataSpec;

.field private isOpened:Z

.field private final maxConsecutiveRetries:I

.field private final retryBackoffMs:J

.field private totalBytesReadSinceOpen:J

.field private final upstream:Landroidx/media3/datasource/DataSource;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/ContinuousLiveTsDataSource$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/ContinuousLiveTsDataSource$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->Companion:Lcom/gunes/tv/ContinuousLiveTsDataSource$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroidx/media3/datasource/DataSource;IJ)V
    .locals 1

    const-string/jumbo v0, "upstream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    .line 29
    iput p2, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->maxConsecutiveRetries:I

    .line 30
    iput-wide p3, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->retryBackoffMs:J

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/media3/datasource/DataSource;IJILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const/16 p2, 0xa

    :cond_0
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_1

    const-wide/16 p3, 0x96

    .line 27
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/ContinuousLiveTsDataSource;-><init>(Landroidx/media3/datasource/DataSource;IJ)V

    return-void
.end method


# virtual methods
.method public addTransferListener(Landroidx/media3/datasource/TransferListener;)V
    .locals 1

    const-string/jumbo v0, "transferListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    iget-object v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0, p1}, Landroidx/media3/datasource/DataSource;->addTransferListener(Landroidx/media3/datasource/TransferListener;)V

    return-void
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 133
    iput-boolean v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->isOpened:Z

    const/4 v0, 0x0

    .line 134
    iput-object v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->currentDataSpec:Landroidx/media3/datasource/DataSpec;

    .line 135
    iget-object v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->close()V

    return-void
.end method

.method public getResponseHeaders()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->getResponseHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "getResponseHeaders(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->getUri()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->currentDataSpec:Landroidx/media3/datasource/DataSpec;

    if-eqz v0, :cond_0

    iget-object v0, v0, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    return-object v0
.end method

.method public open(Landroidx/media3/datasource/DataSpec;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "dataSpec"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    iput-object p1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->currentDataSpec:Landroidx/media3/datasource/DataSpec;

    const/4 v0, 0x1

    .line 61
    iput-boolean v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->isOpened:Z

    const/4 v0, 0x0

    .line 62
    iput v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->consecutiveReconnectCount:I

    const-wide/16 v0, 0x0

    .line 63
    iput-wide v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->totalBytesReadSinceOpen:J

    .line 64
    iget-object v0, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v0, p1}, Landroidx/media3/datasource/DataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    move-result-wide v0

    return-wide v0
.end method

.method public read([BII)I
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "ContinuousLiveTsDS"

    const-string v1, "buffer"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    iget-boolean v1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->isOpened:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    if-nez p3, :cond_0

    goto/16 :goto_4

    .line 75
    :cond_0
    :goto_0
    iget-boolean v1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->isOpened:Z

    const/4 v3, -0x1

    if-eqz v1, :cond_7

    .line 77
    :try_start_0
    iget-object v1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v1, p1, p2, p3}, Landroidx/media3/datasource/DataSource;->read([BII)I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 79
    iget-boolean v4, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->isOpened:Z

    if-eqz v4, :cond_6

    .line 80
    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u26a0\ufe0f Canl\u0131 TS soket hatas\u0131 ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "), yeniden ba\u011flan\u0131l\u0131yor..."

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move v1, v3

    :goto_1
    if-eq v1, v3, :cond_1

    .line 85
    iput v2, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->consecutiveReconnectCount:I

    .line 86
    iget-wide p1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->totalBytesReadSinceOpen:J

    int-to-long v2, v1

    add-long/2addr p1, v2

    iput-wide p1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->totalBytesReadSinceOpen:J

    return v1

    .line 90
    :cond_1
    iget-boolean v1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->isOpened:Z

    if-nez v1, :cond_2

    return v3

    .line 92
    :cond_2
    iget v1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->consecutiveReconnectCount:I

    iget v4, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->maxConsecutiveRetries:I

    if-lt v1, v4, :cond_3

    .line 93
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u274c Maksimum ard\u0131\u015f\u0131k yeniden ba\u011flanma limitine ula\u015f\u0131ld\u0131 ("

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "), EOF d\u00f6n\u00fcl\u00fcyor."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 97
    iput v1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->consecutiveReconnectCount:I

    .line 100
    iget-wide v4, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->totalBytesReadSinceOpen:J

    const/16 v6, 0x400

    int-to-long v6, v6

    div-long/2addr v4, v6

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\ud83d\udd04 [FFmpeg Reconnect] Canl\u0131 TS sunucusu ba\u011flant\u0131y\u0131 kapatt\u0131 (EOF). Sessizce yeniden ba\u011flan\u0131l\u0131yor (deneme: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", toplam okunan: "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " KB)"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 98
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    iget-object v1, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->currentDataSpec:Landroidx/media3/datasource/DataSpec;

    if-nez v1, :cond_4

    return v3

    .line 104
    :cond_4
    :try_start_1
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/gunes/tv/ContinuousLiveTsDataSource;

    iget-object v4, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v4}, Landroidx/media3/datasource/DataSource;->close()V

    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v4

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    :goto_2
    iget-wide v4, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->retryBackoffMs:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-lez v8, :cond_5

    iget v8, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->consecutiveReconnectCount:I

    const/4 v9, 0x1

    if-le v8, v9, :cond_5

    .line 108
    :try_start_2
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    .line 110
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    return v3

    .line 115
    :cond_5
    :goto_3
    invoke-virtual {v1}, Landroidx/media3/datasource/DataSpec;->buildUpon()Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v1

    .line 116
    invoke-virtual {v1, v6, v7}, Landroidx/media3/datasource/DataSpec$Builder;->setPosition(J)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v1

    const-wide/16 v3, -0x1

    .line 117
    invoke-virtual {v1, v3, v4}, Landroidx/media3/datasource/DataSpec$Builder;->setLength(J)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v1

    .line 118
    invoke-virtual {v1}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object v1

    const-string v3, "build(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    :try_start_3
    iget-object v3, p0, Lcom/gunes/tv/ContinuousLiveTsDataSource;->upstream:Landroidx/media3/datasource/DataSource;

    invoke-interface {v3, v1}, Landroidx/media3/datasource/DataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    .line 122
    const-string/jumbo v1, "\u2705 [FFmpeg Reconnect] Yeniden ba\u011flant\u0131 ba\u015far\u0131l\u0131, ak\u0131\u015f kesintisiz s\u00fcrd\u00fcr\u00fcl\u00fcyor."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto/16 :goto_0

    :catch_2
    move-exception v1

    .line 124
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u26a0\ufe0f Yeniden ba\u011flanma denemesi ba\u015far\u0131s\u0131z: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 79
    :cond_6
    throw v1

    :cond_7
    return v3

    :cond_8
    :goto_4
    return v2
.end method
