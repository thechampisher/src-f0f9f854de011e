.class public final Lcom/gunes/tv/PlayerViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "PlayerViewModel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003JL\u0010\u001c\u001a\u00020\u001d2\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052&\u0010\n\u001a\"\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007j\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u0001`\t2\u0006\u0010\u000e\u001a\u00020\r2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0008J\u0008\u0010\u001e\u001a\u00020\u001dH\u0002J\u0006\u0010\u001f\u001a\u00020\u001dJ\u0006\u0010 \u001a\u00020\u001dJ\u000e\u0010!\u001a\u00020\u001d2\u0006\u0010\"\u001a\u00020#J\u0006\u0010$\u001a\u00020#J\u000c\u0010%\u001a\u0008\u0012\u0004\u0012\u00020\'0&J\u0006\u0010(\u001a\u00020\u001dR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R^\u0010\n\u001a\"\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007j\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u0001`\t2&\u0010\u0006\u001a\"\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007j\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u0001`\t@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u001e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\r@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\"\u0010\u0010\u001a\u0004\u0018\u00010\u00082\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\"\u0010\u0013\u001a\u0004\u0018\u00010\u00082\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0012R\u0014\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00170\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00020\u00170\u0019\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001b\u00a8\u0006)"
    }
    d2 = {
        "Lcom/gunes/tv/PlayerViewModel;",
        "Landroidx/lifecycle/ViewModel;",
        "<init>",
        "()V",
        "generator",
        "Lcom/gunes/tv/ChannelGenerator;",
        "value",
        "Ljava/util/HashMap;",
        "",
        "Lkotlin/collections/HashMap;",
        "customHeaders",
        "getCustomHeaders",
        "()Ljava/util/HashMap;",
        "",
        "isRadio",
        "()Z",
        "providerId",
        "getProviderId",
        "()Ljava/lang/String;",
        "lastPlayedChannelId",
        "getLastPlayedChannelId",
        "_playerState",
        "Landroidx/lifecycle/MutableLiveData;",
        "Lcom/gunes/tv/PlayerState;",
        "playerState",
        "Landroidx/lifecycle/LiveData;",
        "getPlayerState",
        "()Landroidx/lifecycle/LiveData;",
        "load",
        "",
        "loadCurrentChannel",
        "next",
        "prev",
        "playChannelAtIndex",
        "index",
        "",
        "getCurrentIndex",
        "getChannelList",
        "",
        "Lcom/gunes/tv/Channel;",
        "clearLastPlayedChannelId",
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
.field private final _playerState:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Lcom/gunes/tv/PlayerState;",
            ">;"
        }
    .end annotation
.end field

.field private customHeaders:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private generator:Lcom/gunes/tv/ChannelGenerator;

.field private isRadio:Z

.field private lastPlayedChannelId:Ljava/lang/String;

.field private final playerState:Landroidx/lifecycle/LiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/LiveData<",
            "Lcom/gunes/tv/PlayerState;",
            ">;"
        }
    .end annotation
.end field

.field private providerId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    .line 28
    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v0}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->_playerState:Landroidx/lifecycle/MutableLiveData;

    .line 29
    check-cast v0, Landroidx/lifecycle/LiveData;

    iput-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->playerState:Landroidx/lifecycle/LiveData;

    return-void
.end method

.method public static synthetic load$default(Lcom/gunes/tv/PlayerViewModel;Lcom/gunes/tv/ChannelGenerator;Ljava/util/HashMap;ZLjava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 31
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/PlayerViewModel;->load(Lcom/gunes/tv/ChannelGenerator;Ljava/util/HashMap;ZLjava/lang/String;)V

    return-void
.end method

.method private final loadCurrentChannel()V
    .locals 3

    .line 44
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->_playerState:Landroidx/lifecycle/MutableLiveData;

    sget-object v1, Lcom/gunes/tv/PlayerState$Loading;->INSTANCE:Lcom/gunes/tv/PlayerState$Loading;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    .line 45
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->generator:Lcom/gunes/tv/ChannelGenerator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelGenerator;->getCurrent()Lcom/gunes/tv/Channel;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 47
    iget-object v1, p0, Lcom/gunes/tv/PlayerViewModel;->_playerState:Landroidx/lifecycle/MutableLiveData;

    new-instance v2, Lcom/gunes/tv/PlayerState$Content;

    invoke-direct {v2, v0}, Lcom/gunes/tv/PlayerState$Content;-><init>(Lcom/gunes/tv/Channel;)V

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    return-void

    .line 49
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->_playerState:Landroidx/lifecycle/MutableLiveData;

    new-instance v1, Lcom/gunes/tv/PlayerState$Error;

    const-string v2, "Oynat\u0131lacak kanal bulunamad\u0131."

    invoke-direct {v1, v2}, Lcom/gunes/tv/PlayerState$Error;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final clearLastPlayedChannelId()V
    .locals 1

    const/4 v0, 0x0

    .line 79
    iput-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->lastPlayedChannelId:Ljava/lang/String;

    return-void
.end method

.method public final getChannelList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->generator:Lcom/gunes/tv/ChannelGenerator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelGenerator;->getChannels()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final getCurrentIndex()I
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->generator:Lcom/gunes/tv/ChannelGenerator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelGenerator;->getCurrentIndex()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final getCustomHeaders()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 16
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->customHeaders:Ljava/util/HashMap;

    return-object v0
.end method

.method public final getLastPlayedChannelId()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->lastPlayedChannelId:Ljava/lang/String;

    return-object v0
.end method

.method public final getPlayerState()Landroidx/lifecycle/LiveData;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/LiveData<",
            "Lcom/gunes/tv/PlayerState;",
            ">;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->playerState:Landroidx/lifecycle/LiveData;

    return-object v0
.end method

.method public final getProviderId()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->providerId:Ljava/lang/String;

    return-object v0
.end method

.method public final isRadio()Z
    .locals 1

    .line 18
    iget-boolean v0, p0, Lcom/gunes/tv/PlayerViewModel;->isRadio:Z

    return v0
.end method

.method public final load(Lcom/gunes/tv/ChannelGenerator;Ljava/util/HashMap;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelGenerator;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lcom/gunes/tv/PlayerViewModel;->generator:Lcom/gunes/tv/ChannelGenerator;

    .line 33
    iput-object p2, p0, Lcom/gunes/tv/PlayerViewModel;->customHeaders:Ljava/util/HashMap;

    .line 34
    iput-boolean p3, p0, Lcom/gunes/tv/PlayerViewModel;->isRadio:Z

    .line 35
    iput-object p4, p0, Lcom/gunes/tv/PlayerViewModel;->providerId:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 38
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelGenerator;->getCurrent()Lcom/gunes/tv/Channel;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/gunes/tv/PlayerViewModel;->lastPlayedChannelId:Ljava/lang/String;

    .line 40
    invoke-direct {p0}, Lcom/gunes/tv/PlayerViewModel;->loadCurrentChannel()V

    return-void
.end method

.method public final next()V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->generator:Lcom/gunes/tv/ChannelGenerator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelGenerator;->next()V

    .line 55
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/PlayerViewModel;->loadCurrentChannel()V

    return-void
.end method

.method public final playChannelAtIndex(I)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->generator:Lcom/gunes/tv/ChannelGenerator;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/gunes/tv/ChannelGenerator;->goTo(I)V

    .line 65
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/PlayerViewModel;->loadCurrentChannel()V

    return-void
.end method

.method public final prev()V
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/gunes/tv/PlayerViewModel;->generator:Lcom/gunes/tv/ChannelGenerator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelGenerator;->prev()V

    .line 60
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/PlayerViewModel;->loadCurrentChannel()V

    return-void
.end method
