.class public final Lcom/gunes/tv/MediaControlReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MediaControlReceiver.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001c\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0016\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/gunes/tv/MediaControlReceiver;",
        "Landroid/content/BroadcastReceiver;",
        "<init>",
        "()V",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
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


# static fields
.field public static final $stable:I = 0x8


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 17

    if-eqz p1, :cond_6

    if-nez p2, :cond_0

    goto/16 :goto_0

    .line 13
    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Eylem al\u0131nd\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaControlReceiver"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "com.gunes.tv.ACTION_STOP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 23
    :cond_1
    sget-object v1, Lcom/gunes/tv/PlayerService;->Companion:Lcom/gunes/tv/PlayerService$Companion;

    const/16 v7, 0x1c

    const/4 v8, 0x0

    const-string v3, "com.gunes.tv.ACTION_STOP"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/PlayerService$Companion;->controlPlayer$default(Lcom/gunes/tv/PlayerService$Companion;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 15
    :sswitch_1
    const-string v1, "com.gunes.tv.ACTION_PREV"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 29
    :cond_2
    sget-object v9, Lcom/gunes/tv/PlayerService;->Companion:Lcom/gunes/tv/PlayerService$Companion;

    const/16 v15, 0x1c

    const/16 v16, 0x0

    const-string v11, "com.gunes.tv.ACTION_PREV"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v10, p1

    invoke-static/range {v9 .. v16}, Lcom/gunes/tv/PlayerService$Companion;->controlPlayer$default(Lcom/gunes/tv/PlayerService$Companion;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 15
    :sswitch_2
    const-string v1, "com.gunes.tv.ACTION_PLAY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 17
    :cond_3
    sget-object v9, Lcom/gunes/tv/PlayerService;->Companion:Lcom/gunes/tv/PlayerService$Companion;

    const/16 v15, 0x1c

    const/16 v16, 0x0

    const-string v11, "com.gunes.tv.ACTION_PLAY"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v10, p1

    invoke-static/range {v9 .. v16}, Lcom/gunes/tv/PlayerService$Companion;->controlPlayer$default(Lcom/gunes/tv/PlayerService$Companion;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 15
    :sswitch_3
    const-string v1, "com.gunes.tv.ACTION_NEXT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    .line 26
    :cond_4
    sget-object v9, Lcom/gunes/tv/PlayerService;->Companion:Lcom/gunes/tv/PlayerService$Companion;

    const/16 v15, 0x1c

    const/16 v16, 0x0

    const-string v11, "com.gunes.tv.ACTION_NEXT"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v10, p1

    invoke-static/range {v9 .. v16}, Lcom/gunes/tv/PlayerService$Companion;->controlPlayer$default(Lcom/gunes/tv/PlayerService$Companion;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 15
    :sswitch_4
    const-string v1, "com.gunes.tv.ACTION_PAUSE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    .line 20
    :cond_5
    sget-object v9, Lcom/gunes/tv/PlayerService;->Companion:Lcom/gunes/tv/PlayerService$Companion;

    const/16 v15, 0x1c

    const/16 v16, 0x0

    const-string v11, "com.gunes.tv.ACTION_PAUSE"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v10, p1

    invoke-static/range {v9 .. v16}, Lcom/gunes/tv/PlayerService$Companion;->controlPlayer$default(Lcom/gunes/tv/PlayerService$Companion;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    :cond_6
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x5baaaa34 -> :sswitch_4
        -0x558a7bc3 -> :sswitch_3
        -0x55897b82 -> :sswitch_2
        -0x55896483 -> :sswitch_1
        -0x5587feb4 -> :sswitch_0
    .end sparse-switch
.end method
