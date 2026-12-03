.class public final Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;
.super Ljava/lang/Object;
.source "VoiceSearchRecognizer.kt"

# interfaces
.implements Landroid/speech/RecognitionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VoiceSearchRecognizer;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0007*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0003H\u0016J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0016J\u0008\u0010\r\u001a\u00020\u0003H\u0016J\u0010\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0016J\u0012\u0010\u0011\u001a\u00020\u00032\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0013\u001a\u00020\u00032\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0005H\u0016J\u001a\u0010\u0015\u001a\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u00102\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u0017"
    }
    d2 = {
        "com/gunes/tv/VoiceSearchRecognizer$listener$1",
        "Landroid/speech/RecognitionListener;",
        "onReadyForSpeech",
        "",
        "params",
        "Landroid/os/Bundle;",
        "onBeginningOfSpeech",
        "onRmsChanged",
        "rmsdB",
        "",
        "onBufferReceived",
        "buffer",
        "",
        "onEndOfSpeech",
        "onError",
        "error",
        "",
        "onResults",
        "results",
        "onPartialResults",
        "partialResults",
        "onEvent",
        "eventType",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gunes/tv/VoiceSearchRecognizer;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VoiceSearchRecognizer;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBeginningOfSpeech()V
    .locals 0

    return-void
.end method

.method public onBufferReceived([B)V
    .locals 0

    return-void
.end method

.method public onEndOfSpeech()V
    .locals 4

    .line 71
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getBestQuery$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getHandler$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getStopRunnable$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 73
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getHandler$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getStopRunnable$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onError(I)V
    .locals 4

    .line 78
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getTag$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getBestQuery$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Voice recognizer error="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " bestQuery="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getBestQuery$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 80
    iget-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$finishWithBestQuery(Lcom/gunes/tv/VoiceSearchRecognizer;)V

    return-void

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$cleanup(Lcom/gunes/tv/VoiceSearchRecognizer;)V

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_1

    const/16 v0, 0x9

    if-eq p1, v0, :cond_1

    return-void

    .line 87
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getOnUnavailable$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Lkotlin/jvm/functions/Function0;

    move-result-object p1

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public onEvent(ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onPartialResults(Landroid/os/Bundle;)V
    .locals 3

    .line 105
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0, p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$extractQuery(Lcom/gunes/tv/VoiceSearchRecognizer;Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p1

    .line 106
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 108
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0, p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$setBestQuery$p(Lcom/gunes/tv/VoiceSearchRecognizer;Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getOnQuery$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Lkotlin/jvm/functions/Function2;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    iget-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getHandler$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getStopRunnable$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 111
    iget-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getHandler$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getStopRunnable$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x384

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onReadyForSpeech(Landroid/os/Bundle;)V
    .locals 1

    .line 63
    iget-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getTag$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Voice recognizer is ready"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onResults(Landroid/os/Bundle;)V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0, p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$extractQuery(Lcom/gunes/tv/VoiceSearchRecognizer;Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p1

    .line 94
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    iget-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$finishWithBestQuery(Lcom/gunes/tv/VoiceSearchRecognizer;)V

    return-void

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0, p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$setBestQuery$p(Lcom/gunes/tv/VoiceSearchRecognizer;Ljava/lang/String;)V

    .line 100
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$getOnQuery$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Lkotlin/jvm/functions/Function2;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    iget-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;->this$0:Lcom/gunes/tv/VoiceSearchRecognizer;

    invoke-static {p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->access$cleanup(Lcom/gunes/tv/VoiceSearchRecognizer;)V

    return-void
.end method

.method public onRmsChanged(F)V
    .locals 0

    return-void
.end method
