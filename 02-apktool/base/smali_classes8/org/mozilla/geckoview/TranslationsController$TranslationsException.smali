.class public Lorg/mozilla/geckoview/TranslationsController$TranslationsException;
.super Ljava/lang/Exception;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TranslationsException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$TranslationsException$Code;
    }
.end annotation


# static fields
.field public static final ERROR_COULD_NOT_LOAD_LANGUAGES:I = -0x5

.field public static final ERROR_COULD_NOT_RESTORE:I = -0x4

.field public static final ERROR_COULD_NOT_TRANSLATE:I = -0x3

.field public static final ERROR_ENGINE_NOT_SUPPORTED:I = -0x2

.field public static final ERROR_LANGUAGE_NOT_SUPPORTED:I = -0x6

.field public static final ERROR_MODEL_COULD_NOT_DELETE:I = -0x8

.field public static final ERROR_MODEL_COULD_NOT_DOWNLOAD:I = -0x9

.field public static final ERROR_MODEL_COULD_NOT_RETRIEVE:I = -0x7

.field public static final ERROR_MODEL_DOWNLOAD_REQUIRED:I = -0xb

.field public static final ERROR_MODEL_LANGUAGE_REQUIRED:I = -0xa

.field public static final ERROR_UNKNOWN:I = -0x1


# instance fields
.field public final code:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 1319
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1320
    iput p1, p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;->code:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1379
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TranslationsException: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
