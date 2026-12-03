.class public final Lcom/gunes/tv/Converters;
.super Ljava/lang/Object;
.source "Database.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0007J\u0014\u0010\u0008\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005H\u0007\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/gunes/tv/Converters;",
        "",
        "<init>",
        "()V",
        "fromSourceType",
        "",
        "value",
        "Lcom/gunes/tv/VodSource$SourceType;",
        "toSourceType",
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


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 954
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromSourceType(Lcom/gunes/tv/VodSource$SourceType;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 956
    invoke-virtual {p1}, Lcom/gunes/tv/VodSource$SourceType;->name()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final toSourceType(Ljava/lang/String;)Lcom/gunes/tv/VodSource$SourceType;
    .locals 1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 960
    :try_start_0
    invoke-static {p1}, Lcom/gunes/tv/VodSource$SourceType;->valueOf(Ljava/lang/String;)Lcom/gunes/tv/VodSource$SourceType;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object v0
.end method
