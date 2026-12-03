.class public final synthetic Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lokhttp3/Call;


# direct methods
.method public synthetic constructor <init>(Lokhttp3/Call;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda1;->f$0:Lokhttp3/Call;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda1;->f$0:Lokhttp3/Call;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->$r8$lambda$K6YsggwNzEoquFybkzWMEs0wO08(Lokhttp3/Call;Ljava/lang/Throwable;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
