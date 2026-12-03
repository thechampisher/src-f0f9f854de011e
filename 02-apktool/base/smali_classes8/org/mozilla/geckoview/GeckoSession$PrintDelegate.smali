.class public interface abstract Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PrintDelegate"
.end annotation


# virtual methods
.method public onPrint(Ljava/io/InputStream;)V
    .locals 0

    return-void
.end method

.method public onPrint(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    return-void
.end method

.method public onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method
