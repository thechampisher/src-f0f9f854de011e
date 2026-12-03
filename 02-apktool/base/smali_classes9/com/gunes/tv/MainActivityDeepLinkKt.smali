.class public final Lcom/gunes/tv/MainActivityDeepLinkKt;
.super Ljava/lang/Object;
.source "MainActivityDeepLink.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/MainActivityDeepLinkKt$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityDeepLink.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityDeepLink.kt\ncom/gunes/tv/MainActivityDeepLinkKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,425:1\n1#2:426\n11561#3:427\n11896#3,3:428\n37#4,2:431\n*S KotlinDebug\n*F\n+ 1 MainActivityDeepLink.kt\ncom/gunes/tv/MainActivityDeepLinkKt\n*L\n135#1:427\n135#1:428,3\n136#1:431,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u001a\u0016\u0010\u0003\u001a\u00020\u0004*\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0001\u001a\u0016\u0010\u0008\u001a\u00020\t*\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0003\u001a\u001c\u0010\n\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u000cH\u0002\u001a\u0014\u0010\r\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000cH\u0003\u001a(\u0010\u000e\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u00102\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u0003\u001a0\u0010\u0012\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\u00142\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u0003\u001a\u001c\u0010\u0015\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u0016\u001a\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u0014H\u0002\u001a\u0014\u0010\u0017\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u0014H\u0002\u001a\u0010\u0010\u0018\u001a\u00020\u000c2\u0006\u0010\u0019\u001a\u00020\u000cH\u0000\u001a\u001e\u0010\u001a\u001a\u00020\u0010*\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u000c2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u0002\u001a\u0016\u0010\u001c\u001a\u0004\u0018\u00010\u0001*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000cH\u0002\u001a\u000c\u0010\u001d\u001a\u00020\u0001*\u00020\u0001H\u0002\u001a\u000c\u0010\u001e\u001a\u00020\u0001*\u00020\u0001H\u0002\u001a\u0014\u0010\u001f\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000cH\u0003\u001a\u0014\u0010 \u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000cH\u0003\u001a\u0014\u0010!\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000cH\u0003\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "TAG_DL",
        "",
        "TAG_EXTERNAL_OPEN",
        "handleDeepLinkIntent",
        "",
        "Lcom/gunes/tv/MainActivity;",
        "intent",
        "Landroid/content/Intent;",
        "handleExternalOpenIntent",
        "",
        "takeReadPermissionIfPossible",
        "uri",
        "Landroid/net/Uri;",
        "openExternalVideo",
        "showExternalSourceDestinationDialog",
        "kind",
        "Lcom/gunes/tv/ExternalOpenKind;",
        "customTitle",
        "importExternalSource",
        "destination",
        "Lcom/gunes/tv/ExternalSourceDestination;",
        "showExternalImportToast",
        "sourceName",
        "showImportedSourceSection",
        "unwrapAndSanitizeUri",
        "rawUri",
        "resolveExternalOpenKind",
        "intentType",
        "getExternalDisplayName",
        "toSourceTitle",
        "toSafeFileStem",
        "handleVodDeepLink",
        "handleChannelDeepLink",
        "handleWatchlistDeepLink",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final TAG_DL:Ljava/lang/String; = "DeepLink"

.field private static final TAG_EXTERNAL_OPEN:Ljava/lang/String; = "ExternalOpen"


# direct methods
.method public static synthetic $r8$lambda$9zHYJb_ouCh_Ki5FhE0Q_dECoh4(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/MainActivityDeepLinkKt;->showExternalSourceDestinationDialog$lambda$1(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static final synthetic access$getExternalDisplayName(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/gunes/tv/MainActivityDeepLinkKt;->getExternalDisplayName(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$showExternalImportToast(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/ExternalSourceDestination;)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/gunes/tv/MainActivityDeepLinkKt;->showExternalImportToast(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/ExternalSourceDestination;)V

    return-void
.end method

.method public static final synthetic access$showImportedSourceSection(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ExternalSourceDestination;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/gunes/tv/MainActivityDeepLinkKt;->showImportedSourceSection(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ExternalSourceDestination;)V

    return-void
.end method

.method public static final synthetic access$toSafeFileStem(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/gunes/tv/MainActivityDeepLinkKt;->toSafeFileStem(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$toSourceTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/gunes/tv/MainActivityDeepLinkKt;->toSourceTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final getExternalDisplayName(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)Ljava/lang/String;
    .locals 9

    .line 337
    const-string v0, "_display_name"

    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 338
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_1

    check-cast p0, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 339
    :try_start_1
    move-object p1, p0

    check-cast p1, Landroid/database/Cursor;

    .line 340
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 341
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    move-object p1, v1

    .line 339
    :goto_0
    :try_start_2
    invoke-static {p0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {p0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_1
    move-object p1, v1

    .line 337
    :goto_1
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object p0, v0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 343
    :goto_2
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_3

    :cond_2
    move-object v1, p0

    :goto_3
    check-cast v1, Ljava/lang/String;

    return-object v1
.end method

.method private static final handleChannelDeepLink(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)V
    .locals 28

    move-object/from16 v0, p1

    .line 391
    const-string v1, "channelId"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 392
    :cond_0
    const-string v1, "name"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, ""

    :cond_1
    move-object v4, v1

    .line 393
    const-string/jumbo v1, "url"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_2

    :goto_0
    return-void

    .line 394
    :cond_2
    const-string v1, "logo"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 402
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_3

    move-object v8, v0

    goto :goto_1

    :cond_3
    move-object v8, v1

    .line 396
    :goto_1
    new-instance v2, Lcom/gunes/tv/Channel;

    const-string v6, ""

    const/4 v7, 0x0

    const-string v9, ""

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const v26, 0x7fff80

    const/16 v27, 0x0

    invoke-direct/range {v2 .. v27}, Lcom/gunes/tv/Channel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 406
    new-instance v4, Lcom/gunes/tv/ChannelGenerator;

    const/4 v0, 0x1

    new-array v3, v0, [Lcom/gunes/tv/Channel;

    const/4 v5, 0x0

    aput-object v2, v3, v5

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-direct {v4, v2, v5}, Lcom/gunes/tv/ChannelGenerator;-><init>(Ljava/util/List;I)V

    .line 407
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/MainActivity;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object v3

    const/16 v8, 0x8

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v3 .. v9}, Lcom/gunes/tv/PlayerViewModel;->load$default(Lcom/gunes/tv/PlayerViewModel;Lcom/gunes/tv/ChannelGenerator;Ljava/util/HashMap;ZLjava/lang/String;ILjava/lang/Object;)V

    .line 409
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v2

    .line 410
    sget v3, Lcom/gunes/tv/R$id;->main_content:I

    sget-object v4, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    invoke-static {v4, v1, v0, v1}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstance$default(Lcom/gunes/tv/PlayerFragment$Companion;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    invoke-virtual {v2, v3, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 411
    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 412
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method public static final handleDeepLinkIntent(Lcom/gunes/tv/MainActivity;Landroid/content/Intent;)V
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-static {p0, p1}, Lcom/gunes/tv/MainActivityDeepLinkKt;->handleExternalOpenIntent(Lcom/gunes/tv/MainActivity;Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 46
    :cond_0
    const-string v0, "gunestv"

    const-string v1, "deep_link_uri"

    if-eqz p1, :cond_1

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_4

    :cond_1
    const/4 v2, 0x0

    if-eqz p1, :cond_3

    .line 47
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    move-object v3, v2

    :goto_0
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_3
    if-nez v2, :cond_4

    goto/16 :goto_1

    .line 50
    :cond_4
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 51
    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_1

    :cond_5
    if-eqz p1, :cond_6

    .line 53
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 55
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Deep link alindi: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DeepLink"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x348b34

    if-eq v0, v1, :cond_7

    goto :goto_1

    :cond_7
    const-string v0, "play"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 58
    invoke-virtual {v2}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p1

    const-string v0, "getPathSegments(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x10af8a13

    if-eq v0, v1, :cond_c

    const v1, 0x1c8cb

    if-eq v0, v1, :cond_a

    const v1, 0x2c0b7d03

    if-eq v0, v1, :cond_8

    goto :goto_1

    :cond_8
    const-string v0, "channel"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_1

    .line 60
    :cond_9
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0, v2}, Lcom/gunes/tv/MainActivityDeepLinkKt;->handleChannelDeepLink(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)V

    return-void

    .line 58
    :cond_a
    const-string/jumbo v0, "vod"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_1

    .line 59
    :cond_b
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0, v2}, Lcom/gunes/tv/MainActivityDeepLinkKt;->handleVodDeepLink(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)V

    return-void

    .line 58
    :cond_c
    const-string/jumbo v0, "watchlist"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_1

    .line 61
    :cond_d
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0, v2}, Lcom/gunes/tv/MainActivityDeepLinkKt;->handleWatchlistDeepLink(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)V

    :cond_e
    :goto_1
    return-void
.end method

.method private static final handleExternalOpenIntent(Lcom/gunes/tv/MainActivity;Landroid/content/Intent;)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 68
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const-string v2, "android.intent.action.VIEW"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 69
    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_2

    return v2

    .line 70
    :cond_2
    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    const-string v4, "gunestv"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    return v2

    .line 72
    :cond_3
    invoke-static {v1}, Lcom/gunes/tv/MainActivityDeepLinkKt;->unwrapAndSanitizeUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v3

    .line 74
    const-string v4, "custom_title"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    move-object v0, v4

    .line 75
    :cond_4
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "|"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 76
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getLastHandledExternalOpenIntentSignature$app_release()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_5

    return v6

    .line 77
    :cond_5
    invoke-virtual {p0, v4}, Lcom/gunes/tv/MainActivity;->setLastHandledExternalOpenIntentSignature$app_release(Ljava/lang/String;)V

    .line 79
    invoke-static {p0, p1, v3}, Lcom/gunes/tv/MainActivityDeepLinkKt;->takeReadPermissionIfPossible(Lcom/gunes/tv/MainActivity;Landroid/content/Intent;Landroid/net/Uri;)V

    .line 81
    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v3, v4}, Lcom/gunes/tv/MainActivityDeepLinkKt;->resolveExternalOpenKind(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Ljava/lang/String;)Lcom/gunes/tv/ExternalOpenKind;

    move-result-object v4

    .line 82
    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object p1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "External open: rawUri="

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " uri="

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " type="

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " kind="

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " customTitle="

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ExternalOpen"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    sget-object p1, Lcom/gunes/tv/MainActivityDeepLinkKt$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v4}, Lcom/gunes/tv/ExternalOpenKind;->ordinal()I

    move-result v1

    aget p1, p1, v1

    if-eq p1, v6, :cond_9

    const/4 v1, 0x2

    if-eq p1, v1, :cond_8

    const/4 v1, 0x3

    if-eq p1, v1, :cond_7

    const/4 v1, 0x4

    if-eq p1, v1, :cond_7

    const/4 v0, 0x5

    if-ne p1, v0, :cond_6

    .line 99
    check-cast p0, Landroid/content/Context;

    sget p1, Lcom/gunes/tv/R$string;->toast_external_file_type_unsupported:I

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 84
    :cond_6
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 95
    :cond_7
    invoke-static {p0, v3, v4, v0}, Lcom/gunes/tv/MainActivityDeepLinkKt;->showExternalSourceDestinationDialog(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;)V

    goto :goto_1

    .line 90
    :cond_8
    invoke-virtual {p0, v3}, Lcom/gunes/tv/MainActivity;->openSettings(Landroid/net/Uri;)V

    goto :goto_1

    .line 86
    :cond_9
    invoke-static {p0, v3}, Lcom/gunes/tv/MainActivityDeepLinkKt;->openExternalVideo(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)V

    :goto_1
    return v6
.end method

.method private static final handleVodDeepLink(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)V
    .locals 13

    .line 359
    const-string/jumbo v0, "sourceId"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 360
    const-string/jumbo v0, "streamId"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 361
    :cond_0
    const-string/jumbo v0, "startMs"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {p1}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    :goto_0
    move-wide v5, v0

    .line 363
    move-object p1, p0

    check-cast p1, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {p1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;

    const/4 v7, 0x0

    move-object v3, p0

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/MainActivity;IJLkotlin/coroutines/Continuation;)V

    move-object v10, v1

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/4 v9, 0x0

    move-object v7, p1

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    :goto_1
    return-void
.end method

.method private static final handleWatchlistDeepLink(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)V
    .locals 3

    .line 417
    const-string/jumbo v0, "sourceId"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 418
    const-string/jumbo v1, "streamId"

    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 420
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 421
    sget v1, Lcom/gunes/tv/R$id;->main_content:I

    sget-object v2, Lcom/gunes/tv/VodDetailFragment;->Companion:Lcom/gunes/tv/VodDetailFragment$Companion;

    invoke-virtual {v2, v0, p1}, Lcom/gunes/tv/VodDetailFragment$Companion;->newInstance(ILjava/lang/String;)Lcom/gunes/tv/VodDetailFragment;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {p0, v1, p1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    const/4 p1, 0x0

    .line 422
    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 423
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    :cond_1
    :goto_0
    return-void
.end method

.method private static final importExternalSource(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Lcom/gunes/tv/ExternalSourceDestination;Ljava/lang/String;)V
    .locals 10

    .line 157
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1;

    const/4 v9, 0x0

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    move-object v4, p4

    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Lcom/gunes/tv/ExternalSourceDestination;Lkotlin/coroutines/Continuation;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method static synthetic importExternalSource$default(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Lcom/gunes/tv/ExternalSourceDestination;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 151
    :cond_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/MainActivityDeepLinkKt;->importExternalSource(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Lcom/gunes/tv/ExternalSourceDestination;Ljava/lang/String;)V

    return-void
.end method

.method private static final openExternalVideo(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)V
    .locals 24

    .line 117
    invoke-static/range {p0 .. p1}, Lcom/gunes/tv/MainActivityDeepLinkKt;->getExternalDisplayName(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 118
    invoke-static {v0}, Lcom/gunes/tv/MainActivityDeepLinkKt;->toSourceTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 119
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    move-object/from16 v2, p0

    goto :goto_1

    .line 120
    :cond_1
    sget v0, Lcom/gunes/tv/R$string;->ui_tek_link_oynatma:I

    move-object/from16 v2, p0

    invoke-virtual {v2, v0}, Lcom/gunes/tv/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "getString(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1
    move-object v6, v0

    .line 122
    invoke-virtual {v2}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 123
    sget v2, Lcom/gunes/tv/R$id;->main_content:I

    sget-object v4, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v3, "toString(...)"

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const v22, 0xfffc

    const/16 v23, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v4 .. v23}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstanceForDirectMedia$default(Lcom/gunes/tv/PlayerFragment$Companion;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 124
    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private static final resolveExternalOpenKind(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Ljava/lang/String;)Lcom/gunes/tv/ExternalOpenKind;
    .locals 17

    .line 300
    invoke-static/range {p1 .. p1}, Lcom/gunes/tv/MainActivityDeepLinkKt;->unwrapAndSanitizeUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    if-nez p2, :cond_0

    .line 301
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object/from16 v1, p2

    :goto_0
    const-string v2, ""

    if-nez v1, :cond_1

    move-object v1, v2

    :cond_1
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "ROOT"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v5, p0

    .line 302
    invoke-static {v5, v0}, Lcom/gunes/tv/MainActivityDeepLinkKt;->getExternalDisplayName(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_2

    move-object v5, v2

    .line 303
    :cond_2
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_3

    move-object v6, v2

    .line 304
    :cond_3
    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .line 305
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const/16 v10, 0x2e

    .line 306
    invoke-static {v8, v10, v2}, Lkotlin/text/StringsKt;->substringAfterLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 307
    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_5

    goto :goto_1

    :cond_5
    move-object v8, v9

    :goto_1
    if-eqz v8, :cond_4

    goto :goto_2

    :cond_6
    move-object v8, v9

    :goto_2
    if-eqz v8, :cond_7

    .line 309
    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    move-object v4, v9

    :goto_3
    if-nez v4, :cond_8

    goto :goto_4

    :cond_8
    move-object v2, v4

    .line 313
    :goto_4
    const-string v3, "gunesbackup"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->BACKUP:Lcom/gunes/tv/ExternalOpenKind;

    return-object v0

    .line 314
    :cond_9
    const-string/jumbo v3, "zip"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    check-cast v5, Ljava/lang/CharSequence;

    const-string v3, "gunes"

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v7, 0x1

    invoke-static {v5, v4, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_a

    check-cast v6, Ljava/lang/CharSequence;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v6, v3, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 315
    :cond_a
    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->BACKUP:Lcom/gunes/tv/ExternalOpenKind;

    return-object v0

    .line 316
    :cond_b
    const-string v3, "m3u"

    const-string v4, "m3u8"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->M3U:Lcom/gunes/tv/ExternalOpenKind;

    return-object v0

    .line 317
    :cond_c
    const-string v3, "json"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->JSON:Lcom/gunes/tv/ExternalOpenKind;

    return-object v0

    .line 324
    :cond_d
    const-string v15, "audio/m3u"

    .line 325
    const-string v16, "audio/x-m3u"

    const-string v10, "application/vnd.apple.mpegurl"

    const-string v11, "application/x-mpegurl"

    const-string v12, "application/mpegurl"

    const-string v13, "audio/mpegurl"

    const-string v14, "audio/x-mpegurl"

    filled-new-array/range {v10 .. v16}, [Ljava/lang/String;

    move-result-object v3

    .line 318
    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 326
    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->M3U:Lcom/gunes/tv/ExternalOpenKind;

    return-object v0

    .line 327
    :cond_e
    const-string v3, "application/json"

    const-string/jumbo v4, "text/json"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->JSON:Lcom/gunes/tv/ExternalOpenKind;

    return-object v0

    :cond_f
    const/4 v3, 0x0

    const/4 v4, 0x2

    .line 328
    const-string/jumbo v5, "video/"

    invoke-static {v1, v5, v3, v4, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->VIDEO:Lcom/gunes/tv/ExternalOpenKind;

    return-object v0

    .line 329
    :cond_10
    const-string v11, "mpg"

    const-string v12, "mpeg"

    const-string v3, "mp4"

    const-string v4, "mkv"

    const-string v5, "avi"

    const-string v6, "mov"

    const-string/jumbo v7, "webm"

    const-string v8, "m4v"

    const-string v9, "3gp"

    const-string/jumbo v10, "ts"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 330
    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->VIDEO:Lcom/gunes/tv/ExternalOpenKind;

    return-object v0

    .line 331
    :cond_11
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "http"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_5

    .line 332
    :cond_12
    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->UNSUPPORTED:Lcom/gunes/tv/ExternalOpenKind;

    return-object v0

    .line 331
    :cond_13
    :goto_5
    sget-object v0, Lcom/gunes/tv/ExternalOpenKind;->M3U:Lcom/gunes/tv/ExternalOpenKind;

    return-object v0
.end method

.method private static final showExternalImportToast(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/ExternalSourceDestination;)V
    .locals 2

    .line 241
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    .line 243
    sget v1, Lcom/gunes/tv/R$string;->toast_external_source_added_to_format:I

    .line 245
    invoke-virtual {p2}, Lcom/gunes/tv/ExternalSourceDestination;->getLabelRes()I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/gunes/tv/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 242
    invoke-virtual {p0, v1, p1}, Lcom/gunes/tv/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p1, 0x1

    .line 240
    invoke-static {v0, p0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 248
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final showExternalSourceDestinationDialog(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;)V
    .locals 6

    .line 134
    invoke-static {}, Lcom/gunes/tv/ExternalSourceDestination;->values()[Lcom/gunes/tv/ExternalSourceDestination;

    move-result-object v0

    .line 427
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 428
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v0, v4

    .line 135
    invoke-virtual {v5}, Lcom/gunes/tv/ExternalSourceDestination;->getLabelRes()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/gunes/tv/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 429
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 430
    :cond_0
    check-cast v1, Ljava/util/List;

    .line 427
    check-cast v1, Ljava/util/Collection;

    .line 432
    new-array v0, v3, [Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    .line 136
    check-cast v0, [Ljava/lang/String;

    .line 138
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 139
    sget v2, Lcom/gunes/tv/R$string;->dialog_external_source_destination_title:I

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 140
    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, p2, p3}, Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 146
    sget p1, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 147
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method static synthetic showExternalSourceDestinationDialog$default(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 129
    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/MainActivityDeepLinkKt;->showExternalSourceDestinationDialog(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;)V

    return-void
.end method

.method private static final showExternalSourceDestinationDialog$lambda$1(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 141
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    .line 142
    invoke-static {}, Lcom/gunes/tv/ExternalSourceDestination;->values()[Lcom/gunes/tv/ExternalSourceDestination;

    move-result-object p4

    invoke-static {p4, p5}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/gunes/tv/ExternalSourceDestination;

    if-eqz p4, :cond_0

    .line 143
    invoke-static {p0, p1, p2, p4, p3}, Lcom/gunes/tv/MainActivityDeepLinkKt;->importExternalSource(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Lcom/gunes/tv/ExternalSourceDestination;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static final showImportedSourceSection(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ExternalSourceDestination;)V
    .locals 4

    .line 252
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentManager;->popBackStack(Ljava/lang/String;I)V

    .line 253
    sget-object v0, Lcom/gunes/tv/MainActivityDeepLinkKt$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p1}, Lcom/gunes/tv/ExternalSourceDestination;->ordinal()I

    move-result v1

    aget v0, v0, v1

    if-eq v0, v2, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 256
    new-instance v0, Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-direct {v0}, Lcom/gunes/tv/MoviesSeriesFragment;-><init>()V

    check-cast v0, Landroidx/fragment/app/Fragment;

    goto :goto_0

    .line 253
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 255
    :cond_1
    new-instance v0, Lcom/gunes/tv/RadioFragment;

    invoke-direct {v0}, Lcom/gunes/tv/RadioFragment;-><init>()V

    check-cast v0, Landroidx/fragment/app/Fragment;

    goto :goto_0

    .line 254
    :cond_2
    new-instance v0, Lcom/gunes/tv/LiveTvFragment;

    invoke-direct {v0}, Lcom/gunes/tv/LiveTvFragment;-><init>()V

    check-cast v0, Landroidx/fragment/app/Fragment;

    .line 258
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 259
    sget v3, Lcom/gunes/tv/R$id;->main_content:I

    invoke-virtual {v1, v3, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 260
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 261
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getBottomNavigation$app_release()Lcom/gunes/tv/CustomBottomNavBar;

    move-result-object p0

    invoke-virtual {p0}, Lcom/gunes/tv/CustomBottomNavBar;->getMenu()Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;

    move-result-object p0

    invoke-virtual {p1}, Lcom/gunes/tv/ExternalSourceDestination;->getNavItemId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;->findItem(I)Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0, v2}, Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;->setChecked(Z)V

    :cond_3
    return-void
.end method

.method private static final takeReadPermissionIfPossible(Lcom/gunes/tv/MainActivity;Landroid/content/Intent;Landroid/net/Uri;)V
    .locals 2

    .line 106
    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "content"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 107
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result p1

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-nez p1, :cond_1

    goto :goto_1

    .line 108
    :cond_1
    :try_start_0
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 109
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p2, v0}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .line 110
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 108
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 110
    :goto_0
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 111
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Persistable URI izni alinmadi, gecici izinle devam: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ExternalOpen"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return-void
.end method

.method private static final toSafeFileStem(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 351
    check-cast p0, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "[^A-Za-z0-9._-]+"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v1, "_"

    invoke-virtual {v0, p0, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    .line 352
    new-array v0, v0, [C

    const/16 v1, 0x5f

    const/4 v2, 0x0

    aput-char v1, v0, v2

    invoke-static {p0, v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x30

    .line 353
    invoke-static {p0, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    .line 354
    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "external_source"

    :cond_0
    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static final toSourceTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x2e

    .line 347
    invoke-static {p0, v0, p0}, Lkotlin/text/StringsKt;->substringBeforeLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final unwrapAndSanitizeUri(Landroid/net/Uri;)Landroid/net/Uri;
    .locals 11

    const-string/jumbo v0, "rawUri"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 265
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_6

    add-int/lit8 v1, v1, 0x1

    .line 272
    const-string/jumbo v9, "u"

    const-string v10, "href"

    const-string/jumbo v2, "to"

    const-string/jumbo v3, "url"

    const-string v4, "link"

    const-string/jumbo v5, "redirect"

    const-string/jumbo v6, "target"

    const-string v7, "dest"

    const-string v8, "out"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :catch_0
    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 273
    invoke-virtual {p0, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 274
    :cond_2
    const-string v5, "http://"

    const/4 v6, 0x2

    invoke-static {v3, v5, v0, v6, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "https://"

    invoke-static {v3, v7, v0, v6, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_2

    .line 278
    :cond_3
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0x8

    if-le v8, v9, :cond_1

    .line 280
    :try_start_0
    invoke-static {v3, v9}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    .line 281
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v9, "UTF_8"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Ljava/lang/String;

    invoke-direct {v9, v3, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 282
    invoke-static {v3, v5, v0, v6, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-static {v3, v7, v0, v6, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_1

    :cond_4
    :goto_2
    move-object v4, v3

    :cond_5
    if-eqz v4, :cond_6

    .line 291
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    const-string v2, "parse(...)"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_6
    return-object p0
.end method
