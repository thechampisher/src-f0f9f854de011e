.class public final Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;
.super Ljava/lang/Object;
.source "WebBrowserFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/WebBrowserFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SniffedMedia"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008-\u0008\u0087\u0008\u0018\u00002\u00020\u0001B{\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\r\u0012\u0008\u0008\u0002\u0010\u000e\u001a\u00020\r\u0012\u0008\u0008\u0002\u0010\u000f\u001a\u00020\r\u0012\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u0011\u00a2\u0006\u0004\u0008\u0012\u0010\u0013J\t\u0010.\u001a\u00020\u0003H\u00c6\u0003J\u0015\u0010/\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005H\u00c6\u0003J\t\u00100\u001a\u00020\u0003H\u00c6\u0003J\t\u00101\u001a\u00020\u0008H\u00c6\u0003J\t\u00102\u001a\u00020\u0003H\u00c6\u0003J\t\u00103\u001a\u00020\u0003H\u00c6\u0003J\t\u00104\u001a\u00020\u0003H\u00c6\u0003J\t\u00105\u001a\u00020\rH\u00c6\u0003J\t\u00106\u001a\u00020\rH\u00c6\u0003J\t\u00107\u001a\u00020\rH\u00c6\u0003J\t\u00108\u001a\u00020\u0011H\u00c6\u0003J\u0083\u0001\u00109\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0014\u0008\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\r2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u0011H\u00c6\u0001J\u0013\u0010:\u001a\u00020\r2\u0008\u0010;\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010<\u001a\u00020\u0008H\u00d6\u0001J\t\u0010=\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R&\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019R\u001a\u0010\u0006\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u0015\"\u0004\u0008\u001b\u0010\u001cR\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001d\u0010\u001e\"\u0004\u0008\u001f\u0010 R\u001a\u0010\t\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008!\u0010\u0015\"\u0004\u0008\"\u0010\u001cR\u001a\u0010\n\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008#\u0010\u0015\"\u0004\u0008$\u0010\u001cR\u001a\u0010\u000b\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008%\u0010\u0015\"\u0004\u0008&\u0010\u001cR\u001a\u0010\u000c\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\'\"\u0004\u0008(\u0010)R\u001a\u0010\u000e\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\'\"\u0004\u0008*\u0010)R\u001a\u0010\u000f\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\'\"\u0004\u0008+\u0010)R\u0011\u0010\u0010\u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008,\u0010-\u00a8\u0006>"
    }
    d2 = {
        "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
        "",
        "url",
        "",
        "headers",
        "",
        "source",
        "durationSec",
        "",
        "resolution",
        "formatType",
        "domain",
        "isLikelyMainContent",
        "",
        "isAdOrPreview",
        "isValidated",
        "detectedTimeMs",
        "",
        "<init>",
        "(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZJ)V",
        "getUrl",
        "()Ljava/lang/String;",
        "getHeaders",
        "()Ljava/util/Map;",
        "setHeaders",
        "(Ljava/util/Map;)V",
        "getSource",
        "setSource",
        "(Ljava/lang/String;)V",
        "getDurationSec",
        "()I",
        "setDurationSec",
        "(I)V",
        "getResolution",
        "setResolution",
        "getFormatType",
        "setFormatType",
        "getDomain",
        "setDomain",
        "()Z",
        "setLikelyMainContent",
        "(Z)V",
        "setAdOrPreview",
        "setValidated",
        "getDetectedTimeMs",
        "()J",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "copy",
        "equals",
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
.field private final detectedTimeMs:J

.field private domain:Ljava/lang/String;

.field private durationSec:I

.field private formatType:Ljava/lang/String;

.field private headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private isAdOrPreview:Z

.field private isLikelyMainContent:Z

.field private isValidated:Z

.field private resolution:Ljava/lang/String;

.field private source:Ljava/lang/String;

.field private final url:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZZJ)V"
        }
    .end annotation

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "source"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "resolution"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "formatType"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "domain"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 615
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 616
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->url:Ljava/lang/String;

    .line 617
    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->headers:Ljava/util/Map;

    .line 618
    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->source:Ljava/lang/String;

    .line 619
    iput p4, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->durationSec:I

    .line 620
    iput-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->resolution:Ljava/lang/String;

    .line 621
    iput-object p6, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->formatType:Ljava/lang/String;

    .line 622
    iput-object p7, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->domain:Ljava/lang/String;

    .line 623
    iput-boolean p8, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isLikelyMainContent:Z

    .line 624
    iput-boolean p9, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview:Z

    .line 625
    iput-boolean p10, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isValidated:Z

    .line 626
    iput-wide p11, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->detectedTimeMs:J

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZJILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 16

    move/from16 v0, p13

    and-int/lit8 v1, v0, 0x8

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move v7, v2

    goto :goto_0

    :cond_0
    move/from16 v7, p4

    :goto_0
    and-int/lit8 v1, v0, 0x10

    .line 615
    const-string v3, ""

    if-eqz v1, :cond_1

    move-object v8, v3

    goto :goto_1

    :cond_1
    move-object/from16 v8, p5

    :goto_1
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_2

    .line 621
    const-string v1, "Video"

    move-object v9, v1

    goto :goto_2

    :cond_2
    move-object/from16 v9, p6

    :goto_2
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_3

    move-object v10, v3

    goto :goto_3

    :cond_3
    move-object/from16 v10, p7

    :goto_3
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_4

    move v11, v2

    goto :goto_4

    :cond_4
    move/from16 v11, p8

    :goto_4
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_5

    move v12, v2

    goto :goto_5

    :cond_5
    move/from16 v12, p9

    :goto_5
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_6

    move v13, v2

    goto :goto_6

    :cond_6
    move/from16 v13, p10

    :goto_6
    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_7

    .line 626
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    move-wide v14, v0

    goto :goto_7

    :cond_7
    move-wide/from16 v14, p11

    :goto_7
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    .line 615
    invoke-direct/range {v3 .. v15}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZJ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZJILjava/lang/Object;)Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;
    .locals 0

    and-int/lit8 p14, p13, 0x1

    if-eqz p14, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->url:Ljava/lang/String;

    :cond_0
    and-int/lit8 p14, p13, 0x2

    if-eqz p14, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->headers:Ljava/util/Map;

    :cond_1
    and-int/lit8 p14, p13, 0x4

    if-eqz p14, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->source:Ljava/lang/String;

    :cond_2
    and-int/lit8 p14, p13, 0x8

    if-eqz p14, :cond_3

    iget p4, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->durationSec:I

    :cond_3
    and-int/lit8 p14, p13, 0x10

    if-eqz p14, :cond_4

    iget-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->resolution:Ljava/lang/String;

    :cond_4
    and-int/lit8 p14, p13, 0x20

    if-eqz p14, :cond_5

    iget-object p6, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->formatType:Ljava/lang/String;

    :cond_5
    and-int/lit8 p14, p13, 0x40

    if-eqz p14, :cond_6

    iget-object p7, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->domain:Ljava/lang/String;

    :cond_6
    and-int/lit16 p14, p13, 0x80

    if-eqz p14, :cond_7

    iget-boolean p8, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isLikelyMainContent:Z

    :cond_7
    and-int/lit16 p14, p13, 0x100

    if-eqz p14, :cond_8

    iget-boolean p9, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview:Z

    :cond_8
    and-int/lit16 p14, p13, 0x200

    if-eqz p14, :cond_9

    iget-boolean p10, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isValidated:Z

    :cond_9
    and-int/lit16 p13, p13, 0x400

    if-eqz p13, :cond_a

    iget-wide p11, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->detectedTimeMs:J

    :cond_a
    move-wide p13, p11

    move p11, p9

    move p12, p10

    move-object p9, p7

    move p10, p8

    move-object p7, p5

    move-object p8, p6

    move-object p5, p3

    move p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p14}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->copy(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZJ)Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isValidated:Z

    return v0
.end method

.method public final component11()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->detectedTimeMs:J

    return-wide v0
.end method

.method public final component2()Ljava/util/Map;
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

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->headers:Ljava/util/Map;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->source:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->durationSec:I

    return v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->resolution:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->formatType:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->domain:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isLikelyMainContent:Z

    return v0
.end method

.method public final component9()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview:Z

    return v0
.end method

.method public final copy(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZJ)Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZZJ)",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;"
        }
    .end annotation

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "source"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "resolution"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "formatType"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "domain"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    move-object v2, p1

    move/from16 v5, p4

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move-wide/from16 v12, p11

    invoke-direct/range {v1 .. v13}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZJ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->url:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->url:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->headers:Ljava/util/Map;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->headers:Ljava/util/Map;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->source:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->source:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->durationSec:I

    iget v3, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->durationSec:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->resolution:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->resolution:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->formatType:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->formatType:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->domain:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->domain:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isLikelyMainContent:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isLikelyMainContent:Z

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview:Z

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isValidated:Z

    iget-boolean v3, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isValidated:Z

    if-eq v1, v3, :cond_b

    return v2

    :cond_b
    iget-wide v3, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->detectedTimeMs:J

    iget-wide v5, p1, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->detectedTimeMs:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_c

    return v2

    :cond_c
    return v0
.end method

.method public final getDetectedTimeMs()J
    .locals 2

    .line 626
    iget-wide v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->detectedTimeMs:J

    return-wide v0
.end method

.method public final getDomain()Ljava/lang/String;
    .locals 1

    .line 622
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->domain:Ljava/lang/String;

    return-object v0
.end method

.method public final getDurationSec()I
    .locals 1

    .line 619
    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->durationSec:I

    return v0
.end method

.method public final getFormatType()Ljava/lang/String;
    .locals 1

    .line 621
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->formatType:Ljava/lang/String;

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

    .line 617
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->headers:Ljava/util/Map;

    return-object v0
.end method

.method public final getResolution()Ljava/lang/String;
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->resolution:Ljava/lang/String;

    return-object v0
.end method

.method public final getSource()Ljava/lang/String;
    .locals 1

    .line 618
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->source:Ljava/lang/String;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    .line 616
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->url:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->headers:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->source:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->durationSec:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->resolution:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->formatType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->domain:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isLikelyMainContent:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isValidated:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->detectedTimeMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isAdOrPreview()Z
    .locals 1

    .line 624
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview:Z

    return v0
.end method

.method public final isLikelyMainContent()Z
    .locals 1

    .line 623
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isLikelyMainContent:Z

    return v0
.end method

.method public final isValidated()Z
    .locals 1

    .line 625
    iget-boolean v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isValidated:Z

    return v0
.end method

.method public final setAdOrPreview(Z)V
    .locals 0

    .line 624
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview:Z

    return-void
.end method

.method public final setDomain(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 622
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->domain:Ljava/lang/String;

    return-void
.end method

.method public final setDurationSec(I)V
    .locals 0

    .line 619
    iput p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->durationSec:I

    return-void
.end method

.method public final setFormatType(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 621
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->formatType:Ljava/lang/String;

    return-void
.end method

.method public final setHeaders(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 617
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->headers:Ljava/util/Map;

    return-void
.end method

.method public final setLikelyMainContent(Z)V
    .locals 0

    .line 623
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isLikelyMainContent:Z

    return-void
.end method

.method public final setResolution(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 620
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->resolution:Ljava/lang/String;

    return-void
.end method

.method public final setSource(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 618
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->source:Ljava/lang/String;

    return-void
.end method

.method public final setValidated(Z)V
    .locals 0

    .line 625
    iput-boolean p1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isValidated:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 14

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->headers:Ljava/util/Map;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->source:Ljava/lang/String;

    iget v3, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->durationSec:I

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->resolution:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->formatType:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->domain:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isLikelyMainContent:Z

    iget-boolean v8, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isAdOrPreview:Z

    iget-boolean v9, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->isValidated:Z

    iget-wide v10, p0, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->detectedTimeMs:J

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "SniffedMedia(url="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", headers="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", source="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", durationSec="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", resolution="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", formatType="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", domain="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isLikelyMainContent="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isAdOrPreview="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isValidated="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", detectedTimeMs="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
