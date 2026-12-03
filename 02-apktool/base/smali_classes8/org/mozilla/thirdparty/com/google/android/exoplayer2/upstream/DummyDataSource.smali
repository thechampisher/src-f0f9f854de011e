.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;
.super Ljava/lang/Object;
.source "DummyDataSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;


# static fields
.field public static final FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

.field public static final INSTANCE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;


# direct methods
.method public static synthetic $r8$lambda$pFwkPy-6NvDqnb5u7eSg7Ikz_AI()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;
    .locals 1

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;-><init>()V

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 27
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;->INSTANCE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;

    .line 30
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DummyDataSource;->FACTORY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 0

    return-void
.end method

.method public close()V
    .locals 0

    return-void
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Dummy source"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public read([BII)I
    .locals 0

    .line 46
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method
