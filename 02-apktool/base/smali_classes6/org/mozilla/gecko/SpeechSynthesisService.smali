.class public Lorg/mozilla/gecko/SpeechSynthesisService;
.super Ljava/lang/Object;
.source "SpeechSynthesisService.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoSpeechSynthesis"

.field private static sTTS:Ljava/lang/Object;


# direct methods
.method static bridge synthetic -$$Nest$smdispatchBoundary(Ljava/lang/String;II)V
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchBoundary(Ljava/lang/String;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchEnd(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchEnd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchError(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchError(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchStart(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchStart(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdoneRegisteringVoices()V
    .locals 0

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->doneRegisteringVoices()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetAvailableLanguages()Ljava/util/Set;
    .locals 1

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getAvailableLanguages()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetTTS()Landroid/speech/tts/TextToSpeech;
    .locals 1

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smregisterVoice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/SpeechSynthesisService;->registerVoice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smregisterVoicesByLocale()V
    .locals 0

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->registerVoicesByLocale()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsetUtteranceListener()V
    .locals 0

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->setUtteranceListener()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native dispatchBoundary(Ljava/lang/String;II)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native dispatchEnd(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native dispatchError(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native dispatchStart(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native doneRegisteringVoices()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static getAvailableLanguages()Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation

    .line 95
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getAvailableLanguages()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 100
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 101
    invoke-static {}, Ljava/util/Locale;->getAvailableLocales()[Ljava/util/Locale;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 102
    invoke-virtual {v4}, Ljava/util/Locale;->getVariant()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/speech/tts/TextToSpeech;->isLanguageAvailable(Ljava/util/Locale;)I

    move-result v5

    if-lez v5, :cond_1

    .line 103
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static getTTS()Landroid/speech/tts/TextToSpeech;
    .locals 1

    .line 59
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    check-cast v0, Landroid/speech/tts/TextToSpeech;

    return-object v0
.end method

.method public static initSynth()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 30
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->initSynthInternal()V

    return-void
.end method

.method private static initSynthInternal()V
    .locals 3

    .line 35
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-void

    .line 39
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 41
    new-instance v1, Landroid/speech/tts/TextToSpeech;

    new-instance v2, Lorg/mozilla/gecko/SpeechSynthesisService$1;

    invoke-direct {v2}, Lorg/mozilla/gecko/SpeechSynthesisService$1;-><init>()V

    invoke-direct {v1, v0, v2}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    sput-object v1, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    return-void
.end method

.method private static native registerVoice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static registerVoicesByLocale()V
    .locals 1

    .line 63
    new-instance v0, Lorg/mozilla/gecko/SpeechSynthesisService$2;

    invoke-direct {v0}, Lorg/mozilla/gecko/SpeechSynthesisService$2;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->postToBackgroundThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static setUtteranceListener()V
    .locals 2

    .line 156
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 157
    const-string v0, "GeckoSpeechSynthesis"

    const-string v1, "TextToSpeech is not initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 161
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/SpeechSynthesisService$3;

    invoke-direct {v1}, Lorg/mozilla/gecko/SpeechSynthesisService$3;-><init>()V

    .line 162
    invoke-virtual {v0, v1}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I

    return-void
.end method

.method public static speak(Ljava/lang/String;Ljava/lang/String;FFF)Ljava/lang/String;
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 124
    new-instance v6, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {v6, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 125
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 126
    invoke-static/range {v0 .. v6}, Lorg/mozilla/gecko/SpeechSynthesisService;->speakInternal(Ljava/lang/String;Ljava/lang/String;FFFLjava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 127
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v5

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static speakInternal(Ljava/lang/String;Ljava/lang/String;FFFLjava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 2

    .line 139
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 140
    const-string p0, "GeckoSpeechSynthesis"

    const-string p1, "TextToSpeech is not initialized"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 144
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 145
    const-string/jumbo v1, "volume"

    invoke-static {p4}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, v1, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    const-string/jumbo p4, "utteranceId"

    invoke-virtual {v0, p4, p5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    sget-object p4, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    check-cast p4, Landroid/speech/tts/TextToSpeech;

    .line 148
    new-instance p5, Ljava/util/Locale;

    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p5, p0}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p5}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 149
    invoke-virtual {p4, p2}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    .line 150
    invoke-virtual {p4, p3}, Landroid/speech/tts/TextToSpeech;->setPitch(F)I

    const/4 p0, 0x0

    .line 151
    invoke-virtual {p4, p1, p0, v0}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/String;ILjava/util/HashMap;)I

    move-result p1

    if-nez p1, :cond_1

    const/4 p0, 0x1

    .line 152
    :cond_1
    invoke-virtual {p6, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public static stop()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 210
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->stopInternal()V

    return-void
.end method

.method private static stopInternal()V
    .locals 2

    .line 215
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 216
    const-string v0, "GeckoSpeechSynthesis"

    const-string v1, "TextToSpeech is not initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 220
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    return-void
.end method
