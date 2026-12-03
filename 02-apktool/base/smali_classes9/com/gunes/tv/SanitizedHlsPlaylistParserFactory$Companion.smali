.class public final Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;
.super Ljava/lang/Object;
.source "SanitizedHlsPlaylistParserFactory.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSanitizedHlsPlaylistParserFactory.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SanitizedHlsPlaylistParserFactory.kt\ncom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,395:1\n1761#2,3:396\n1761#2,3:399\n1761#2,2:402\n543#2,6:404\n1763#2:410\n295#2:411\n543#2,6:412\n296#2:418\n1#3:419\n*S KotlinDebug\n*F\n+ 1 SanitizedHlsPlaylistParserFactory.kt\ncom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion\n*L\n155#1:396,3\n180#1:399,3\n206#1:402,2\n207#1:404,6\n206#1:410\n212#1:411\n213#1:412,6\n212#1:418\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J.\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u000c\u001a\u00020\u00052\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u000e2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011J*\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000e2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0002J\u0010\u0010\u0014\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0005H\u0002J\u0018\u0010\u0016\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u0005H\u0002J.\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001a2\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u000e2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "ZERO_IV",
        "AUDIO_ATTR_REGEX",
        "Lkotlin/text/Regex;",
        "SUBTITLES_ATTR_REGEX",
        "CC_ATTR_REGEX",
        "sanitizeHlsPlaylistText",
        "rawText",
        "preferLowestVariant",
        "",
        "forPreviewExtractor",
        "playlistUri",
        "Landroid/net/Uri;",
        "reorderMultivariantVariants",
        "text",
        "sanitizeStreamInfForPreview",
        "streamInfLine",
        "resolveVariantUri",
        "baseUriStr",
        "relativeOrAbs",
        "sanitizeHlsInputStream",
        "Ljava/io/InputStream;",
        "inputStream",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;-><init>()V

    return-void
.end method

.method private final reorderMultivariantVariants(Ljava/lang/String;ZZLandroid/net/Uri;)Ljava/lang/String;
    .locals 23

    move/from16 v0, p2

    move/from16 v1, p3

    .line 133
    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v2

    .line 134
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 135
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 136
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/List;

    .line 137
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/List;

    .line 140
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v8, 0x0

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "#"

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v9, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 141
    move-object v14, v9

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    if-eqz v1, :cond_2

    .line 142
    const-string v15, "#EXT-X-MEDIA:"

    invoke-static {v14, v15, v13}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    if-eqz v15, :cond_2

    .line 143
    move-object v15, v14

    check-cast v15, Ljava/lang/CharSequence;

    const-string v16, "TYPE=AUDIO"

    move-object/from16 v7, v16

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v15, v7, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_1

    .line 144
    const-string v7, "TYPE=SUBTITLES"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v15, v7, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_1

    .line 145
    const-string v7, "TYPE=CLOSED-CAPTIONS"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v15, v7, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_2

    :cond_1
    move-object/from16 v7, p0

    goto :goto_0

    .line 153
    :cond_2
    const-string v7, "#EXT-X-STREAM-INF:"

    invoke-static {v14, v7, v13}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 155
    move-object v7, v6

    check-cast v7, Ljava/lang/Iterable;

    .line 396
    instance-of v8, v7, Ljava/util/Collection;

    if-eqz v8, :cond_3

    move-object v8, v7

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_1

    .line 397
    :cond_3
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 155
    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v15, v8

    check-cast v15, Ljava/lang/CharSequence;

    invoke-interface {v15}, Ljava/lang/CharSequence;->length()I

    move-result v15

    if-lez v15, :cond_4

    const/4 v15, 0x0

    invoke-static {v8, v10, v15, v11, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 156
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_1
    if-eqz v1, :cond_6

    move-object/from16 v7, p0

    .line 159
    invoke-direct {v7, v14}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;->sanitizeStreamInfForPreview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_6
    move-object/from16 v7, p0

    .line 163
    :goto_2
    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    move v8, v13

    goto/16 :goto_0

    :cond_7
    move-object/from16 v7, p0

    .line 164
    move-object v15, v6

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_8

    .line 165
    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v15, 0x0

    .line 166
    invoke-static {v14, v10, v15, v11, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    check-cast v14, Ljava/lang/CharSequence;

    invoke-interface {v14}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-lez v9, :cond_0

    .line 167
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/List;

    goto/16 :goto_0

    .line 170
    :cond_8
    const-string v10, "#EXT-X-I-FRAME-STREAM-INF:"

    invoke-static {v14, v10, v13}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 173
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_9
    if-nez v8, :cond_a

    .line 175
    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 177
    :cond_a
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_b
    move-object/from16 v7, p0

    .line 180
    move-object v2, v6

    check-cast v2, Ljava/lang/Iterable;

    .line 399
    instance-of v8, v2, Ljava/util/Collection;

    if-eqz v8, :cond_c

    move-object v8, v2

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_c

    goto :goto_3

    .line 400
    :cond_c
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 180
    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-lez v9, :cond_d

    const/4 v15, 0x0

    invoke-static {v8, v10, v15, v11, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_d

    .line 181
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    :cond_e
    :goto_3
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    return-object p1

    .line 188
    :cond_f
    new-instance v2, Lkotlin/text/Regex;

    const-string v6, "RESOLUTION=(\\d+)x(\\d+)"

    sget-object v8, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v2, v6, v8}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 189
    new-instance v6, Lkotlin/text/Regex;

    const-string v8, "BANDWIDTH=(\\d+)"

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v6, v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 196
    const-string v8, "SanitizedHlsParser"

    const-string v9, "\n"

    if-eqz v1, :cond_2f

    if-eqz p4, :cond_10

    .line 197
    invoke-virtual/range {p4 .. p4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_4

    :cond_10
    move-object v14, v12

    :goto_4
    if-eqz v14, :cond_13

    .line 201
    move-object v15, v14

    check-cast v15, Ljava/lang/CharSequence;

    const-string v16, "dplayer"

    move-object/from16 v11, v16

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v15, v11, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v11

    if-nez v11, :cond_12

    .line 202
    const-string v11, "nm.php"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v15, v11, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v11

    if-nez v11, :cond_12

    .line 203
    const-string v11, "nl.php"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v15, v11, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v11

    if-eqz v11, :cond_11

    goto :goto_5

    :cond_11
    const/4 v11, 0x0

    goto :goto_6

    :cond_12
    :goto_5
    move v11, v13

    :goto_6
    move v15, v11

    goto :goto_7

    :cond_13
    const/4 v15, 0x0

    .line 206
    :goto_7
    move-object v11, v4

    check-cast v11, Ljava/lang/Iterable;

    .line 402
    instance-of v13, v11, Ljava/util/Collection;

    if-eqz v13, :cond_15

    move-object v13, v11

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_15

    :cond_14
    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    const/4 v3, 0x0

    goto/16 :goto_b

    .line 403
    :cond_15
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_8
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_14

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v12, v19

    check-cast v12, Ljava/util/List;

    move-object/from16 v19, v3

    .line 404
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v12, v3}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v3

    .line 405
    :goto_9
    invoke-interface {v3}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v12

    if-eqz v12, :cond_18

    .line 406
    invoke-interface {v3}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v12

    .line 407
    move-object/from16 v20, v12

    check-cast v20, Ljava/lang/String;

    .line 207
    check-cast v20, Ljava/lang/CharSequence;

    invoke-static/range {v20 .. v20}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v20

    move-object/from16 p1, v3

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v20, v3

    check-cast v20, Ljava/lang/CharSequence;

    invoke-interface/range {v20 .. v20}, Ljava/lang/CharSequence;->length()I

    move-result v20

    if-lez v20, :cond_16

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-static {v3, v10, v7, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    goto :goto_a

    :cond_16
    move-object/from16 v20, v4

    move-object/from16 v21, v5

    :cond_17
    move-object/from16 v7, p0

    move-object/from16 v3, p1

    move-object/from16 v4, v20

    move-object/from16 v5, v21

    goto :goto_9

    :cond_18
    move-object/from16 v20, v4

    move-object/from16 v21, v5

    const/4 v12, 0x0

    .line 409
    :goto_a
    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_19

    .line 207
    const-string v12, ""

    .line 208
    :cond_19
    check-cast v12, Ljava/lang/CharSequence;

    const-string v3, ".php"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x1

    invoke-static {v12, v3, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_1a

    const/4 v3, 0x1

    goto :goto_b

    :cond_1a
    move-object/from16 v7, p0

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    move-object/from16 v5, v21

    const/4 v12, 0x0

    goto :goto_8

    .line 211
    :goto_b
    move-object v4, v14

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_23

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1b

    goto/16 :goto_12

    .line 411
    :cond_1b
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_22

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljava/util/List;

    .line 412
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v12

    invoke-interface {v7, v12}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v7

    .line 413
    :goto_d
    invoke-interface {v7}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v12

    if-eqz v12, :cond_1e

    .line 414
    invoke-interface {v7}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v12

    .line 415
    move-object v13, v12

    check-cast v13, Ljava/lang/String;

    .line 213
    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v22, v13

    check-cast v22, Ljava/lang/CharSequence;

    invoke-interface/range {v22 .. v22}, Ljava/lang/CharSequence;->length()I

    move-result v22

    move/from16 p1, v3

    move-object/from16 p4, v4

    if-lez v22, :cond_1c

    move-object/from16 v22, v5

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v13, v10, v5, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_1d

    goto :goto_e

    :cond_1c
    move-object/from16 v22, v5

    :cond_1d
    move/from16 v3, p1

    move-object/from16 v4, p4

    move-object/from16 v5, v22

    goto :goto_d

    :cond_1e
    move/from16 p1, v3

    move-object/from16 p4, v4

    move-object/from16 v22, v5

    const/4 v12, 0x0

    :goto_e
    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_1f

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_f

    :cond_1f
    const/4 v3, 0x0

    :goto_f
    if-eqz v3, :cond_20

    .line 215
    sget-object v4, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->Companion:Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;

    invoke-direct {v4, v14, v3}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;->resolveVariantUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 216
    sget-object v4, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v4, v3}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->isCachedOrInFlight(Ljava/lang/String;)Z

    move-result v3

    goto :goto_10

    :cond_20
    const/4 v3, 0x0

    :goto_10
    if-eqz v3, :cond_21

    goto :goto_11

    :cond_21
    move/from16 v3, p1

    move-object/from16 v4, p4

    goto :goto_c

    :cond_22
    move/from16 p1, v3

    const/16 v22, 0x0

    .line 418
    :goto_11
    move-object/from16 v3, v22

    check-cast v3, Ljava/util/List;

    move-object v5, v3

    goto :goto_13

    :cond_23
    :goto_12
    move/from16 p1, v3

    const/4 v5, 0x0

    :goto_13
    if-eqz v5, :cond_25

    .line 226
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_25

    .line 227
    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    const/4 v7, 0x0

    const/4 v10, 0x0

    invoke-static {v2, v3, v10, v4, v7}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v3

    if-eqz v3, :cond_24

    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_24

    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_24

    invoke-static {v3}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_14

    :cond_24
    const/4 v3, 0x0

    :goto_14
    if-eqz v3, :cond_25

    .line 226
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_15

    :cond_25
    const/4 v3, 0x0

    :goto_15
    if-eqz v5, :cond_27

    .line 229
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_27

    .line 230
    check-cast v4, Ljava/lang/CharSequence;

    const/4 v7, 0x0

    const/4 v10, 0x2

    const/4 v12, 0x0

    invoke-static {v6, v4, v7, v10, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v4

    if-eqz v4, :cond_26

    invoke-interface {v4}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_26

    const/4 v10, 0x1

    invoke-static {v4, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_26

    invoke-static {v4}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v12

    :cond_26
    if-eqz v12, :cond_28

    .line 229
    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    goto :goto_16

    :cond_27
    const/4 v7, 0x0

    :cond_28
    const-wide/16 v12, 0x0

    :goto_16
    const/4 v4, 0x1

    if-gt v4, v3, :cond_29

    const/16 v4, 0x1e1

    if-ge v3, v4, :cond_29

    goto :goto_18

    :cond_29
    const-wide/16 v3, 0x1

    cmp-long v3, v3, v12

    if-gtz v3, :cond_2a

    const-wide/32 v3, 0x16e361

    cmp-long v3, v12, v3

    if-gez v3, :cond_2a

    const/4 v3, 0x1

    goto :goto_17

    :cond_2a
    move v3, v7

    :goto_17
    if-eqz v3, :cond_2b

    :goto_18
    const/4 v3, 0x1

    goto :goto_19

    :cond_2b
    move v3, v7

    :goto_19
    if-eqz v5, :cond_2d

    if-nez v15, :cond_2c

    if-nez p1, :cond_2c

    if-nez v3, :cond_2c

    .line 244
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_2d

    .line 245
    :cond_2c
    const-string/jumbo v0, "\u26a1 \u00d6nizleme \u00e7\u0131kar\u0131c\u0131s\u0131 ana oynat\u0131c\u0131n\u0131n hafif/g\u00fcvenli varyant\u0131na kilitlendi (0 ek manifest iste\u011fi)"

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface/range {v19 .. v19}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 247
    move-object/from16 v3, v19

    check-cast v3, Ljava/util/Collection;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 248
    check-cast v5, Ljava/util/Collection;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 249
    move-object/from16 v5, v21

    check-cast v5, Ljava/util/Collection;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 250
    move-object v10, v0

    check-cast v10, Ljava/lang/Iterable;

    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    const/16 v17, 0x3e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2d
    if-nez p1, :cond_2e

    if-eqz v15, :cond_30

    .line 257
    :cond_2e
    new-instance v3, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareBy$1;

    invoke-direct {v3, v2}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareBy$1;-><init>(Lkotlin/text/Regex;)V

    check-cast v3, Ljava/util/Comparator;

    .line 260
    new-instance v4, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenBy$1;

    invoke-direct {v4, v3, v6}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;Lkotlin/text/Regex;)V

    check-cast v4, Ljava/util/Comparator;

    .line 256
    invoke-static {v11, v4}, Lkotlin/collections/CollectionsKt;->maxWithOrNull(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_30

    .line 266
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface/range {v19 .. v19}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 267
    move-object/from16 v1, v19

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 268
    check-cast v3, Ljava/util/Collection;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 269
    move-object/from16 v5, v21

    check-cast v5, Ljava/util/Collection;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 270
    move-object v10, v0

    check-cast v10, Ljava/lang/Iterable;

    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    const/16 v17, 0x3e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2f
    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    const/4 v7, 0x0

    :cond_30
    if-eqz v0, :cond_31

    .line 276
    move-object/from16 v4, v20

    check-cast v4, Ljava/lang/Iterable;

    .line 277
    new-instance v3, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareBy$2;

    invoke-direct {v3, v2}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareBy$2;-><init>(Lkotlin/text/Regex;)V

    check-cast v3, Ljava/util/Comparator;

    .line 281
    new-instance v2, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenBy$2;

    invoke-direct {v2, v3, v6}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenBy$2;-><init>(Ljava/util/Comparator;Lkotlin/text/Regex;)V

    check-cast v2, Ljava/util/Comparator;

    .line 276
    invoke-static {v4, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    goto :goto_1a

    .line 288
    :cond_31
    move-object/from16 v4, v20

    check-cast v4, Ljava/lang/Iterable;

    .line 289
    new-instance v3, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareByDescending$1;

    invoke-direct {v3, v2}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareByDescending$1;-><init>(Lkotlin/text/Regex;)V

    check-cast v3, Ljava/util/Comparator;

    .line 293
    new-instance v2, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenByDescending$1;

    invoke-direct {v2, v3, v6}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenByDescending$1;-><init>(Ljava/util/Comparator;Lkotlin/text/Regex;)V

    check-cast v2, Ljava/util/Comparator;

    .line 288
    invoke-static {v4, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    :goto_1a
    if-eqz v1, :cond_32

    .line 301
    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_32

    .line 302
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    goto :goto_1b

    :cond_32
    move-object v3, v2

    .line 309
    :goto_1b
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\ud83c\udfaf Master Playlist varyantlar\u0131 yeniden s\u0131raland\u0131 ("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " varyant, preferLowest="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", preview="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 307
    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    invoke-interface/range {v19 .. v19}, Ljava/util/List;->size()I

    move-result v0

    move-object v1, v3

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v7, v2

    goto :goto_1c

    :cond_33
    add-int/2addr v0, v7

    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 313
    move-object/from16 v0, v19

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 314
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 315
    check-cast v2, Ljava/util/Collection;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_1d

    .line 317
    :cond_34
    move-object/from16 v5, v21

    check-cast v5, Ljava/util/Collection;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 318
    move-object v10, v1

    check-cast v10, Ljava/lang/Iterable;

    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    const/16 v17, 0x3e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final resolveVariantUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 334
    const-string v0, "http://"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 335
    const-string v0, "https://"

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 340
    :cond_0
    :try_start_0
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object p1

    .line 339
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_1
    :goto_0
    return-object p2
.end method

.method public static synthetic sanitizeHlsInputStream$default(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;Ljava/io/InputStream;ZZLandroid/net/Uri;ILjava/lang/Object;)Ljava/io/InputStream;
    .locals 1

    and-int/lit8 p6, p5, 0x2

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move p2, v0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    move p3, v0

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    const/4 p4, 0x0

    .line 346
    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;->sanitizeHlsInputStream(Ljava/io/InputStream;ZZLandroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic sanitizeHlsPlaylistText$default(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;Ljava/lang/String;ZZLandroid/net/Uri;ILjava/lang/Object;)Ljava/lang/String;
    .locals 1

    and-int/lit8 p6, p5, 0x2

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move p2, v0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    move p3, v0

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    const/4 p4, 0x0

    .line 43
    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;->sanitizeHlsPlaylistText(Ljava/lang/String;ZZLandroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final sanitizeStreamInfForPreview(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 322
    check-cast p1, Ljava/lang/CharSequence;

    .line 323
    invoke-static {}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->access$getAUDIO_ATTR_REGEX$cp()Lkotlin/text/Regex;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 324
    invoke-static {}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->access$getSUBTITLES_ATTR_REGEX$cp()Lkotlin/text/Regex;

    move-result-object v0

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 325
    invoke-static {}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->access$getCC_ATTR_REGEX$cp()Lkotlin/text/Regex;

    move-result-object v0

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x4

    const/4 v7, 0x0

    .line 326
    const-string v3, ":,"

    const-string v4, ":"

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 327
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "CODECS="

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ",CODECS=\"avc1.64001f\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method


# virtual methods
.method public final sanitizeHlsInputStream(Ljava/io/InputStream;ZZLandroid/net/Uri;)Ljava/io/InputStream;
    .locals 8

    const-string v0, "UTF_8"

    const-string v1, "inputStream"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 353
    :try_start_0
    invoke-static {p1}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v1

    .line 354
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 355
    move-object v2, v3

    check-cast v2, Ljava/lang/CharSequence;

    const-string v4, "#EXTM3U"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v2, v4, v7, v6, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-nez p3, :cond_0

    move-object v2, v3

    check-cast v2, Ljava/lang/CharSequence;

    const-string v4, "#EXT-X-KEY:"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4, v7, v6, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    move-object v2, v3

    check-cast v2, Ljava/lang/CharSequence;

    const-string v4, "#EXT-X-MAP:"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4, v7, v6, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    move-object v2, v3

    check-cast v2, Ljava/lang/CharSequence;

    const-string v4, "#EXT-X-STREAM-INF:"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4, v7, v6, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 356
    :cond_0
    invoke-virtual {p0, v3, p2, p3, p4}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;->sanitizeHlsPlaylistText(Ljava/lang/String;ZZLandroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    .line 357
    new-instance p3, Ljava/io/ByteArrayInputStream;

    sget-object p4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    const-string p4, "getBytes(...)"

    invoke-static {p2, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p3, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    goto :goto_0

    .line 359
    :cond_1
    new-instance p3, Ljava/io/ByteArrayInputStream;

    invoke-direct {p3, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    :goto_0
    check-cast p3, Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p3

    :catch_0
    move-exception p2

    .line 362
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "HLS stream sanitize hatas\u0131: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "SanitizedHlsParser"

    invoke-static {p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1
.end method

.method public final sanitizeHlsPlaylistText(Ljava/lang/String;ZZLandroid/net/Uri;)Ljava/lang/String;
    .locals 9

    const-string/jumbo v0, "rawText"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "#EXTM3U"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 54
    :cond_0
    const-string/jumbo v0, "\ufeff"

    invoke-static {p1, v0, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "substring(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    if-eqz p3, :cond_2

    .line 60
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v5, "#EXT-X-INDEPENDENT-SEGMENTS"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v0, v5, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_2

    .line 62
    new-instance p1, Lkotlin/text/Regex;

    const-string v5, "#EXTM3U[^\\r\\n]*"

    sget-object v6, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {p1, v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 63
    const-string v5, "$0\n#EXT-X-INDEPENDENT-SEGMENTS"

    .line 61
    invoke-virtual {p1, v0, v5}, Lkotlin/text/Regex;->replaceFirst(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 68
    :cond_2
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v5, "#EXT-X-STREAM-INF:"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v0, v5, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 69
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;->reorderMultivariantVariants(Ljava/lang/String;ZZLandroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 74
    :cond_3
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    const-string p3, "#EXT-X-KEY:"

    move-object p4, p3

    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p2, p4, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p4

    const-string v0, "#EXT-X-MAP:"

    if-nez p4, :cond_4

    move-object p4, v0

    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p2, p4, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_4

    return-object p1

    .line 78
    :cond_4
    invoke-static {p2}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p1

    .line 79
    new-instance p2, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p4

    add-int/lit8 p4, p4, 0x4

    invoke-direct {p2, p4}, Ljava/util/ArrayList;-><init>(I)V

    .line 83
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move p4, v2

    :goto_0
    move-object v3, v4

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 84
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 86
    invoke-static {v5, p3, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 87
    move-object v3, v5

    check-cast v3, Ljava/lang/CharSequence;

    const-string v6, "METHOD=AES-128"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v3, v6, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-nez v6, :cond_6

    .line 88
    const-string v6, "METHOD=SAMPLE-AES"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v3, v6, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_2

    :cond_5
    move v6, v2

    goto :goto_3

    :cond_6
    :goto_2
    move v6, v1

    .line 89
    :goto_3
    const-string v7, "IV="

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v3, v7, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v6, :cond_7

    if-nez v3, :cond_7

    move-object v3, v5

    goto :goto_4

    :cond_7
    move-object v3, v4

    .line 96
    :goto_4
    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 100
    :cond_8
    invoke-static {v5, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_c

    if-eqz v3, :cond_c

    .line 102
    move-object v6, p2

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-ltz v6, :cond_b

    :goto_5
    add-int/lit8 v7, v6, -0x1

    .line 103
    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 104
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ",IV=0x00000000000000000000000000000000"

    invoke-virtual {p4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, v6, p4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move p4, v1

    goto :goto_6

    :cond_9
    if-gez v7, :cond_a

    goto :goto_6

    :cond_a
    move v6, v7

    goto :goto_5

    .line 110
    :cond_b
    :goto_6
    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 117
    :cond_c
    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :cond_d
    if-eqz p4, :cond_e

    .line 121
    const-string p1, "SanitizedHlsParser"

    const-string/jumbo p3, "\ud83d\udee0\ufe0f HLS manifesti sanitize edildi (Init segment AES-128 IV uyumlulu\u011fu eklendi)"

    invoke-static {p1, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    :cond_e
    move-object v0, p2

    check-cast v0, Ljava/lang/Iterable;

    const-string p1, "\n"

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/16 v7, 0x3e

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v8}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
