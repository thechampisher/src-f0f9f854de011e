.class Lorg/conscrypt/metrics/StatsLogImpl$Holder;
.super Ljava/lang/Object;
.source "StatsLogImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/metrics/StatsLogImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final INSTANCE:Lorg/conscrypt/metrics/StatsLogImpl;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 77
    new-instance v0, Lorg/conscrypt/metrics/StatsLogImpl;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/conscrypt/metrics/StatsLogImpl;-><init>(Lorg/conscrypt/metrics/StatsLogImpl$1;)V

    sput-object v0, Lorg/conscrypt/metrics/StatsLogImpl$Holder;->INSTANCE:Lorg/conscrypt/metrics/StatsLogImpl;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$200()Lorg/conscrypt/metrics/StatsLogImpl;
    .locals 1

    .line 76
    sget-object v0, Lorg/conscrypt/metrics/StatsLogImpl$Holder;->INSTANCE:Lorg/conscrypt/metrics/StatsLogImpl;

    return-object v0
.end method
