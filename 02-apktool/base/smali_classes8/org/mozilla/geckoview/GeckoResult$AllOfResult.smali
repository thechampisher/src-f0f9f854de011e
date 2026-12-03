.class Lorg/mozilla/geckoview/GeckoResult$AllOfResult;
.super Lorg/mozilla/geckoview/GeckoResult;
.source "GeckoResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AllOfResult"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/mozilla/geckoview/GeckoResult<",
        "Ljava/util/List<",
        "TV;>;>;"
    }
.end annotation


# instance fields
.field private final mAccumulator:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TV;>;"
        }
    .end annotation
.end field

.field private mFailed:Z

.field private final mPending:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TV;>;>;"
        }
    .end annotation
.end field

.field private mResultCount:I


# direct methods
.method public static synthetic $r8$lambda$Bo7b_USMo6iaxBzI5lJwhrKp1CY(Lorg/mozilla/geckoview/GeckoResult$AllOfResult;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uVuDqSHQpNSZwzG_jw_Z8nG-ECc(Lorg/mozilla/geckoview/GeckoResult$AllOfResult;ILjava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->lambda$new$0(ILjava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TV;>;>;)V"
        }
    .end annotation

    .line 729
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    const/4 v0, 0x0

    .line 724
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mFailed:Z

    .line 725
    iput v0, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mResultCount:I

    .line 731
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Collections;->nCopies(ILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mAccumulator:Ljava/util/List;

    .line 732
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mPending:Ljava/util/List;

    .line 735
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    .line 736
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->complete(Ljava/lang/Object;)V

    return-void

    .line 741
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object p1

    .line 742
    :goto_0
    invoke-interface {p1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 743
    invoke-interface {p1}, Ljava/util/ListIterator;->nextIndex()I

    move-result v0

    .line 744
    invoke-interface {p1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/GeckoResult;

    new-instance v2, Lorg/mozilla/geckoview/GeckoResult$AllOfResult$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoResult$AllOfResult;I)V

    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoResult$AllOfResult;)V

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    goto :goto_0

    :cond_1
    return-void
.end method

.method private synthetic lambda$new$0(ILjava/lang/Object;)V
    .locals 0

    .line 744
    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->onResult(Ljava/lang/Object;I)V

    return-void
.end method

.method private onError(Ljava/lang/Throwable;)V
    .locals 1

    const/4 v0, 0x1

    .line 763
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mFailed:Z

    .line 764
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method private onResult(Ljava/lang/Object;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;I)V"
        }
    .end annotation

    .line 749
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mFailed:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 754
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mResultCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mResultCount:I

    .line 755
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mAccumulator:Ljava/util/List;

    invoke-interface {v0, p2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 757
    iget p1, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mResultCount:I

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mPending:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ne p1, p2, :cond_1

    .line 758
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->mAccumulator:Ljava/util/List;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->complete(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method
