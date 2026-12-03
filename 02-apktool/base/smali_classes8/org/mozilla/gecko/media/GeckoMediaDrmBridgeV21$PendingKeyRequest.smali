.class Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;
.super Ljava/lang/Object;
.source "GeckoMediaDrmBridgeV21.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PendingKeyRequest"
.end annotation


# instance fields
.field public final mData:[B

.field public final mMimeType:Ljava/lang/String;

.field public final mSession:Ljava/nio/ByteBuffer;


# direct methods
.method private constructor <init>(Ljava/nio/ByteBuffer;[BLjava/lang/String;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;->mSession:Ljava/nio/ByteBuffer;

    .line 89
    iput-object p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;->mData:[B

    .line 90
    iput-object p3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;->mMimeType:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/nio/ByteBuffer;[BLjava/lang/String;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;-><init>(Ljava/nio/ByteBuffer;[BLjava/lang/String;)V

    return-void
.end method
