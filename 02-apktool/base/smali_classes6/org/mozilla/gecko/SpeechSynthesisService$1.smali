.class Lorg/mozilla/gecko/SpeechSynthesisService$1;
.super Ljava/lang/Object;
.source "SpeechSynthesisService.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/SpeechSynthesisService;->initSynthInternal()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInit(I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 48
    const-string p1, "GeckoSpeechSynthesis"

    const-string v0, "Failed to initialize TextToSpeech"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 52
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smsetUtteranceListener()V

    .line 53
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smregisterVoicesByLocale()V

    return-void
.end method
