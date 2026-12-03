.class public final synthetic Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;

.field public final synthetic f$1:Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;

    iput-object p2, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;

    return-void
.end method


# virtual methods
.method public final parse(Landroid/net/Uri;Ljava/io/InputStream;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;

    iget-object v1, p0, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;

    invoke-static {v0, v1, p1, p2}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;->$r8$lambda$vQ--t9YN4W1Keb3Uok9wuuCtz9I(Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroid/net/Uri;Ljava/io/InputStream;)Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;

    move-result-object p1

    return-object p1
.end method
