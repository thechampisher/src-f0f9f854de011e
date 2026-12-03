.class public abstract Lcom/gunes/tv/Provider;
.super Ljava/lang/Object;
.source "ProviderModels.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/Provider$Html;,
        Lcom/gunes/tv/Provider$M3u8;,
        Lcom/gunes/tv/Provider$Mac;,
        Lcom/gunes/tv/Provider$MediaHub;,
        Lcom/gunes/tv/Provider$Service;,
        Lcom/gunes/tv/Provider$Xtream;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u00087\u0018\u00002\u00020\u0001:\u0006\u0012\u0013\u0014\u0015\u0016\u0017BA\u0008\u0004\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000cR\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000c\u0082\u0001\u0006\u0018\u0019\u001a\u001b\u001c\u001d\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/gunes/tv/Provider;",
        "",
        "name",
        "",
        "id",
        "source",
        "stableId",
        "posterUrl",
        "epgSource",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getName",
        "()Ljava/lang/String;",
        "getId",
        "getSource",
        "getStableId",
        "getPosterUrl",
        "getEpgSource",
        "Service",
        "M3u8",
        "Html",
        "Xtream",
        "Mac",
        "MediaHub",
        "Lcom/gunes/tv/Provider$Html;",
        "Lcom/gunes/tv/Provider$M3u8;",
        "Lcom/gunes/tv/Provider$Mac;",
        "Lcom/gunes/tv/Provider$MediaHub;",
        "Lcom/gunes/tv/Provider$Service;",
        "Lcom/gunes/tv/Provider$Xtream;",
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


# instance fields
.field private final epgSource:Ljava/lang/String;

.field private final id:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final posterUrl:Ljava/lang/String;

.field private final source:Ljava/lang/String;

.field private final stableId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p1, p0, Lcom/gunes/tv/Provider;->name:Ljava/lang/String;

    .line 78
    iput-object p2, p0, Lcom/gunes/tv/Provider;->id:Ljava/lang/String;

    .line 79
    iput-object p3, p0, Lcom/gunes/tv/Provider;->source:Ljava/lang/String;

    .line 80
    iput-object p4, p0, Lcom/gunes/tv/Provider;->stableId:Ljava/lang/String;

    .line 81
    iput-object p5, p0, Lcom/gunes/tv/Provider;->posterUrl:Ljava/lang/String;

    .line 82
    iput-object p6, p0, Lcom/gunes/tv/Provider;->epgSource:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 10

    and-int/lit8 v0, p7, 0x10

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v7, v1

    goto :goto_0

    :cond_0
    move-object v7, p5

    :goto_0
    and-int/lit8 p5, p7, 0x20

    if-eqz p5, :cond_1

    move-object v8, v1

    goto :goto_1

    :cond_1
    move-object/from16 v8, p6

    :goto_1
    const/4 v9, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 76
    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/gunes/tv/Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final getEpgSource()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/gunes/tv/Provider;->epgSource:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/gunes/tv/Provider;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/gunes/tv/Provider;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPosterUrl()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/gunes/tv/Provider;->posterUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getSource()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/gunes/tv/Provider;->source:Ljava/lang/String;

    return-object v0
.end method

.method public final getStableId()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/gunes/tv/Provider;->stableId:Ljava/lang/String;

    return-object v0
.end method
