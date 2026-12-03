.class public final Lcom/gunes/tv/UserChannelListDao_Impl$5;
.super Landroidx/room/EntityDeleteOrUpdateAdapter;
.source "UserChannelListDao_Impl.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/UserChannelListDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityDeleteOrUpdateAdapter<",
        "Lcom/gunes/tv/UserChannelListItemEntity;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0008\u0010\u0003\u001a\u00020\u0004H\u0014J\u0018\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0002H\u0014\u00a8\u0006\n"
    }
    d2 = {
        "com/gunes/tv/UserChannelListDao_Impl$5",
        "Landroidx/room/EntityDeleteOrUpdateAdapter;",
        "Lcom/gunes/tv/UserChannelListItemEntity;",
        "createQuery",
        "",
        "bind",
        "",
        "statement",
        "Landroidx/sqlite/SQLiteStatement;",
        "entity",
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
.method constructor <init>()V
    .locals 0

    .line 110
    invoke-direct {p0}, Landroidx/room/EntityDeleteOrUpdateAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method protected bind(Landroidx/sqlite/SQLiteStatement;Lcom/gunes/tv/UserChannelListItemEntity;)V
    .locals 3

    const-string/jumbo v0, "statement"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "entity"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 114
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x2

    .line 115
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getListId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x3

    .line 116
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getSourceProviderId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    const/4 v0, 0x4

    .line 117
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getChannelId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    const/4 v0, 0x5

    .line 118
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getChannelName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 119
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getChannelLogo()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    if-nez v0, :cond_0

    .line 121
    invoke-interface {p1, v1}, Landroidx/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 123
    :cond_0
    invoke-interface {p1, v1, v0}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    :goto_0
    const/4 v0, 0x7

    .line 125
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getChannelUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    const/16 v0, 0x8

    .line 126
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getCategoryName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 127
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getItemOrder()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x9

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xa

    .line 128
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getChannelJson()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    const/16 v0, 0xb

    .line 129
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getCreatedAt()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xc

    .line 130
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getUpdatedAt()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xd

    .line 131
    invoke-virtual {p2}, Lcom/gunes/tv/UserChannelListItemEntity;->getId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/SQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 110
    check-cast p2, Lcom/gunes/tv/UserChannelListItemEntity;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/UserChannelListDao_Impl$5;->bind(Landroidx/sqlite/SQLiteStatement;Lcom/gunes/tv/UserChannelListItemEntity;)V

    return-void
.end method

.method protected createQuery()Ljava/lang/String;
    .locals 1

    .line 111
    const-string v0, "UPDATE OR ABORT `user_channel_list_items` SET `id` = ?,`list_id` = ?,`source_provider_id` = ?,`channel_id` = ?,`channel_name` = ?,`channel_logo` = ?,`channel_url` = ?,`category_name` = ?,`item_order` = ?,`channel_json` = ?,`created_at` = ?,`updated_at` = ? WHERE `id` = ?"

    return-object v0
.end method
