.class final synthetic Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "AddChannelListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddChannelListFragment;->setupStandardButtons()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1018
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $activity:Lcom/gunes/tv/MainActivity;

.field final synthetic $epg:Ljava/lang/String;

.field final synthetic $finalUrl:Ljava/lang/String;

.field final synthetic $name:Ljava/lang/String;

.field final synthetic $org:Ljava/lang/String;

.field final synthetic $poster:Ljava/lang/String;

.field final synthetic $ref:Ljava/lang/String;

.field final synthetic $ua:Ljava/lang/String;

.field final synthetic this$0:Lcom/gunes/tv/AddChannelListFragment;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$name:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$finalUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$ua:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$ref:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$org:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$activity:Lcom/gunes/tv/MainActivity;

    iput-object p7, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    iput-object p8, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$poster:Ljava/lang/String;

    iput-object p9, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$epg:Ljava/lang/String;

    const-class p3, Lkotlin/jvm/internal/Intrinsics$Kotlin;

    const-string/jumbo p5, "setupStandardButtons$lambda$4$saveAsNormalJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;)V"

    const/4 p6, 0x0

    const/4 p2, 0x0

    const-string/jumbo p4, "saveAsNormalJson"

    move-object p1, p0

    invoke-direct/range {p1 .. p6}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 810
    invoke-virtual {p0}, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 9

    .line 810
    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$name:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$finalUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$ua:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$ref:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$org:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$activity:Lcom/gunes/tv/MainActivity;

    iget-object v6, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    iget-object v7, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$poster:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/AddChannelListFragment$setupStandardButtons$4$1;->$epg:Ljava/lang/String;

    invoke-static/range {v0 .. v8}, Lcom/gunes/tv/AddChannelListFragment;->access$setupStandardButtons$lambda$4$saveAsNormalJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
