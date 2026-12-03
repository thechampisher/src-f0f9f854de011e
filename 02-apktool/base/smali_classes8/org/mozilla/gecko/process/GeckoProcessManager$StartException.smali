.class Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;
.super Ljava/lang/RuntimeException;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StartException"
.end annotation


# instance fields
.field public final errorCode:I


# direct methods
.method public constructor <init>(II)V
    .locals 2

    .line 888
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not start process, errorCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " PID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 889
    iput p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;->errorCode:I

    return-void
.end method
