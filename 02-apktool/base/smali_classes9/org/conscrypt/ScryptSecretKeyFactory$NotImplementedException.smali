.class Lorg/conscrypt/ScryptSecretKeyFactory$NotImplementedException;
.super Ljava/lang/RuntimeException;
.source "ScryptSecretKeyFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/ScryptSecretKeyFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NotImplementedException"
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x6ba0d7d2c5563424L


# direct methods
.method constructor <init>()V
    .locals 1

    .line 122
    const-string v0, "Not implemented"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-void
.end method
