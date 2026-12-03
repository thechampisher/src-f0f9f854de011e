.class public final synthetic Lcom/gunes/tv/DrawerFavoriteAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Lcom/gunes/tv/Channel;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-static {p1, p2}, Lcom/gunes/tv/DrawerFavoriteAdapter;->$r8$lambda$mSxWTykfdVn-q96CzKAwqPKeta4(Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
