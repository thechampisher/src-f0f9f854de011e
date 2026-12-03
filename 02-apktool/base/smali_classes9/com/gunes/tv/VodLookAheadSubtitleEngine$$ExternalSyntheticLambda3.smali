.class public final synthetic Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

.field public final synthetic f$1:Lkotlinx/coroutines/channels/Channel;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlinx/coroutines/channels/Channel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iput-object p2, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda3;->f$1:Lkotlinx/coroutines/channels/Channel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iget-object v1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$$ExternalSyntheticLambda3;->f$1:Lkotlinx/coroutines/channels/Channel;

    check-cast p1, Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->$r8$lambda$13t-YA_3HCmdX3Ou0AuvfyUnffQ(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlinx/coroutines/channels/Channel;Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
