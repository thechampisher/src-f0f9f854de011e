.class public final Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;
.super Ljava/lang/Object;
.source "GhostGeckoExtractor.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GhostGeckoRuntimeManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PrewarmedHomeSession"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0010\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00072\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;",
        "",
        "session",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "loadedUrl",
        "",
        "isLoaded",
        "",
        "<init>",
        "(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Z)V",
        "getSession",
        "()Lorg/mozilla/geckoview/GeckoSession;",
        "getLoadedUrl",
        "()Ljava/lang/String;",
        "()Z",
        "setLoaded",
        "(Z)V",
        "component1",
        "component2",
        "component3",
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
.field private volatile isLoaded:Z

.field private final loadedUrl:Ljava/lang/String;

.field private final session:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Z)V
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "loadedUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    iput-object p1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 172
    iput-object p2, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->loadedUrl:Ljava/lang/String;

    .line 173
    iput-boolean p3, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->isLoaded:Z

    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 170
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;ZILjava/lang/Object;)Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->session:Lorg/mozilla/geckoview/GeckoSession;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->loadedUrl:Ljava/lang/String;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->isLoaded:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->copy(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Z)Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lorg/mozilla/geckoview/GeckoSession;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->session:Lorg/mozilla/geckoview/GeckoSession;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->loadedUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->isLoaded:Z

    return v0
.end method

.method public final copy(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Z)Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;
    .locals 1

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "loadedUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    invoke-direct {v0, p1, p2, p3}, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->session:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v3, p1, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->loadedUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->loadedUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->isLoaded:Z

    iget-boolean p1, p1, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->isLoaded:Z

    if-eq v1, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getLoadedUrl()Ljava/lang/String;
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->loadedUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getSession()Lorg/mozilla/geckoview/GeckoSession;
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->session:Lorg/mozilla/geckoview/GeckoSession;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->loadedUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->isLoaded:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isLoaded()Z
    .locals 1

    .line 173
    iget-boolean v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->isLoaded:Z

    return v0
.end method

.method public final setLoaded(Z)V
    .locals 0

    .line 173
    iput-boolean p1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->isLoaded:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->session:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->loadedUrl:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->isLoaded:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "PrewarmedHomeSession(session="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", loadedUrl="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isLoaded="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
