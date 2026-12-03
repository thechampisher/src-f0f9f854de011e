.class public Lorg/vosk/TextProcessor;
.super Lcom/sun/jna/PointerType;
.source "TextProcessor.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Lcom/sun/jna/PointerType;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-static {p1, p2}, Lorg/vosk/LibVosk;->vosk_text_processor_new(Ljava/lang/String;Ljava/lang/String;)Lcom/sun/jna/Pointer;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sun/jna/PointerType;-><init>(Lcom/sun/jna/Pointer;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 15
    invoke-virtual {p0}, Lorg/vosk/TextProcessor;->getPointer()Lcom/sun/jna/Pointer;

    move-result-object v0

    invoke-static {v0}, Lorg/vosk/LibVosk;->vosk_text_processor_free(Lcom/sun/jna/Pointer;)V

    return-void
.end method

.method public itn(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lorg/vosk/TextProcessor;->getPointer()Lcom/sun/jna/Pointer;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/vosk/LibVosk;->vosk_text_processor_itn(Lcom/sun/jna/Pointer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
