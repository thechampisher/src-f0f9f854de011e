.class public Lorg/conscrypt/EchOptions;
.super Ljava/lang/Object;
.source "EchOptions.java"


# instance fields
.field private final configList:[B

.field private final enableGrease:Z


# direct methods
.method constructor <init>([BZ)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lorg/conscrypt/EchOptions;->configList:[B

    .line 26
    iput-boolean p2, p0, Lorg/conscrypt/EchOptions;->enableGrease:Z

    return-void
.end method


# virtual methods
.method public getConfigList()[B
    .locals 1

    .line 30
    iget-object v0, p0, Lorg/conscrypt/EchOptions;->configList:[B

    return-object v0
.end method

.method public isGreaseEnabled()Z
    .locals 1

    .line 34
    iget-boolean v0, p0, Lorg/conscrypt/EchOptions;->enableGrease:Z

    return v0
.end method
