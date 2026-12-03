.class public interface abstract Landroidx/media3/cast/CastPlayer$TransferCallback;
.super Ljava/lang/Object;
.source "CastPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/CastPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "TransferCallback"
.end annotation


# static fields
.field public static final DEFAULT:Landroidx/media3/cast/CastPlayer$TransferCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 64
    new-instance v0, Landroidx/media3/cast/DefaultCastPlayerTransferCallback;

    invoke-direct {v0}, Landroidx/media3/cast/DefaultCastPlayerTransferCallback;-><init>()V

    sput-object v0, Landroidx/media3/cast/CastPlayer$TransferCallback;->DEFAULT:Landroidx/media3/cast/CastPlayer$TransferCallback;

    return-void
.end method


# virtual methods
.method public abstract transferState(Landroidx/media3/common/Player;Landroidx/media3/common/Player;)V
.end method
