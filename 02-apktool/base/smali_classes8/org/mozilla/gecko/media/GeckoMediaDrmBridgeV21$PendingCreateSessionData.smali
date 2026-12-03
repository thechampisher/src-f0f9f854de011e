.class Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;
.super Ljava/lang/Object;
.source "GeckoMediaDrmBridgeV21.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PendingCreateSessionData"
.end annotation


# instance fields
.field public final mInitData:[B

.field public final mMimeType:Ljava/lang/String;

.field public final mPromiseId:I

.field public final mToken:I


# direct methods
.method private constructor <init>(II[BLjava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;->mToken:I

    .line 76
    iput p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;->mPromiseId:I

    .line 77
    iput-object p3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;->mInitData:[B

    .line 78
    iput-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;->mMimeType:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(II[BLjava/lang/String;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingCreateSessionData;-><init>(II[BLjava/lang/String;)V

    return-void
.end method
