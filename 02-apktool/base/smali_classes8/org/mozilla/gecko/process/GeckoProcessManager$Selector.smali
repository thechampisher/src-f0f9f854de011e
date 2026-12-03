.class public final Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;
.super Ljava/lang/Object;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Selector"
.end annotation


# instance fields
.field private final mPid:I

.field private final mType:Lorg/mozilla/gecko/process/GeckoProcessType;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 p1, 0x0

    .line 137
    iput p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mPid:I

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessType;I)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    .line 130
    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 131
    iput p2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mPid:I

    return-void

    .line 127
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Invalid PID"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/GeckoProcessManager-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 158
    :cond_1
    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    .line 159
    iget-object v2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    iget-object v3, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne v2, v3, :cond_2

    iget v2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mPid:I

    iget p1, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mPid:I

    if-ne v2, p1, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public getPid()I
    .locals 1

    .line 145
    iget v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mPid:I

    return v0
.end method

.method public getType()Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 1

    .line 141
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 164
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    iget v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->mPid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
