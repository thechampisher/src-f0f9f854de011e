.class public Lorg/mozilla/geckoview/ContentBlocking$CookieBannerMode;
.super Ljava/lang/Object;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CookieBannerMode"
.end annotation


# static fields
.field public static final COOKIE_BANNER_MODE_DISABLED:I = 0x0

.field public static final COOKIE_BANNER_MODE_REJECT:I = 0x1

.field public static final COOKIE_BANNER_MODE_REJECT_OR_ACCEPT:I = 0x2


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 1970
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
